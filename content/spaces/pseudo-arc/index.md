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

A *continuum* is a nonempty compact connected Hausdorff space, and it is
*nondegenerate* if it has at least two points. A continuum is *indecomposable*
if it is not the union of two proper subcontinua, and *hereditarily
indecomposable* if each of its subcontinua is indecomposable. In a metric space,
the *mesh* of a finite family of bounded sets is the maximum of their diameters;
a metric continuum is *chainable* if, for every $\varepsilon > 0$, it has a
finite open cover $U_0, \dots, U_m$ of mesh less than $\varepsilon$ in which
nonadjacent sets are disjoint. A *pseudo-arc* is a nondegenerate, chainable,
hereditarily indecomposable metric continuum.

We construct such a space in the plane $\mathbb{R}^2$, equipped with the maximum
metric $d((x_1, y_1), (x_2, y_2)) = \max\{|x_1 - x_2|, |y_1 - y_2|\}$ (which
induces the usual Euclidean topology). A finite *open chain* is an ordered
family $(U_0, \dots, U_m)$ of nonempty open sets in which two links $U_i$ and
$U_j$ intersect if and only if $|i - j| \le 1$. A chain $D$ *closure-refines* a
chain $C$ if the closure of each link of $D$ is contained in some link of $C$.

For an integer $N \ge 1$ and $\eta > 0$, the *straight rectangular chain* of
$N + 1$ links with vertical half-height $\eta$ consists of the open rectangles
$$
R_i = \left(\frac{i}{N} - \frac{3}{4N},\ \frac{i}{N} + \frac{3}{4N}\right)
\times (-\eta, \eta)
\qquad (0 \le i \le N).
$$
Since $3/(2N) > 1/N$ while $3/(2N) < 2/N$, two links $R_i$ and $R_j$ intersect
if and only if $|i - j| \le 1$, so $(R_0, \dots, R_N)$ is an open chain with
$(0, 0) \in R_0$ and $(1, 0) \in R_N$.

Define a sequence of open chains $C_n$ ($n \in \mathbb{N}$) recursively, each
given as the image $C_n = h_n(S_n)$ of a straight rectangular chain $S_n$ under
a Lipschitz homeomorphism $h_n : \mathbb{R}^2 \to \mathbb{R}^2$ fixing $(0, 0)$
and $(1, 0)$. At stage $0$, take $N = 1$, $\eta = 1$, and $h_0 = \mathrm{id}$,
so $C_0$ consists of the two open rectangles centred at $(0, 0)$ and $(1, 0)$.
Given $C_n$ and $h_n$, apply the
[crooked plane-chain refinement theorem](results/construction.md) to obtain a
next stage $C_{n+1} = h_{n+1}(S_{n+1})$ that closure-refines $C_n$ and satisfies
the metric crookedness property with bound $\rho = 1/(n + 2)$: whenever
$i \le j$, there exist indices $i \le k \le l \le j$ such that $d(x, y) < \rho$
for all $x \in (C_{n+1})_k$ and $y \in (C_{n+1})_j$, and $d(x, y) < \rho$ for
all $x \in (C_{n+1})_l$ and $y \in (C_{n+1})_i$. Set
$$
P = \bigcap_{n=0}^{\infty} \bigcup C_n
$$
with the subspace topology from $\mathbb{R}^2$. Since $(0, 0)$ and $(1, 0)$ lie
in every $\bigcup C_n$, both points belong to $P$.

## Description

The space $P$ is a [compact](compact.md), [connected](connected.md),
[metrizable](metrizable.md), [second countable](second-countable.md) space
containing the two distinct points $(0, 0)$ and $(1, 0)$. An affine change of
coordinates produces a
[copy containing any two distinct points of the plane](results/prescribed-endpoints.md).
The shrinking chains establish [chainability](results/chainable.md), while the
metric crookedness of the refinements forces
[hereditary indecomposability](results/hereditarily-indecomposable.md).
Projecting via the inverse stage homeomorphisms yields
[continuous surjections onto $I$ with arbitrarily small fibres](results/arc-like.md).

Despite being connected, $P$ is
[totally path disconnected](totally-path-disconnected.md): every path in $P$ is
constant. It is [not locally connected](locally-connected.md) and
[not biconnected](biconnected.md).
