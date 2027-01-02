---
name: 'Reading disjoint sets on the grid using only even digits'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.disjoint_reading
---
## Statement

Suppose $D\subseteq\mathcal P(\mathbb N)$ is
[arithmetically closed](transversal-directed-events.md)
and [reads $\mathcal P(\mathbb N)$](transversal-reading-codes.md).
Let $(S_r)_{r\in\mathbb N}$ be pairwise disjoint subsets of
$\mathbb N^2$.

There are a sequence $z\in\Omega=2^{\mathbb N}$ passing the tests
from $D$ and a [family of clopen events coded in $D$](transversal-reading-levels.md)
$(U_{r,d})_{r\in\mathbb N,\,d\in\mathbb N^2}$ such that

* membership in each $U_{r,d}$ depends only on the even digits,
* for each $d$ the events $U_{r,d}$ are pairwise disjoint as $r$
  varies, and
* for every $r,d$, we have $d\in S_r$ if and only if $z\in U_{r,d}$.

## Proof

*Reading all memberships at once.* Use the
[pairing of natural numbers](transversal-directed-events.md)
to assign a distinct code $i(r,d)$ to each pair of a label $r$
and a point $d$. Read the set
$$
 X=\{i(r,d)\mid r\in\mathbb N,\ d\in S_r\}
$$
by one $z$ passing the tests and one family of word sets $H_i$
as in the definition of reading. Let $V_{r,d}$ be the event that
the even digits start with a word in $H_{i(r,d)}$. Thus
$z\in V_{r,d}$ exactly when $d\in S_r$.

The words at this index have a common length $l$, so the first
$2l$ digits suffice to decide membership in $V_{r,d}$. For a
word continued by zeros the test asks whether some word in the
coded set agrees with its even digits. This is arithmetic in the
code of $H$, so the family $(V_{r,d})$ is coded in $D$.

*Making the events disjoint for all sequences.* Put
$$
 U_{r,d}=V_{r,d}\setminus\bigcup_{j<r}V_{j,d}.
$$
These finite operations preserve dependence on the even digits
and finite determination. Testing membership on words continued
by zeros uses only a bounded quantifier over $j$ and the code
of $V$. The events are disjoint at each $d$, and at $z$ no
membership is lost because the sets $S_r$ are disjoint.
$\blacksquare$
