---
name: Regular locally countable spaces are zero-dimensional
kind: implication
hypotheses: [regular, locally-countable]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensional_of_regular_locallyCountable
---
## Statement

Every [regular](../properties/regular.md) [locally countable](../properties/locally-countable.md)
space is [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Let $U$ be an open neighbourhood of a point $x$ of the space $X$. The intersection of $U$ with a
countable neighbourhood of $x$ is a neighbourhood of $x$. By regularity it
contains a closed neighbourhood $K$ of $x$.

The subspace $K$ is countable, hence [Lindelöf](countable-implies-lindelof.md),
and it is regular as a subspace of a regular space. So $K$ is
[normal](regular-lindelof-implies-normal.md) and [R₀](regular-implies-r0.md),
hence [completely regular](normal-r0-implies-completely-regular.md). As a
countable completely regular space, $K$ is
[zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).

Choose a set $B$ that is open and closed in $K$ with
$x\in B\subseteq\operatorname{int}K$. It is closed in $X$ because $K$ is
closed. It is open in $X$ because it is open in the open set
$\operatorname{int}K$. Since $B\subseteq K\subseteq U$, such sets form a base.
$\blacksquare$
