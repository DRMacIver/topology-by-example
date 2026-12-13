---
value: false
status: lean
lean: TopologyByExample.Spaces.FragaRodriguesWallace.group_not_omegaBounded
references:
- {source: fraga-rodrigues-2026-wallace-problem, locator: "Theorem 1.1"}
---
Fix a basis generator $e \in G$ and consider the cyclic subgroup $H = \mathbb{Z} e$, which is countable. Suppose towards a contradiction that $K = \overline{H}$ is compact. Then $K$ is a compact Hausdorff Abelian group containing the infinite cyclic subgroup $H$, so its dual group separates points and $K$ is infinite. Every infinite compact Hausdorff group contains a nontrivial convergent sequence, contradicting that $G$ [has no nontrivial convergent sequence](has-nontrivial-convergent-sequence.md); alternatively, no free Abelian group admits a Hausdorff $\omega$-bounded group topology because the closure of $\mathbb{Z}e$ would be a compact subgroup of a torsion-free discrete-dual-free group, forcing divisible elements that do not exist in $\bigoplus_{i \in I} \mathbb{Z}$. $\blacksquare$
