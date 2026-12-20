---
value: true
status: lean
lean: instance
---
The [absolute](../../operators/iliadis-absolute.md) $C$ is compact
Hausdorff. Indeed, it is a closed subspace of the product of $K$
and the compact Hausdorff Stone space of its regular open sets.
For each regular open $V$ the condition $x\in V\Rightarrow u(V)=1$
is closed since its failure is open.

The map $z\mapsto\{z\}$ identifies $C$ with a dense subspace of $X$.
The preimage of $[W]$ is $W$, so the map is an embedding and every
nonempty basic open set meets its image. For each dense open set
$U$ of $X$, the set $U^\ast=\{z\in C:\{z\}\in U\}$ is open in $C$.
It is dense there, since for any nonempty open $W\subseteq C$
one can take $p\in[W]\cap U$ and $z\in p$. Every basic
neighbourhood of $p$ contains $\{z\}$, so $z\in W\cap U^\ast$.

The compact Hausdorff space $C$ is
[Baire](../../theorems/countably-compact-regular-implies-baire.md).
For any sequence of dense open sets $U_n$ in $X$, each nonempty
open $W\subseteq C$ therefore contains some $z\in\bigcap_n U_n^\ast$.
Then $\{z\}\in[W]\cap\bigcap_n U_n$, proving density in $X$.
$\blacksquare$

In particular this nonempty space is
[of second category](../../theorems/baire-nonempty-implies-second-category.md).
