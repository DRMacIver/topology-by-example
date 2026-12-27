---
name: Extending actions across an attached product
kind: general
concerns: {properties: [aspherical, simply-connected]}
status: lean
lean: TopologyByExample.KanThurston.RisingLoop.wind_extends
---
## Statement

Write $D$ for the [double mapping cylinder](double-cylinder-homology.md)
of maps of partially ordered sets. Fix orders $J,H$, elements
$l,r\in J$ and $b\in H$, a monotone $h:J\to H$, a flat transport
$T$ on $H$ acting on a nonempty set $K$, permutations $D_j$ of $K$
and a height function $t$ satisfying
the three [lifted loop conditions](kan-thurston-loop.md). Here we
only require the conditions in the three bullets there, together with
the following property of $J$. For any [flat labelling](order-actions-injective.md)
$L$ and any $i\in J$, there is a unique choice of group elements
$c_j$ such that $c_i=1$ and $c_{j'}=L_{jj'}c_j$ for $j\le j'$.

Suppose that monotone maps
$$
X\xleftarrow{f} R\xrightarrow{g}Y,\qquad
X\xrightarrow{u}W\xleftarrow{v}Y
$$
satisfy $uf=vg=a$, and that $u$ and $v$
[admit extensions of actions](order-actions-injective.md). Write
$s_j(x)=(x,j)$ for a section of the first projection. Form
$$
B=D(f,s_l),\qquad P=D(R\xrightarrow{s_r}R\times J\hookrightarrow B,g),
\qquad Q=D(a,s_b).
$$
There is a monotone map $P\to Q$ sending $X,Y$ into $W$ by $u,v$,
sending $R\times J$ to $R\times H$ by $(x,j)\mapsto(x,h(j))$, and
identifying both middle copies of $R$ with the one in $Q$.
This map admits extensions of actions.

## Proof

Fix a flat labelling of $P$ in a group $G$. The restrictions to $X$
and $Y$ have extensions to $W$. Take the product of the two permutation
actions, with state set $A$. The functions into $G$ at either end can
ignore the extra coordinate. Move their values across the two short
cylinders to the respective sections at $l,r$, using the labels of the
two edges via each middle vertex. Denote these values by $d_l(x,s)$
and $d_r(x,s)$ for $x\in R$ and $s\in A$ over $a(x)$. They intertwine
the transport on $A$ with the labels at their respective sections,
by flatness on the triangles of each cylinder.

On $\{x\}\times J$ let $c_j(x)$ be the given normalized transport
from $l$ to $j$. For $x\le y$, writing $L_j(x,y)$ for the label along
the section at $j$, we have
$$
c_j(y)L_l(x,y)=L_j(x,y)c_j(x).
$$
Both sides, after normalizing at $l$, obey the same equations in $j$
by flatness. It follows that
$$
\delta(x,s)=d_r(x,s)^{-1}c_r(x)d_l(x,s)
$$
is unchanged by simultaneous transport of $x$ and $s$ along $R$.

Over $W$ enlarge the state set to $A\times K\times G$, leaving the
last two coordinates fixed. Over $R\times H$ use the transports
on $A$ via $a$ and on $K$ via $T$. For a step carrying $(x,s,k)$
to $(y,s',k')$, send the last coordinate $z$ to
$$
\delta(x,s)^{t(k')-t(k)}z.
$$
Invariance of $\delta$ and addition of the exponents give flatness.
On the section at $b$ the exponent is zero, so the two actions agree
on $R$. Give the middle copy of $R$ this common transport and the edges
from the two attaching images to that copy the identity transport.
All remaining labels are determined by the triangles of $Q$.

On $X$ and $Y$ multiply the original intertwining functions on the
right by $z$. On the product over $(x,j)$ take the function
$$
(s,k,z)\longmapsto
c_j(x)d_l(x,s)\,\delta(x,s)^{t(D_j^{-1}k)-t(k)}z.
$$
Along a step $j\le j'$ the value $D_j^{-1}k$ is unchanged under
the transport of $k$. The change of exponent is therefore cancelled
by the transport on $z$. Together with the identity for $c_j$ this
gives the intertwining equation throughout the product. At $l$ the
exponent is zero, and at $r$ it is $-1$ by the height condition.
The two values are exactly $d_l(x,s)z$ and $d_r(x,s)z$. They agree
across the short cylinders with the functions already chosen at the
ends. Transporting to each middle vertex completes the extension.
$\blacksquare$
