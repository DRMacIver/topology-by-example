---
name: A space that is a $k_{\omega,1}$-space and locally finite has cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- k-omega-1-space
- locally-finite
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T257
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T257 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is locally finite](../properties/locally-finite.md), then $X$ [has cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

$X$ [is locally countable](locally-finite-implies-locally-countable.md), [is σ-compact](k-omega-1-space-implies-sigma-compact.md), and [is Lindelöf](sigma-compact-implies-lindelof.md). It follows that $X$ [is countable](locally-countable-lindelof-implies-countable.md) and [has cardinality less than $\mathfrak{c}$](countable-implies-cardinality-less-than-c.md).

Thus $X$ [has cardinality at most $\mathfrak{c}$](cardinality-less-than-c-implies-cardinality-at-most-c.md). $\blacksquare$

## Examples

* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) does not have cardinality at most $\mathfrak{c}$ and is a $k_{\omega,1}$-space.
* [Discrete double power set of the reals](../spaces/discrete-supercontinuum/index.md) does not have cardinality at most $\mathfrak{c}$ and is locally finite.
* [The empty space](../spaces/empty-space/index.md) is a $k_{\omega,1}$-space and is locally finite.
