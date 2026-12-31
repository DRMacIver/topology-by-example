---
name: 'A σ-locally finite network from local countable networks'
kind: implication
hypotheses: [meta-lindelof, locally-countable-network]
conclusion: sigma-locally-finite-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.sigmaLocallyFinite
---
## Statement

A [meta-Lindelöf](../properties/meta-lindelof.md) space that
[locally has a countable network](../properties/locally-countable-network.md)
has a [σ-locally finite network](../properties/sigma-locally-finite-network.md).

## Proof

Refine the cover by interiors of neighbourhoods with countable
networks to a point-countable open cover $\mathcal V$.
Each $V\in\mathcal V$ has a countable network by taking traces
and is therefore [separable](countable-network-implies-hereditarily-separable.md).
Every member of $\mathcal V$ meeting $V$ meets a fixed countable
dense subset of $V$. Hence $V$ meets only countably many other
members of the cover.

Join two members by an edge if they intersect. Starting from one
member, only countably many others are reachable in at most $n$
steps, by induction on $n$. Thus each component of this graph
is countable.

Choose a countable network in each member of $\mathcal V$.
Together these give a network for the whole space, since at each
point one can use any member of the cover containing it. Within
each component of the graph assign distinct natural numbers to the
sets in the chosen networks. Sets with a given number form a locally
finite family, since each $V$ meets sets from just one component.
$\blacksquare$
