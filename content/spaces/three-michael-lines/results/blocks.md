---
name: Choosing the disjoint sets of real numbers
status: lean
lean: TopologyByExample.PowerThreshold.exists_blocks
order: 1
references:
  - {source: okunev-tamano-1996, locator: 'Theorem 1.5', note: 'Disjoint sets for Michael lines with Lindelöf powers. The theorem numbers have not been checked against the paper.'}
---
## Statement

For every countable label set $J$ there are pairwise disjoint sets
$E_i\subseteq\mathbb R$ indexed by $i\in J$ such that each $E_i^n$
meets every fat closed subset of $\mathbb R^n$, for all finite $n$.

## Proof

It suffices to consider nonempty $J$. There are at most $\mathfrak c$
closed subsets of each $\mathbb R^n$, since the complement of each
is a union of members of a countable base. Well order all triples
$(i,n,F)$ with $F$ fat and closed in $\mathbb R^n$ in order type at
most the initial ordinal of cardinality $\mathfrak c$.

At each stage fewer than $\mathfrak c$ real numbers have been used,
since each earlier stage used only finitely many. Take a tuple of
$F$ avoiding them in all coordinates, and put all its coordinates
into $E_i$. No coordinate is ever assigned to a second label, and
every required intersection has its witness. $\blacksquare$
