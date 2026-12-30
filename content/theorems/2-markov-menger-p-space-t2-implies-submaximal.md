---
name: Every Hausdorff 2-Markov Menger P-space is submaximal
kind: implication
hypotheses: [2-markov-menger, p-space, t2]
conclusion: submaximal
status: lean
lean: TopologyByExample.PSpace.submaximal_of_two
---
## Statement

Every Hausdorff [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md) is
[submaximal](../properties/submaximal.md).

## Proof

A dense set contains all isolated points, so its complement lies
in the [countable first derivative](2-markov-menger-p-space-countable-derivative.md).
This complement is closed because a countable union of closed
singletons in a P-space is closed. Thus the dense set is open. $\blacksquare$
