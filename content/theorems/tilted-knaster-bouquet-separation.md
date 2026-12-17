---
name: Separation properties of tilted Knaster–Kuratowski bouquets
kind: transfer
operator: tilted-knaster-bouquet
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.regular, result.regular]
  - [~arg1.completely-normal, result.completely-normal]
  - [~result.perfectly-normal, arg1.perfectly-normal]
status: lean
lean: TopologyByExample.TiltedKnasterBouquet.instCompletelyNormalSpace
lean_proof: "⟨fun _ ↦ inferInstance, fun _ ↦ inferInstance, fun _ ↦ inferInstance, fun h ↦ Classical.byContradiction fun hn ↦ TopologyByExample.TiltedKnasterBouquet.not_perfectlyNormalSpace_of_not hn h⟩"
---
## Statement

The [tilted Knaster–Kuratowski bouquet](../operators/tilted-knaster-bouquet.md) preserves
[Hausdorff](../properties/t2.md), [regular](../properties/regular.md), and
[completely normal](../properties/completely-normal.md) separation. If the bouquet is
[perfectly normal](../properties/perfectly-normal.md), so is its base.

## Proof

Hausdorff and regular separation are inherited from the product $B_K(X) \times \mathbb{R}$,
while perfect normality passes to the closed embedded base $X \times \{0\}$.

For complete normality, let $A$ and $B$ be separated subsets of $B_K^{\mathbb{Q}}(X)$ and let
$E = \{a\} \cup X$ be the closed spine. Because the slope $q$ lies in $[0, 1]$, every
neighbourhood of a point $x \in E$ contains the full preimage under the projection
$\pi : B_K^{\mathbb{Q}}(X) \to B_K(X)$ of an open neighbourhood of $\pi(x)$ in $B_K(X)$. Hence
$\pi(A \cap E)$ is separated from $\pi(B)$ in $B_K(X)$, and $\pi(B \cap E)$ is separated from
$\pi(A)$ in $B_K(X)$. Complete normality of $B_K(X)$ yields disjoint open pullbacks $U_E$ and
$V_E$ covering $A \cap E$ and $B \cap E$ respectively, with $\overline{U_E} \cap B = \emptyset$
and $\overline{V_E} \cap A = \emptyset$. Each open petal is metrizable, hence completely normal,
yielding disjoint open separations $U_P$ and $V_P$ of $A \setminus E$ and $B \setminus E$ across
the disjoint open petals. Then $U_E \cup (U_P \setminus \overline{V_E})$ and
$V_E \cup (V_P \setminus \overline{U_E})$ are disjoint open sets separating $A$ and $B$.
$\blacksquare$
