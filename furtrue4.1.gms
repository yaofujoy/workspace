$eolcom //

* ==========================================
* 第一步：定义集合与读入数据
* ==========================================
Set
    i   "产品"   / chair, desk, cabinet, shelf /
    j   "资源"   / wood, labor, metal /;

Parameter
    base_profit(i)  "基础利润 (将从Excel读取)";

* --- 读取 Excel ---
* 这一步你已经很熟悉了
$call "gdxxrw data.xlsx par=base_profit rng=Sheet1!A2:B5 rdim=1 cdim=0"
$if errorlevel 1 $abort "Excel读取失败！"

$gdxin data.gdx
$load base_profit
$gdxin

* 其他参数我们先暂时手写 (为了省事，实际项目中也可以从Excel读)
Parameter limit(j) / wood 100, labor 80, metal 50 /;

Table usage(j, i)
           chair   desk   cabinet   shelf
    wood     1      3        4        2
    labor    1      2        3        2
    metal    0      1        2        1 ;

* ==========================================
* 第二步：建立模型 (复用 Day 3.5 的代码)
* ==========================================
Integer Variable x(i);
Variable z;

* 给个初值，防止NLP报错
x.l(i) = 10; 

Equations obj_func, res_con(j);

* 目标函数：用从 Excel 读进来的 base_profit 参与计算
obj_func..  z =e= sum(i, (base_profit(i) - 0.2 * x(i)) * x(i));

res_con(j).. sum(i, usage(j,i) * x(i)) =l= limit(j);

Model factory_final /all/;
Option limrow=0, limcol=0;

* 求解
Solve factory_final using minlp maximizing z;

* ==========================================
* 第三步：把结果写回 Excel (新知识！)
* ==========================================

* 1. 把我们要输出的结果 (x.l 和 z.l) 先打包成一个 GDX 文件
* results.gdx 是临时文件名
Execute_Unload 'results.gdx', x.l, z.l;

* 2. 调用 gdxxrw 把 gdx 写回 Excel
* o=data.xlsx   : 指定输出文件 (Output)
* var=x.l       : 要写的变量
* rng=Sheet2!A1 : 写到 Sheet2 的 A1 位置 (哪怕 Sheet2 不存在，它也会自动创建)
* --- 错误的写法（删掉这些） ---
* $call "gdxxrw results.gdx o=data.xlsx var=x.l rng=Sheet2!A1"
* $call "gdxxrw results.gdx o=data.xlsx var=z.l rng=Sheet2!C1"

* --- 正确的写法（用 Execute） ---
* 注意：Execute 后面要用单引号或双引号把整个命令包起来
Execute "gdxxrw results.gdx o=data.xlsx var=x.l rng=Sheet2!A1";
Execute "gdxxrw results.gdx o=data.xlsx var=z.l rng=Sheet2!C1";

display x.l,z.l;