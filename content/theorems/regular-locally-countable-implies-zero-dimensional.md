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

Let $U$ be an open neighbourhood of $x$. Intersect $U$ with a countable
neighbourhood of $x$ and use regularity to find a closed neighbourhood $K$
inside the intersection.

As a countable regular space, $K$ is Lindelöf and therefore
[normal](regular-lindelof-implies-normal.md). Choose a closed neighbourhood
of $x$ inside the interior of $K$. By Urysohn's lemma there is a continuous
$f \colon K \to [0,1]$ taking the value $0$ on this neighbourhood and $1$
on $K \setminus \operatorname{int} K$. Choose $t \in (0,1)$ outside the
countable image of $f$. Then $\{y \in K : f(y)<t\}$ is clopen in $K$ and
contains $x$. It is closed in the whole space because $K$ is closed, and
open because it lies in the interior of $K$. $\blacksquare$
