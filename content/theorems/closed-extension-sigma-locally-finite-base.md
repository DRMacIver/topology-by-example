---
name: A closed extension has a σ-locally finite base iff the space is second countable
kind: transfer
operator: closed-extension
clauses:
  - [~result.sigma-locally-finite-base, arg1.second-countable]
  - [~arg1.second-countable, result.sigma-locally-finite-base]
status: lean
lean: TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff
lean_proof: "⟨TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.ClosedExtension.sigmaLocallyFiniteBase_iff.2⟩"
---
## Statement

$X^+$ has a [$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ is [second countable](../properties/second-countable.md).

## Proof

Write $p$ for the added point of $X^+$.

*If $X$ is second countable.* Then $X^+$ is second countable by the theorem that [a closed extension is second countable iff the space is](closed-extension-second-countable.md), and every [second countable space has a $\sigma$-locally finite base](second-countable-implies-sigma-locally-finite-base.md).

*If $X^+$ has a $\sigma$-locally finite base.* Let $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ be a base of $X^+$ with each $\mathcal{B}_n$ locally finite. Every nonempty open set in $X^+$ contains $p$, so every neighbourhood of $p$ meets every nonempty member of $\mathcal{B}_n$. By local finiteness of $\mathcal{B}_n$ at $p$, only finitely many members of $\mathcal{B}_n$ are nonempty. Hence the collection of all nonempty members of $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a countable base of $X^+$. Thus $X^+$ is second countable, and so is $X$ by the same theorem. $\blacksquare$
