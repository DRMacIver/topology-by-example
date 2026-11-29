---
name: A countable power is weakly locally compact iff the space is compact
kind: transfer
operator: countable-power
clauses:
  - [~result.weakly-locally-compact, arg1.compact]
  - [~arg1.compact, result.weakly-locally-compact]
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff
lean_proof: "⟨TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.1, TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff.2⟩"
---
## Statement

$X^{\mathbb{N}}$ is [weakly locally compact](../properties/weakly-locally-compact.md)
if and only if $X$ is compact.

## Proof

*If $X$ is compact.* Then $X^{\mathbb{N}}$ is compact, by the theorem that
[a countable power of a compact space is compact](countable-power-compact.md),
and so it is weakly locally compact, since
[compact spaces are weakly locally compact](compact-implies-weakly-locally-compact.md).

*If $X^{\mathbb{N}}$ is weakly locally compact.* If $X$ is empty, it is
compact. Otherwise $X^{\mathbb{N}}$ is a weakly locally compact product of
nonempty spaces, so all but finitely many of its factors are compact, by the
theorem that
[a weakly locally compact product of nonempty spaces has only finitely many non-compact factors](weakly-locally-compact-product-cofinitely-compact.md).
Every factor is $X$ and there are infinitely many factors, so $X$ is compact.
$\blacksquare$
