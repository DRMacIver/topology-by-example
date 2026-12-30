---
name: 'Path labels extend across two-sided attachments with any values on the crossings'
kind: general
concerns:
  properties: [path-connected, simply-connected]
status: lean
lean: TopologyByExample.LineBridges.TwoSided.glue
---
## Statement

Let $X$ be covered by a path connected open set $U$ and simply
connected open sets $V_i$, for $i\in I$. Suppose that

* $V_i\cap V_j\subseteq U$ whenever $i\ne j$, and
* $V_i\cap U=L_i\cup R_i$ for disjoint simply connected open
  sets $L_i,R_i$.

Choose a point in each $L_i$ and $R_i$, and a path $c_i$ in
$V_i$ from the chosen point of $R_i$ to that of $L_i$.

Every [group-valued representation of paths](van-kampen-groupoid.md)
on $U$ extends to one on $X$ with arbitrary prescribed values
$d_i$ on the $c_i$. We write the label of the later path on
the left in a product.

## Proof

On each side of $V_i$ we can express the given path labels as
$$
\operatorname{label}(p)=k_i(y)^{-1}k_i(x)
$$
for paths $p$ from $x$ to $y$ in that side. Indeed, assign the
chosen point of the side an arbitrary value $a$. Set $k_i(x)$
equal to $a$ times the label of a path from $x$ to the chosen
point. Simple connectivity makes this independent of the path.
Prepending $p$ to a path from $y$ to the chosen point gives
the formula.

Use $a=1$ on the left and $a=d_i$ on the right. Assign arbitrary
point values on $V_i\setminus U$ and use the displayed formula
for all paths in $V_i$. This defines a representation and gives
$c_i$ label $d_i$. Every path in $V_i\cap U$ stays in a single
side, so the representations agree there. They also agree in
every $V_i\cap V_j$ for $i\ne j$ since it lies in $U$.
[Groupoid van Kampen](van-kampen-groupoid.md) gives the extension.
$\blacksquare$
