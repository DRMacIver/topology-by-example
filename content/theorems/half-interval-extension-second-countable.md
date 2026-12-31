---
name: A half-interval extension is second countable iff the base space is
kind: transfer
operator: half-interval-extension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.HalfIntervalExtension.secondCountableTopology_iff
---
## Statement

The [half-interval extension](../operators/half-interval-extension.md) $X \cup (0, 1]$ of a space $X$ is [second countable](../properties/second-countable.md) if and only if $X$ is.

## Proof

If $X \cup (0, 1]$ has a countable base, then its subspace $X$ does as well. Conversely, if $\mathcal{B}_X$ is a countable base for $X$ and $\mathcal{B}_{(0,1]}$ is a countable base for $(0, 1]$, then the sets $U \cup (0, 1/(n+1))$ for $U \in \mathcal{B}_X$ and $n \in \mathbb{N}$ together with $\mathcal{B}_{(0,1]}$ form a countable base for $X \cup (0, 1]$. $\blacksquare$
