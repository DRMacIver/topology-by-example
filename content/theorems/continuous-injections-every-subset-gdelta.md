---
name: "Continuous injections into Q-spaces"
kind: general
concerns: {properties: [every-subset-gdelta]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.of_injective
---
## Statement

If $f:X\to Y$ is a continuous injection and $Y$ is a
[Q-space](../properties/every-subset-gdelta.md), then so is $X$.
In particular the property passes to every subspace.

## Proof

Each $A\subseteq X$ is the preimage of $f[A]$.
The preimage of a countable intersection of open sets is
another such intersection by continuity. $\blacksquare$
