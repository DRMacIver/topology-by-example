---
name: Finite deformation retracts detecting pointed contractions and fixed points
kind: general
concerns:
  properties: [artinian, compact, coherent, t0, finite, h-space, contractible, pointed-contractions,
    fixed-point-property, dim-at-most-one]
status: lean
lean: TopologyByExample.ArtinianSpace.finite_exact_retract
---
## Statement

In a [compact](../properties/compact.md) [coherent](../properties/coherent.md)
[Artinian](../properties/artinian.md) [T₀](../properties/t0.md) space
$X$, any finite set lies in a finite deformation retract $S$ of the
same covering dimension. The spaces $S$ and $X$ agree on the
[algebraic properties](artinian-finite-algebraic-retract.md), on
[contractibility](../properties/contractible.md), on the
[fixed-point property](../properties/fixed-point-property.md), on the
existence of an [H-space structure](../properties/h-space.md), and on
the existence of [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

If there is a point of $X$ admitting no contraction fixing it, add one
such point to the prescribed finite set. Now take a
[finite retract by specialisation](artinian-compact-coherent-t0-finite-retraction.md)
containing this enlarged set. Write $r$ for the retraction and $i$ for
inclusion. Each $x$ specialises to $i(r(x))$, so the deformation from
the identity to $i\circ r$ can keep every point fixed until the final
instant. It fixes all of $S$ throughout. Thus a contraction of $S$
at $s$ fixing $s$ extends to one on $X$ by preceding it with this
deformation. Conversely a contraction in $X$ at $s$ projects to $S$.
The extra point chosen at the start therefore detects any failure.

The homotopy equivalence gives agreement on contractibility and the
algebraic properties. The inverse image of a principal open at $s$
is the principal open at $i(s)$, so the
[dimension comparison](artinian-finite-algebraic-retract.md) applies.
As there, $S$ inherits any H-space structure in the sense that it too
admits one. Conversely a multiplication $\mu$ on $S$ lifts to
$i\circ\mu\circ(r\times r)$ on $X$. Its unit homotopies end at
$i\circ r$, and the reverse deformation completes them to the identity
while fixing the unit.

The fixed-point property passes to every retract. In the other
direction, for a self-map $f$ of $X$ take a fixed point $s$ of
$r\circ f\circ i$. Then $f(i(s))$ specialises to $i(s)$, so the
[minimal neighbourhood argument](artinian-compact-coherent-t0-rationally-acyclic-fixed-point.md)
gives a fixed point of $f$.
$\blacksquare$
