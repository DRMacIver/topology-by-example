---
name: Identifying the Stone–Čech compactification by small projections
kind: general
concerns: {properties: [t2, compact, completely-regular]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.stone_cech
---
## Statement

Under the [full projection hypothesis](boolean-full-projection-extension.md),
if $K$ is compact Hausdorff there is a homeomorphism
$$
\beta X\longrightarrow K\times 2^J
$$
whose composite with the canonical map $X\to\beta X$ equals $e$.

## Proof

The continuous extension $p$ of $e$ to $\beta X$ is onto since its
image is compact and contains a dense set. If $a,b\in\beta X$ are
distinct, separate them by a continuous real-valued function $f$.
By the [extension theorem](boolean-full-projection-extension.md),
the restriction to $X$ comes from a continuous real function $g$ on
the product. Since $f$ and $g\circ p$ agree on the dense canonical
image, they agree everywhere. Thus $p(a)\ne p(b)$, and a continuous
bijection from a compact space to a Hausdorff space is a homeomorphism. $\blacksquare$
