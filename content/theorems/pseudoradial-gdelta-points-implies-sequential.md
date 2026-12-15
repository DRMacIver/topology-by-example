---
name: A space that is pseudoradial and has $G_\delta$ points is sequential
kind: implication
hypotheses:
- pseudoradial
- gdelta-points
conclusion: sequential
status: lean
lean: TopologyByExample.ForbiddenTriples.r5_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.r5_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is pseudoradial](../properties/pseudoradial.md) and [has $G_\delta$ points](../properties/gdelta-points.md), then $X$ [is sequential](../properties/sequential.md).

## Proof

Let $A$ be a subset of $X$ that is not closed. By pseudoradiality
some transfinite sequence $(a_\alpha)_{\alpha<\kappa}$ in $A$
converges to a point $x\notin A$. Write $\{x\}=\bigcap_{n\in\mathbb N} U_n$
with each $U_n$ open, padding a finite family with copies of $X$.
For each $n$ choose an index $\beta_n$ from which all terms lie in
$U_n$.

No index $\alpha<\kappa$ can satisfy $\alpha\ge\beta_n$ for all $n$, for then
$a_\alpha$ would lie in $\bigcap_n U_n=\{x\}$. Thus
$\gamma_n=\max\{\beta_0,\ldots,\beta_n\}$ eventually exceeds any given
index. The ordinary sequence $(a_{\gamma_n})$ converges to $x$, so
$A$ is not sequentially closed. This proves sequentiality. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) has $G_\delta$ points and is pseudoradial.
* [Appert space](../spaces/appert-space/index.md) has $G_\delta$ points and is not sequential.
* [The long circle](../spaces/long-circle/index.md) is pseudoradial and is not sequential.
