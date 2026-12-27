---
name: "Homogeneous Alexandrov chains with countably many open sets"
kind: implication
hypotheses: [hereditarily-connected, t0, alexandrov, homogeneous, countably-many-open-sets]
conclusion: scott
status: lean
lean: TopologyByExample.Cardinals.scott_of_countablyManyOpenSets
---
## Statement

A [homogeneous](../properties/homogeneous.md),
[hereditarily connected](../properties/hereditarily-connected.md),
[$T_0$](../properties/t0.md), [Alexandrov](../properties/alexandrov.md)
space with [countably many open sets](../properties/countably-many-open-sets.md)
has the [Scott topology](../properties/scott.md).

## Proof

In the [specialization order](alexandrov-chain-linear-order.md) the open
sets are the upper sets and the homeomorphisms are the order automorphisms.
Suppose the topology is not Scott. Some nonleast point $x$ then
[has no immediate predecessor](alexandrov-chain-scott-iff-predecessors.md).
If two points were adjacent, an automorphism taking the larger one to $x$
would give $x$ an immediate predecessor. Thus the order is dense.

Choose two distinct points. Between them we can embed $\mathbb Q$ in order,
placing one rational at a time between its nearest previously placed
neighbours, with the two chosen points as outer bounds. Write $f$ for the
embedding. For each real $r$ the set
$$U_r=\{y:\text{there is a rational }q>r\text{ with }f(q)\le y\}$$
is open. If $r<q<s$, then $f(q)\in U_r\setminus U_s$. This gives at least
continuum many open sets, a contradiction. $\blacksquare$
