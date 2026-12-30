---
name: 'The k-Menger principle forces hemicompactness for finite row complements'
kind: general
concerns:
  properties: [k-menger, hemicompact, k-lindelof]
status: lean
lean: TopologyByExample.FiniteRows.Rows.hemi_of_kMenger
---
## Statement

A [k-Menger](../properties/k-menger.md) space with the
[topology of finite row complements](finite-row-complements.md)
is [hemicompact](../properties/hemicompact.md).

## Proof

By [k-Lindelöfness](k-menger-implies-k-lindelof.md)
and its [row criterion](finite-row-k-lindelof.md), every row is
countable. If infinitely many rows are infinite, choose countably
many of these and an injective sequence in each. The tails are
closed. Each sequence escapes every compact set, and arbitrary
finite selections from each of the sequences have compact union.
This [contradicts the k-Menger principle](k-menger-finite-selections.md).

Let $A$ be the union of the finitely many infinite rows.
It is countable. The sets $(X\setminus A)\cup F$ with $F\subseteq A$
finite form a countable family of compact sets. Every compact $K$
is contained in the member corresponding to $F=K\cap A$. $\blacksquare$
