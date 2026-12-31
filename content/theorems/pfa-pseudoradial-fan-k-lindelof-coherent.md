---
name: 'Compact coherence of pseudoradial $k$-Lindelöf spaces with countable fan tightness under PFA'
kind: implication
hypotheses: [pseudoradial, k-lindelof, countable-fan-tightness]
conclusion: k1-space
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.coherent
lean_proof: "TopologyByExample.Bisequential.coherent (X := X) a1 h2 h3"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [pseudoradial](../properties/pseudoradial.md)
[$k$-Lindelöf](../properties/k-lindelof.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
is [compactly coherent](../properties/k1-space.md).

## Proof

The space has [countable tightness](countable-fan-tightness-implies-countable-tightness.md).
Consequently every subset meeting each compact set finitely is
[locally finite](compact-finite-tight-pseudoradial.md).

Suppose $A$ meets each compact subspace in a relatively closed set,
and take $p\in\overline A$. The
[compact witness theorem](bisequential-compact-witness.md) gives a
compact $K$ with $p\in\overline{A\cap K}$. In the compact subspace
$K\cup\{p\}$ the trace of $A$ is closed and contains $A\cap K$, hence
also $p$. Thus $A$ is closed. $\blacksquare$
