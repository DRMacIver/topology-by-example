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

Let $x$ be a point of a discrete space. The singleton $\{x\}$ is open, and it is
compact, being finite. So it is a compact neighbourhood of $x$. $\blacksquare$
