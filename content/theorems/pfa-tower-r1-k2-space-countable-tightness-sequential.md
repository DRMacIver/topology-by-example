---
name: Countably tight compactly generated $R_1$ spaces are sequential under PFA and the tower hypothesis
kind: implication
hypotheses: [r1, k2-space, countable-tightness]
conclusion: sequential
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_r1_compactlyGenerated
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_r1_compactlyGenerated (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [countably tight](../properties/countable-tightness.md) [compactly generated](../properties/k2-space.md) [$R_1$](../properties/r1.md) space is [sequential](../properties/sequential.md).

## Proof

Let $q : X \to Q$ be the Kolmogorov quotient, identifying topologically
indistinguishable points. Since $X$ is $R_1$, the quotient $Q$ is
[Hausdorff](kolmogorov-quotient-r1.md). It also
[inherits countable tightness](kolmogorov-quotient-countable-tightness.md).

To see that $Q$ is compactly generated, suppose $A \subseteq Q$ has closed
preimage under every continuous map from a compact Hausdorff space to $Q$.
For any such space $K$ and any continuous $f : K \to X$, the preimage of
$q^{-1}(A)$ under $f$ is closed by applying the hypothesis to $q \circ f$.
Compact generation of $X$ gives closedness of $q^{-1}(A)$, so $A$ is closed
by the quotient topology.

As a Hausdorff compactly generated space, $Q$ is a
[$k_3$-space](locally-hausdorff-k2-space-implies-k3-space.md). Under the
stated axioms it is therefore
[sequential](pfa-tower-k3-space-countable-tightness-sequential.md).
[Sequentiality lifts from the Kolmogorov quotient](kolmogorov-quotient-sequential.md)
to $X$. $\blacksquare$
