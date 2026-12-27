---
name: Every proper image of the product of rays fails Haver's property $C$
kind: general
concerns:
  properties: [second-countable, metrizable, paracompact]
status: lean
lean: TopologyByExample.Gate.range_not_propertyC
---
## Statement

If $f:[0,\infty)^{\mathbb N}\to Y$ is a continuous closed map with
compact fibres, its image with the subspace topology fails
[Haver's property $C$](haver-compatible-indices.md).

## Proof

Write $P=[0,\infty)^{\mathbb N}$ with the product topology. The
surjection from $P$ onto $f(P)$ is continuous and closed and has
the same nonempty fibres as $f$. The source is a countable product
of second countable metrizable spaces, hence second countable and
metrizable. The image is therefore
[metrizable](proper-image-metrization.md), hence normal and
[paracompact](metrizable-implies-paracompact.md). Apply the
[obstruction to proper maps](ray-power-proper-haver.md) with $f(P)$
as target. $\blacksquare$
