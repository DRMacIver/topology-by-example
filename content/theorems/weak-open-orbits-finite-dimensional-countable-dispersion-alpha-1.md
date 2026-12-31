---
name: 'Open orbits and finite dimension upgrade $\alpha_4$ to $\alpha_1$ with a countable dispersion set and weak first countability'
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, weakly-first-countable, alpha-4, finite-dimensional]
conclusion: alpha-1
status: lean
lean: TopologyByExample.OrbitDispersion.alphaOne
lean_proof: >-
  @TopologyByExample.OrbitDispersion.alphaOne X t h1 h2 h3 h4 (.inl h5)
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md)
and [finite-dimensional](../properties/finite-dimensional.md).
Suppose it has [open homeomorphism orbits](../properties/open-orbits.md),
a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [$\alpha_4$](../properties/alpha-4.md).
Then $X$ is [an $\alpha_1$ space](../properties/alpha-1.md).

## Proof

The [nonclosed points](open-orbits-dispersion-nonclosed-points.md)
form a countable clopen set $B$. Weak bases restrict to both $B$ and
its complement because these subspaces are open. Both inherit
[$\alpha_4$](alpha-properties-hereditary.md).

On $B$ use the [locally countable case](locally-countable-weakly-first-countable-alpha-4-implies-alpha-1.md).
On $X\setminus B$ every point is closed. This closed subspace is
finite-dimensional. Adjoin $B$ as one extra member of a finite open
cover of $X\setminus B$, shrink in $X$, then restrict to $X\setminus B$
and discard the member contained in $B$.
If $D$ is the original countable dispersion set, then $D\setminus B$
is one for $X\setminus B$. Apply the
[$R_0$ case](weak-finite-dimensional-countable-dispersion-alpha-4-alpha-1.md) to $X\setminus B$.

At any point, each converging set is almost contained in the open
piece containing the point. Apply $\alpha_1$ to the traces in that
piece. The resulting set still converges in $X$ and omits only finitely
many points from each original set. $\blacksquare$
