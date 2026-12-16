---
name: Simultaneous separation from images of a free ultrafilter
kind: general
concerns: {properties: [countable-endomorphisms]}
status: lean
lean: TopologyByExample.FewMapsLimits.simultaneous
---
## Statement

There is a sequence $(u_i)_{i\in\mathbb N}$ of free ultrafilters on a
countably infinite set $D$ with the following property. For every $i$
and every $g:D\to D$, there is a single set $B$ belonging to all the
$u_j$ with $j\ne i$ such that $g^{-1}(B)\notin u_i$.

On the [alphabet with rows and tags](../spaces/kannan-rajagopalan-hart/index.md)
we may take each $u_i$ to contain every set that includes all but
finitely many tag-zero letters in each sufficiently late row.

## Proof

Use the [independent tests on letters](../spaces/kannan-rajagopalan-hart/index.md)
from the Kannan–Rajagopalan–Hart construction. Recall that a letter
carries, among other coordinates, a finite set $F\subseteq\mathbb N$
and a finite family $H$ of finite subsets of $\mathbb N$. The test indexed by
$R\subseteq\mathbb N$ asks whether $R\cap F\in H$. Finite patterns
occur infinitely often in every row among letters of tag zero.
Indeed, take $F$ separating the sets in the pattern and choose $H$
accordingly, leaving the spare integer coordinate free.

Start each filter with the sets containing all but finitely many
tag-zero letters in every sufficiently late row. Keep a common
reserve of unused tests. Every member of every filter must realise
each finite pattern on the reserve. A filter can decide any set $A$
at a cost of finitely many tests. If adjoining $A$ fails, some filter
member misses $A$ on a finite pattern. Retire the tests in this
pattern and adjoin $D\setminus A$. To verify the reserve condition,
combine each remaining pattern with the retired one and intersect
the filter member in question with the witness to failure.

Process all pairs $(i,g)$ in the initial ordinal of the continuum.
At a step choose an unused test and let $E$ be its truth set. Decide
$g^{-1}(E)$ in filter $i$ as above. If the decision was positive
put $B=D\setminus E$, and otherwise put $B=E$. Adjoin $B$ to *all*
other filters. This costs just the chosen test there, since remaining
patterns can be combined with its prescribed value. Retire all tests
spent at this step in every filter.

At limits take unions. Before any step fewer than continuum many
tests have been spent. Extend the final filters to ultrafilters.
They are free by the initial row condition and each decision persists.
$\blacksquare$
