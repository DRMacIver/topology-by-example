---
name: 'Hereditary families realised by $\alpha_4$ in products'
kind: general
concerns:
  properties: [alpha-3, alpha-4, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.realize_vertices
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $V$ be a set of size at most $\mathfrak c$. Suppose
$\mathcal K\subseteq\mathcal P(V)$ is closed under taking subsets
and contains $\emptyset$ and every singleton.

There are countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $X_v$ for $v\in V$, each failing
[$\alpha_3$](../properties/alpha-3.md), such that for every map
$f:J\to V$ the product $X_f=\prod_{j\in J}X_{f(j)}$ satisfies
the following criteria.

* $X_f$ has [$\alpha_4$](../properties/alpha-4.md) if and only if
  $|J|<\mathfrak c$ and $f[J]\in\mathcal K$.
* $X_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $X_f$ if and
  only if $J$ is countable and $f[J]\in\mathcal K$.

In particular $X_v^J$ has $\alpha_4$ exactly for $|J|<\mathfrak c$,
and each of the other four properties exactly for countable $J$.

## Proof

Apply the [theorem on choices of vertices](alpha-4-branch-families.md)
to $\mathcal K$. For $X_v$ take the space associated with $\{v\}$.
In a product indexed by $f$, the only choice from the singletons
$\{f(j)\}$ is $f$ itself. Hence compatibility is exactly
$f[J]\in\mathcal K$. For a power of $X_v$ the range is a subset
of $\{v\}$ and is always in $\mathcal K$. $\blacksquare$

On a finite set $V$, such a family $\mathcal K$ is called an
*abstract simplicial complex* and its members are its *faces*.
Thus every finite complex occurs by taking one factor for each vertex
and declaring a subset a face when the product over it has $\alpha_4$.
