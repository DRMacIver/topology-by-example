---
name: σ-relatively compact spaces with closed countable sets are countable
kind: implication
hypotheses: [sigma-relatively-compact, countable-sets-closed]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_sigmaRelative_countableSetsClosed
---
## Statement

A [σ-relatively compact](../properties/sigma-relatively-compact.md)
space in which [every countable subset is closed](../properties/countable-sets-closed.md)
is [countable](../properties/countable.md).

## Proof

Suppose a relatively compact set $A$ contains a countably infinite
subset $D$. For each $d\in D$ the set
$$
X\setminus(D\setminus\{d\})
$$
is open. These sets cover $X$ and each meets $D$ in just one point.
No finite subfamily covers $A$, a contradiction. Thus each relatively
compact set is finite and the space is a countable union of finite sets.
$\blacksquare$
