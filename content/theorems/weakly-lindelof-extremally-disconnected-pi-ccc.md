---
name: The countable chain condition from countable π-character in weakly Lindelöf extremally disconnected spaces
kind: implication
hypotheses: [weakly-lindelof, extremally-disconnected, countable-pi-character]
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_pi
lean_proof: "@TopologyByExample.WeaklyLindelofSpace.ccc_of_ed_pi X t h1 h2 h3"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[extremally disconnected](../properties/extremally-disconnected.md) space
of [countable $\pi$-character](../properties/countable-pi-character.md)
satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The [proof using countable tightness](weakly-lindelof-extremally-disconnected-tightness-ccc.md)
only requires that for each open $A$ and each $x\in\overline A$, some
countable subset of $A$ has $x$ in its closure.

Take a countable local $\pi$-base at $x$. From each member meeting $A$,
choose one point of its intersection with $A$. Every open neighbourhood
of $x$ meets $\overline A$ in an open neighbourhood of $x$, since
$\overline A$ is open. This intersection contains a member of the
$\pi$-base, which must meet $A$ since it is nonempty, open and contained
in $\overline A$. Thus each neighbourhood contains a chosen point.
$\blacksquare$
