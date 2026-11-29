---
name: Discrete spaces are weakly locally compact
kind: implication
hypotheses: [discrete]
conclusion: weakly-locally-compact
status: lean
lean: instance
---
## Statement

Every [discrete](../properties/discrete.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

In a discrete space the singleton $\{x\}$ is open and, being finite, compact; so
it is a compact neighbourhood of $x$. $\blacksquare$
