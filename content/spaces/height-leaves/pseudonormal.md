---
value: true
status: lean
lean: instance
---
Each countable closed set $F$ in $X$ lies in a countable clopen
set. Indeed, take a [partitioner](../luzin-traces/pseudonormal.md)
$S\subseteq\mathbb N$ for the countable set of tips in $F$. Thus
$S$ almost contains their traces and meets every other trace in
a finite set. Adjoining $F\cap\mathbb N$ to $S$ preserves these
properties, since a tip outside $F$ has a neighbourhood missing
$F$. Hence $F\cup S$ is clopen and countable.

The [product criterion](../../theorems/product-pseudonormal-countable-clopen-neighbourhoods.md)
now gives pseudonormality of $X\times\mathbb R$, since $X$ is
locally compact Hausdorff. Two disjoint closed sets in $Y$, one
countable, have disjoint closed preimages under $q$, one countable
by finiteness of the fibres. Separate the preimages by disjoint
open sets $U,V$ and use [$U^\#,V^\#$](t0.md) in $Y$.

Finally the enlarged space is a closed subspace of the
[pseudonormal private extension](../../theorems/private-extension-pseudonormal.md)
of $Y$, obtained by deleting unwanted isolated leaves.
Pseudonormality passes to this closed subspace. $\blacksquare$
