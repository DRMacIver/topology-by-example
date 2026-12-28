---
name: The size of a symmetrizable space with a small base
kind: general
concerns:
  properties:
  - symmetrizable
  - cardinality-at-most-c
  - weight-at-most-c
status: lean
lean: TopologyByExample.Develop.cardinal_le_continuum_of_small_basis
---
## Statement

A [symmetrizable](../properties/symmetrizable.md) space with a basis of
cardinality at most $\aleph_1$ has cardinality at most $\mathfrak c$.

## Proof

Write $B_n(x)$ for decreasing symmetric balls that test openness and separate
points. Fix $n$ and consider a well-ordered family of points $y_\alpha$ with
open sets $U_\alpha$ such that $B_n(y_\alpha)\subseteq U_\alpha$ and
$y_\beta\notin U_\alpha$ whenever $\alpha<\beta$. The set of points
$y_\alpha$ is closed. Indeed, for $z$ outside this set, symmetry excludes
from $B_n(z)$ every $y_\alpha$ for which $z\notin U_\alpha$. If some
$U_\alpha$ contains $z$, take the first one. A sufficiently small ball at
$z$ lies in this open set and avoids $y_\alpha$, so it misses the entire
family. This proves openness of the complement.

Suppose the space has more than continuum many points. Some point $x$
cannot be singled out by its membership in countably many basic open
sets. Otherwise each point could be encoded by a sequence of basic sets
and a sequence of binary answers, giving at most $\mathfrak c$ points.

For any countable list of basic sets choose $y\ne x$ agreeing with $x$
on the entire list. By [the $T_1$ property](symmetrizable-implies-t1.md)
there is a basic open $U$ containing $y$ and missing $x$, and some ball
$B_n(y)$ lies in $U$. One can fix $n$ in advance and
still make these choices for every countable list. Otherwise the union
of one failing list for each $n$ would fail at all levels.

Enumerate the basis in order type $\omega_1$, allowing repetitions.
At stage $\alpha$ choose $y_\alpha$ and $U_\alpha$ as above, requiring
agreement with $x$ on the current basic set and on all earlier $U_\beta$.
The resulting family is closed by the first paragraph. It omits $x$ but
meets every basic neighbourhood of $x$, a contradiction. $\blacksquare$
