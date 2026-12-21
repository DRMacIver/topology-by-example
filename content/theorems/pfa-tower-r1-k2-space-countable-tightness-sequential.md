---
name: Countably tight compactly generated $R_1$ spaces are sequential under PFA and the tower hypothesis
kind: implication
hypotheses: [r1, k2-space, countable-tightness]
conclusion: sequential
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_r1_compactlyGenerated
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [countably tight](../properties/countable-tightness.md) [compactly generated](../properties/k2-space.md) [$R_1$](../properties/r1.md) space is [sequential](../properties/sequential.md).

## Proof

Let $q : X \to Q$ be the Kolmogorov quotient of $X$, identifying topologically indistinguishable points. Because $X$ is $R_1$, the quotient $Q$ is Hausdorff and hence has KC square. Countable tightness passes to $Q$. Compact generation also descends to $Q$: if $A \subseteq Q$ has closed preimage under every continuous map from a compact Hausdorff space $K$ to $Q$, then $q^{-1}(A)$ has closed preimage under every continuous map $f : K \to X$ (by composing with $q$), so $q^{-1}(A)$ is closed in $X$ and therefore $A$ is closed in $Q$.

Under the Proper Forcing Axiom and $\mathfrak t = \mathfrak c$, every countably tight compactly generated space with KC square is sequential, so $Q$ is sequential. Because $q$ is a quotient map whose topology is induced by $q$, sequentiality lifts back to $X$. $\blacksquare$
