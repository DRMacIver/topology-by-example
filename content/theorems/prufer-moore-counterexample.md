---
name: 'Nonmetrizable locally compact, locally connected pseudonormal Moore spaces'
kind: general
status: lean
lean: TopologyByExample.Pruefer.counterexample
references:
  - source: tree-watson-1993-two-moore-manifolds
    locator: 'pp. 27–39'
    note: 'A space with these properties.'
---
## Statement

For any uncountable $\lambda$-set $A\subseteq\mathbb R$, the
[partially Prüferised half-plane](../families/prufer-surfaces/index.md)
$P_A$ is a locally compact, locally connected, pseudonormal Moore space
which is not metrizable.

## Proof

All these surfaces are
[Moore spaces](../families/prufer-surfaces/values/moore-space.md),
[locally compact](../families/prufer-surfaces/values/locally-compact.md)
and [locally path connected](../families/prufer-surfaces/values/locally-path-connected.md),
hence [locally connected](locally-path-connected-implies-locally-connected.md).
The $\lambda$-set property gives
[pseudonormality](../families/prufer-surfaces/results/pseudonormality.md),
whereas [metrizability](../families/prufer-surfaces/results/metrizability.md)
would require $A$ to be countable.

For a concrete choice of $A$ take the
[Cantor copy of the graph codes](prufer-scale-centres.md)
of a [bounding scale](bounding-scales.md). Its cardinality is the
[uncountable bounding number](bounding-dominating-splitting-numbers.md). $\blacksquare$
