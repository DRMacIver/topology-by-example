---
name: An open extension has a σ-locally finite base iff the space is second countable
kind: transfer
operator: open-extension
clauses:
  - [~result.sigma-locally-finite-base, arg1.second-countable]
  - [~arg1.second-countable, result.sigma-locally-finite-base]
status: lean
lean: TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff
lean_proof: "⟨TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.1, TopologyByExample.OpenExtension.sigmaLocallyFiniteBase_iff.2⟩"
---
## Statement

$X^{\triangledown}$ has a [$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md) if and only if $X$ is [second countable](../properties/second-countable.md).

## Proof

Write $p$ for the added point of $X^{\triangledown}$.

*If $X$ is second countable.* Then $X^{\triangledown}$ is second countable by the theorem that [an open extension is second countable iff the space is](open-extension-second-countable.md), and every [second countable space has a $\sigma$-locally finite base](second-countable-implies-sigma-locally-finite-base.md).

*If $X^{\triangledown}$ has a $\sigma$-locally finite base.* Let $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ be a base of $X^{\triangledown}$ with each $\mathcal{B}_n$ locally finite. Because $X^{\triangledown}$ is the only neighbourhood of $p$, local finiteness of $\mathcal{B}_n$ at $p$ implies that only finitely many members of $\mathcal{B}_n$ are nonempty. Hence the collection of all nonempty members of $\bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ is a countable base of $X^{\triangledown}$. Thus $X^{\triangledown}$ is second countable, and so is $X$ by the same theorem. $\blacksquare$
