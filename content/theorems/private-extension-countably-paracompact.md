---
name: 'Countable paracompactness of the private extension'
kind: transfer
operator: private-extension
rule: iff-all
property: countably-paracompact
status: lean
lean: TopologyByExample.PrivateExtension.countablyParacompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

## Proof

The two private leaves at each point are isolated. Collapsing them
onto their corresponding point defines a continuous retraction onto the
closed copy of $X$. Apply the [covering theorem](covering-properties-retract-isolated-complement.md). $\blacksquare$
