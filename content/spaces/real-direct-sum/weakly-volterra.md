---
value: false
status: lean
lean: TopologyByExample.RealDirectSum.not_weaklyVolterra
---
Partition the nonzero vectors into $P$ and $N$ according as the last
nonzero coordinate is positive or negative. Both sets are dense.
Indeed, for any $x$ choose $n$ beyond its support. Each neighbourhood
of $x$ meets the line $x+t e_n$ for both positive and negative $t$,
since the line lies in a finite-dimensional coordinate subspace.

Write $E_{n+1}$ for the closed subspace on which all coordinates after
$n$ vanish. Then
$$
P=(\mathbb{R}^\infty\setminus\{0\})\cap
\bigcap_{n\in\mathbb{N}}
\bigl((\mathbb{R}^\infty\setminus E_{n+1})\cup\{x:x_n\ge 0\}\bigr).
$$
Each coordinate is continuous, so $\{x:x_n\ge 0\}$ is a $G_\delta$
as the inverse image of a closed ray in $\mathbb{R}$. Its union with
an open set is again a $G_\delta$ by distributivity. This proves
that $P$ is a $G_\delta$. Reversing the inequality proves the same
for $N$. These disjoint dense $G_\delta$ sets rule out the
[weak Volterra property](../../properties/weakly-volterra.md). $\blacksquare$
