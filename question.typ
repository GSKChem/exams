#set page(paper:"a4")
#import "@preview/wrap-it:0.1.1": wrap-content
#show math.equation: set text(11pt)
#set text(lang:"zh", font:("Noto Serif CJK SC"), size:10.5pt)
#show math.equation: eq => {
  show regex("[A-Za-z]"): math.upright
  eq
}
#set page(
  paper: "a4",
  header: context {
    let p = counter(page).get().first()

    // 第一页不显示页眉
    if p == 1 {
      return none
    }

    // 偶数页显示左边内容，奇数页显示右边内容
    if calc.even(p) {
      align(left, text(size: 9pt, "第一届LunaticChO化学奥林匹克竞赛试题"))
    } else {
      align(right, text(size: 9pt, "欢迎加入LunaticChO团队交流社群（QQ群号：937668061）"))
    }
  },
  background:image("images/Image_1784909398088_816.png", width:50%)
)
// 全局设置（文档中所有 figure 都生效）
#set figure(numbering: none, supplement: none, caption: none)
// 设置 strong 的字体为 "思源黑体"，粗细为 
// 注意：这会覆盖掉原来的 strong 定义
#let strong(body) = text(font: "Noto Sans Adlam", weight: 600, body)
#import "@preview/numbly:0.1.0": numbly
#set page(numbering: numbly("{1}", "第{1}页，共{2}页"))
#let indentblock(epigraph) = {
  block(
    stroke: (left: 2pt + rgb("455a64")),  // 蓝灰色竖线
    inset: (left: 18pt, right: 12pt, top: 6pt, bottom: 6pt),
    width:100%,
    [
      #set par(first-line-indent: 0em, leading: 0.75em)
      #epigraph
    ]
  )
}
#set enum(
  full: true,
  indent: 0pt,
  numbering: (..nums) => {
    strong("X-" + nums.pos().map(str).join("-") + " ")
  }
)
#let bar(ele)=overline(ele)
#let bimg(src:"", width)=box(image(src, width))
#show heading.where(level: 2): set text(size: 13pt, weight: "bold")
#let s(it:"")=strong(body:it)
#set par(spacing: 1em)
#align(center)[#text(size: 12pt, weight: "extrabold")[第一届Lunatic ChO化学奥林匹克联赛试题]]
#align(center)[#text(weight: "extralight")[2026年7月24日]]

提示：1）试卷共21页。请仔细核对。#linebreak()
#h(3em)2）凡题目中要求书写反应方程式，须配平且系数为最简整数比。#linebreak()
#h(3em)3）计算过程，列出公式后，先代入数值，然后给出答案；代入数值时，可以不写单位，最后在答案后给出单位，常数，如 $R$、$N_A$、$pi$ 等可以用符号代替；#linebreak()
#h(3em)4）每个解释题的文字不能超过30个。#linebreak()
#h(3em)5）可能需要的常数：法拉第常数 $F=9.6485 times 10^4 " C mol"^(-1)$；玻尔兹曼常数 $k_B=R/N_A$；气体常数 $R=8.3145 " J K"^(-1) " mol"^(-1)$；阿伏加德罗常数 $N_A=6.0221 times 10^(23) " mol"^(-1)$。#linebreak()
#h(3em)6）缩写：Et:乙基；Me:甲基；TMS:三甲基硅基；Cy:环己基；n-Bu:正丁基；Ph:苯基；Ts:对甲苯磺酰基；Ni(COD)2:双(1,5-环辛二烯)镍(0)；PAr3:三芳基膦；DMF:N,N-二甲基甲酰胺；TBSCl:叔丁基二甲基氯硅烷；tBu:叔丁基；Ms:甲磺酰基；Ac:乙酰基；LDA:二异丙基氨基锂；rt:室温；TsOH：对甲苯磺酸。
#v(3em)
/*
== 第1题 铟的笼状膦酸配合物
#strong("1-1") 将无水InCl#sub[3]、叔丁基膦酸[#super[t]BuPO(OH)#sub[2]]与邻二氮菲在甲醇/水混合溶剂中加热反应2天，生成一种In的双核中性配合物#strong("A")，其中In的质量分数为18.99%，#strong("A")不含溶剂分子。膦酸配体有两种化学环境，且其个数比为1:1。（In的相对原子质量为114.82）#linebreak()
#strong("1-1-1") 通过计算和推理得出#strong("A")的化学式。（6分）#linebreak()
#strong("1-1-2") 该配合物的结构对称性并不高，仅有一个对称中心。它含有一个八元环；最短和次短的N-N距离矢量互相垂直。根据提示画出#strong("A")的结构。（#underline[提示：注意立体化学！！！]）（6分）#linebreak()
#strong("1-2") 使用In(NO#sub[3])#sub[3]·5H2O、环戊基膦酸[($C_5H_9$)PO(OH$)_2$]与邻二氮菲在相似条件下反应可得到结构类似但更加复杂的配合物#strong("B")·3.5H2O。#strong("B")为一种1:1型盐，其中In的质量分数为18.72%。膦酸根有三种配位方式，且其个数比依然为1:1:1。#linebreak()
#strong("1-2-1") 通过计算和推理得出#strong("B")的化学式。#linebreak()
#strong("1-2-2") 该结构只有一根$C_2$轴，且所有邻二氮菲配体均与In所在平面垂直，据此画出#strong("B")的立体结构。#linebreak()
#h(1em)*/
== 第1题 未知之花，魅知之旅—#strong[M]的无机化学综合（26分，占7%）
#align(center)[
#indentblock[
  未知的事物往往引人好奇。梅莉与莲子想前往东北方向的「みちのく」与「みちのく」，开启魅力洋溢的东北之旅。\ 根本石楠花「ネモトシャクナゲ」、宫城野萩「ミヤギノハギ」、桐花「キリ」、云雀「ヒバリ」。庄严、忧虑、高尚、天赐。那里有着的是沉痛的故事。两人摘下了帽子。\ “莲子，我们出发吧”。梅莉的神情平静，而挂着淡淡的忧郁。\ 去吧，去看看吧。所不曾知晓的事物。或许已经经历了无法言说数不尽的许多，许多。\ 绳文时代以来，数万千年记的岁月以来。即使是结界未曾存在的年代之间，大地亘久地矗立凝望，带着慈祥，带着愤怒，磐岩之上的事情，只是一瞬的光影。\ 蕴藏于大地之间的万千宝藏，若带着虔诚的善意，可以化作不尽的美好。人类世界的故事，自那个东西的出现，忽然映出了一道质朴的光……
]]
元素 #strong[M] 在工业与生活中应用广泛。它的一种二元化合物 #strong[A] 可溶于水，而它的另一种常见的二元化合物 #strong[B] 不溶于水和稀酸。将 #strong[B] 溶于#strong[王水]中，产生含有三种元素的强酸 #strong[C]，用水稀释 #strong[C] 的溶液可得到 #strong[A]。取 $3.10 "g"$ 的 #strong[A] 溶于水中与稍过量的草酸钠反应，完全转化为 $3.49 "g"$ 的 #strong[D]。若草酸钠大过量，则产生配合物 #strong[E]。向 #strong[D] 加入氢溴酸，先生成含元素 #strong[M] 的 #strong[F]。加热固态的 #strong[F] 则生成一种棕色的气体 #strong[G]。向 #strong[F] 的溶液中加入 NaBr 并搅拌，生成暗紫色的 #strong[H] 溶液。#linebreak()

#strong[1-1] 通过推导与计算，写出 #strong[A]–#strong[H] 的化学式。#linebreak()

#strong[1-2] 加热固态的 #strong[F] 生成 #strong[G] 的方程式为 $2 bold(F) (s) = 2 bold(F)"'"(s) + bold(G)(g)$，相关数据如下：#linebreak()
#align(center)[
#table(
  columns: 4,
  stroke: 0.144pt+luma(0),
  table.header(
    [物质],
    [$bold(F)(s)$],
    [$bold(F')(s)$],
    [$bold(G)(g)$],
  ),
  [$Delta H° \/ ("kJ·mol"^(-1))$],
  [$-141.8$],
  [$-104.6$],
  [30.91],
  [$S° \/ ("J·mol"^(-1)·"K"^(-1))$],
  [126.0],
  [96.1],
  [245.46],
)
]
#strong[1-2-1] 计算该反应的转变温度。#linebreak()

#strong[1-2-2] 温度为 600 K 的恒容封闭体系中有足量 #strong[F] 进行上述反应，求体系中 #strong[G] 的最大分压。#linebreak()

#strong[1-2-3] 向 #strong[M] 的一种硫酸盐与 KBr 的混合水溶液中通入 $S O_2$，生成淡黄色的 #strong[F'] 沉淀，写出该反应的化学方程式。#linebreak()

#strong[1-3] 元素 #strong[M] 的一种配合物具有优美而有趣的结构。将一水合甜菜碱与 #strong[F] 以 4:3 的化学计量比缓慢溶解于水中，接着在 320 K 左右的温度下回流并搅拌一段时间，发现溶液变为墨绿色，最后控制温度保持 293 K 缓慢蒸发溶剂，得到绿色晶体。XRD 图谱表明该配合物阳离子的结构中存在 $C_4$ 轴。若更换溶剂，则产生不同的结果。将 #strong[F] 溶解于无水乙醇并保持搅拌，升温至 $70 degree C$ 继续搅拌直至完全溶解，随后加入过量的甜菜碱，观察到反应容器中体系由黑色变为蓝色。最终获得靛蓝色的固体产物。上述两个实验过程中 #strong[M] 的化合价均未发生改变。所得到产物均满足：同一配合物的结构中 #strong[M] 的化学环境一致，无金属-金属键作用，阴离子仅与一个 #strong[M] 配位。#linebreak()

#strong[1-3-1] 甜菜碱是一种内盐，可由三甲胺、一氯乙酸与碳酸钠为原料制得，画出甜菜碱的结构。#linebreak()

#strong[1-3-2] 氨基酸具有内盐的形式，同为内盐的甜菜碱的偶极矩却#strong[远大于]氨基酸，试解释原因。#linebreak()

#strong[1-3-3] 对上述在水溶液中的反应得到的绿色晶体（#strong[I]$dot n H_2 O$）进行分析。通过实验分析与元素分析技术得知 #strong[I] 的外界离子质量占 #strong[I] 总质量的 $17.47 %$，#strong[I] 中氮元素的质量分数为 $6.11 %$。确定了反应不涉及配体结构与形式的改变。通过计算与分析确定配位化合物 #strong[I] 的化学式。#linebreak()

#strong[1-3-4] 在乙醇溶剂中获得的靛蓝色固体可能是无水的有相同结构通式的一系列混合物，其中包含 #strong[I]。画出 #strong[M] 的数目为 2 的阳离子的结构。#linebreak()

#strong[1-3-5] 若将 #strong[I] 中的阴离子全部替换为 Cl，$n$ 的最大值将会上升，试解释原因。#linebreak()
#v(5em)
== 第2题 比赤色更红的梦——红色配合物的推断与分析化学（18分，占7%）
#indentblock[
  “喂，香霖!你在干什么呢，今天可是惯例的火锅日。”有人大呼小叫着破门而入。\ 其实在我心里，今天应该是惯例的爱护动物日才对。\ “是魔理沙啊，你怎么一进来就火锅日火锅日的，什么意思?”魔理沙举起右手向我示意，于是我看见了某块瘫软在她手中的红色晶体。\ “来帮我鉴定一下开不开门啦”“行吧，正好我试一下前天去无缘塚捡的质谱仪”……\ “这……此物以铁为骨、以血之盐为源，经强酸淬炼而得。其红之深，非凡间赤色可比——但见光即蓝，含剧毒之氰……”\ “诶？所以值不值钱呢？”魔理沙拿回了晶体“你是从红魔馆偷来的吧……听说那里的魔女最近天天沉迷炼金……”\ “魔法使的事，哪里叫偷！……好了，你不收拉倒，我去找天狗去。\ 对了，能用你的质谱仪出份检测报告么？”
]
魔理沙手上的神奇而危险的配合物制备过程如下：取40克$K_4 ["Fe"("CN")_6] ⋅ 3H_2 O$用60mL温水溶解，将其放入水浴中，在搅拌下加入64mL浓硝酸并加热。取溶液1滴和1滴硫酸亚铁溶液反应，如果不变为蓝色而生成暗绿色沉淀时，则表明反应完成。静置1～2d，之后用适量碳酸钠将此溶液中和。将其煮沸后过滤，把滤液迅速浓缩。冷却后加入等质量的乙醇，将析出大量晶体混合物（#strong[G]），将其过滤后，再将滤液适当加热蒸发。浓缩后的暗红色溶液经冷却放置，析出结晶，抽滤后用极少量冷水洗涤。即可得到单斜晶系的深红色晶体（#strong[N]$·n H_2 O$）。然而，该物质在浓溶液中可能发生聚合或光化学分解，或在一定条件下释放出剧毒的$"CN"^-$离子。已知#strong[N]是一种钠盐，相对分子质量为261.8，Fe的质量分数为21.3%，其配位多面体构型与一般的同类型配合物相同。且该配合物的所有配体都带电荷。由此，回答下列问题：#linebreak()
#strong[2-1] 试讨论与探究配合物 #strong[N] 的结构与性质：#linebreak()

#strong[2-1-1] 通过计算和分析写出 #strong[N] 的化学式。#linebreak()

#strong[2-1-2] 画出 #strong[N] 的阴离子的结构式（需标明电荷与 Fe 的配位多面体构型）。#linebreak()

#strong[2-1-3] 写出上述过程中发生的总反应方程式。指出反应放出了哪些气体，并分别说明它们的产生原因。若碳酸钠加入的量不足，会导致哪种中间产物不能完全转化为产物，写出其化学式。并写出（#strong[G]）的主要组成成分。#linebreak()

#strong[2-1-4] 一种难溶于水的盐具有与 #strong[N] 相同的阴离子，阳离子为 Cu#super[2+]。将这种盐加入饱和碳酸氢钠溶液，也可以得到 #strong[N]，同时产生一种沉淀和一种气体，写出反应的离子方程式。#linebreak()

#strong[2-1-5] 写出 #strong[N] 分子中铁原子的氧化数及其价层电子构型（用 d#super[n] 表示）。已知该配合物为低自旋态，判断其磁性。#linebreak()

#strong[2-1-6] 该配合物水溶液遇光会缓慢分解，溶液由红棕色逐渐变为蓝色。试分析蓝色产物的可能成分，并说明该物质呈现蓝色的原因。#linebreak()

#strong[2-2] 对该配合物通过分光光度法进行定量分析，如下所示：#linebreak()

#strong[2-2-1] 实验测得 #strong[N] 与配体 #strong[L] 生成的配合物 #strong[B] 的摩尔吸光系数 $epsilon = 2.50 times 10^4 " L·mol"^(-1)·"cm"^(-1)$。若使用 1.00 cm 比色皿，要求测量时的吸光度 A 落在 0.200\~0.800 之间以减小误差，求待测液中 #strong[B] 的浓度范围（mol/L）。#linebreak()

#strong[2-2-2] #strong[N] 的水溶液在约 394 nm 处有强吸收，可用于含量测定。某实验员配制了一系列待测溶液，用 1.00 cm 比色皿，在 394 nm 波长处测定吸光度，数据如下：#linebreak()
#let fig = align(center)[
#table(
  columns: 3,
  stroke: 0.144pt+black,
  table.header(
    [编号],
    [浓度 $c \/ ("μg·mL"^-1)$],
    [吸光度 A],
  ),
  [1], [0.000], [0.000],
  [2], [2.011], [0.122],
  [3], [3.991], [0.243],
  [4], [6.005], [0.365],
  [5], [7.930], [0.487],
  [6], [10.020], [0.608],
  [7], [12.033], [X],
)
]
#wrap-content(fig)[
  现有一小瓶久置的 #strong[N] 溶液，标签标明其中 #strong[N] 的含量为 50 mg。用蒸馏水完全转移至 250 mL 容量瓶中定容，摇匀。再从其中移取 5.00 mL 于 100 mL 容量瓶中，稀释定容，摇匀。用同样条件测定该待测液的吸光度，得 A = 0.374。#linebreak()

#strong[2-2-2-1] 根据标准系列数据，绘制相应曲线（横轴纵轴单位长度可以不相同），预测第七组实验的吸光度 X 数值。
#strong[2-2-2-2] 计算原注射液中 #strong[N] 的总质量（mg），并与标示量比较，求其相对误差。#linebreak()

#strong[2-2-2-3] 实验员发现第七组实验测得的 $epsilon$ 明显低于低浓度各点。指出可能导致这种偏差的原因。#linebreak()
]
#v(5em)
== 第3题 MOF的制备与活化——金属-有机框架材料的制备与活化研究（33分，占14%）
#indentblock[
“大小姐，您的咖啡。”#linebreak()
咲夜的身影从空气中析出，将杯子轻轻放到面前。我端起杯子，褐色的液体在阳光下飘散出氤氲的热气。#linebreak()
操控命运的能力。闻到了一股来自幻想乡东南方的气息。#linebreak()
“上回从香霖采购的苏拉威西产咖啡豆已是喝完了，不过那之前来偷书的黑白耗子近来像是搞起了科研。这是雾雨咖啡厅的新品，辛奇咖啡豆，据称采用了魔界大人传承的秘制发酵方法，将一亿两千万由旬的……”#linebreak()
“你去雾雨魔法店了？”#linebreak()
“嗯？呃，这不是上回帕秋莉大人远程帮她荡平了地底的谢礼嘛。呵呵，我去那种只接鸡毛蒜皮的委托的地方干什么，难不成大小姐您想变成小猫，在红魔馆玩消失？抱歉，真是说笑了。”#linebreak()
说的也是。不禁望向远方，八重咲的垂枝梗正开得灿烂。午后的光影让花显得更白了些，没有比在二月的下午，坐在红魔馆的露台上边喝异域的咖啡，边赏幻想乡风情的樱花更幽雅的方式了，那些站在花下，看了樱花就好像自己什么都知道似的说什么“哇漂亮！”的人，只是在张扬自己的愚蠢罢了。把自己一时间想到的东西脱口而出以求自我满足，是非常短浅和幼稚的行为。只会说那种话的人，也就和式神差不了多少了。这样想着，我又轻酌了一口咖啡。#linebreak()
放下杯子。果然是魔界的产品啊，其实根本不是平常理解的咖啡吧，喝完反倒觉得有些困。走回房间，狠狠扑棱一下翅膀，身子飞上床去，灵魂飞进回忆里。不知为何，胸口有些隐隐作痛，仿佛正在一点一点被索尔墨克的永燃之火蚕食。大概睡一觉就好了吧。#linebreak()
Z#lower("ZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZZ") #linebreak()
好热。身体好热，好奇怪。想喝水。坐了起来，眼前好模糊。想拿杯子，却滚到了床下。对四肢的掌控力好像有些紊乱。翅膀也发不上力。等等，门前的人影是……咲夜？#linebreak()
“呵呵……大小姐……事已至此，可就怪不得我摊牌了……”#linebreak()
“啊？”#linebreak()
“您的咖啡里，可是下了强力催O药哦？”#linebreak()
“呢呢，啊？”#linebreak()
“别急，还有呢……我当然没有害大小姐的心思……所以我自己的茶里，也下了药哦……呵呵，您看……”#linebreak()
咲夜掀起了裙子。#linebreak()
呢？！她从哪弄来的？啊，眼睛清楚了些，才看到甚至咲夜本就平平无奇的胸部变得更可怜了……还有，裙下的巨物……#linebreak()
“呵呵，这可是，竹林的天才医师的终极秘术……QQ安装包之药……”#linebreak()
还没等我反应过来，一只强有力的大手已将我按在床上。#linebreak()
“大小姐，你知……”
#linebreak()
想要反抗，翘根却被压实，小手无力地乱甩，拼尽全力的蹬端却感觉宛如踢到了钢板……而对方另一只手，已熟练地卸载我好不容易挑出来装嫩的裙子，慢慢向下探索……#linebreak()
#linebreak()
“呢，不是，嘚嘚，等等，这个大小……！”#linebreak()
“嗯？您是说，不符合孔径么？嘿嘿，这是最不需要担心的哟……因为……”#linebreak()
「金属有机框架」的孔径，很容易调节哦？#linebreak()
]
金属-有机框架（#text(style: "oblique")[Metal-Organic Frameworks, MOFs]）是一类由无机金属节点（金属离子或簇）与有机桥连配体通过配位键自组装形成的晶态多孔材料。其核心魅力在于结构的高度可设计性：通过调变金属种类、配体几何构型与长度，可精确调控框架的孔径、孔道形状及表面化学环境。自首例稳定多孔 MOF 被发现以来，该领域迅速发展，迄今已报道数万种结构，在气体储存与分离、催化、传感、药物递送等领域展现出广阔应用前景。MOF 的合成通常依赖溶剂热、扩散或微波等方法，而获得永久孔隙率的关键在于后处理活化——去除孔道内溶剂分子而不破坏框架。本题目即围绕 MOF 的合成策略、结构演化、活化原理及吸附热力学展开，系统考察对 MOF 化学基础逻辑的理解。#linebreak()

#strong[3-1] 在 MOF 合成的早期探索阶段，Yaghi 课题组通过将 NMe#sub[3] / 甲苯混合溶液缓慢蒸发扩散至溶解了 Zn(NO#sub[3])#sub[2]·6H#sub[2]O 与 H#sub[2]BDC 的 DMF/甲苯溶液，合成了 MOF-2（H#sub[2]BDC 为对苯二甲酸）。MOF-2 的发现证明了 MOF 材料在去除溶剂后仍能保持结构的完整性和孔道开放性。#linebreak()
#v(1em)

#strong[3-1-1] 实验中采取缓慢蒸发扩散操作的目的是什么？#linebreak()

#strong[3-1-2] MOF-2 是一种二维 MOF，其中 Zn 为五配位。请画出 MOF-2 的一个以金属为中心的次级构造单元（SBU），羧酸根用 RCOO 表示。#linebreak()
#v(1em)
#strong[3-2] 在类似的条件下可合成 MOF-5，其具有三维网格结构，其 SBU 为四核结构、Zn 为四配位。#linebreak()
#v(1em)
#strong[3-2-1] 写出 MOF-5 的化学式，并画出其网格的拓扑结构（pcu）的示意图。#linebreak()

#strong[3-2-2] 为了提高 MOF-5 的产率，研究人员开发了非蒸发扩散的溶剂热合成方法。已知体系中未加入 NMe#sub[3]，其余条件基本相同，写出该法合成 MOF-5 的化学反应方程式，并给出该方法的一条优点（提示：考虑反应生成的副产物）。#linebreak()
#v(1em)
#strong[3-2-3] 改变配体长度，得到一系列 IRMOF-#text(style:"italic")[n]。一般来讲，配体越长，对应 IRMOF 的孔径越大。但意外的是，当配体长到一定程度，合成出来的 IRMOF 孔径反而变小。只有改变合成条件或方法，才能得到大孔径的材料。#linebreak()
#v(1em)
#strong[3-2-3-1] 试写出导致这一结果的关键作用力，并提出一个实验上的解决方案。#linebreak()

#strong[3-2-3-2] 事实上，改变 MOF 的拓扑结构可以更加完美地解决以上问题。观察下图中 nbo 拓扑网格的示意图，给出该拓扑结构不会出现上述问题的原因。#linebreak()
#figure(image("images/X12/image1.png", width: 15%), caption: [nbo拓扑结构示意])#linebreak()
#v(1em)
#strong[3-3] 在合成高价金属的 MOF 时，需要不同的反应条件。试比较铟基 MOF 和铝基 MOF 的合成温度，并解释原因。#linebreak()

#strong[3-4] 在溶剂中合成 MOF 之后，为使其高比表面积的特性展现出来，需对其进行活化，即去除孔道中的溶剂分子。#linebreak()
#v(1em)
#strong[3-4-1] 在去除溶剂前，需要先进行多次溶剂交换操作。首先用与合成反应相同的溶剂进行多次交换，然后再用低表面张力的溶剂进行多次溶剂交换，最后再抽真空、去除溶剂。解释第一步的目的。#linebreak()

#strong[3-4-2] 由于毛细作用的影响，在抽真空时 MOF 中的孔道内液体形成的弯月面会对孔道施加应力，并可能造成结构的破坏。已知一个溶剂分子的半径约为 0.3 \~ 0.6 nm，试预测微孔（$d < 2 " nm"$）与介孔（$2 " nm" < d < 50 " nm"$）哪一种受到的应力更大。#linebreak()

#strong[3-4-3] 根据表面张力的作用原理，解释超临界 CO#sub[2] 为什么极其适合用于活化 MOF。#linebreak()
#v(1em)
#strong[3-5] 将 MOF 活化后，其作为超高比表面积的多孔固体材料，可以对气体进行吸附。#linebreak()

#strong[3-5-1] Langmuir 吸附模型是一个十分常用的吸附模型，其认为体系中存在以下物种达到平衡：#linebreak()

#figure([$""^* + A arrows.lr ""^* A$])
正逆反应速率分别为
$r_+ = alpha p [*], quad r_- = beta [*A] exp((Delta H_"ads,m"°) / (R T))$#linebreak()

在温度 $T$ 下，压强为 $p$ 的气体 $A$ 与固定个数的吸附位点 $S_"ads"$ 达到吸附平衡。#linebreak()

#strong[3-5-1-1] 推导表面覆盖度 $theta = [*A] / ([*A] + [*])$ 关于给定物理量的表达式（即 Langmuir 等温式），要求化为仅含一个参数的形式，并给出参数关于给定物理量的表达式。给出吸附曲线分别在低压区和高压区的渐进行为。#linebreak()

#strong[3-5-1-2] 定义微分吸附熵为 $Delta S_"ads,m" = ((partial S_"ads")/(partial n))_(T,p,a) - S_(g,m)$，其中 $a$ 为固体表面积、$S_"ads"$ 为吸附相的熵，$S_g$ 为气相的熵。据此推导 Langmuir 吸附的微分吸附熵（提示：吸附相标态定义为 $theta = 1/2$，气相标准态为 $p°$；考虑 $Delta S_"ads,m"$ 的等价物理含义）。#linebreak()

#strong[3-5-1-3] 根据以上分析，给出根据实验数据判断能否使用 Langmuir 吸附模型的至少两条依据。#linebreak()

#strong[3-5-2] 实际上，实验测得很多 MOF 对气体的吸附性质并不满足以上要求，而考虑多层吸附的 BET 模型往往更加贴合实验数据。BET 模型考虑第一层吸附的热力学函数与 Langmuir 模型相同，同时认为其他层的吸附等价于液化过程，有 $Delta H_"liq,m"°$ 与 $Delta S_"liq,m"°$。定义气体分子的饱和蒸气压 $p_0$，吸附相表面覆盖了 $i$ 层分子的表面积分数为 $theta_i$，每一层都与相邻层达到平衡：
$alpha_i p theta_(i-1) = beta_i theta_i exp((Delta H_(i,m)°) / (R T))$#linebreak()
#show math.equation: set text(14pt)
#strong[3-5-2-1] 据此推导总吸附量 $n$ 与单层满吸附量 $n_m$ 的比例关系，即 BET 方程：
$ n / n_m = (C (p/p_0)) / ((1 - p/p_0)[1 + (C - 1)(p/p_0)]) $
可能用到的数学公式：
$sum_(i=0)^oo x^i = 1/(1-x), quad sum_(i=0)^oo i x^i = x/(1-x)^2$#linebreak()
提示：根据相邻层平衡推出表面积分数$theta_i$的递推表达式，并结合归一化条件推出$theta_i$的通项；而后通过求和得到$n/(n_m)$ 。#linebreak()
#strong[3-5-2-2] 分析 BET 方程的形式，给出以下 3 条曲线分别对应的 $C$ 值（$C = 1, 100, 0.1$）。#linebreak()

#figure(image("images/images/X12/image3.png", width: 60%), caption: [BET 等温线示意])#linebreak()

#strong[3-5-3] 以下为某 MOF 材料在 N#sub[2] 沸点（77 K，认为大气压为 1 bar）下的吸附数据，请分别使用两种模型进行拟合，得出模型参数，并通过 $r$ 值判断哪种模型更加贴合实际。#linebreak()
#show math.equation: set text(8pt)
#table(
  columns: (1fr,)*9,
  stroke: 0.144pt+luma(0),
  table.header(
    [$p \/ "bar"$],
    [0.053], [0.077], [0.104], [0.133], [0.166], [0.201], [0.239], [0.283],
  ),
  table.header(
    [$n \/ "mmol·g"^-1$],
    [6.51], [8.01], [9.44], [10.56], [11.82], [12.94], [14.10], [15.59],
  ),
)
#show math.equation: set text(11pt)
#linebreak()
#v(5em)
== 第4题 奇妙的苯阴离子——苯基负离子化学性质与反应探究（34分，占9%）

#let story(content) = text(fill: rgb("#555555"), style: "italic", content)

#story[丑时二刻，莲台野。]#linebreak()

#story[费劲力气，梅莉拔出了彼岸花最多的墓前的卒塔婆。冥界的入口并没有如愿以偿地展开。]#linebreak()

#story[“快看，底下有一张纸条……”]#linebreak()

#story[其辞曰：]#linebreak()

#story[
“自江户时代末期英国科学家法拉第首次分离出苯以来，其性质和官能团化一直是多个科学领域的研究重点。通常情况下，由于苯分子中的 π 电子能够形成一个稳定的芳香 π 体系，苯的化学性质比较稳定，而这种稳定性使得苯具有极低的还原电位（$-3.42 " V"$）。迄今为止，有关苯还原的报道十分有限，仅限于涉及 I 族金属苛刻条件下的还原反应，或者使用少数高活性、低价主族和铀配合物来还原苯。然而，这些还原反应通常会导致苯配体芳香性的损失。”
]#linebreak()

#story[……]#linebreak()

#story[“总而言之，想探知幻想乡，先解开这道题再说，否则免谈。祝你们好运！——八云蓝”]#linebreak()

#story[梅莉说道：“莲子！错过了就要等明年红叶季的月圆之夜了！”]#linebreak()

#story[莲子倒吸了一口气：“那么，距离丑时三刻的最后期限，还有十五分钟……”]#linebreak()

#strong[4-1] #story[“什么嘛，对于科学世纪的小学生来说这题也有点简单了吧。”莲子三下五除二地写出了以下反应的产物：]#linebreak()

#figure(image("images/images/X8 奇妙的苯阴离子 1 (2).svg", width: 30%))#linebreak()

#strong[4-2] #story[“画出以下苯阴离子的配合物的结构，并标出苯环的价态。”   ‘没有东西垫着……好难画……’  莲子画出的结构有些歪歪扭扭。]#linebreak()

#story[“还要标出苯环的价态哦！”]#linebreak()

（提示：La 不为常见价态，Cp#super[1]：1,3-二（三甲基硅基）环戊二烯基，Cp#super[2]：三甲基硅基环戊二烯基）#linebreak()

#strong[I]：[K(18-crown-6)][La#sub[2] (Cp#super[1])#sub[4] (C#sub[6]H#sub[6])]#linebreak()

#strong[II]：[K(18-crown-6)][La(Cp#super[1])#sub[2] (C#sub[6]H#sub[6])]#linebreak()

#strong[III]：[K(2,2,2-cryptand)]#sub[2] [La#sub[2] (Cp#super[2])#sub[4] (C#sub[6]H#sub[6])]#linebreak()

#strong[4-3] 纸条继续写道：计算表明，苯四阴离子 [C#sub[6]H#sub[6]]#super[4-] 是稳定的，且根据 Hückel 规则预测，[C#sub[6]H#sub[6]]#super[4-] 是一个六中心、10 电子的芳香体系。#story[平成时代]，研究者合成了一种高活性的双电子还原剂——钐(II)烷基试剂，能够有效地对苯及其衍生物进行四电子还原，其合成路线如下图所示。#linebreak()

#figure(image("images/X8 奇妙的苯阴离子 2.svg", width: 50%), caption: [])#linebreak()

#strong[4-3-1] 画出 #strong[B] 与 #strong[C] 的结构，写出 #strong[C] 中 Sm 的价态。#linebreak()

#strong[4-3-2] 接下来，将 #strong[C] 投入苯中，在 60 ℃ 反应 24 h，得到配合物 #strong[D]，同时生成有机化合物 #strong[E]。画出 #strong[D] 与 #strong[E] 的结构，写出 #strong[D] 中 Sm 的价态。#linebreak()

#strong[4-4] 鉴于 Sm(III)/Sm(II) 的氧化还原电位（$-1.55 " V"$）不能还原苯，研究者做了以下机理探究实验。#linebreak()

#strong[4-4-1] 令 #strong[C] 与 1 eq 的环辛四烯低温反应，并使用 EPR（电子顺磁共振）监测，证实该反应生成了瞬态有机中间体 #strong[M#sub[1]]，同时 #strong[C] 转化为含 Sm(III) 的产物 #strong[F]。画出 #strong[M#sub[1]] 与 #strong[F] 的结构。#linebreak()

#strong[4-4-2] 上述实验暗示该反应可能经历了一个瞬态配合物中间体 #strong[M#sub[2]]。画出 #strong[M#sub[2]] 的结构，并写出其中 Sm 的价态。#linebreak()

#strong[4-5] #story[“梅莉，时间快不够了，我去看下一小题！你的推断比我强，来做这个。”]#linebreak()

#story[梅莉读道：]“根据 DFT（密度泛函理论）计算，上面反应的机理如下……：”#linebreak()

#figure(image("images/X8 奇妙的苯阴离子 3.svg", width: 70%), caption: [])#linebreak()

已知 #strong[Int1]\~#strong[3] 为理论计算出较稳定的中间体，且由 #strong[Int1] 转化为 #strong[Int2] 时经历了价态与 #strong[M#sub[2]] 相同的物种。画出 #strong[Int1]\~#strong[3]。#linebreak()

#strong[4-6] #story[“纸条的最后，意外地只有一句话：]#strong[D] 的成键方式十分有趣。请画出其中 Sm 与苯环形成的配位键的轨道重叠示意图。#story[“看我把这轨道给配了。”]#linebreak()

#story[尾声：]#linebreak()

#story[在任何人类画师都想象不到的隙间深处……]#linebreak()

#story[“紫大人！她们真在一刻钟之内把题目做出来了！！要放她们进来吗？”]#linebreak()

#story[“呼噜噜噜...............呼噜噜噜……”]#linebreak()

#story[“呃，不太懂。让我看看幻想乡式神守则试行条例第 3036 条……好吧，那就信守承诺好了。”]#linebreak()

#story[与此同时，莲台野：]#linebreak()

#story[一阵妖风刮起，秋日的夜空中竟飘起成千上万的樱花。两人面前的空气轰然被撕裂，出现了一道传送门，通向一道层层叠叠向上，看不到尽头的阶梯。就这样，从未失手的妖怪贤者独享幽幽子的计划#strong[美美失败了]。]#linebreak()
#v(5em)
== 第5题 群符「f-Block Crystallography」——f区元素晶体结构分析（29分，占9%）
#indentblock[
  在一片深绿的尽头，有一座鲜红的宅邸。宅邸周围，是苍翠的绿意，和闪耀银光的湖面……\ 多美的景色呀！如此的鲜红，不知为何却与自然融为一体。这样大胆的色彩，总使人感受到一股孩子气……我非常喜欢。要不要再靠近一点看看呢？贸然登门会不会有失礼数呢？况且眼前的宅邸是否欢迎我呢？不是，怎么在梦里还要害怕啊。我也真是的……哎呀，有一位仆人出来了。我去向那个人问问看吧？告诉她，我想向这个美丽宅邸的主人问个好。\ 在大门前有一个站着打瞌睡的人。宅邸的花园有着鲜艳的色彩与盎然的绿意，一栋西式的建筑，安静地矗立在面前。我看到了华美的大厅，这里是哪位尊贵的主人的宫殿呢？仆人意料之外地热情，对我似乎毫无防备心，接待客人一样让我进来。曲奇，很好吃，我想留一些给莲子。仔细地品尝了一小杯红茶。还想再喝一杯，很好喝，可是那个仆人去了哪里呢？\ “好华丽……”，在大厅四处漫步，即使是在梦境里，我似乎也能感觉到自己小声地让言语流露出来了，轻声感慨。我不再继续走下去了，大概到了离开的时候吧。\ 在门口我突然踢到了一个有些硬的东西，它撞到门槛，然后在我面前闪出了光芒。是反光吗？亦或者这是神奇的发光石头。哎呀，梦境里的事物没有什么事不可能的。\ 我捡起来了，是一个缺了角的宝石，似乎很好看，我非常喜欢。要不要作为纪念品带走呢？可是这是宅邸的主人的东西吧，我决定还是放回地面。神秘的陌生声音忽然传到耳边，语气中充满威严，我仔细地听着她所说的……\ 「这是我在红色宅邸拿到的曲奇，还有主人送给我做纪念品的宝石哦。」\ 「咦？你刚才说的不都是梦里的事吗，梅莉？」我现在，开始分不清什么是现实什么是梦了。平日那些梦大部分都以被妖怪追逐收尾。要说是噩梦也的确是噩梦没错……。但这一次，梦里的东西不知何时就跑到了我手上，说不定我们现在的这场交谈，才是真正的梦……\ 「欸，梅莉，这颗宝石……我想研究一下，我想这不是简单的普通宝石……」\ 华胥之梦，蝴蝶的梦……
]
f区元素由于其复杂的配位构型，形成的晶体往往具有复杂的结构，不能被理解为堆积填隙模型。如下为一种金属复合氟化物 $A_x B_y F_z$ 的晶体图，粉色大球为 #strong[A]，深蓝色中球为 #strong[B]，小球为 #strong[F]。一个晶胞中有 64 个化学式。#linebreak()
#indentblock[
#strong[提示：由于本题考查螺旋轴与滑移面，以下为其定义：]#linebreak()
螺旋轴 $n_m$ 指绕该轴逆时针旋转 $360/n$°，然后沿该轴平移 $m/n$ 个晶胞边长后能使晶体复原的直线；#linebreak()

滑移面指沿某方向平移一段距离，再沿该面对映后能使晶体复原的平面；$a$、$b$、$c$ 滑移面应沿对应坐标轴平移 $1/2$ 边长，$n$ 滑移面应沿晶胞面对角线或体对角线平移 $1/2$ 该对角线长度；$d$ 滑移面应沿晶胞面对角线或体对角线平移 $1/4$ 该对角线长度。滑移面的方向与平移方向平行。写某滑移面时，应指出其本身的方向和滑移方向，如：沿 [010] 方向的 $a$ 滑移面。#linebreak()
]
#strong[本题建议观看超高清彩图]#linebreak()


#figure(image("images/X7/image1.png", width: 50%), caption: [晶体总图])#linebreak()

#strong[5-1] 观察下面三图（图一显示 #strong[A] 和 #strong[F]，图二、图三显示 #strong[B] 和 #strong[F]），写出该晶体的特征对称元素，并给出其在晶胞内的位置（写出其 $a$、$b$ 坐标，如：(0, 0.5)）。#linebreak()

#figure(image("images/X7/4.png", width: 60%), caption: [图一]) \
#align(center)[#stack(
    dir: ltr,            // 从左到右
    spacing: 2em,
    figure(image("images/X7/5.png", width: 40%), caption: [图二]),
    figure(image("images/X7/6.png", width: 40%), caption: [图三]))]#linebreak()

#strong[5-2] 该晶体可以看做稀土元素的 #strong[B] 氟酸盐，其中阴离子有两种，一种是孤立阴离子，另一种沿 $c$ 轴形成一维长链。#linebreak()

#strong[5-2-1] 画出孤立阴离子的结构，不要求电荷。#linebreak()

#strong[5-2-2] 一维长链的实验式与孤立阴离子相同，其中八面体共顶点连接，长链之间以类似拉链的交错方式堆积。画出该长链的结构，要求画出一个完整的重复单元，不要求电荷。#linebreak()

#strong[5-3] 判断该晶体的点阵类型。#linebreak()

#strong[5-4] 已知该晶体存在一族滑移面，除此以外不存在简单平移以外的任何对称元素。给出任一个滑移面作为代表，要求给出其位置与方向。#linebreak()

#strong[5-5] 已知晶胞参数为 $a = 19.964 " Å"$，$c = 14.373 " Å"$，密度 $rho = 5.082 " g·cm"^(-3)$，稀土元素的质量分数为 $55.47 %$。通过计算与推理给出该物质的化学式。#linebreak()

#strong[5-6] 写出 Eu 和 Al 的化学环境数。（提示：存在一些环境几乎完全相同的原子，建议通过对称性严格推理）#linebreak()
#v(5em)

== 第6题 『几何造物』——硼烷的无机结构化学综合（共44分，占14%）
#set text(fill:luma(80))
#indentblock[#align(center)[科学狂热之下，怀念田园式的生活精神；
\
在一切都被试图分析并解释时，怀念神秘与对神秘的崇敬；
\
在所有人都在展望未来时，从中看到逐渐残破的过去中珍贵事物的剪影。
\
埴安神袿姬，参上。
\
受波迩夜须毘古神与波迩夜须毘卖神之命，前来降下神罚。
\
迦具土和埴安姬诞下的火龙，喷出燃尽京都府的大火；
\
甕棺，巫觋，吾从地狱中现身。
\
废墟之中，意外的站着三名少女
\
而年幼的造型神，孤立无援。
\
身边的硫磺热泉，啪啪地冒着热气
\
喷出来了不少......等等，有硼和氢。
\
试着操纵了一下......
\
"把埴轮的遥控器给我。"
\ 
"......如果你想要，就自己来拿。"
#linebreak()
自大的自机们，准备好迎接精度地狱吧（笑）。
]]
#set text(fill:luma(0))

硼烷类物质是硼与氢组成的化合物及其衍生物（碳硼烷、金属碳硼烷等），其丰富的化学性质充分地体现了硼化学的多样性。在某些方面，硼烷与碳氢化合物有众多相似之处。相对于碳氢化合物，硼烷也具有特殊性。在复杂多样的性质中，无机化学的基本理论与知识往往能够解释、统一并预测各种物质性质的客观事实。#linebreak()

硼烷中存在四类化学键，分别是 B-H $sigma$（2c-2e）键、B-B $sigma$（2c-2e）键、B-H-B 氢桥（3c-2e）键和 B-B-B 硼桥（3c-2e）键。#linebreak()

Wade 规则通过骨架成键电子对数 $m$ 与骨架原子数 $n$ 的关系判定硼烷构型。$m$ 的取值与构型的关系如下：#linebreak()

$m = n + 1$（闭式）  $m = n + 2$（巢式）  $m = n + 3$（蛛网式）#linebreak()

其中，每个氢桥键或切向 B—H 键给硼烷骨架提供 1 个电子，B-H 基团除了 B-H 键形成所需的两个电子以外其电子都提供给硼烷骨架，杂原子在硼烷骨架上时，根据等电子原理判断构型。#linebreak()

（碳）硼烷的标号与命名规则如下：从最高对称轴上最高位置的硼原子或碳原子开始编号，然后自上而下，绕轴沿顺时针方向为各平面上的硼原子或碳原子编号，基团或碳原子顺序与有机环系编号一样，如：1,2-$C_2 B_10 H_12$。根据上述内容并结合相关知识，回答下列问题：#linebreak()

#strong[6-1 硼烷的反应性与反应机理] 硼烷具有丰富的反应性质，可以进行多种反应。#linebreak()

#strong[6-1-1] 硼烷可以与酸或碱发生反应，其酸碱反应多样；#linebreak()

#strong[6-1-1-1] 一些硼烷可以与酸性水溶液可以发生反应，直接写出生成的可能产物中相对质量最小的物质。#linebreak()

#strong[6-1-1-2] 一些硼烷的具有酸性，多为一元酸，可以与碱发生反应。写出 $B_10 H_14$ 与氨反应的产物的化学式，并写出一种能使得该产物重新变为 $B_10 H_14$ 的试剂。指出 $B_10 H_14$ 向碱提供的质子来源于硼烷的哪一种键并说明理由。#linebreak()

#strong[6-1-2] 硼烷在 Lewis 碱的存在下可以发生碱裂解反应和加合反应。如下是加合反应的一个例子，形成 1:2 型加合物。在另外一些情况下，硼烷与配体也可能生成 1:1 型的加合物。#linebreak()

#figure(image("images/M1 几何造物——基础硼烷化学 4.svg", width: 50%), caption: [])#linebreak()

以下则是硼烷的碱裂解反应的一个例子：#linebreak()

#figure(image("images/M1 几何造物——基础硼烷化学 5.svg", width: 50%), caption: [])#linebreak()

#strong[6-1-2-1] 考虑以下碱裂解机理的模型，判断选项中哪一个最可能是硼烷发生碱裂解反应的位点。并画出反应的一个关键中间体。（Lewis 碱用 L 表示）#linebreak()
#align(center)[
#stack(
    dir: ltr,
    spacing: 1em,
  figure(image("images/M1 几何造物——基础硼烷化学 1.svg", width: 20%), caption: [A]) ,
  figure(image("images/M1 几何造物——基础硼烷化学 2.svg", width: 20%), caption: [B]) ,
  figure(image("images/M1 几何造物——基础硼烷化学 3.svg", width: 20%), caption: [C]))]#linebreak()

#strong[6-1-2-2] 令 $B_5 H_11$ 与 CO 进行反应，物质的量之比为 1:2，生成了两种中性的共价化合物，写出两种产物的化学式。#linebreak()

#strong[6-1-2-3] 令 $B_10 H_14$ 与 NaCN 进行反应，最终生成了一种阳离子不含硼的离子化合物和一种气体，且理想情况下，该产物的物质的量与反应初始时加入的 $B_10 H_14$ 的物质的量相等，忽略结合溶剂，写出反应的两个产物与一个中间体的化学式。#linebreak()

#strong[6-1-3] 在有机化学中，碳骨架的重排反应是一类重要的反应。很多情况下，发生重排反应的动力是形成更稳定的中间体或产物。硼烷化学里也有类似的骨架重排反应。#linebreak()

#strong[6-1-3-1] 完成下列反应，类比前面的反应模式，写出中间体 #strong[A]、#strong[B] 与产物 #strong[C] 的化学式。除 #strong[A] 以外，为下列反应涉及的所有硼烷标注 Wade 构型，指出其变化的原因。#linebreak()

#figure(image("images/M1/image6.emf.svg", width: 60%), caption: [])#linebreak()

#strong[6-1-3-2] 完成下列反应，写出 #strong[X] 与 #strong[Y] 的化学式，说明下列反应所涉及的碳硼烷的 Wade 构型是如何变化的。并解释最后一步反应进行的动力。已知 #strong[X] 与 #strong[Y] 互为同分异构体。#linebreak()

#figure(image("images/M1/image7.emf.svg", width: 50%), caption: [])#linebreak()

#strong[6-2 硼烷化学的选择性问题] 与以碳为中心的有机化学类似，硼烷的反应中也存在着反应的选择性问题。（下列题目中的结构式中，每个几何顶点若无标注，则表示一个硼原子；酌情省略氢原子）#linebreak()

#strong[6-2-1] 如下两种试剂分别与乙硼烷发生反应，生成了不同类型的产物。请结合反应机理解释产生这种选择性的差异的原因。#linebreak()
#align(center)[
#stack(
    dir: ttb,
    spacing: 1em,
    figure(image("images/M1 几何造物——基础硼烷化学 6.svg", width: 25%), caption: []) ,
  figure(image("images/M1 几何造物——基础硼烷化学 7.svg", width: 30%), caption: []))]#linebreak()

#strong[6-2-2] 癸硼烷体系的电子效应十分有趣。思考每个硼连接原子的电负性差异，完成以下反应。癸硼烷环系的标号如下图所示。已知癸硼烷化学式为 $B_10 H_14$。#linebreak()

#figure(image("images/M1/image10.emf.svg", width: 15%), caption: [癸硼烷编号图])#linebreak()

#strong[6-2-2-1] 给出癸硼烷中硼原子的化学环境数，并比较它们周围的电子云密度。（提示：2号位比1号位富电子）。#linebreak()

#strong[6-2-2-2] 癸硼烷可以发生亲电取代反应。画出以下反应条件下生成速率最快的二取代产物的结构。#linebreak()

#figure(image("images/M1/image11.emf.svg", width: 40%), caption: [])#linebreak()

#strong[6-2-2-3] 癸硼烷还可以与 MeLi 发生取代反应，写出反应主产物的化学式。在该反应中，被甲基化的硼原子数目总是少于加入的 MeLi 的物质的量，不考虑空气与水的参与，提出一种可能的原因。#linebreak()

#strong[6-2-3] 由于碳原子的引入，碳硼烷的性质与硼烷有所差异。仔细思考，回答下列问题。#linebreak()

#strong[6-2-3-1] 观察下列两个化合物，选出酸性更强的选项，并说明理由。#linebreak()
#align(center)[
#stack(
    dir: ltr,
    spacing: 1em,
  figure(image("images/image12.emf.svg", width: 10%), caption: [A]) ,
  figure(image("images/image13.emf.svg", width: 10%), caption: [B]))]#linebreak()

#strong[6-2-3-2] 观察下列反应，已知反应不涉及碳硼骨架的变化，丁基锂和甲醛均过量。画出产物的结构。#linebreak()

#figure(image("images/M1/image14.emf.svg", width: 50%), caption: [])#linebreak()

#strong[6-2-3-3] 下列反应将两种碳硼烷异构体混合反应，生成了 $C_2 B_9 H_12^-$ 的两种同分异构体。反应速率较快的那个底物，其转化为产物的关键中间体是什么？请画出其结构（已知该中间体接下来发生了裂解、脱硼、骨架收缩重排等步骤，并最终形成产物），并说明反应选择性的来源（提示：从反应类型与进攻位点的角度考虑）。#linebreak()

#figure(image("images/M1/image15.emf.svg", width: 70%), caption: [])#linebreak()
#linebreak()
#v(5em)
== 第7题 『黑与白的魔法使』——平均场模型的应用（37分，占13%）
#indentblock[
  盛夏午后，魔理沙熟门熟路地从红魔馆图书馆的窗户翻了进去。空气里弥漫着旧纸页和草药的苦味。帕秋莉正趴在桌上小憩，手边摊着一本砖头厚的书——封面上烫着金字：《热力学与统计力学在魔法中的应用》。\ 魔理沙翻了翻，满页的符号和箭头，一个字都看不懂。但“在魔法中的应用”听起来很厉害，她决定“借”走。\ 三天后，自家桌上堆着蘑菇派，魔理沙瞪着那本书拍了桌子。\ “这什么鬼啊！”\ 没有一张魔法阵图，全是看不懂的词。她合上书，跨上扫帚飞回红魔馆。\ 魔理沙从来不觉得偷了书再去找本人问有什么不好意思的。\ 帕秋莉刚睡醒，端着红茶看到她，叹了口气：“看不懂吧。”\ “对啊！这写的跟魔法有什么关系？”\ 帕秋莉啜了口茶：“大型魔法阵，几十上百个符文节点，每个有日和月两种状态，还会互相影响——你怎么保证整体稳定？”\ “一个一个试？”\ “等你试完，幻想乡都毁灭三回了。”\ 她翻开书指着那些箭头格子：“这本书教的就是怎么不用挨个尝试，只靠整体平均就能预测复杂系统的行为。”\ “噢——具体怎么做？”\ “讲完大概需要二十个课时。”\ “那就讲！”\ “我拒绝。讲了你也记不住，而且我会累死。”\ “哼。不讲就不讲，我还不信自己看不懂了。”\ 魔理沙撇嘴，拿起书，转身便准备离开。不过她的动作磨磨蹭蹭的，像是在等人挽留。\ 帕秋莉还是叫住了她。
]
提示：本题所用数学均不超过高中范围，遇到复杂的函数可以画图分析；对于自变量为小量的情形，$f(x) approx f(0)+f'(0)x$#linebreak()
平均场模型是考虑组成系统的子系统间相互作用的简单近似方法。存在子系统相互作用的体系，复杂度来源于子系统状态的耦合；而平均场近似则用宏观的统计平均代替微观的局部性质，使子系统解耦，从而降低体系求解难度。#linebreak()

#strong[7-1] 在38届决赛中，对冰的残余熵计算就是一例简单而经典的平均场近似。#linebreak()

#strong[7-1-1] 考虑每个 O 原子周围有 4 个 H 原子，其中 2 个通过共价键相连、2 个通过氢键相连。忽略一个 O 原子周围排布方式对周围 O 原子的影响，计算冰的残余熵。（提示：冰的晶体结构与石英类似。）#linebreak()

#strong[7-1-2] 显然这种近似方法（Pauling 近似）与真实结果有一定的偏差。具体而言，偏差来源于对局部环状系统状态数的错误计算。通过计算如下体系的状态数（6个氧原子通过氢键形成一个环，环外的氢键构型都已完全确定，如右图所示），预测该计算对真实结果是低估还是高估。#linebreak()

#figure(image("images/X11/1.jpg", width: 25%), caption: [六元环体系])#linebreak()

#strong[7-2] 最经典的平均场近似的应用是对物质磁性性质的预测，即 Ising 模型。假设存在一个晶格，其上每一个格点都对应一个自旋量子数 $S = plus.minus 1$ 的原子。相邻两个原子的自旋产生耦合，耦合常数为 $J$。当 $J > 0$ 时对应铁磁耦合，$J < 0$ 时对应反铁磁耦合。磁耦合使两个分别具有 $S_1$、$S_2$ 自旋的原子能量发生改变；若翻转其中一个自旋，则相互作用能的改变可写为 $Delta E_("tot") = Delta E_1 + Delta E_2 = 2 Delta E = 2 S_1 S_2 J$。#linebreak()

#strong[7-2-1] 假设晶格中每个格点的周围位数均为 $r$，求每个原子的平均自旋量子数 $overline(S)$，保留隐函数形式。（提示：$tanh x = (e^x - e^(-x))/(e^x + e^(-x))$）$J > 0$ 时，体系为铁磁性或顺磁性的条件为何？相变温度为多少？#linebreak()

#strong[7-2-2] 外加磁场 $H$ 时，每个原子的能量额外变化可写为 $Delta E_H = - S H$，这里已将磁矩等常数吸收进 $H$ 中，符号按所取约定理解。在磁场较弱时，推导 $overline(S)$ 与 $H$ 的关系（用 $T_c$ 表示），求出磁化率 $chi(T) equiv overline(S)/H)$，并说明居里定律 $chi = C/T$ 在顺磁性物质中的成立条件。#linebreak()

#strong[7-2-3] 反铁磁性物质需要特殊处理。将格子划分为交替排列的子格 $A$ 与 $B$，每个 $A$ 与 $r$ 个 $B$ 相连，每个 $B$ 也与 $r$ 个 $A$ 相连。#linebreak()

#strong[7-2-3-1] 为什么要做如此处理，而不沿用之前的公式？#linebreak()

#strong[7-2-3-2] 推导 $overline(S)_A$ 与 $overline(S)_B$ 满足的隐函数方程组，并给出判断其磁性性质的条件和相变温度。（提示：根据物理实际对解进行猜测）#linebreak()


#strong[7-3] 事实上，之前我们对反铁磁性体系划分子格的处理只适用于特定的格点形状，比如二维正方形晶格，这是因为存在一种长程有序的自旋分配方法使得体系能量最低。若非如此，若体系的局部能量最低状态不能诱导出全局最低能量状态，就会导致系统能量基态没有长程有序性、大量简并，即存在残余熵。因格点拓扑结构产生的这种情况被称为几何阻挫。对于存在几何阻挫的系统，划分子格的方法是不适用的。#linebreak()


#strong[7-3-1] 事实上，冰规则体系就是一个极其经典的几何阻挫体系，而 Pauling 近似作为冰残余熵近似计算的极为强大的工具，自然可以推广到目前我们研究的反铁磁性体系的几何阻挫。我们以两种二维格点：三角形、Kagome 为例，探究如何计算其残余熵。#linebreak()
#align(center)[
#stack(
    dir: ltr,            // 从左到右
    spacing: 1em,
    figure(image("images/X11/3.jpg", height: 35mm), caption: [三角形格点]) ,
    figure(image("images/X11/4.jpg", height: 35mm), caption: [Kagome 格点]))]#linebreak()
#strong[7-3-1-1] 思考三个两两相邻的格点中各填入一个有自旋的磁性原子，给出该体系的最低能量结构（有多种情况）。#linebreak()

#strong[7-3-1-2] 将三角形和 Kagome 格点看做由局部三角形最优填法拼装而成的全局最优填法，思考合法率的大小，给出 Pauling 近似计算得出的两种格点的残余熵。#linebreak()

#strong[7-3-1-3] 类比冰的残余熵，比较这两种格点的 Pauling 近似相对误差的大小。#linebreak()
#strong[7-3-2] 根据以上分析，选出以下选项中存在几何阻挫的格点。#linebreak()

(a) 简单立方格点#linebreak()

(b) 面心立方格点#linebreak()

(c) 体心立方格点#linebreak()

(d) 二维六边形网格（如下图）
#figure(image("images/X11/2.jpg", width: 25%), caption: [相关图示])#linebreak()#linebreak()
#indentblock[
  夕阳斜照进高窗时，帕秋莉合上书：“今天就到这里。”\ 魔理沙双眼无神地注视着远方。\ 帕秋莉又补了一句：“不过这只是基础。后面还有更难的——五种状态互相作用的体系。”\ “五种状态？”\ “金木水火土，五行法阵。”\ “那个理论比现在这个复杂得多。你要想构造五行法阵，得先学会这个、这个……还有这个。”帕秋莉翻着书，一章一章地指道。\ 魔理沙盯着目录，张大了嘴：“这么多？比今天还难？”\ “难很多。以你的程度，大概要学……100年吧。”\ “喂！那我还怎么修炼成魔法使！”\ 她把书一把塞进怀里，跨上扫帚：“今天讲的我还记得住！下次再来！”\ 门关上后，帕秋莉低头看向桌面——那本《热力学与统计力学在魔法中的应用》封面上，粘着一小块蘑菇派残渣。\ 她默默拿起抹布，擦了擦封面，把那块碎屑弹进了废纸篓。\ 当晚，魔理沙坐在窗前翻开书，看了三页，又趴在桌上睡着了。\ 梦里全是小箭头
]
#v(5em)
== 第8题 有机化学博物志——有机化学基本理论与经典反应（20分，占7%）
#indentblock[
  #align(center)[
  如同供过于求的商品会贬值一样，人类全部变得富有，就意味着富人将不复存在于这世上。\ 自从信息开始记录在电子媒体上以来，人们可以瞬间得到大量的信息。与此同时，自从原初开始就带着极大权力的速度与量，已经失去了价值。\ 作为替代被赋予了极大价值的，是质。其中只有极个别人拥有的特殊的信息情报，令世上追求质量的名流狂热万分。\ 看吧，相比于追求量的记忆背诵，有机化学的基础理论，才是这样需要追求质的事物，拥有着那些深刻的理论知识，可以解决很多很多的问题......]
]
#strong("8-1") 酸性的比较
  #linebreak()/*#h(2em)*/#strong("8-1-1") 请比较下列两组物质的酸性大小，按从大到小排序并简述理由#linebreak()
  #h(2em) (1) #h(1em) (a) $"Ph""CO""CH"_3$ #h(1em) (b) $"Ph""CO""NH"_2$ #h(1em) (c) $"Ph""COOH"$#linebreak()
  #h(2em) (2) #h(1em) (a) #box(image("images/jichu/基础有机化学 5.1.svg" , width:60pt), baseline: 40%)  #h(1em) (b) #box(image("images/jichu/基础有机化学 5.2.svg", width:60pt), baseline: 40%) #h(1em) (c) #box(image("images/jichu/基础有机化学 5.3.svg", width:60pt), baseline: 40%)
  #linebreak()/*#h(2em)*/#strong("8-1-2") 请根据下列一组数据，解释产生该现象的原因 (tips: 只用解释递变规律)
  #table(
  columns: 6,    
  stroke: none,  
  align: center,
  [], [#box(image("images/jichu/基础有机化学 6.1.svg", width:60pt), width:60pt)], [#box(image("images/jichu/基础有机化学 6.2.svg", width:60pt))],[#box(image("images/jichu/基础有机化学 6.3.svg", width:60pt))],[#box(image("images/jichu/基础有机化学 6.4.svg", width:60pt))],[#box(image("images/jichu/基础有机化学 6.5.svg", width:60pt))],
  [$p K_a$], [2.66], [2.86],
  [2.86], [3.12], [4.76],
  )
/*#rect(
  width: 100%,     
  stroke: 1pt,     
  inset: 8pt,      
)[
  #strong("3-1-1")#linebreak() (1) (c)>(b)>(a) #h(3em) 理由: 电负性依次增强，酸性依次增强#linebreak() (2) (a)>(c)>(b) #h(3em) 理由: C的杂化中含s轨道成分越多，电负性越强，酸性就越强
  #linebreak()
  #strong("3-1-2") #align(center)[理由: 电负性越大，吸电子效应越强，酸性越强]
]*/
#linebreak()#strong("8-2") 预测下列物质的芳香性
  #linebreak()/*#h(1.8em)*/#strong("8-2-1") (a) #box(align(center)[#image("images/jichu/基础有机化学 7.1.svg" , width:15pt)],width:30pt, baseline: 40%)  #h(2em) (b) #box(align(center)[#image("images/jichu/基础有机化学 7.2.svg" , width:30pt)],width:30pt, baseline: 40%)  #h(2em) (c)#h(1em)#box(align(center)[#image("images/jichu/基础有机化学 7.3.svg" , width:45pt)], width:30pt,baseline: 40%)  #h(2em) (d) #box(align(center)[#image("images/jichu/基础有机化学 7.4.svg" , width:30pt)],width:30pt, baseline: 40%)  #h(2em) (e) #box(align(center)[#image("images/jichu/基础有机化学 7.5.svg" , width:30pt)], width:30pt,baseline: 40%)  #h(2em)
  #linebreak()/*#h(1.8em)*/#strong("8-2-2") (a) #box(image("images/jichu/基础有机化学 8.1.svg" , width:50pt), baseline: 40%)  #h(1em) (b) #box(image("images/jichu/基础有机化学 8.2.svg" , width:50pt), baseline: 40%)  #h(1em) (c) #box(image("images/jichu/基础有机化学 8.3.svg" , width:50pt), baseline: 40%)  #h(1em) (d) #box(image("images/jichu/基础有机化学 8.4.svg" , width:50pt), baseline: 40%)  #h(1em) (e) #box(image("images/jichu/基础有机化学 8.5.svg" , width:50pt), baseline: 40%)  #h(1em)
/*#rect(
  width: 100%,    
  stroke: 1pt,    
  inset: 8pt,      
)[
  #strong("3-2-1") #align(center)[有芳香性：B, C, D, E#h(3em)无芳香性: A]
  #linebreak()
  #strong("3-2-2") #align(center)[有芳香性：A, C#h(3em)无芳香性: B, E, F]
]*/
#linebreak()
/*#rect(
  width: 100%,     
  stroke: 1pt,     
  inset: 8pt,     
)[
  关键中间体:#linebreak()
  #align(center)[#box(image("images/molecule (22).png", width:90pt))#box(image("images/molecule (23).png", width: 90pt))]
  #linebreak()
  产物：#linebreak()
  #align(center)[#box(image("images/molecule (24).png", width: 90pt))]
]*/
#strong[8-3]结合机理，指出反应的立体化学与一般的α-卤代酮和亲核试剂的反有何不同，解释其原因#linebreak()
#figure(image("images/8/1.svg", width:65%),)
#strong[8-4]溴的亲电加成的反应性在不同的温度条件下有所不同。-50℃时，#strong[A]是唯一产物。在0℃时，#strong[A]仍是主要产物，但也产生了结构#strong[B]和#strong[C]。画出生成各个产物的机理的关键带电中间体，指出生成#strong[A]的机理中的哪个中间体经历什么反应得到了#strong[C]。#linebreak()
#figure(image("images/8/3.svg", width:80%),)
#strong[8-5] 对于下列Darzen反应，最不适合的条件是：#linebreak()
#align(center)[
(a) LDA-环己烷#h(3em)
(b) $"Na" "NH"_2$-THF#h(3em)
(c) Na-EtOH#h(3em)
(d) $"Cs"_2 "CO"_3$-DMSO]#linebreak()
#figure(image("images/8/4.svg", width:60%),)
#strong[8-6]试分别比较一氟乙酸和一氯乙酸在气相与溶液相的酸性，简要解释原因。
#v(5em)
== 第9题 螺符「三重螺旋机巧」——螺旋结构化学与分子机巧解析（26分，占9%）
#indentblock[
  #align(center)[
  螺旋を描く蝶，螺旋を描く分子。描绘螺旋的蝶，描绘螺旋的分子。化蝶的身躯，碳的骨骼翩翩以彩蝶的姿体，变幻的构象。旋舞，若引风之起而抚空，勾绘出螺旋的形影。描绘螺旋的蝶，飞舞于幻想的夏乡。红魔馆之中惆怅，反复循环的一日，永远即将开始的大宴会，夜空的紫色挥舞于神社相连接的大地、青空，异变后的神社……\ 「一丝灯火，徘徊于森林尽头。如酣如醉，轻柔摇曳，不断地引我前行。愈是随时光堆砌，而愈发强烈的思慕之情。融化在那片似曾遗忘的天蓝之中。若沿着这条道路归来，纵使前方风景不变。那已然张开的双翼，终将一往无前。已经不会再感到迷茫，将愿望皆尽舍弃。从此翱翔于天际 飞向那道螺旋的轨迹。在多次未曾踏足的大地之上，刻画出优美的弧线。但愿这副身躯，终可融入云端......\ 小憩之时微阖双目，漫天繁花纷纷散落。身乘微风光彩照人，其声犹如轻吟怜歌。究竟在期盼着哪朵花开，即使被赋予了相同的命运。那片大地，也会轻声将我唤醒。我们绝对未曾察觉，新芽早已萌发于大地。正向着那道直穿天际的光芒，飞速生长。枝间流光，清晰地投影在新生树叶之上。那颗果实，也会成为种子的一员吧.....\ 已经不会再感到迷茫了，将愿望皆尽舍弃。从此翱翔于天际，飞向那道螺旋的轨迹。在多次未曾踏足的大地之上，刻画出优美的弧线。但愿这副身躯，终将融入云端...... 」]
]
[3.3.3]螺桨烷（[3.3.3]-propellane）作为一种独特的三环体系，其合成是有机化学领域持续的研究热点。#linebreak()

#strong[9-1-1] 已知 #strong[C] 比 #strong[B] 多一个环，且分子量大 14，据此写出以下反应的产物。#linebreak()

#figure(image("images/X13 [3,3,3]-螺桨烷的制备 1 (1).svg", width: 90%))#linebreak()

#strong[9-1-2] 写出下面反应的关键中间体。#linebreak()

#figure(image("images/10/X13-2.svg", width: 40%))#linebreak()

#strong[9-2] 近日，北京大学余志祥课题组发展了一种用 Ni 催化一步得到 [3,3,3]-螺桨烷的反应，如下图所示：#linebreak()

#figure(image("images/X13 [3,3,3]-螺桨烷的制备 3 (1).svg", width: 50%))#linebreak()

#strong[9-2-1] 通过 DFT 计算与氘代实验，研究人员提出了以下催化循环机理：底物与金属催化剂结合后，依次发生环金属化、Cope 重排、β-H 消除、成环及还原消除过程，得到产物。已知该反应产生了多个张力较高的烯烃中间体；#strong[Int1] 中 Ni 为三配位，有五个配位原子；#strong[Int3] 中含有 [3,3,3]-桥环结构。根据以上提示，画出 #strong[Int1] \~ #strong[Int6] 的结构简式，膦配体可以简写为 L，NTs 记为 X。#linebreak()

#figure(image("images/X13 [3,3,3]-螺桨烷的制备 4 (1).svg", width: 50%))#linebreak()

#strong[9-2-2] 使用氘代溶剂进行反应，发现产物中有两个碳上的氢被氘代。已知氘由 #strong[Int3] 平衡得到的一不含 N 的中间体通过活泼氢交换的方式进入底物，据此画出该中间体，并指出产物中被氘代的氢连在哪个碳上。#linebreak()

#strong[9-2-3] 当 NTs 基团被替换为吸电子能力更弱的 NBn 或 CH#sub[2] 时，[3,3,3]-螺桨烷产率下降，而生成了另一种六元环产物 #strong[VP]。已知该产物由 #strong[Int1] 的异构体 #strong[Int1'] 经历含有烯丙基配位的中间体 #strong[Int2'] 得到，#strong[VP] 进一步通过周环反应成环得到 #strong[IP]。#linebreak()

#strong[9-2-3-1] 画出 #strong[Int1']、#strong[Int2']、#strong[VP] 与 #strong[IP] 的结构。#linebreak()

#strong[9-2-3-2] 实际上，R 基团的位阻也会影响 #strong[PP] 与 #strong[VP] 间的选择性。试预测当 R 位阻变小时 #strong[VP] 和 #strong[PP] 谁的生成更有利。#linebreak()
#v(5em)
== 第10题 Ganoapplanin的全合成——天然产物全合成路线设计与探究（36分，占11%）
#story("魔理沙发现")，特定的季节中，魔法森林采集的灵芝属真菌中可以分离出一类天然产物，将其命名为灵芝属杂萜 (GMs)，其中包含上百种分子。这类物质都包含对苯二酚片段，并可以根据对苯二酚片段的结构差异分为三类：直线型 GMs、多环型 GMs 与二聚型 GMs。其中二聚型 GMs 通过萜骨架将两分子对苯二酚连接，进一步增加了结构复杂性，而 Ganoapplanin 即是其中一例。#linebreak()

Ganoapplanin #story("是星与冬与火之年")，#story("魔理沙")从真菌树舌灵芝 *Ganoderma Applanatum* 中分离得出的消旋物。传统上，灵芝属真菌提取物常#story("被永琳")用作中枢神经疾病的辅助用药。#story("河童们")的最新研究发现，Ganoapplanin 具有抑制 T 型电压门钙通道的能力，有发展成为治疗神经退行性疾病的先导物潜力。#linebreak()

Ganoapplanin 的骨架由一个 6/6/6/6 四环骨架组成，包含一个四邻位取代的联芳基结构和一个二氧三环[4.3.3.0]-十二烷骨架。其具有五个相邻的手性中心、两个四取代碳中心，以及独特的螺环双缩醛骨架。其拥挤的中心区域为其全合成带来了困难。#story("不过既然河童们提供了高额赏金，魔理沙决定放手一搏")。#linebreak()

#strong[10-1] #story("可爱的魔理沙")采取了汇聚式合成策略，将分子拆分为了醌单缩醛片段和南方的醛片段。#linebreak()

#strong[10-1-1] 南方片段的合成如下，已知 #strong[C] 中不含 I，画出 #strong[A] \~ #strong[D] 的结构简式，注意立体化学。#linebreak()

#figure(image("images/X5 Ganoapplanin的全合成 1.svg", width: 90%), caption: [])#linebreak()

#strong[10-1-2] 醌单缩醛片段与两片段拼接的合成路线如下，画出 #strong[E] \~ #strong[H] 的结构，并画出 #strong[H] 转化为产物的关键中间体。提示：加入 #strong[X] 前未经过后处理。#linebreak()

#figure(image("images/X5 Ganoapplanin的全合成 2.svg", width: 90%), caption: [])#linebreak()

#strong[10-1-3] 后期氧化态调整过程十分有趣，请仔细考虑每一种试剂的作用，画出 #strong[I] \~ #strong[O] 的结构。#linebreak()

#figure(image("images/X5 Ganoapplanin的全合成 3 (1).svg", width: 100%), caption: [])#linebreak()

#strong[10-1-4] 整条合成路线的最大难点在于如何将两个片段高效地拼接在一起、并进一步合成关键环系。事实上，在发现以上路线前，#story("河童们")尝试了多种不同策略，但全都失败了。请思考底物结构特点，给出产生该现象的合理原因。#linebreak()

#strong[10-2] 生物体内对 Ganoapplanin 的合成路线也十分有趣。请根据提示，补全路径中 Ganoapplanin 生物合成路线中的关键中间体 #strong[P] \~ #strong[T] 的结构简式，不要求立体化学。#linebreak()

#figure(image("images/X5 Ganoapplanin的全合成 4 (1).svg", width: 100%), caption: [])#linebreak()

