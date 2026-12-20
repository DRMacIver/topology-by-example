---
name: Locally countable completely regular spaces are zero-dimensional
kind: implication
hypotheses: [locally-countable, completely-regular]
conclusion: zero-dimensional
status: lean
lean: TopologyByExample.zeroDimensional_of_locallyCountable_completelyRegular
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[completely regular](../properties/completely-regular.md) space is
[zero-dimensional](../properties/zero-dimensional.md).

## Proof

Given a point $x$ in an open set $U$, use regularity to choose a closed
neighbourhood $K$ of $x$ contained in $U$ and in a countable neighbourhood
of $x$. The subspace $K$ is countable and completely regular, hence
[zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).
Choose a relatively clopen set $B$ containing $x$ inside the interior of $K$.
Then $B$ is closed in the whole space since $K$ is closed, and open since it
is open in the interior of $K$. $\blacksquare$
