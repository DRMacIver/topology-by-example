---
name: Hurewicz finite powers and closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ has
[the Hurewicz property in all finite powers](../properties/omega-hurewicz.md) if and only if $X$ does.

## Proof

The original space is a [closed subspace](omega-hurewicz-inducing-closed-range.md), which
gives one direction. Conversely, for nonempty $X$ the inclusion and the
constant map to the added point cover $X^+$ by their ranges.
Apply [preservation under countably many images](omega-hurewicz-countable-images.md).
For empty $X$ the extension is a singleton, where the assertion is immediate. $\blacksquare$
