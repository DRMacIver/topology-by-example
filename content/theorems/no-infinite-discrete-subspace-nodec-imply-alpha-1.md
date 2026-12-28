---
name: The $\alpha_1$ property in nodec spaces with only finite discrete subspaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, nodec]
conclusion: alpha-1
status: lean
lean: TopologyByExample.NodecSpace.alpha_one
---
## Statement

Every [nodec](../properties/nodec.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has property [$\alpha_1$](../properties/alpha-1.md).

## Proof

There are [countably many](no-infinite-discrete-subspace-implies-countable-regular-opens.md)
and hence [only finitely many](finite-regular-open-algebra.md)
regular open sets. Let $W$ be the intersection of all regular open
neighbourhoods of $x$. Then $W$ is an open neighbourhood of $x$.

Every open neighbourhood $U$ of $x$ misses only finitely many
points of $W$. Indeed, $\operatorname{int}\overline U$ is a regular
open neighbourhood of $x$, so $W\setminus U$ lies in the boundary
of $U$. This boundary is nowhere dense and therefore
[discrete](nodec-iff-nowhere-dense-discrete.md), hence finite.

Now let $S_n$ be countably infinite sets converging to $x$.
The union of all $S_n\cap W$ contains all but finitely many points
of each $S_n$. It is countably infinite and, as a subset of $W$,
converges to $x$. $\blacksquare$
