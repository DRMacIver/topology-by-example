---
name: Countable dispersion sets after countable deletions
kind: general
concerns:
  properties: [has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.CountableDeletion.dispersion
---
## Statement

If $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then so does its [countable-deletion refinement](../families/countable-deletions/index.md)
$X'$.

## Proof

Let $D$ be a countable dispersion set of $X$. On the complement of $D$
the identity from the refined to the original topology is continuous.
Every connected subset in the refined complement therefore has at most
one point. $\blacksquare$
