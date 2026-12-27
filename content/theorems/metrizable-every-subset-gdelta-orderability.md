---
name: "Orderability and covering dimension of metrizable Q-spaces"
kind: general
concerns: {properties: [metrizable, every-subset-gdelta, linearly-orderable, finite-dimensional, ultranormal]}
status: lean
lean: TopologyByExample.EverySubsetGDelta.orderable_iff
---
## Statement

Let $X$ be a [metrizable](../properties/metrizable.md)
[Q-space](../properties/every-subset-gdelta.md). Then $X$ is
[linearly orderable](../properties/linearly-orderable.md) if and only
if its [covering dimension](../properties/finite-dimensional.md)
is at most zero.

## Proof

If $X$ is linearly orderable, it is a
[generalized ordered space](linearly-orderable-implies-go-space.md).
It is then [totally disconnected](go-space-every-subset-gdelta-imply-totally-disconnected.md),
hence [ultranormal](go-space-totally-disconnected-implies-ultranormal.md).
This [gives the dimension bound](ultranormal-iff-covering-dimension-zero.md).

Conversely the dimension bound gives ultranormality. Since $X$ is
[paracompact](metrizable-implies-paracompact.md), it is
[ultraparacompact](paracompact-ultranormal-implies-ultraparacompact.md).
A metrizable space with that property is
[linearly orderable](ultraparacompact-metrizable-implies-linearly-orderable.md). $\blacksquare$
