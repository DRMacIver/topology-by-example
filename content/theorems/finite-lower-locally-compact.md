---
name: Finite lower Vietoris hyperspaces preserve local compactness
kind: transfer
operator: finite-lower
clauses:
  - [~arg1.locally-compact, result.locally-compact]
status: lean
lean: instance
lean_proof: 'fun h ↦ by let := h; infer_instance'
---
## Statement

If $X$ is locally compact then its
[finite lower Vietoris hyperspace](../operators/finite-lower.md)
is locally compact.

## Proof

For compact $C\subseteq X$, the family $H(C)$ is compact. Indeed,
an open cover has a finite subfamily covering the compact image of
$C$ under the [singleton map](finite-lower-frechet-urysohn.md).
By upward closure these same sets cover every finite set meeting $C$.

Suppose $A$ belongs to a basic neighbourhood
$\bigcap_{i=1}^n H(U_i)$. We may take $n\ge1$ since $H(X)$ is the
whole hyperspace. For each $i$ choose $x_i\in A\cap U_i$ and a
compact neighbourhood $C_i$ of $x_i$ contained in $U_i$.
Then $\bigcap_i H(C_i)$ lies in the given neighbourhood and contains
the open neighbourhood $\bigcap_i H(\operatorname{int} C_i)$ of $A$.
It is compact by the [union map argument](finite-lower-coherent.md)
for intersections of compact upward closed families. $\blacksquare$
