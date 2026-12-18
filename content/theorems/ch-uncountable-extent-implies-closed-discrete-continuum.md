---
name: Under CH uncountable extent gives a closed discrete set of size continuum
kind: implication
hypotheses: [~countable-extent]
conclusion: closed-discrete-continuum
axioms: [ch]
status: lean
lean: TopologyByExample.closedDiscreteContinuum_of_not_countableExtent_of_ch
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every space which fails to have
[countable extent](../properties/countable-extent.md) contains a
[closed discrete set of size continuum](../properties/closed-discrete-continuum.md).

## Proof

Choose an uncountable subset without an accumulation point. It is closed
and discrete, and its cardinality is at least $\aleph_1=\mathfrak c$.
This gives the converse under CH of the
[unconditional implication](closed-discrete-continuum-implies-not-countable-extent.md).
$\blacksquare$
