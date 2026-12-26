---
name: Semiregularity and the free heights
order: 12
status: lean
lean: TopologyByExample.LevelRefinement.Beta.semiregular_iff
---
## Statement

The refinement $X_h$ is semiregular if and only if $h$ is bounded on
the free ultrafilters.

## Proof

*Bounded free heights imply semiregularity.*
In this case $X_h$ has a [clopen base](../values/zero-dimensional.md).
Every clopen set is regular open.

*Semiregularity bounds the free heights.*
Assume $X_h$ is [semiregular](../../../properties/semiregular.md).
For a free point $p$ and a refined open neighbourhood $U$, choose a
regular open set $V$ and a basic difference with
$$
p\in O\setminus S\subseteq V\subseteq U.
$$
Here $O$ is ordinary open and $S$ is small. Every free point of $O$
lies in the refined closure of $V$ by the
[closure formula on the remainder](closure-remainder.md).
Consequently $O\setminus(S\cap D)$ is contained in the refined closure
of $V$. It is refined open and hence lies in the interior of that closure,
which is $V$.

Thus $O\cap R\subseteq U\cap R$. The topology on $R$ agrees with its
ordinary compact topology, so $R$ is compact in $X_h$. The
[compactness criterion](../../../theorems/level-ideal-compactness.md)
bounds the heights on $R$. $\blacksquare$
