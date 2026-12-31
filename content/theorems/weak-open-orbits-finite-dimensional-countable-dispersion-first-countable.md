---
name: 'First countability of weakly first countable Fréchet–Urysohn $\alpha_4$ spaces from open orbits, finite dimension and a countable dispersion set'
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, weakly-first-countable, alpha-4, finite-dimensional, frechet-urysohn]
conclusion: first-countable
status: lean
lean: TopologyByExample.OrbitDispersion.firstCountable
lean_proof: >-
  @TopologyByExample.OrbitDispersion.firstCountable X t h1 h2 h3 h4 h6 (.inl h5)
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md),
[Fréchet–Urysohn](../properties/frechet-urysohn.md)
and [finite-dimensional](../properties/finite-dimensional.md).
Suppose it has [open homeomorphism orbits](../properties/open-orbits.md),
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md).
Then $X$ is [first countable](../properties/first-countable.md).

## Proof

The [nonclosed points](open-orbits-dispersion-nonclosed-points.md)
form a countable clopen set $B$. Weak bases restrict to both $B$ and
its complement because these subspaces are open. Both inherit
[$\alpha_4$](alpha-properties-hereditary.md) and the Fréchet–Urysohn property.

On $B$ use the [locally countable case](locally-countable-weakly-first-countable-alpha-4-frechet-urysohn-implies-first-countable.md).
On $X\setminus B$ every point is closed. This closed subspace is
finite-dimensional. Adjoin $B$ as one extra member of a finite open
cover of $X\setminus B$, shrink in $X$, then restrict to $X\setminus B$
and discard the member contained in $B$.
If $D$ is the original countable dispersion set, then $D\setminus B$
is one for $X\setminus B$. Apply the
[$R_0$ case](weak-finite-dimensional-countable-dispersion-alpha-4-first-countable.md) to $X\setminus B$.

A local base in either open piece is a local base in $X$. $\blacksquare$
