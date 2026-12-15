---
name: A space that is semilocally contractible and a Stone space has cardinality at most $2^{\mathfrak{c}}$
kind: implication
hypotheses:
- semilocally-contractible
- stone-space
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.ForbiddenTriples.T561
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T561 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is a Stone space](../properties/stone-space.md), then $X$ [has cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](stone-space-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is locally connected](discrete-implies-locally-connected.md), and [is compact](stone-space-implies-compact.md).

It follows that $X$ [is Hausdorff](stone-space-implies-t2.md), [is normal](compact-t2-implies-normal.md), and [is σ-compact](compact-implies-sigma-compact.md). It follows that $X$ [is zero-dimensional](normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional.md), [is Lindelöf](sigma-compact-implies-lindelof.md), and [is second countable](locally-connected-zero-dimensional-lindelof-implies-second-countable.md).

It follows that $X$ [is spectral](stone-space-implies-spectral.md), [is sober](spectral-implies-sober.md), and [is T₀](sober-implies-t0.md). Thus $X$ [has cardinality at most $2^{\mathfrak{c}}$](second-countable-t0-implies-cardinality-at-most-2-to-c.md). $\blacksquare$

## Examples

* [The $\ell^1$ space on $\mathcal{P}(\mathcal{P}(\mathbb{R}))$](../spaces/l1-supercontinuum/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and is semilocally contractible.
* [The Cantor cube of weight $2^{\mathfrak{c}}$](../spaces/cantor-cube-two-to-c/index.md) does not have cardinality at most $2^{\mathfrak{c}}$ and is a Stone space.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is a Stone space.
