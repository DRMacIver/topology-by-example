---
name: 'A common first failure at $\aleph_1$ from directed groupwise dense ideals'
kind: general
concerns:
  properties: [countably-infinite, t2, almost-discrete, frechet-urysohn, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Transversal.DirectedIdeals.simultaneous
---
## Statement

Suppose $\aleph_1<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md).
Let $|I|=\aleph_1$. Assume the following data are given.

* For $i\in I$, let $\mathcal J_i$ be
  [groupwise dense ideals directed modulo finite sets for families of size below $\mathfrak b$](transversal-directed-bounds.md)
  on $\mathbb N$, with $\bigcap_{i\in I}\mathcal J_i$ equal to the
  ideal of finite sets.
* For each $i$ take a sequence $(L_{i,\xi})_{\xi<\mathfrak b}$ in
  $\mathcal J_i$ such that every $E\in\mathcal J_i$ is contained
  modulo finite sets in all sufficiently late $L_{i,\xi}$.
* Take [strips and test indices](transversal-directed-strips.md)
  satisfying the three strip conditions and the two cofinality
  requirements there.

There is a Hausdorff [almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) topology on
$\mathbb N$ whose space $Z$ [fails $\alpha_4$](../properties/alpha-4.md)
and satisfies the [unrestricted full dichotomy](transversal-overlap.md)
and the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

For every set $K$, each of the following properties of $Z^K$ is
equivalent to $|K|<\aleph_1$.

* The [full transversal dichotomy](../properties/full-transversal-dichotomy.md).
* The unrestricted full dichotomy.
* The partial transversal dichotomy.

For $|K|\ge\aleph_1$ the full and partial dichotomies both fail
at the constant zero tuple.

## Proof

*Making one countable space.* Form the
[grid spaces $Y_i$](transversal-directed-grid.md) using the same
strips and test indices in every coordinate. Use a single bijection
$b:\mathbb N^2\to\mathbb N$ with $b(0,0)=0$ to transport their
topologies to topologies $\tau_i$ on $\mathbb N$.

Since $|I|<\mathfrak b\le\mathfrak c$, choose distinct infinite
binary sequences indexed by $I$. Number the finite binary words
by distinct positive integers. Let $e_i(n)$ be the number of the
initial word of length $n$ of sequence $i$. These injections have
pairwise almost disjoint ranges since different sequences have
only finitely many common initial words.

Take the [space $Z$ on these branches](transversal-groupwise-branches.md)
with prescribed sets $e_i[A]$ for $A\to_{\tau_i}0$. Positive
integers have clopen singletons, giving Hausdorffness. In each
$\tau_i$ the image under $b$ of any column is infinite and
converges to $0$. Thus $0$ is nonisolated in $Z$, and
[the infinitely many branches prevent $\alpha_4$](transversal-directed-four.md).
The [criterion for topologies defined by converging sets](frechet-from-converging-sets.md)
gives the Fréchet–Urysohn property.

*Countable powers.* In each $\tau_i$ both
[$\alpha_3$ and the unrestricted full dichotomy hold](transversal-directed-factors.md).
By the [countable power theorem for branches](transversal-directed-powers.md),
$Z^K$ satisfies the unrestricted full and the partial dichotomies
whenever $K$ is countable. Restricting to disjoint rows gives the
ordinary full dichotomy. A singleton $K$ gives these conclusions
on $Z$ itself.

*The power indexed by $I$.* Put $c_i=e_i\circ b$. The ranges
still have pairwise finite intersections. The prescribed sets in
$Z$ are exactly the $c_i[A]$ with $A$ converging to the corner in
$Y_i$. Thus [both dichotomies fail at the constant zero tuple](transversal-directed-diagonal.md)
in $Z^I$.

*Larger powers.* For $|K|\ge\aleph_1$ choose an injection $I\to K$.
Embed $Z^I$ in $Z^K$ along those coordinates, filling the others
with zeros. Projection gives a continuous inverse on the image.
The subspace proofs for the [full](subspace-full-transversal.md)
and [partial](subspace-partial-transversal.md) dichotomies apply
at a specified point, so each failure persists at the constant
zero tuple. Failure of the ordinary full dichotomy also excludes
the unrestricted one. $\blacksquare$
