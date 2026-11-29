---
name: A countable power is σ-compact iff the space is compact
kind: transfer
operator: countable-power
clauses:
  - [~result.sigma-compact, arg1.compact]
  - [~arg1.compact, result.sigma-compact]
status: lean
lean: TopologyByExample.sigmaCompactSpace_pi_nat_iff
lean_proof: "⟨TopologyByExample.sigmaCompactSpace_pi_nat_iff.1, TopologyByExample.sigmaCompactSpace_pi_nat_iff.2⟩"
---
## Statement

$X^{\mathbb{N}}$ is [σ-compact](../properties/sigma-compact.md) if and only if
$X$ is compact.

## Proof

*If $X$ is compact.* Then $X^{\mathbb{N}}$ is compact, by the theorem that
[a countable power of a compact space is compact](countable-power-compact.md),
and so it is σ-compact, since
[compact spaces are σ-compact](compact-implies-sigma-compact.md).

*If $X^{\mathbb{N}}$ is σ-compact.* If $X$ is empty, it is compact. Otherwise
$X^{\mathbb{N}}$ is a σ-compact product of nonempty spaces, so all but finitely
many of its factors are compact, by the theorem that
[a σ-compact product of nonempty spaces has only finitely many non-compact factors](sigma-compact-product-cofinitely-compact.md).
There are infinitely many factors, and each is $X$. So $X$ is compact.
$\blacksquare$
