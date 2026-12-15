---
name: 'Quasi-sober spaces are well-filtered'
kind: implication
hypotheses: [quasi-sober]
conclusion: well-filtered
status: lean
lean: TopologyByExample.SatF.wellFilteredSpace_of_quasiSober
---
## Statement

Every quasi-sober space is well-filtered.

## Proof

Let $\mathcal{K}$ be a filtered family of compact saturated sets and $U$ an open set with
$\bigcap \mathcal{K} \subseteq U$, and suppose no member of $\mathcal{K}$ lies in $U$. Then the closed
set $F = X \setminus U$ meets every member of $\mathcal{K}$. By a Zorn argument (the minimal closed
subset of $F$ meeting every member of $\mathcal{K}$ exists by compactness, and is irreducible), $F$ contains
a nonempty irreducible closed set $A$ meeting every member of $\mathcal{K}$.

By quasi-sobriety $A = \overline{\{x\}}$ for some $x$. For each $K \in \mathcal{K}$ pick $y \in K \cap A$;
then $y \in \overline{\{x\}}$, and $K$ is saturated, so $x \in K$. Thus $x \in \bigcap\mathcal{K} \subseteq U$,
whereas $x \in A \subseteq F = X \setminus U$. This contradiction proves the claim. $\blacksquare$
