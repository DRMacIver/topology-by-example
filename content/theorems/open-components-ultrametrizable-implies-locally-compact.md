---
name: A space that has open components and is ultrametrizable is locally compact
kind: implication
hypotheses:
- open-components
- ultrametrizable
conclusion: locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T607
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T607 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open components](../properties/open-components.md) and [is ultrametrizable](../properties/ultrametrizable.md), then $X$ [is locally compact](../properties/locally-compact.md).

## Proof

$X$ [is ultranormal](ultrametrizable-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is metrizable](ultrametrizable-implies-metrizable.md). It follows that $X$ [is perfectly normal](metrizable-implies-perfectly-normal.md), [is R₀](perfectly-normal-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is monotonically normal](metrizable-implies-monotonically-normal.md). It follows that $X$ [is T₁](monotonically-normal-implies-t1.md), [is T₀](t1-implies-t0.md), and [is totally separated](zero-dimensional-t0-implies-totally-separated.md).

It follows that $X$ [is totally disconnected](totally-separated-implies-totally-disconnected.md), [is discrete](open-components-totally-disconnected-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is first countable](metrizable-implies-first-countable.md).

Thus $X$ [is locally compact](cw-complex-first-countable-implies-locally-compact.md). $\blacksquare$

## Examples

* [Jia's countable dcpo](../spaces/jia-dcpo/index.md) is not locally compact and has open components.
* [The Baire space $\mathbb{N}^{\mathbb{N}}$](../spaces/baire-space/index.md) is not locally compact and is ultrametrizable.
* [The empty space](../spaces/empty-space/index.md) has open components and is ultrametrizable.
