---
name: Normality of Novak's space in ZFC
origin: here
literature_search: "A search on 1 December 2026 for Novak normality in ZFC, the CH argument, and dense-subspace extension results located the CH nonnormality proof but no unconditional answer for the involution construction. This does not establish that the question is open in the literature, or that normality is independent of ZFC."
status: open
axioms: [ch]
properties: [normal]
cells:
  - {space: novak-space, property: normal}
lean:
  - declaration: TopologyByExample.NovakSpace.not_normalSpace_of_ch
    statement: Under the continuum hypothesis, Novak's space is not normal.
references:
  - {source: van-douwen-1993-normal-products, locator: 'Section 3, p. 512', note: 'The conditional nonnormality argument; not a claim of unresolved ZFC status.'}
---
## Statement

Is [Novak's space](../spaces/novak-space/index.md) nonnormal in ZFC?

## What is known

The space is [not normal under the continuum hypothesis](../spaces/novak-space/results/not-normal-under-ch.md).
Its selected nonprincipal points form a proper dense subset of the Stone–Čech
remainder. Under CH, a continuous interval-valued function on that subset
cannot extend across an omitted point. Normality would give such an extension
by Tietze's theorem.

No unconditional answer or consistent normal case for this involution
construction was found in the search. In particular, the conditional theorem
does not establish independence.
