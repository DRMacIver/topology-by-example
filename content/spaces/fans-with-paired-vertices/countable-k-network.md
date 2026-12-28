---
value: true
status: lean
lean: TopologyByExample.PairedFans.countableKNetwork
---
Use the countable family consisting of the following sets.

* All singletons and all the basic neighbourhoods of $p$.
* Each set $\{b_n\}\cup\{c_{n,i,j}:\max(i,j)\ge k\}$, with
  or without $a_n$ adjoined.
* Each set $\{a_n\}\cup\{c_{n,i,j}:i<r,\ j\ge k\}$.

Let $K$ be compact and $U$ an open set containing it. We show
that each point of $K$ has a relative neighbourhood in $K$
contained in a family member lying in $U$. This suffices by
compactness. For leaves, $p$ and vertices $b_n$ use their
ordinary neighbourhood bases. For $a_n\in K$ with $b_n\in U$,
use a neighbourhood of the pair.

Suppose now that $a_n\in K$ and $b_n\notin U$. In each row $i$
of block $n$ choose a leaf $c_{n,i,j_i}$ in $K$ if possible,
and any leaf otherwise. The [increasing cover](countable-type.md)
deleting $b_n$ and $c_{n,i,j_i}$ for $i\ge r$ shows that for some
$r$ none of the deleted leaves belongs to $K$. Thus $K$ meets
only rows $i<r$ in that block.

Take $k$ large enough that $U$ contains $c_{n,i,j}$ for all
$i<r$ and $j\ge k$. The corresponding set in the last family
contains the trace on $K$ of the basic neighbourhood of $a_n$
with constant bound $k$. $\blacksquare$
