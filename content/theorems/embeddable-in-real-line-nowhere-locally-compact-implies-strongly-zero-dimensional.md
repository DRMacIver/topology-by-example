---
name: A space that is embeddable in the real line and nowhere locally compact is strongly zero-dimensional
kind: implication
hypotheses:
- embeddable-in-real-line
- nowhere-locally-compact
conclusion: strongly-zero-dimensional
status: lean
lean: TopologyByExample.ForbiddenTriples.T129
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T129 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is embeddable in the real line](../properties/embeddable-in-real-line.md) and [is nowhere locally compact](../properties/nowhere-locally-compact.md), then $X$ [is strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

$X$ [is zero-dimensional](embeddable-in-real-line-nowhere-locally-compact-implies-zero-dimensional.md), [is second countable](embeddable-in-real-line-implies-second-countable.md), and [is Lindelöf](second-countable-implies-lindelof.md). It follows that $X$ [is ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md) and [is ultranormal](ultraparacompact-implies-ultranormal.md).

Thus $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) is embeddable in the real line and is nowhere locally compact.
* [The real line](../spaces/real-line/index.md) is embeddable in the real line and is not strongly zero-dimensional.
* [The Erdős star](../spaces/erdos-star/index.md) is nowhere locally compact and is not strongly zero-dimensional.
