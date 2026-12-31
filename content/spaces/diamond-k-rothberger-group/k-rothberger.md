---
value: true
status: lean
lean: TopologyByExample.Alpha.DiamondGroup.kRothberger
lean_proof: TopologyByExample.Alpha.DiamondGroup.kRothberger required_pos_diamond
---
Let $(\mathcal U_n)$ be a sequence of
[open $k$-covers](../../properties/k-rothberger.md) of $G$.
For each $n$ and finite set of row indices $E$, choose
$U(n,E)\in\mathcal U_n$ containing the [compact block](index.md)
$K_E$. Cover $K_E$ by finitely many basic cylinders whose traces
on $G$ are contained in $U(n,E)$. Their union $C(n,E)$ is itself
a cylinder on the union of their finite supports.

At a [correct prediction](results/prediction.md), the cylinders
$C(n,E)$ for old $E$ use only old coordinates. Thus they contain
their corresponding blocks already at that stage. The
[construction](results/construction.md) records a sequence
$C(n,E_n)$ which continues to cover every block by a single member.

Choose $U(n,E_n)$ from the $n$th cover. If a compact set $K$ is
contained in none of these choices, take $x_n\in K\setminus U(n,E_n)$.
The points $x_n$ are [contained in one block](results/capture.md).
Some $C(i,E_i)$ contains that block, so $x_i\in U(i,E_i)$,
a contradiction. The chosen sets are proper open sets because they
belong to the original covers.
$\blacksquare$
