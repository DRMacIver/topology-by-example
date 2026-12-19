---
name: A cardinal bound for D-spaces with a σ-locally finite network and small closed discrete sets
kind: implication
hypotheses: [sigma-locally-finite-network, t0, van-douwen-d-space, ~closed-discrete-continuum]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.mk_le_of_extent
---
## Statement

Let $X$ be a [T₀](../properties/t0.md)
[D-space](../properties/van-douwen-d-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If $X$ has [no closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md),
then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

For $x\in X$, assign the neighbourhood $X$ to the points of
$\overline{\{x\}}$ and its complement to all other points.
A closed discrete set whose assigned neighbourhoods cover $X$ must
meet $\overline{\{x\}}$ to cover $x$. Each of its points is closed in
$X$, so $\overline{\{x\}}$ contains a closed point. The
[network cardinal bound](network-cardinality-closed-points.md) applies
since all closed discrete subsets have size less than $\mathfrak c$.
$\blacksquare$
