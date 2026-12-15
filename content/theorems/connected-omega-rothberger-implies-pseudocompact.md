---
name: A space that is connected and ω-Rothberger is pseudocompact
kind: implication
hypotheses:
- connected
- omega-rothberger
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T550
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T550 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is connected](../properties/connected.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [is Rothberger](omega-rothberger-implies-rothberger.md) and [is strongly connected](connected-rothberger-implies-strongly-connected.md). Thus $X$ [is pseudocompact](strongly-connected-implies-pseudocompact.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is connected and is ω-Rothberger.
* [The real line](../spaces/real-line/index.md) is connected and is not pseudocompact.
* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and is not pseudocompact.
