---
name: An open extension is strongly Choquet iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: strongly-choquet
axioms: []
status: lean
lean: TopologyByExample.StronglyChoquetSpace.openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [strongly Choquet](../properties/strongly-choquet.md) if and only if $X$ is.

## Proof

The space $X$ is open in the extension, so every play on $X$ is legal
in the extension, and a strategy there replies with sets contained in $X$.
Thus $X$ inherits a winning strategy.

Conversely, let $p$ be the new point. While the first player marks $p$,
reply with the set just played. If this continues forever, $p$ lies in
every move. At the first mark in $X$, restrict the current move to $X$
and start the winning strategy on $X$ at its first round. Its replies are
open in the extension and keep the rest of the play in $X$. The common
point provided by this strategy belongs also to all earlier moves by
nesting. $\blacksquare$
