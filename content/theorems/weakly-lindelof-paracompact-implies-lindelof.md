---
name: Weakly Lindelöf paracompact spaces are Lindelöf
kind: implication
hypotheses: [weakly-lindelof, paracompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.WeaklyLindelofSpace.lindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[paracompact](../properties/paracompact.md) space is
[Lindelöf](../properties/lindelof.md).

## Proof

Take a locally finite open refinement of an arbitrary open cover.
Its nonempty members form a [countable family](weakly-lindelof-locally-finite-countable.md).
Choosing an original cover member containing each of them gives a
countable subcover. $\blacksquare$
