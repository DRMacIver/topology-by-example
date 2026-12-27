---
name: "Greatest elements of bounded directed sets"
kind: general
concerns: {properties: [point-finite-base]}
status: lean
lean: TopologyByExample.HasPointFiniteBase.greatest_of_bounded
---
## Statement

In a space with a [point-finite base](../properties/point-finite-base.md)
every nonempty directed subset $D$ of the
[specialisation preorder](../glossary/specialisation-preorder.md)
with an upper bound has a greatest element.

## Proof

The [ranks](point-finite-base-specialisation-rank.md) in $D$ are
bounded by the rank of any upper bound. Choose $m\in D$ of largest
rank. For each $x\in D$ there is an element $z\in D$ above $x$ and
$m$. Since $z$ has the same rank as $m$, we have $x\le z\le m$. $\blacksquare$
