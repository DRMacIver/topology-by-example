---
name: Closed tests for compact bounds of continuous images
kind: general
concerns:
  properties: [t2, strategically-k-menger, locally-compact, countable-pi-weight]
status: lean
lean: TopologyByExample.CoverGames.Hausdorff.closed_tests
---
## Statement

Let $f\colon P\to X$ be continuous, where $P$ is locally compact
Hausdorff with [countable $\pi$-weight](../properties/countable-pi-weight.md)
and $X$ is Hausdorff and
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Call a subset of $X$ *bounded* if some compact set contains it.

There is a sequence of tests $W_h$, each given by a closed set
$W_h(n)\subseteq P^n$ for every $n\geq 0$, with two properties.

* For each compact $K\subseteq X$ some $W_h$ accepts every tuple
  from $f^{-1}(K)$.
* Suppose that for a fixed $h$ every finite subset of $A\subseteq P$
  is among the entries of some tuple in the interior of $W_h(n)$,
  allowing the length $n$ to vary. Then $f[A]$ is bounded.

## Proof

*Construction.* Take a countable $\pi$-base $\mathcal B$ of relatively
compact open sets in $P$. Indeed, keeping just the members of a
countable $\pi$-base with compact closure suffices, since inside any
nonempty open set there is a nonempty open set with compact closure
contained in it. Take the [closed tests](k-cover-obstacle-tests.md)
$D_h$ for the compact sets $f[\overline B]$, $B\in\mathcal B$.

From $P^n$ delete each open box $\prod_{i<n}B_i$ with
$B_i\in\mathcal B$ for which
$$
   D_h(n)\cap\prod_{i<n}f[\overline{B_i}]=\varnothing.
$$
Call the closed remainder $W_h(n)$. For compact $K$ use the test $D_h$
for all lists of sets meeting $K$. Each box containing a tuple
from $f^{-1}(K)$ gives such a list. No deleted box can contain
the tuple, proving the first property.

*Interior points.* Every tuple in the interior of $W_h(n)$ has its
coordinatewise image in $D_h(n)$. Otherwise continuity and closedness
give a nonempty open box in the interior on which every image fails.
In each factor choose a $\pi$-base member whose closure is still in
the factor. The resulting box would have been deleted.

Under the hypothesis on $A$, every sequence in $A$ thus has bounded
image. Indeed, take any initial segment and use an interior tuple
containing all its entries. By deleting, reordering and repeating
entries, the image of that segment passes $D_h$. The same test works
for every length.

*One bound for the whole image.* If $f[A]$ were unbounded, the open
sets missing at least one point of $f[A]$ would form a $k$-cover,
since singletons are closed. The space is
[$k$-Menger](strategically-k-menger-implies-k-menger.md), hence
[$k$-Lindelöf](k-menger-implies-k-lindelof.md). From a countable
$k$-subcover choose, for each member, a point of $A$ mapped outside it.
No compact set could contain the resulting image sequence, a
contradiction. $\blacksquare$
