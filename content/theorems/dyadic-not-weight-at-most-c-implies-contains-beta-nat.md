---
name: Dyadic compacta of weight exceeding continuum contain a copy of βℕ
kind: implication
hypotheses: [dyadic, ~weight-at-most-c]
conclusion: contains-beta-nat
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_not_weightAtMostContinuum_containsBetaNat
---
## Statement

Every [dyadic](../properties/dyadic.md) space that fails [weight at most continuum](../properties/weight-at-most-c.md) [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

Applying the $\Delta$-system lemma and the Gerlits–Efimov separated cylinder construction at the regular cardinal $\mathfrak{c}^+$ yields a topological embedding of a Cantor cube $\{0, 1\}^B$ with $|B| \ge \mathfrak{c}$ into $X$. Since $\beta\mathbb{N}$ embeds into $\{0, 1\}^{\mathcal{P}(\mathbb{N})} \cong \{0, 1\}^{\mathfrak{c}}$, $X$ contains a copy of $\beta\mathbb{N}$. $\blacksquare$
