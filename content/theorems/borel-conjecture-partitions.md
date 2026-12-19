---
name: Borel’s conjecture in terms of nested finite partitions
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borelSequences_iff_borelConjecture
---
## Statement

[Borel’s conjecture](../axioms/borel-conjecture.md) is equivalent to the
following assertion. Suppose $x_\alpha\in\mathbb N^{\mathbb N}$ for
$\alpha<\omega_1$, with $x_\alpha(i)\le i$. The partitions by the value
at $i$ refine one another, so equality at $j$ implies equality at each
$i\le j$.

Suppose also that for every $f:\mathbb N\to\mathbb N$ there are two
sequences $g,h$ of natural numbers such that for each $\alpha$
$$
  x_\alpha(f(n))\in\{g(n),h(n)\}
  \quad\text{for infinitely many }n.
$$
Then two distinct indices have identical sequences.

## Proof

Assume Borel’s conjecture. The compact product
$\prod_i\{0,\ldots,i\}$ embeds in the Cantor set by coding each sequence
by its graph. Fix any positive radii $r_k$. By uniform continuity, for
each $n$ there is an $f(n)$ such that agreement through $f(n)$ places
two images at distance less than both $r_{2n}$ and $r_{2n+1}$.
On our family it suffices to agree at $f(n)$ alone.

For each of the two guesses at $n$ whose label is attained, centre its
ball at the image of a sequence attaining it. Unused
balls can be placed arbitrarily. These balls cover the images, which
therefore form a set of strong measure zero. It is countable, so
some sequence repeats.

Conversely, if an uncountable set has strong measure zero, so does
some uncountable part in a unit interval. Translate this part into
$[0,1]$ and choose $\aleph_1$ distinct points $t_\alpha$. For $i>0$
let $m_i$ be the largest power of two at most $i$, and put $m_0=0$.
The labels $x_\alpha(i)=\lfloor m_i t_\alpha\rfloor$ give nested
partitions and distinguish the points.

Given $f$, use the [repeated cover lemma](strong-measure-zero-repeated-cover.md)
with radii $1/(4(m_{f(n)}+1))$. The $n$th ball meets at most two
cells at level $f(n)$. Their labels give the required guesses, contradicting
the assertion about nested partitions. $\blacksquare$
