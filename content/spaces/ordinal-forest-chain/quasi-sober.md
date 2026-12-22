---
value: true
status: lean
lean: TopologyByExample.ForestChain.quasiSober
---
## Proof

A nonempty irreducible closed set $C$ meeting $T$ contains all of $K$.
Its trace on $T$ is either the whole chain or an initial segment ending
at a natural number $n$, so the generic point is respectively $\top$ or $n$.

Suppose $C\subseteq K$. If $C\cap Y$ is dense in $C$, it is irreducible
and hence a singleton in the [Hausdorff subspace $Y$](contains-beta-nat.md).
This point is generic.

Otherwise take an open set $U$ of $K$ meeting $C$ with $C\cap U$ disjoint
from $Y$. Choose $H_i$ meeting $C\cap U$. Then $C\cap U\cap H_i$ is open
in $C$. Indeed $(K\setminus C)\cup(U\cap H_i)$ is open in $K$. Its
trace on every forest is open, its points in $Y$ already have the
required roots from $K\setminus C$, and each finite intersection
required by a vertex in $U\cap H_i$ lies in $U\cap Y$, hence outside $C$.

This nonempty relatively open part is irreducible and dense in $C$.
It lies in a [Hausdorff forest](countable-dimensional.md), so it consists
of a single generic point. $\blacksquare$
