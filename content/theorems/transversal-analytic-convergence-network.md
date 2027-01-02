---
name: 'Analytic topology and convergence give a countable $k$-network in a countable Fréchet–Urysohn space'
kind: general
concerns:
  properties: [countable, countable-k-network, frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.countableKNetwork_of_analytic_convergence
---
## Statement

Let $X$ be [Fréchet–Urysohn](../properties/frechet-urysohn.md) and
let $f\colon\mathbb N\to X$ be surjective. Suppose that the open
codes $\{f^{-1}(U)\mid U\text{ is open in }X\}$ are
[analytic](../glossary/analytic-and-projective-sets.md) in
$2^{\mathbb N}$ and that, for every $x\in X$, the set
$$
 \{u\in\mathbb N^{\mathbb N}\mid f(u(n))\to x\}
$$
is analytic in [Baire space](../spaces/baire-space/index.md).

Then $X$ has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

At every $x$ the ideal of sets converging to $x$ belongs to
[the class generated from finite-set ideals](transversal-analytic-convergence-bounds.md)
by countable sums, orthogonals and relabelling.
Each such [ideal supplies a countable $cs^*$-network at $x$](transversal-generated-convergence.md).
Since $X$ is countable by surjectivity, these
[local networks give a countable $k$-network](transversal-countable-networks.md). $\blacksquare$
