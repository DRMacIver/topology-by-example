---
name: 'Weak Lindelöfness and countable extent in nodec spaces'
kind: implication
hypotheses: [weakly-lindelof, nodec, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.Cardinals.lindelof_of_nodec_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[nodec](../properties/nodec.md) space of
[countable extent](../properties/countable-extent.md) is
[Lindelöf](../properties/lindelof.md).

## Proof

From an open cover choose a countable subfamily with dense union.
The complement of this union is closed and nowhere dense, hence
[discrete](nodec-iff-nowhere-dense-discrete.md).
It is [countable](uncountable-closed-discrete-obstructs-countable-extent.md)
by countable extent. Add one cover member for each point of the
complement to obtain a countable subcover. $\blacksquare$
