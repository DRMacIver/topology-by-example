---
name: 'A Boolean product is the Stone–Čech compactification of subspaces with full small projections'
kind: general
concerns: {properties: [t2, compact, completely-regular]}
status: lean
lean: TopologyByExample.StarUltrafilters.Full.stone_cech
references:
  - {source: engelking-1966-cartesian-products, locator: "Corollary 1, p. 225", note: "for Σ-products of compact spaces, credited there to Glicksberg"}
---
## Statement

Let $K$ be a [compact](../properties/compact.md)
[Hausdorff](../properties/t2.md) space, $J$ a set and $\kappa$ an infinite
cardinal with $|K|\le\kappa$. Let $e:X\to K\times 2^J$ induce the topology
of $X$ and have [full projections up to $\kappa$](boolean-full-projection-extension.md),
that is, $e(X)$ projects onto $K\times 2^F$ whenever $|F|\le\kappa$. Then there
is a homeomorphism from the
[Stone–Čech compactification](../glossary/stone-cech-compactification.md)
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
