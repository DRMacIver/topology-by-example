---
name: Spaces with a basis of compact open sets are locally compact
kind: implication
hypotheses: [compact-open-basis]
conclusion: locally-compact
status: lean
lean: instance
---
## Statement

Every space that [has a basis of compact open sets](../properties/compact-open-basis.md) is [locally compact](../properties/locally-compact.md).

## Proof

If $N$ is a neighbourhood of $x$, then $x \in U \subseteq N$ for some open $U$, and the compact open base supplies a compact open set $K$ with $x \in K \subseteq U \subseteq N$, which is a compact neighbourhood of $x$ inside $N$. $\blacksquare$
