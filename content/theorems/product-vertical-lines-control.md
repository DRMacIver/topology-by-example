---
name: Control passes to products with invariant families of vertical lines
kind: general
concerns: {properties: [has-isolated-point, has-closed-point]}
status: lean
lean: TopologyByExample.MultiMarks.controlled_product
---
## Statement

Suppose every homeomorphism of $F\times Y$ permutes the vertical lines
$\{x\}\times Y$. If every point of $Y$ is
[controlled](commuting-marked-indiscrete-fibres.md), so is every
point of the product.

## Proof

If $z$ controls $y$, use $(x,z)$ to control $(x,y)$. Restriction
to the line shows that $(x,z)$ is neither isolated nor closed.
Any homeomorphism fixing $(x,z)$ preserves this line. It restricts
to a homeomorphism of $Y$ fixing $z$, hence also $y$.
$\blacksquare$
