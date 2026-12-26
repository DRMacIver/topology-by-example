---
value: true
status: lean
lean: TopologyByExample.NonUrysohn.quasiHClosed
---
From an open cover choose members $U,V$ containing $a,b$ respectively.
Choose $N$ large enough that $A_N\subseteq U$ and $B_N\subseteq V$.
Then $x_{n,m}\in U$ and $y_{n,m}\in V$ for $n\ge N$.
As $m$ tends to infinity both sequences converge to $c_n$, so the closures of
$U,V$ cover those columns and the poles. Each of the remaining finitely many
columns is [compact](pseudocompact.md), being the union of two convergent
sequences with their limit. Choosing finitely many more cover members
to cover these columns gives [quasi-H-closedness](../../properties/quasi-h-closed.md).
$\blacksquare$
