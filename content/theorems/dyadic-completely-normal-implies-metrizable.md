---
name: Completely normal dyadic compacta are metrizable
kind: implication
hypotheses:
- dyadic
- completely-normal
conclusion: metrizable
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_completelyNormal_metrizable
---
## Statement

Every [completely normal](../properties/completely-normal.md) [dyadic](../properties/dyadic.md) compactum is [metrizable](../properties/metrizable.md).

## Proof

Every non-metrizable dyadic compactum contains a topological copy of the Cantor cube $\{0, 1\}^{\omega_1}$ (via a $\Delta$-system construction on the finite coordinate supports of separating cylinders). Because $\{0, 1\}^{\omega_1} \cong \{0, 1\}^{\omega_1} \times \{0, 1\}^{\mathbb{N}}$ contains the product of the one-point compactification of discrete $\omega_1$ (which is not perfectly normal) with the non-discrete space $\{0, 1\}^{\mathbb{N}}$, Katětov's theorem implies that $\{0, 1\}^{\omega_1}$ is not completely normal. Since complete normality is hereditary, $X$ cannot be completely normal. $\blacksquare$
