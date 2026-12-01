---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_countablyParacompactSpace
---
Enumerate the rationals as $q_0,q_1,\ldots$. Put
$A_n=\mathbb Q\setminus\{q_0,\ldots,q_{n-1}\}$ and $F_n=A_n\times\{0\}$.
Every subset of the horizontal axis is closed, since off-axis points are
isolated and each basic axis neighbourhood contains just one axis point.
The $F_n$ decrease to the empty set, while each $A_n$ is Euclidean dense.

If the space were countably paracompact, the
[decreasing closed-set condition](../../theorems/countably-paracompact-decreasing-closed-sets.md)
would give open sets $G_n\supseteq F_n$ with $\bigcap_n\overline{G_n}=\varnothing$.
For each $n$, the [closure calculation on the axis](results/closures-on-the-axis.md)
shows that the set of $x$ with $(x,0)\in\overline{G_n}$ contains a countable
intersection of dense open subsets of the real line. By the Baire category
theorem, these countably many intersections have a common point $x$.
Then $(x,0)$ belongs to every $\overline{G_n}$, a contradiction. $\blacksquare$
