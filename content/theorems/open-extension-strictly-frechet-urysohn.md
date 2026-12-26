---
name: Strict Fréchet–Urysohn selection and the open extension
kind: transfer
operator: open-extension
rule: iff-all
property: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.OpenExtension.strict_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$
is [strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md) if and only
if $X$ is strictly Fréchet–Urysohn.

## Proof

The property [passes to the original subspace](strict-frechet-induced.md).
Conversely, suppose $X$ is strictly Fréchet–Urysohn. It is
Fréchet–Urysohn and [has $\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
The extension retains both the [Fréchet–Urysohn property](open-extension-frechet-urysohn.md)
and [$\alpha_2$](open-extension-alpha-properties.md). Their
[combination](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md)
gives strict selection. $\blacksquare$
