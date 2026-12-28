---
value: false
status: lean
lean: TopologyByExample.GolombSheets.extension_not_countablyTight
---
## Proof

As in the [star selection argument](strongly-star-lindelof.md), let
$(U_n)$ be a locally finite sequence of nonempty open sets in the Golomb
space and let $p$ be the projection from the joined sheets. For each
$n$ and countable set $C$ of sheets put
$$
T(n,C)=\bigcup_{i\notin C} O_i \ \cap\
p^{-1}\left(\bigcup_{k\ge n}U_k\right).
$$
These sets are nonempty and open, and each finite intersection contains
one of them. Just take the largest index $n$ and the union of the
excluded sets of sheets.

By [quasi-H-closedness](../../theorems/katetov-extension-quasi-h-closed.md)
there is a common point $q$ of their closures. Otherwise the complements
of the closures would form an open cover with no finite dense union.
Local finiteness on the original space forces $q$ to be an added point.

For every countable $C$ the open trace $q$ contains
$\bigcup_{i\notin C} O_i$, since its exterior would give a neighbourhood
of $q$ missing $T(0,C)$. Hence any countable subset of $T(0,\varnothing)$
can be avoided by a neighbourhood of $q$, by excluding the countably
many sheets it uses. Yet $q$ is in the closure of $T(0,\varnothing)$.
$\blacksquare$
