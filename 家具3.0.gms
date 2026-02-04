$eolcom //
*1.set集合，定义的索引
Set
    i "产品集合" / chair,desk,cabinet,shelf /
    j "资源集合" /wood,labor,metal /;
*2.parameter
Parameter
    base_profit(i) "基础利润（如果不降价的话）"
    /chair   45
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
Variable
      x(i) "产量"
      z   "总利润";
integer    Variable x   ;// 现在是一个数组：x('chair'),
*改动1
* 我们给它一个“猜测值”，比如假设每种产品都先做 10 个。
      x.l(i)=1000;
 
*5.equations
equations
    obj_func    "非线性目标函数"
    res_con(j)  "线性资源约束";
* ---核心逻辑开始---
*改动2：非线性方程
*：单件利润 = base_profit(i) - 0.2 * x(i)
* 总利润 z = sum( 产量 * 单件利润 )
* 注意：这里出现了 x(i) * x(i)，这就是非线性！

*目标：总利润=Sum(所有产品i,价格*产量)
obj_func.. z =e= sum(i,(base_profit(i)-0.2*x(i)) *x(i));

*约束：对于当前资源j,所有产品消耗总额《=资源上线
* sum(i,Usage(j,i)*x(i)),遍历所有产品i,(累加（消耗*产量）)
res_con(j).. sum(i,usage(j,i)*x(i)) =l= limit(j);
*核心逻辑结束
Model factory_nlp /all/
*加上这个，.lst文件更加清爽
Option limcol =0,limrow=0;
*改动3，切换求解器，
*using lp ---using nlp
*maximizing z
solve factory_nlp using minlp maximizing z;
Display x.l,z.l;
