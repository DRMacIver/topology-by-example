---
name: Almost discrete sequential spaces are Fréchet–Urysohn
kind: implication
hypotheses: [almost-discrete, sequential]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.frechet
---
## Statement

Every [almost discrete](../properties/almost-discrete.md)
[sequential](../properties/sequential.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Suppose $x\in\overline A$. If $x\in A$ take a constant sequence.
Otherwise $x$ is the unique nonisolated point. Since $A$ is not closed,
sequentiality gives a sequence in $A$ converging to some point outside $A$.
No such limit can be isolated, so the limit is $x$. $\blacksquare$
