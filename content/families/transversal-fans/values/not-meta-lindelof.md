---
property: meta-lindelof
when: [captures-uncountable]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.CapturesUncountable.not_metaLindelof
lean_proof: 'by let := h_captures_uncountable.1; exact TopologyByExample.TransversalFans.Data.CapturesUncountable.not_metaLindelof h_captures_uncountable.2'
---
Every cutoff retains uncountably many tips at some node
by [capture](../results/uncountable-capture.md). This contradicts
the [countable cutoff criterion](../results/countable-cuts.md). $\blacksquare$
