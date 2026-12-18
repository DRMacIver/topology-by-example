---
name: Weak local compactness of private sequence extensions
kind: transfer
operator: finite-leaf-extension
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.FiniteLeafExtension.weaklyLocallyCompact_iff
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
is weakly locally compact if and only if $X$ is weakly locally compact.

## Proof

A compact neighbourhood $K$ of $x$ in $X$ gives a
[compact neighbourhood $E(K)$](finite-leaf-extension-compact.md)
of $x$ in the extension. Each added point has its singleton as a
compact neighbourhood. Conversely, a compact neighbourhood of $x$
in the extension meets the closed copy of $X$ in a compact
neighbourhood of $x$ there. $\blacksquare$
