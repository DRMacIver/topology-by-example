---
name: Pseudo-arc
aliases: [a pseudo-arc]
cross_ids:
  steen-seebach: [130]
  pi-base: S000127
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PseudoArcConstruction.Space
  module: TopologyByExample.Spaces.PseudoArcEndpoints
references:
  - {source: steen-seebach-2e, locator: "130, pp. 147–148"}
  - {source: bing-1951-continua, locator: "pp. 43–45, Example 1 and Theorem 1"}
  - {source: nadler-continuum-theory, locator: "1.23, pp. 13–15; 12.8–12.11, pp. 234–236"}
forms:
  subject: the pseudo-arc
---
## Definition

A *continuum* is a nonempty compact connected Hausdorff space. A continuum is
*indecomposable* if it is not the union of two proper subcontinua. It is
*hereditarily indecomposable* if each of its subcontinua is indecomposable.
A metric continuum is *chainable* if, for every positive $\varepsilon$, it
has a finite open cover $U_0,\ldots,U_m$ of mesh less than $\varepsilon$ in
which nonadjacent sets are disjoint. A *pseudo-arc* is a nondegenerate,
chainable, hereditarily indecomposable metric continuum.

The following construction specifies such a space in the plane. A finite
*open chain* is an ordered family of nonempty open sets in which two links
intersect exactly when their indices are equal or consecutive. A chain $D$
*closure-refines* a chain $C$ if the closure of each link of $D$ lies in a
link of $C$.

For $\delta>0$ and $\eta>0$, use the straight links
$$R_i=\left(\delta i-\frac{3\delta}{4},
             \delta i+\frac{3\delta}{4}\right)\times(-\eta,\eta).$$
Start with the two links centred at $(0,0)$ and $(1,0)$, with $\eta=1$.
Each later chain is the image of a straight chain under a Lipschitz
homeomorphism of the plane fixing those two points. Choose successive
closure refinements by the [crooked-traversal construction](results/construction.md),
with metric crookedness bound $1/(n+2)$ at stage $n+1$.
If $C_n$ is the chain at stage $n$, set
$$P=\bigcap_{n=0}^{\infty}\bigcup C_n$$
and give $P$ the subspace topology from the plane.

## Description

The limit is [compact](compact.md) and [connected](connected.md), and it
contains the two prescribed endpoints $(0,0)$ and $(1,0)$. An affine
change of coordinates gives a [copy containing any two distinct plane points](results/prescribed-endpoints.md). The shrinking
chains prove [chainability](results/chainable.md), while their reversed
returns force [hereditary indecomposability](results/hereditarily-indecomposable.md).
Inverse stage coordinates give [maps onto the interval with arbitrarily small fibers](results/arc-like.md).

Every path in $P$ is [constant](totally-path-disconnected.md), despite its
connectedness. It is [not locally connected](locally-connected.md) and
[not biconnected](biconnected.md).
