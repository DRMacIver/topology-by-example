---
name: Local connectedness of a double Jones space
kind: general
status: lean
lean: TopologyByExample.DoubleJones.Data.locallyConnectedSpace
---
## Statement

Let $Y$ be a connected, locally connected space, and let $H,K$ be disjoint
nonempty closed subsets of $Y$. The double Jones space obtained by alternately
gluing copies of $Y$ along $H$ and $K$ is locally connected.

## Proof

Consecutive copies meet, so their union is connected. Each full positive or
negative tail is connected, and adjoining its ideal endpoint preserves
connectedness because that endpoint lies in its closure. The same argument
shows that the entire double Jones space is connected.

Let $U$ be open and $C$ a connected component of $U$. In each copy of $Y$,
the preimage of $C$ is a union of connected components of the preimage of $U$.
Those components are open by local connectedness of $Y$. If $C$ contains an
ideal endpoint, $U$ contains a full tail at that endpoint. This connected tail
lies in $C$. These facts are precisely the openness conditions in the quotient,
so $C$ is open. Thus the double Jones space is locally connected.

For the connected long-plank corkscrew, the finite-longitude cylinder
$L\times[0,1]$ is connected and dense in $P$, which makes $P$ connected.
The closed long ray is locally connected in its order topology. Hence $P$,
an open subspace of its product with $[0,1]$, is locally connected as well.
Both gluing edges are nonempty, so the preceding argument applies.
$\blacksquare$
