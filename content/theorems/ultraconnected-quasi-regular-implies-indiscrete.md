---
name: Ultraconnected quasi-regular spaces are indiscrete
kind: implication
hypotheses: [ultraconnected, quasi-regular]
conclusion: indiscrete
status: lean
lean: TopologyByExample.QuasiRegularSpace.indiscrete_of_ultraconnected
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md)
[quasi-regular](../properties/quasi-regular.md) space is [indiscrete](../properties/indiscrete.md).

## Proof

If $U$ is nonempty and open, it contains the closure of a nonempty open set.
That closure is disjoint from the closed complement of $U$. Ultraconnectedness forces this complement to be empty. $\blacksquare$
