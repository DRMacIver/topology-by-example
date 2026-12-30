---
name: Every Hausdorff 2-Markov Menger P-space is submaximal
kind: implication
hypotheses: [p-space, t2, 2-markov-menger]
conclusion: submaximal
status: lean
lean: TopologyByExample.PSpace.submaximal_of_two
---
## Statement

Every [Hausdorff](../properties/t2.md) [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md) is
[submaximal](../properties/submaximal.md).

## Proof

A dense set contains all isolated points, so its complement lies in the
[countable set of non-isolated points](2-markov-menger-p-space-countable-derivative.md).
This complement is closed because a countable union of closed
singletons in a P-space is closed. Thus the dense set is open. $\blacksquare$
