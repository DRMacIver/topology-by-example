---
name: Collapsing a nowhere dense P-set of the remainder
kind: general
status: lean
axioms: [ch]
lean: TopologyByExample.ClosedSetCollapse.exists_homeomorph_remainder
references:
  - {source: van-mill-1986-puncture, locator: 'Example 1, pp. 82–83'}
concerns:
  spaces: [stone-cech-remainder]
---
## Statement

A subset $F$ of a space is a **P-set** if every countable intersection of
neighbourhoods of $F$ is again a neighbourhood of $F$.

Assume the continuum hypothesis. Let $F$ be a nonempty closed nowhere dense
P-set of $\mathbb N^*$. The one-point compactification
$$Q=\bigl(\mathbb N^*\setminus F\bigr)\cup\{\infty\}$$
is homeomorphic to $\mathbb N^*$, and $\infty$ is a
[P-point](ch-p-point-homogeneity.md) of $Q$.
Equivalently, one may collapse all of $F$ to one point: the homeomorphism
between these two descriptions sends the quotient class of each
$x\in F$ to $\infty$ and fixes each point outside $F$.

## Proof

Write $r:\mathbb N^*\to Q$ for the map collapsing $F$ to $\infty$.
It is continuous: away from infinity this follows from the open subspace
topology, and a neighbourhood of infinity has compact complement in
$\mathbb N^*\setminus F$, hence closed complement in $\mathbb N^*$.
The map is onto and closed. The fibre over $\infty$ is $F$, and every
other fibre is a singleton.
This also identifies $Q$ with the quotient collapsing $F$.

For a closed continuous map, the inverse image of the neighbourhood
filter of a point is the neighbourhood filter of its fibre. Indeed, an
open set containing the fibre contains the inverse image of a
neighbourhood of the point: remove the closed image of its complement.
Applying this observation to $r$ shows that $\infty$ is a P-point.

The space $Q$ is compact Hausdorff and zero-dimensional, since it is the
one-point compactification of a locally compact zero-dimensional space.
We verify the conditions for the clopen construction in the
[Parovičenko characterization](parovicenko-characterization.md).

First consider two disjoint countable unions of clopens of $Q$.
Their inverse images have a clopen separator $C$ in $\mathbb N^*$.
If either union contains $\infty$, the separator contains all of $F$
or avoids all of $F$, respectively, and descends to a clopen separator
in $Q$.
If neither union contains $\infty$, the P-set property gives a
neighbourhood of $F$ avoiding both inverse-image unions. Compactness
and zero-dimensionality give a clopen neighbourhood $W$ of $F$ inside
that neighbourhood. Replace $C$ by $C\setminus W$. This still separates
the two unions and now avoids $F$, so it too descends to $Q$.

Next let $G$ be a nonempty G-delta of $Q$. Its inverse image is a
nonempty G-delta in $\mathbb N^*$, with infinite interior. Since $F$
has empty interior, that interior meets $\mathbb N^*\setminus F$.
The complement is an open subspace of both $\mathbb N^*$ and $Q$;
its infinite-interior property therefore gives infinitely many interior
points of $G$ in $Q$.

Finally, pullback under $r$ injects the clopens of $Q$ into those of
$\mathbb N^*$. The latter has at most $\mathfrak c$ clopens: every
clopen is a finite union from a base of size $\mathfrak c$.
Since all clopens form a base of $Q$, its weight is at most
$\mathfrak c$. Under CH, the clopen reconstruction theorem now gives
$Q\cong\mathbb N^*$.
$\blacksquare$
