---
name: Finite row complements give a k-Lindelöf space exactly when all rows are countable and countably many are infinite
kind: general
concerns:
  properties: [k-lindelof, compact, countable]
status: lean
lean: TopologyByExample.FiniteRows.Rows.kLindelof_iff
---
## Statement

A space with the [topology of finite row complements](finite-row-complements.md)
is [k-Lindelöf](../properties/k-lindelof.md) if and only if all rows
are countable and only countably many of them are infinite.

## Proof

Suppose first that $X$ is k-Lindelöf. For an infinite row $R$,
the open sets meeting $R$ in finitely many points form a k-cover.
Indeed, every compact $K$ meets $R$ in finitely many points, and
$X\setminus(R\setminus K)$ is one of these open sets containing $K$.
A countable k-subcover covers all singletons, so $R$ is countable.

Choose an injective sequence in each infinite row. All tails are
closed. The [compactness criterion](finite-row-complements.md)
ensures each sequence escapes all compact sets and the union of
arbitrary finite selections from the sequences is compact.
The [simultaneous selection obstruction](k-lindelof-finite-selections.md)
makes the family countable.

Conversely, let $A$ be the countable union of all infinite rows, so $A$
is countable, and let $B=X\setminus A$. The set $B$ is compact.
Given a k-cover, consider every finite family $J$ of infinite rows and
every finite $F\subseteq A$. If possible retain one member of the cover
which contains $F$ and misses points only from rows in $J$.
There are at most countably many choices.

For a compact $K$ choose a cover member containing $K\cup B$ and at
least one point. This is possible by adjoining a singleton, and the
empty space has no k-cover of proper open sets. Let $J$ consist of
the finitely many rows from which this member misses a point. All
are infinite, and $F=K\cap\bigcup J$ is finite. The representative
retained for $(J,F)$ contains all of $K$. $\blacksquare$
