---
name: 'Weight for unrestricted deletions'
order: 24
status: lean
lean: TopologyByExample.ThinDeletion.weight_full
when: [polish, uncountable, continuum-bound]
---
## Statement

If $X$ is uncountable Polish and $\kappa\ge\mathfrak c$,
then $X_\kappa$ has weight $\mathfrak c$.

## Proof

Every deletion is contained in an originally closed nowhere
dense set, namely its closure in $X$. These closures are
allowed by [cardinality](../values/cardinality-c.md).
They number at most $\mathfrak c$, since a countable base
determines all open sets and their complements. Use the
[cofinal family bound](weight.md) and the
[discrete subspace of size continuum](covering.md) for
the matching lower bound. $\blacksquare$
