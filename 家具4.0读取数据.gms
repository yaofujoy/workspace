$eolcom //

Set
    i   "产品"   / chair, desk, cabinet, shelf /;

Parameter
    base_profit(i)  "从Excel读进来的基础利润";

* --- 核心步骤：读取 Excel ---

* 1. 调用 gdxxrw 工具，把 Excel 转成 GDX 文件
* par=base_profit 表示读取参数
* rng=Sheet2!A2:B5 表示读取 Excel 的范围 (A2到B5)
* rdim=1 表示第一列(A列)是索引(Set i)
* cdim=0 表示没有列标题
$call "gdxxrw data.xlsx par=base_profit rng=Sheet1!A2:B5 rdim=1 cdim=0"

* 2. 检查有没有转换成功（如果报错，通常是因为Excel没关）
$if errorlevel 1 $abort "Excel读取失败！请确保文件名为data.xlsx且已关闭文件"

* 3. 把 GDX 文件加载到 GAMS 代码里
$gdxin data.gdx
$load base_profit
$gdxin

* --- 测试是否读取成功 ---
Display base_profit;