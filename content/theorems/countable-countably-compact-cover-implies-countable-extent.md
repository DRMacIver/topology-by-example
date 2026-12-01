---
name: Countable covers by countably compact sets give countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_countable_countablyCompact_cover
concerns:
  properties: [countably-compact, countable-extent]
---
## Statement

If a space is the union of countably many countably compact subsets, it has
countable extent.

## Proof

Let $D$ be a closed discrete subset and let $\{K_i\}$ be a countable cover
by countably compact sets. Each $D\cap K_i$ is finite: otherwise countable
compactness of $K_i$ gives an accumulation point of $D\cap K_i$, which would
also be an accumulation point of $D$. Thus $D$ is a countable union of finite
sets and is countable. $\blacksquare$
