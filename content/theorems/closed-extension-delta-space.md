---
name: The δ property and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: delta-space
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has
[the Gerlits–Nagy δ property](../properties/delta-space.md) if and only if $X$ does.

## Proof

The original space is a [closed subspace](delta-space-inducing-closed-range.md), which
gives one direction. Conversely, for nonempty $X$ the inclusion and the
constant map to the added point cover $X^+$ by their ranges.
Apply [preservation under countably many images](delta-space-countable-images.md).
For empty $X$ the extension is a singleton, where the assertion is immediate. $\blacksquare$
