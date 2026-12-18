---
name: Pseudonormal paracompact D-spaces are normal
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, paracompact]
conclusion: normal
status: lean
lean: TopologyByExample.MinimalSeparation.para_dSpace
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[paracompact](../properties/paracompact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [normal](../properties/normal.md).

## Proof

Every point $x$ of a D-space specialises to a closed point. Indeed,
$K=\overline{\{x\}}$ is a [closed subspace and hence a D-space](closed-subspace-van-douwen-d-space.md).
It [has a closed point](nonempty-van-douwen-d-space-implies-has-closed-point.md),
which is closed in the ambient space too.

Let $A,B$ be disjoint closed sets. For each $x\in A$ choose a closed point
$y\in\overline{\{x\}}\subseteq A$. By pseudonormality the singleton
$\{y\}$ and $B$ have disjoint open neighbourhoods. The first, say $U_x$,
contains $x$ because it contains $y$, and its closure misses $B$.

Adjoin the complement of $A$ to these sets and take a locally finite
open refinement. The members meeting $A$ cover $A$, and each lies in
some $U_x$. By local finiteness the closure of their union equals the
union of their closures, so it misses $B$. This union and the complement
of its closure are the required disjoint open neighbourhoods. $\blacksquare$
