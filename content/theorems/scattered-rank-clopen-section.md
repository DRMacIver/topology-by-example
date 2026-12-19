---
name: A section on which countably many clopen sets are constant in membership
kind: general
concerns:
  properties: [scattered, totally-separated]
  spaces: [scattered-rank-single-quotient, scattered-rank-double-quotient]
status: lean
lean: TopologyByExample.Scatter.exists_section_clopen
---
## Statement

Let $h:X\to\mathbb R$ be the real label in the
[scattered rank construction](../spaces/scattered-rank-single-quotient/index.md)
before collapse. For any countable family of clopens in $X$ there is
a set-theoretic section $b:\mathbb R\to X$ of $h$ such that every member either
contains the whole image of $b$ or misses it.

## Proof

Take a [section with open traces](scattered-rank-open-section.md)
for the given sets together with their complements. The inverse
image of each clopen on the list is then clopen in the real line.
Connectedness of the line makes each inverse image empty or the
whole line. $\blacksquare$
