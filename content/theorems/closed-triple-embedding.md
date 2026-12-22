---
name: Three closed points under a closed embedding
kind: general
concerns: {properties: [has-closed-point, collectionwise-hausdorff]}
status: lean
lean: TopologyByExample.ClosedTriple.map
---
## Statement

Call three distinct closed points $b,c,d$ a closed triple if
$b$ and $c$ have a common generisation. Thus there is some $z$
with $b,c\in\overline{\{z\}}$. A closed embedding takes a closed
triple to a closed triple.

## Proof

Injectivity preserves distinctness. A closed map sends each
closed singleton to a closed singleton, and continuity carries
the two specialisations of $z$ to specialisations of its image.
$\blacksquare$
