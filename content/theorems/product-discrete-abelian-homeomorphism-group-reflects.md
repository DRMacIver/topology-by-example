---
name: Abelian homeomorphism groups of products with a discrete factor
kind: transfer
operator: product
conditions:
- arg2.nonempty
clauses:
- - ~arg1.discrete
  - arg1.subsingleton
  - ~result.abelian-homeomorphism-group
  - arg2.rigid
- - ~arg1.discrete
  - ~result.abelian-homeomorphism-group
  - ~arg1.at-least-three-points
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.prodDiscrete_abelian_homeomorphism_group_reflects
---
## Statement

Let $D$ be a [discrete](../properties/discrete.md) space and $X$ a nonempty space. Suppose the homeomorphism group of $D \times X$ is [abelian](../properties/abelian-homeomorphism-group.md). Then $D$ has at most two points, and if $D$ has two points then $X$ is [rigid](../properties/rigid.md).

The same holds with the two factors exchanged.

## Proof

Permutations of $D$ act on $D \times X$ by $(d, x) \mapsto (\sigma(d), x)$, faithfully because $X$ is nonempty. If $D$ had three distinct points $a, b, c$, the transpositions of $a, b$ and of $b, c$ would give homeomorphisms that do not commute, since the two composites send $(a, x)$ to $(b, x)$ and to $(c, x)$. If $D$ has two distinct points $a, b$ and $g$ is a homeomorphism of $X$, let $\hat g$ act by $g$ on the slice of $a$ and by the identity elsewhere, which gives a homeomorphism since the slice is clopen, and let $\tau$ swap the slices of $a$ and $b$. Then $\tau \hat g (a, x) = (b, g(x))$ and $\hat g \tau (a, x) = (b, x)$, so commutativity forces $g = \mathrm{id}$.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
