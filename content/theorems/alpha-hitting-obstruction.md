---
name: 'An ideal obstruction at a point with $\alpha_{1.5}$ where $\alpha_1$ fails'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Selects.obstruction
---
## Statement

Suppose [$\alpha_{1.5}$](../properties/alpha-1-5.md) holds at a
point $x$ and [$\alpha_1$](../properties/alpha-1.md) fails there.
There is a proper [ideal](transversal-single-ideal.md) $B$ on
$\mathbb N$ containing all finite sets with the following properties.

* $B$ is [nonmeagre](../glossary/meagre-and-nowhere-dense.md) in
  Cantor space.
* $B$ is [closed below $\mathfrak b$](alpha-row-closure.md), where
  $\mathfrak b$ is the [bounding number](bounding-dominating-splitting-numbers.md).
* No subfamily of $B$ of size below $\mathfrak b$ is
  [hitting](alpha-hitting-comparison.md).

## Proof

By the [tests on disjoint arrays](alpha-triple-tests.md), failure
of $\alpha_1$ gives a disjoint array at $x$ with proper cofinite
ideal $B$. The ideal contains all finite sets since finite unions
of converging rows converge.

For any sequence of disjoint nonempty finite blocks of row indices,
each block belongs to $B$. By $\alpha_{1.5}$ and the
[subunion theorem](alpha-triple-tails.md), the union of some
infinite subsequence of blocks belongs to $B$. This gives
nonmeagreness by the [finite block criterion](nonmeagre-hereditary-blocks.md).

The [closure theorem for cofinite ideals](alpha-row-closure.md)
gives the second property. Thus $B$ equals its
[hull](alpha-hitting-hull.md). If it contained a hitting subfamily
of size below $\mathfrak b$, that hull would
[be full](alpha-hitting-full.md), contradicting properness.
$\blacksquare$
