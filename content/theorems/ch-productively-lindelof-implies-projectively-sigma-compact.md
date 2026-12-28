---
name: Projective σ-compactness of productively Lindelöf spaces under CH
kind: implication
hypotheses: [productively-lindelof]
conclusion: projectively-sigma-compact
axioms: [ch]
status: lean
lean: TopologyByExample.ProductivelyLindelof.projectivelySigmaCompact_of_ch
references:
  - source: tall-2011-productively
    locator: 'Lemma 1, p. 2'
    note: 'The metrizable case, applied here to each image.'
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Every
[productively Lindelöf](../properties/productively-lindelof.md) space
is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

Take a separable metrizable continuous image $Y$. It is
[productively Lindelöf](productively-lindelof-continuous-images.md).
Embed it in the [Hilbert cube](../spaces/hilbert-cube/index.md).
The complement is Lindelöf since the cube has a countable base.
There are at most continuum many compact subsets of $Y$, since
each is closed in the cube and its complement is a union of basic
open sets. By CH we can assign distinct countable ordinals to
all these compact sets.

Suppose $Y$ is not σ-compact. For each countable ordinal $\alpha$
choose $y_\alpha$ outside all compact sets numbered at most $\alpha$.
Each compact set then contains $y_\alpha$ for only countably many
indices. By the [compact test](productively-lindelof-thin-subsets.md)
the range of the sequence is countable. But each point occurs only
countably often, by applying the same bound to its singleton.
This contradicts the uncountability of $\omega_1$. $\blacksquare$
