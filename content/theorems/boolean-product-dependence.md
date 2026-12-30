---
name: 'Maps on dense subspaces of a Boolean product depend on few coordinates'
kind: general
concerns: {properties: [t2, second-countable]}
status: lean
lean: TopologyByExample.StarUltrafilters.dependencies
references:
  - {source: engelking-1966-cartesian-products, locator: "Theorem 1, p. 224", note: "countable dependence for maps on Σ-products"}
  - {source: reznichenko-tkachenko-2025-korovin-orbits, locator: "Proposition 2.2", note: "for subspaces with full countable projections and metrizable targets"}
---
## Statement

Let $K$ be a topological space, $J$ a set and $2=\{0,1\}$ the discrete
space. Let $e:X\to K\times 2^J$ have dense range and induce the topology
of $X$. Let $Y$ be a [Hausdorff](../properties/t2.md) space, and let
$\theta$ be an infinite cardinal such that $|K|\le\theta$ and $Y$ has a
base of size at most $\theta$. For every continuous $f:X\to Y$ there is
$F\subseteq J$ of size at most $\theta$ such that $f(x)=f(y)$ whenever
$e(x)$ and $e(y)$ have the same first coordinate and the same bits in $F$.

## Proof

Fix a base for $Y$ of size at most $\theta$. For each basic $B$ write
$f^{-1}B=e^{-1}U_B$ with $U_B$ open in the product. Take the union of
the [coordinate sets separating opens](boolean-product-open-support.md)
for all the $U_B$. It has size at most $\theta$.

If $f(x)\ne f(y)$, take disjoint neighbourhoods $B,V$ of these values
with $B$ basic and $V$ open. Write $f^{-1}V=e^{-1}W$ with $W$ open.
The intersection $U_B\cap W$ is open and misses the dense range, so
is empty. By the choice of $F$ the projections of $U_B$ and $W$ onto
$K\times 2^F$ are disjoint. They contain those of $e(x)$ and $e(y)$,
which therefore differ. $\blacksquare$
