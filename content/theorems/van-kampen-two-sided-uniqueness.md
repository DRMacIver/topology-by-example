---
name: 'Loop labels over two-sided attachments are determined by the root and the crossings'
kind: general
concerns:
  properties: [path-connected, simply-connected]
status: lean
lean: TopologyByExample.LineBridges.TwoSided.unique
---
## Statement

Under the [two-sided attachment hypotheses](van-kampen-two-sided-extensions.md)
on $U$ and the $V_i$, with the crossing paths $c_i$ chosen there, take two
[group-valued representations of paths](van-kampen-groupoid.md) on $X$.
If they agree on all paths in $U$ and on every $c_i$, they agree on every
loop based in $U$.

## Proof

Write $F$ and $H$ for the representations. In each simply
connected $V_i$, choose point labels $a_i,b_i$ for $F,H$
respectively, as in the
[extension proof](van-kampen-two-sided-extensions.md).
Normalise both at the chosen point of $L_i$ to have value $1$.
Agreement on $c_i$ gives agreement at the chosen point of
$R_i$ too. Paths in $L_i$ and $R_i$ from any point to the
respective chosen points then show that $a_i=b_i$ on
$V_i\cap U$.

Set $d=1$ on $U$ and $d=a_i^{-1}b_i$ on $V_i$. These prescriptions
agree on all overlaps. For every path $p$ from $x$ to $y$ lying
inside a member of the cover we now have
$$
F(p)=d(y)H(p)d(x)^{-1}.
$$
The right side defines a representation since the middle factors
cancel on concatenation. By [groupoid van Kampen](van-kampen-groupoid.md)
the two representations agree everywhere. For a loop based in
$U$ the end factors are both $1$. $\blacksquare$
