---
name: Diamond implies the continuum hypothesis
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.continuum_hypothesis
axiom_implication:
  hypothesis: diamond
  conclusion: ch
---
## Statement

[Diamond](../axioms/diamond.md) implies the [continuum hypothesis](../axioms/ch.md).

## Proof

Fix a $\diamondsuit$-sequence $(D_\alpha)_{\alpha < \omega_1}$. View $\mathbb{N}$ as the first infinite ordinal $\omega < \omega_1$, so every subset $A \subseteq \omega$ is a subset of $\omega_1$ bounded by $\omega$. Because the tail $\{\alpha < \omega_1 : \omega < \alpha\}$ is club in $\omega_1$, $\diamondsuit$ provides for each $A \subseteq \omega$ an ordinal $\alpha_A > \omega$ such that $D_{\alpha_A} = A \cap \alpha_A = A$.

The assignment $A \mapsto \alpha_A$ is an injection from $\mathcal{P}(\omega)$ into $\omega_1$, since $A = D_{\alpha_A}$ is uniquely recovered from $\alpha_A$. Therefore $\mathfrak{c} = 2^{\aleph_0} \le \aleph_1$. Conversely, Cantor's theorem gives $\aleph_0 < 2^{\aleph_0}$, so $\aleph_1 \le 2^{\aleph_0}$. Hence $\mathfrak{c} = \aleph_1$. $\blacksquare$
