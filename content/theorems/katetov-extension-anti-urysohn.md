---
name: The anti-Urysohn property passes to the Katětov extension
kind: transfer
operator: katetov-extension
rule: all-implies
property: anti-urysohn
status: lean
lean: TopologyByExample.KatetovExtension.antiUrysohn
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of an
[anti-Urysohn](../properties/anti-urysohn.md) space is anti-Urysohn.

## Proof

Two nonempty open sets in the extension have nonempty open
traces on $X$ by [density](katetov-extension-dense.md). The
closures in $X$ of these traces meet. Any point of intersection
belongs to the closures of both original open sets in the extension.
$\blacksquare$
