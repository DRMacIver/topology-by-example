---
name: 'The σ-ideal of supports covered by sparse pieces'
order: 16
status: lean
lean: TopologyByExample.RankedSigma.pieces
---
## Statement

A set $S$ belongs to $X_\sigma$ if and only if it is a subset
of $\Gamma_\sigma$ of size at most $\mathfrak c$ and admits a
cover by countably many pieces. The cutoffs may be any ordinals
below $\mathfrak c^+$.

These supports form a σ-ideal containing all countable subsets
of $\Gamma_\sigma$.

## Proof

*From a cover to a support.* By regularity of $\mathfrak c^+$
choose a rank above the ranks of the labels in $S$ and all
the cutoffs in the cover. At this rank form a label with
children $S$, indexing them by a subset of $\mathbb R$. It
satisfies both admission conditions.

*From a support to a cover.* For an admitted label $a$, the
cover of $S(a)$ comes from its admission test. All children
are admitted and there are at most $\mathfrak c$ of them.

*The ideal property.* A countable set of admitted labels
serves as its own sparsity test everywhere, so one cutoff above
all its ranks suffices. Subsets inherit covers. One may even
delete any children of a label and retain its rank and admission.
For a countable union use the union of the covers. This is still
countable, and the bound $\mathfrak c$ on the size of the
union is preserved. $\blacksquare$
