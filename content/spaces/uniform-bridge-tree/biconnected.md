---
value: true
status: lean
lean: instance
---
## Proof

*Connectedness.* More generally, let $S$ contain all the children of each of
its vertices and suppose $\{i:a_i\in S\}$ is large. If $V$ is a nonempty
clopen subset of $S$, pick $w\in V$ and write $V=S\cap U$ with $U$ open
in $X$. For a large set of $i$ both $a_i\in S$ and $r_{w,i}(p)\in U$.
For each such $i$ the whole copy lies in $S$. The inverse image of $V$
in it is clopen and contains $p$, so it
[contains $q$ on the same leg](../punctured-knaster-kuratowski-fan/results/quasi-components.md).
Thus $V$ contains $a_i$ for a large set of $i$. The complement of $V$ in
$S$ must be empty, since two large sets intersect. This proves connectedness
of $S$, in particular of $X$.

*Every connected subset with two distinct points contains a large set of
apexes.* For a large $D\subseteq I$ delete the apexes $a_i$ with $i\in D$.
We show that every connected subset of the remaining open subspace has at
most one point.

Assign values in $Z$ to all vertices, starting with arbitrary values at the
apexes. In each copy indexed by $i\in D$ give every child the value of its
parent. In each other copy use any continuous map $Z\to Z$ taking $q$ to
the value of $a_i$. The resulting map on the remaining subspace is continuous.
Indeed, for any open set in $Z$ its inverse image there pulls back to an open set
on each full copy, and to $\varnothing$ or $Z\setminus\{q\}$ on each copy missing
its apex. At each vertex in the inverse image the feet for $i\in D$ also belong
to it.

Two surviving apexes can be distinguished by assigning them $p$ and $q$ and
using constant maps on the full copies. For any other pair choose a child of
greatest depth among the two points, say $r_{w,j}(z)$ with $z\ne q$.
Replace $D$ by $D\setminus\{j\}$, still large, so that the copy at $(w,j)$
is full in this possibly larger subspace. Assign $q$ to all apexes and use
the identity on this copy and the constant $q$ on every other full copy.
Among points of at most the chosen depth, only children in this particular
copy can have value different from $q$, and their values distinguish them
from one another. This separates the chosen pair by a continuous map into
the [totally disconnected space $Z$](../punctured-knaster-kuratowski-fan/totally-disconnected.md).

If the apex indices in a connected subset with two distinct points were
not large, their complement would be large, contrary to the preceding
argument. Thus any two such subsets meet at an apex, ruling out a partition
into two of them. $\blacksquare$
