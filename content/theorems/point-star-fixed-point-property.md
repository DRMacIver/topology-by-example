---
name: Fixed points on the star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.t1, ~arg1.fixed-point-property, result.fixed-point-property]
lean_proof: "fun ht hf ↦ by let := ht; let := hf; exact TopologyByExample.PointStar.fixedPoint"
status: lean
lean: TopologyByExample.PointStar.fixedPoint
---
## Statement

If a [$T_1$](../properties/t1.md) space $X$ has the
[fixed-point property](../properties/fixed-point-property.md), then so
does its [star of pointed copies](../operators/point-star.md).

## Proof

Let $f$ be a continuous self-map of the star which moves the hub $c$.
The image $f(c)$ belongs to some branch $B$, with marked point $p$.
Every point of a branch is closed by the $T_1$ hypothesis. Since
$c$ specialises to $p$, it follows that $f(p)=f(c)\in B$.

Restrict $f$ to $B$ and compose with the
[retraction](point-star-retract.md) onto $B$. This map fixes some
$x\in B$. If $x\ne p$, its only preimage under the retraction is $x$
itself, so $f(x)=x$. If $x=p$, then $f(p)\in B$ already, so once again
$f(x)=x$. $\blacksquare$
