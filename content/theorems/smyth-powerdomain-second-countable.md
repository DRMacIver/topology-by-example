---
name: The Smyth powerdomain of a second-countable space is second countable
kind: transfer
operator: smyth-powerdomain
rule: all-implies
property: second-countable
status: lean
lean: TopologyByExample.SmythPowerdomain.secondCountableTopology
---
## Statement

If $X$ is [second countable](../properties/second-countable.md), then its [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal{P}_S(X)$ is second countable.

## Proof

Let $\mathcal{B}$ be a countable basis for $X$. Every compact subset $K \subseteq U$ of an open set $U$ is covered by finitely many members of $\mathcal{B}$ contained in $U$, so the boxes $\square(\bigcup \mathcal{F})$ for finite subfamilies $\mathcal{F} \subseteq \mathcal{B}$ form a countable basis for $\mathcal{P}_S(X)$. $\blacksquare$
