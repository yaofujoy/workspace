*家具利润最大模型
*定义正变量：x1=椅子数量，x2=桌子数量
positive Variables x1,x2;
*定义目标函数变量
variable obj;
*声明方程
Equation obj_eq,wood_constr,labor_constr;
*目标函数：最大利润 30*x1+50*x2
obj_eq ..obj =e= 30*x1+50*x2;

*木材约束 ：x1+2x2 <=60
wood_constr..x1+2*x2 =l=60;

*工时约束：x1+x2<=40
labor_constr..x1+x2=l=40;
*声明模型，包含所有方程
Model furniture_model /all/;
*指定模型包含方程范围
* 求解模型，LP线性规划，最大化里利润obj
Solve furniture_model using LP maximizing obj;

*输出最优化解：.l为变量最优值
Display x1.l, x2.l, obj.l;
* Display后加逗号，更易读

