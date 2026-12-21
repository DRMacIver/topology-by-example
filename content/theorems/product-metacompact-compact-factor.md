---
name: Metacompactness with a compact factor
kind: transfer
status: lean
lean: TopologyByExample.metacompactSpace_prod_compact
operator: product
clauses:
  - [~arg1.metacompact, ~arg2.compact, result.metacompact]
  - [~arg1.compact, ~arg2.metacompact, result.metacompact]
lean_proof: ⟨fun _ _ ↦ TopologyByExample.metacompactSpace_prod_compact,
  fun _ _ ↦ TopologyByExample.metacompactSpace_compact_prod⟩
---
## Statement

If $X$ is [metacompact](../properties/metacompact.md) and $K$ is
[compact](../properties/compact.md), then $X\times K$ and $K\times X$
are metacompact.

## Proof

Given an open cover $\mathcal U$ of $X\times K$, put
$$
V_F=\left\{x\in X:\{x\}\times K\subseteq\bigcup F\right\}
$$
for each finite $F\subseteq\mathcal U$. The complement of $V_F$ is
the projection of the closed complement of $\bigcup F$, so $V_F$
is open by compactness of $K$. The $V_F$ cover $X$ since each fibre
is compact.

Take a point-finite open refinement $\mathcal W$ of this cover of $X$.
For each $W\in\mathcal W$ choose $F_W$ with $W\subseteq V_{F_W}$.
The sets
$$
(W\times K)\cap U,\qquad W\in\mathcal W,\quad U\in F_W,
$$
form an open refinement covering the product. Only finitely many
$W$ contain a given first coordinate, and each contributes finitely
many sets. This proves point-finiteness. Interchanging the factors
gives the other assertion. $\blacksquare$
