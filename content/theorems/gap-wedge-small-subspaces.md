---
name: Metrizable separable subspaces of a wedge
kind: general
concerns:
  properties: [separable, metrizable]
status: lean
lean: TopologyByExample.FrechetGap.IsGap.metrizable_subspace
---
## Statement

Let $L_i,R_i\subseteq E$ for $i\in I$ satisfy the
[three gap conditions](coherent-graph-gap.md), with $i,j$ in place
of the ordinal indices. Form $X$ from two disjoint copies
$\{x_d:d\in E\}$ and $\{y_d:d\in E\}$ of the discrete set $E$ and
one more point $p$. All points other than $p$ are isolated.
An open neighbourhood of $p$ must, for each
$i$, contain all but finitely many $x_d$ with $d\in R_i$ and
all but finitely many $y_d$ with $d\in L_i$. These tests suffice
for openness.

Every [separable](../properties/separable.md) subspace of $X$ is
[metrizable](../properties/metrizable.md).

## Proof

Such a subspace $Y$ is countable, since all its points except
possibly $p$ must belong to any dense set. Choose $i$ with
$L_i\cup R_i$ containing all its labels. Remove from $Y$ the
left points indexed by $L_i$ and the right points indexed by $R_i$.
Each removed set is relatively closed by finiteness of opposite
intersections. The remaining open set $W$ misses $p$ only if $Y$
does. Every neighbourhood of $p$ contains all but finitely many
points of $W$ by the tests at stage $i$.

The isolated singletons away from $p$ together with $W$ minus
arbitrary finite subsets give a countable base. The space $X$ is
$T_1$, since each singleton has open complement. It is normal,
since of two disjoint closed sets one misses $p$ and is also open.
Thus $Y$ is regular and Urysohn's metrization theorem applies. $\blacksquare$
