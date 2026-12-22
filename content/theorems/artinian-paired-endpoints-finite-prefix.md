---
name: Prescribing the dimension by a finite initial section
kind: general
concerns:
  properties: [artinian, t0, finite, compact, coherent, ultraconnected,
    has-isolated-point, dim-at-most-one, homeomorphism-fixed-point-property,
    nontrivial-point-stabilizers, rigid]
status: lean
lean: TopologyByExample.TipPair.prefixed
---
## Statement

Let $F$ be a finite T₀ space with $r\ge 2$ isolated points.
Let $X$ be an infinite noncompact ultraconnected Artinian T₀ space.
Apply the [paired construction](artinian-paired-endpoints.md) to the
[ordered sum](artinian-ordinal-sum-properties.md) $F+X$ for any
$k\ge0$. The resulting space $E_k(F+X)$ has all the properties
in that construction, cardinality $|X|$ and dimension $r-1$.

Its homeomorphism group is the direct product of the groups for
$F$ and $X$. It has the homeomorphism fixed-point property exactly
when at least one of $F$ and $X$ does. Every point stabiliser is
nontrivial exactly under both of the following conditions.

* If $X$ is rigid, every point stabiliser in $F$ is nontrivial.
* If $F$ is rigid, every point stabiliser in $X$ is nontrivial.

## Proof

Every point of $F$ lies below every point of $X$. Thus the isolated
points are exactly those of $F$, and any two points have a common
specialisation in $X$. The sum is noncompact since $X$ is closed,
and Artinian since descending chains of opens stabilise separately
on each part. It is T₀ since the comparisons across the two parts
are strict. The paired construction therefore applies.

The [action on an ordered sum](artinian-ordinal-sum-actions.md) is
independent on the two parts. In particular one can move every
point exactly when this is possible in each part. The stabiliser
of a point in either part is its original stabiliser times the full
group of the other part, giving the two conditions. $\blacksquare$
