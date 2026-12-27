---
name: 'Complete Baireness'
order: 7
status: lean
lean: TopologyByExample.CDHBernstein.Bernstein.complete_baire
references:
  - source: agostini-medini-zdomskyy-2025-cdh-groups
    locator: '§2, p. 3'
    note: 'The closed subspace assertion for Bernstein subsets of Cantor space.'
---
## Statement

Let $X$ be a Bernstein set in a Polish space $V$ without isolated points.
Then every closed subspace of $X$ is [Baire](../../../properties/baire.md).

## Proof

Let $Z$ be closed in $X$ and let $L$ be its closure in $V$.
Then $L$ is Polish and $Z=L\cap X$. Each dense open subset of $Z$
is the trace of a dense open subset of $L$. For a sequence of such
extensions, denote their intersection by $G$.

We show that $G\cap Z$ meets each nonempty open subset $U$ of $L$.
Otherwise $U\cap G$ lies in the other colour. It is a $G_\delta$
subset of a Polish space, hence Polish, and so is
[countable](small-model.md). Its complement in $L$ is a dense
$G_\delta$ since it contains $Z$. Intersecting this complement
with $G$ gives a dense set by [Baireness of $L$](../../../theorems/completely-metrizable-implies-baire.md)
but misses $U$, a contradiction. $\blacksquare$
