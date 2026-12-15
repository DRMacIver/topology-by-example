---
name: A space that is countably compact and ω-Rothberger is hemicompact
kind: implication
hypotheses:
- countably-compact
- omega-rothberger
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T617
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T617 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is countably compact](../properties/countably-compact.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

$X$ [is ω-Menger](omega-rothberger-implies-omega-menger.md), [is ω-Lindelöf](omega-menger-implies-omega-lindelof.md), and [is Lindelöf](omega-lindelof-implies-lindelof.md). It follows that $X$ [is compact](lindelof-countably-compact-implies-compact.md), [is weakly locally compact](compact-implies-weakly-locally-compact.md), and [is σ-compact](compact-implies-sigma-compact.md).

Thus $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is countably compact and is not hemicompact.
* [The empty space](../spaces/empty-space/index.md) is countably compact and is ω-Rothberger.
* [The space of rational numbers](../spaces/rationals/index.md) is not hemicompact and is ω-Rothberger.
