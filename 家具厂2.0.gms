$eolcom //
*1.set集合，定义的索引
Set
    i "产品集合" / chair,desk,cabinet,shelf /
    j "资源集合" /wood,labor,metal /;
*2.parameter
Parameter
    price(i) "每种产品的利润"
    /chair   30
     desk   60
     cabinet 80
     shelf    40/
     
    limit(j) "每种资源的库存上限"
    /wood   100
     labor  80
     metal  50/;
*3.Table(二维数组，矩阵)
*行是资源j，列是产品i
Table usage(j,i) "生产单位产品需要消耗的资源"
        chair   desk    cabinet    shelf
wood      1      3          4       2
labor     1      2          3       2
metal     0      1          2       1;
*4.Variable
Positive Variable x(i);// 现在是一个数组：x('chair'),
Variable z;
*5.equations
equations
    obj_func    "目标函数"
    res_con(j)  "资源约束";
* ---核心逻辑开始---
*目标：总利润=Sum(所有产品i,价格*产量)
obj_func.. z =e= sum(i,price(i)*x(i));

*约束：对于当前资源j,所有产品消耗总额《=资源上线
* sum(i,Usage(j,i)*x(i)),遍历所有产品i,(累加（消耗*产量）)
res_con(j)..sum(i,usage(j,i)*x(i)) =l= limit(j);
*核心逻辑结束
Model factory2 /all/;
*加上这个，.lst文件更加清爽
Option limrow = 0,limcol = 0;
solve factory2 using lp maximizing z;
Display x.l,z.l;

























