---
name: 'The product of a compact ordinal space and a discrete one'
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~arg1.ordinal-space, ~arg2.discrete, ~arg2.ordinal-space, result.ordinal-space]
exchange: true
status: lean
lean: TopologyByExample.OrdinalTopologySpace.prod
lean_proof: fun hc h hd k ↦ by let _ := hc; let _ := hd; exact TopologyByExample.OrdinalTopologySpace.prod h k
---
## Statement

If $X$ is a [compact](../properties/compact.md) [ordinal space](../properties/ordinal-space.md) and $Y$ is a [discrete](../properties/discrete.md) ordinal space, then
the [product](../operators/product.md) $X \times Y$ is an ordinal space.

The same holds with the two factors exchanged.

## Proof

If $X$ is empty, then so is $X \times Y$. Otherwise choose well orders that give the topologies of $X$ and $Y$. The
compact space $X$ has a
greatest element $m$, since otherwise the open sets $\{y : y < x\}$, $x \in X$, would cover $X$ without a finite
subcover. Order $X \times Y$ by $(x, y) < (x', y')$ if $y < y'$, or $y = y'$ and
$x < x'$. This is a well order. We show that its order topology is the product topology.

Let $y \in Y$. The set $X \times \{y\}$ is convex in the well order, so the order topology induces on it the topology of
$X$. It suffices to show that $X \times \{y\}$ is open in the order topology, since these sets are also open in the
product topology and carry the topology of $X$ there. If $y$ is the least element of $Y$, then $X \times \{y\}$
consists of the points at most $(m, y)$, and initial segments of a well order are open. Otherwise, since
$y$ is isolated in $Y$, there is $d < y$ with no point of $Y$ strictly between $d$ and $y$. Then
$X \times \{y\}$ consists of the points that are at most $(m, y)$ and greater than $(m, d)$, so it is open.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
