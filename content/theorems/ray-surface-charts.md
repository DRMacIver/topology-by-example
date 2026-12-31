---
name: A surface whose late rays detect closure in a plane
kind: general
concerns: {properties: [locally-n-euclidean, hereditarily-separable, perfectly-normal]}
axioms: [ch]
status: lean
lean: TopologyByExample.ChartDiagonal.surface
---
## Statement

Assume [the continuum hypothesis](../axioms/ch.md). Enumerate
$\mathbb R$ without repetition as $(a_i)_{i<\omega_1}$. On the set
$S=\mathbb R^2$ put
$$
R_a=\{a\}\times[0,\infty),\qquad
U_i=\{(x,y):y<0\}\cup\bigcup_{j\le i}R_{a_j},
\qquad
c(x,y)=\left(x,\frac1{1-\min(y,0)}\right).
$$
There is a topology on $S$ with $c$ continuous and continuous heights
$z_i:S\to(0,1]$, increasing in $y$ on each vertical line. Each height
is $1$ off $U_i$, and $(x,z_i)$ maps $U_i$ homeomorphically onto
$\mathbb R\times(0,1)$. For every countable $D\subseteq S$, all
sufficiently late $i$ satisfy
$$
(a_i,1)\in\overline{c(D)}\quad\Longrightarrow\quad
R_{a_i}\subseteq\overline D.
$$

## Proof

We construct compatible strip charts, choosing the width of each new
chart to satisfy countably many closure requirements. The initial
chart is $c$ on $y<0$. List all nonempty countable subsets of $S$ in
$\omega_1$ steps, using $\mathfrak c^{\aleph_0}=\mathfrak c$.

*Compatibility of heights.* A strip chart has height $z$ equal to $1$
outside its domain. On each vertical line $z$ is continuous and strictly
increasing until it reaches $1$, and takes every value in $(0,1)$.
Suppose a later chart has larger domain and its height is continuous in
the earlier chart. Then the earlier height is continuous throughout the
later chart. Indeed, for $0<s<1$ the graph of the earlier level $s$
has continuous height in the later chart as a function of $x$. The
earlier height is below or above $s$ precisely on the corresponding
side of that graph. In particular the earlier domain is open there.

*Combining the earlier charts.* At stage $i$ list the initial chart
and all previous charts as a sequence with repetitions. Take the
weighted average $b$ of their heights with weights $2^{-n-1}$,
$n\ge0$. Uniform convergence gives continuity in every previous chart
and along each vertical line. The average is below $1$ exactly on
the union of the old domains. It increases strictly there on each
vertical line, with limits $0$ and $1$ at the two ends of the line.
These limits follow by taking a finite initial sum and bounding the
tail by the remaining weight. Thus $b$ is a compatible height for
the union.

*Adding the ray over $a=a_i$.* Choose a continuous width
$w:\mathbb R\to[0,\infty)$ vanishing exactly at $a$. Put
$$
z_i(x,y)=\frac b2\left(1+\frac{w(x)}{w(x)+1-b}\right)
\quad(b<1),\qquad
z_i(a,r)=T(r)=\frac12\left(1+\frac r{1+r}\right)
\quad(r\ge0).
$$
Use $1$ elsewhere. For $x\ne a$ the first expression increases
continuously from $0$ to $1$ as $b$ increases from $0$ to $1$. At
$a$ it is $b/2$, leaving $[1/2,1)$ for the new ray. This gives a
compatible chart for any such width.

*Choosing the width.* Consider each previously listed set $D$ lying
in the old domain, avoiding the line $x=a$ and satisfying
$(a,1)\in\overline{c(D)}$. Points of $D$ approach $(a,1)$ in the
$(x,b)$ coordinates too. Indeed, if $x\to a$ and $b\le s<1$ along
a sequence of such points, the second coordinate of $c$ is bounded
above by its value on the graph $b=s$. This bound tends to a value
strictly below $1$ because the line over $a$ in the old domain lies
in $y<0$.

For each such $D$ and each rational open rectangle meeting the new ray
in its new coordinates, prescribe one point of $D$ mapping into the
rectangle. If it contains $(a,T(r))$ with $r>0$, choose a point of $D$
with $x$ close to $a$ and $b$ close to $1$, and set
$w(x)=r(1-b)$. Then $z_i=bT(r)$, as required. A rectangle meeting
the new ray also meets it at some $r>0$. These countably many choices
can be made with distances $|x-a|$ strictly decreasing to zero and
prescribed widths tending to zero, by imposing the bound $2^{-n}$
at choice $n$. Interpolate linearly on each side of $a$, set $w(a)=0$
and extend positively outside the marked points. A side with no
marks can use $|x-a|$. Finite lists require only finitely many
interpolations.

Give the union the topology described by the compatible open charts.
Each countable nonempty $D$ has been listed and all its horizontal
coordinates have occurred before some countable ordinal. At each
later stage the relevant closure requirements therefore put the
whole new ray in $\overline D$ whenever $(a_i,1)\in\overline{c(D)}$.
The empty set requires nothing. $\blacksquare$
