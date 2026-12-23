---
name: A closed-point wedge with an ultraconnected right summand is contractible if the left summand is
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~arg1.contractible, result.contractible]
exchange: true
status: lean
lean: TopologyByExample.SatX2.Wedge.contractible_wedge_of_ultraconnected
lean_proof: "fun hX hY hU hC ↦ by let := hX; let := hY; let := hU; let := hC; exact TopologyByExample.SatX2.Wedge.contractible_wedge_of_ultraconnected"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md) and let $Y$ be [ultraconnected](../properties/ultraconnected.md). If $X$ is [contractible](../properties/contractible.md), then so is the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$.

The same holds with the two summands exchanged.

## Proof

Let $y_0$ be the closed point of $Y$ at which the wedge is formed. Since $Y$ is ultraconnected, every open set of $X \vee Y$ that contains the glued point contains the whole of $Y$. Consider the map $H : (X \vee Y) \times [0,1] \to X \vee Y$ with $H(w, t) = w$ for $t < 1$ and $H(w, 1) = r(w)$, where $r$ collapses $Y$ to the glued point. For an open set $U$, the set $H^{-1}(U)$ is the union of $U \times [0,1)$ and $r^{-1}(U) \times [0,1]$; indeed $r^{-1}(U) \subseteq U$, as a point of $Y$ with $r(w)$ the glued point lies in $U$ when the glued point does. Both pieces are open, so $H$ is continuous. It is a homotopy from the identity to the retraction onto $X$, so $X$ is a homotopy retract of $X \vee Y$ and the two spaces are homotopy equivalent. A space homotopy equivalent to a contractible space is contractible.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
