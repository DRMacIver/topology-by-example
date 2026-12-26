---
name: 'Local compactness of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.locally-compact, arg1.locally-finite]
  - [~arg1.locally-finite, result.locally-compact]
status: lean
lean: TopologyByExample.DiscreteTailExtension.locallyCompact_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.locallyCompact_iff.mp,
  TopologyByExample.DiscreteTailExtension.locallyCompact_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [locally compact](../properties/locally-compact.md)
if and only if $X$ is [locally finite](../properties/locally-finite.md).

## Proof

Even one [compact neighbourhood](discrete-tail-extension-weakly-locally-compact.md)
at each root implies local finiteness of $X$.

Conversely, suppose $X$ is locally finite. A leaf has a compact open
singleton. At a root $x$, given a basic neighbourhood $p^{-1}(U)\cap T_n$,
take a finite neighbourhood $V$ of $x$ in $X$ contained in $U$.
The set $p^{-1}(V)$ is a finite union of convergent sequences with
their limits and hence is compact. Intersecting it with the clopen
tail $T_n$ gives the required smaller compact neighbourhood. $\blacksquare$
