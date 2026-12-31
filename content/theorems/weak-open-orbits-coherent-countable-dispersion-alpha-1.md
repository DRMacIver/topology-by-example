---
name: 'Open orbits and coherence upgrade $\alpha_4$ to $\alpha_1$ with a countable dispersion set and weak first countability'
kind: implication
hypotheses: [open-orbits, has-countable-dispersion-set, weakly-first-countable, alpha-4, coherent]
conclusion: alpha-1
status: lean
lean: TopologyByExample.OrbitDispersion.alphaOne
lean_proof: >-
  @TopologyByExample.OrbitDispersion.alphaOne X t h1 h2 h3 h4 (.inr h5)
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md)
and [coherent](../properties/coherent.md).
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
On $X\setminus B$ every point is closed. This open subspace is
coherent, since its compact saturated sets remain compact and
saturated in $X$.
If $D$ is the original countable dispersion set, then $D\setminus B$
is one for $X\setminus B$. Apply the
[$R_0$ case](weak-coherent-countable-dispersion-alpha-4-alpha-1.md) to $X\setminus B$.

At any point, each converging set is almost contained in the open
piece containing the point. Apply $\alpha_1$ to the traces in that
piece. The resulting set still converges in $X$ and omits only finitely
many points from each original set. $\blacksquare$
