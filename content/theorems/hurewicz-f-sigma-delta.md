---
name: 'A Hurewicz set with no sigma-compact hull inside an F-sigma-delta set'
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_hurewicz_no_sigmaCompact_between
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Problem 2.3 and Update 1
    note: 'The update records a counterexample under $\mathfrak b=\mathfrak d$. The argument here uses no such assumption.'
---
## Statement

There are $H\subseteq B\subseteq\mathbb R$ such that $H$ and all
its finite powers are [Hurewicz](selection-principles.md), $B$
is a countable intersection of countable unions of compact sets,
and there is no $\sigma$-compact $F$ with $H\subseteq F\subseteq B$.
In particular $B$ is Borel. This differs from the
[$G_\delta$ case](hurewicz-g-delta-hulls.md).

## Proof

Work first in $2^{\mathbb N}$, identifying a point with its set
of occupied positions. Partition $\mathbb N$ into infinite sets
$R_0,R_1,\ldots$ and put
$$
 B=\{x:(\forall i)\ x\cap R_i\text{ is finite}\}.
$$
For each $i$ the condition that no position of $R_i$ beyond
a given bound is occupied is closed, hence compact. Thus $B$
has the required form.

Fix a [bounding scale](bounding-scales.md)
$(f_\alpha)_{\alpha<\mathfrak b}$ of strictly increasing functions.
For each $\alpha$ label the positions by ordinals below $\mathfrak b$.
When $\alpha$ is countable require every ordinal below $\alpha$ to occur
arbitrarily far out in each $R_i$. Let $K_\alpha$ be the family
of sets satisfying both rules below with this labelling.

* Within each $R_i$, the labels of occupied positions decrease strictly.
* The $j$-th occupied position, numbered from zero across all the
  $R_i$ together, is at least $f_\alpha(j)$.

Violations have finite witnesses, so $K_\alpha$ is compact.
Well-foundedness gives $K_\alpha\subseteq B$. Let
$H=[\mathbb N]^{<\omega}\cup\bigcup_{\alpha<\mathfrak b}K_\alpha$.

**Finite powers.** We bound each continuous map from $H^m$ to
Baire space by induction on $m$. Replace each output by its running
maximum. By the [finite-support argument](bounding-scale-hurewicz-powers.md)
there is $g$ such that the value at $n$ is at most $g(n)$ whenever
each input has at most $n$ occupied positions below $g(n)$. Indeed
the tuples of sets of size at most $n$ form a compact set. Finitely
many basic neighbourhoods bound that coordinate there, and one
can take $g(n)$ above the bound and all positions tested.

Take $\alpha$ with $f_\alpha(n)>g(n)$ on an infinite set $I$.
For any tuple of finite sets and members of the $K_\beta$ with
$\beta\geq\alpha$, the sparsity test holds eventually along $I$.
By monotonicity, using the next member of $I$ at each index
gives a common eventual bound.

The remaining tuples have a coordinate in an earlier $K_\beta$.
Fix the coordinate and $\beta$. Taking coordinatewise maxima
over this compact factor gives a continuous Baire-valued map of
the other $m-1$ variables. For each coordinate, finitely many
rectangles suffice locally to preserve the maximum. Apply induction,
starting with the singleton zeroth power. Fewer than $\mathfrak b$
bounds arise, so they have a common eventual bound. The
[continuous image criterion](selection-continuous-images.md)
gives Hurewicz for every finite power.

**Escaping compact sets.** Given compact $C_i\subseteq B$, consider
all pairs $(i,E)$ with $E\subseteq R_i$ finite. Whenever $E$ lies
in some member of $C_i$, put each one-point extension of $E$ in
that row before $E$. This relation is well founded. An infinite
descending chain would give nested nonempty closed subsets of
$C_i$ requiring ever more occupied positions in $R_i$. A common
member would contradict its membership in $B$. Rank the pairs
by countable ordinals, with extensions as above of strictly smaller
rank. Choose a countable $\alpha$ greater than every rank.

Build a set in $K_\alpha$ one row at a time. In row $i$ begin with
$E=\varnothing$. While some member of $C_i$ contains $E$, append
a position in $R_i$ labelled by the rank of $(i,E)$, beyond all
previous choices and at least $f_\alpha(j)$ where $j$ positions
have so far been chosen. There is always such a position. Ranks
strictly decrease, so each row terminates with a finite pattern
excluded by $C_i$. The resulting member of $H$ misses every $C_i$.

Embedding the Cantor space in $\mathbb R$ preserves the compact
pieces and the selection properties. An intermediate
$\sigma$-compact set would pull back to one in $B$, which the
construction excludes. $\blacksquare$
