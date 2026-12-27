---
name: 'Countable sets in cozero complemented almost discrete spaces'
kind: implication
hypotheses: [almost-discrete, t1, lindelof, cozero-complemented, ~countable]
conclusion: countable-sets-closed
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.countableClosed
---
## Statement

In an uncountable [almost discrete](../properties/almost-discrete.md)
Lindelöf $T_1$ space which is
[cozero complemented](../properties/cozero-complemented.md),
every countable subset is closed.

## Proof

Write $p$ for the nonisolated point. Every closed set missing $p$
is countable, being discrete and Lindelöf. So is every cozero set
missing $p$, since it is a countable union of closed sets.

Suppose a countable set $A$ is not closed. Then $p$ belongs to
$\overline A\setminus A$ and $A$ is cozero, being a countable
union of clopen singletons. Choose a cozero set $V$ disjoint from
$A$ with $A\cup V$ dense. Since $V$ is open it misses $p$,
so $A\cup V$ is countable. But this dense set must contain every
isolated point, a contradiction. $\blacksquare$
