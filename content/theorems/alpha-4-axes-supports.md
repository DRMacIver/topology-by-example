---
name: 'Almost disjoint supports for countably many matrices'
kind: general
concerns:
  properties: [alpha-4, strongly-frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Axes.exists_complete
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Write $D=\mathbb N^2$, $o=(0,0)$ and $R_n=\{n\}\times\mathbb N$.
A set is *row-finite* if it meets every $R_n$ finitely.
There is a family of row-finite sets $P_{aj}\subseteq D$ indexed by
$a\in\mathbb N$ and $j\in J$ for some set $J$. Call these sets
*supports* and $a$ the *height* of $P_{aj}$. They have three properties.

1. Supports with distinct indices meet finitely.
2. For each row-finite set $A$, either some finite union of supports
   contains all but finitely many points of $A$ or some support of
   height zero meets $A$ infinitely.
3. The selection property below holds.

*Selection property.* Consider a target $x$ and candidates $s_{nm}$,
$n,m\in\mathbb N$, in $D^{\mathbb N\times\mathbb N}$. Call $b$ the
*side* of coordinate $(k,b)$. A request there specifies a singleton
or a support of height less than $b$. A tuple $y$ meets the request
for $C$ at $(k,b)$ if
$$
 y(k,b)=x(k,b) \qquad\text{or}\qquad
 x(k,b)=o\ \text{ and }\ y(k,b)\notin C.
$$
Suppose that for each $n$ every finite list of requests is met by
some $s_{nm}$.

Then for some $j\in J$ we can select $y_r=s_{n_r m_r}$ with $n_r$
strictly increasing so that every singleton request is eventually
met, and at each coordinate $(k,b)$ one of the following holds.

* The values $y_r(k,b)$ eventually lie in a fixed finite set, a fixed
  row, or a fixed support of height at least $b$.
* The values $y_r(k,b)$ are eventually different from $o$, and for
  every $a$ the values $y_{\langle a,t\rangle}(k,b)$ belong to
  $P_{aj}$ for all sufficiently large $t$.

Here $(a,t)\mapsto\langle a,t\rangle$ is a pairing of natural numbers,
enumerating pairs in order of increasing $\max(a,t)$.

## Proof

Take $J$ to be the initial ordinal of cardinality $\mathfrak c$.
Enumerate in $J$ all subsets of $D$ and all pairs consisting of a
target and an array of candidates. There are only $\mathfrak c$
tasks since each is coded by countably many natural numbers.
At stage $j$ choose one support of each height, allowing empty sets.
The earlier supports number fewer than $\mathfrak c=\mathfrak p$.

*Subsets.* If the task is a row-finite $A$ and each finite union of
earlier supports leaves infinitely many points of $A$, choose an
infinite subset of $A$ meeting each earlier support finitely.
Indeed, the complements in $A$ of the earlier supports have the strong
finite intersection property, so have an infinite pseudo-intersection
inside $A$. If there are no earlier supports take $A$ itself. Use
this subset as $P_{0j}$. Set all unassigned supports at this stage
to $\varnothing$. This gives condition 2.

*Arrays.* Test feasibility using the earlier supports. If this
fails take all $P_{aj}$ empty. Otherwise use the method of the
[disjoint block lemma](alpha-4-incompatible-blocks.md). Take an
ultrafilter on $(n,m)$ containing every tail $n\ge l$ and, for
each request, the indices meeting that request. The finite
feasibility assumption allows this.

At coordinate $(k,b)$ call the coordinate old if its value lies in
a fixed row, the target singleton or a support of height at least
$b$ on a member of the ultrafilter. Choose one such set at each
old coordinate. At any other coordinate the value avoids each given
row or earlier support on a member of the ultrafilter. For supports
of height below $b$ this follows by intersecting their request with
the condition that the value differ from the target.

As in the block lemma, use $\mathfrak p$ on triples $(n,m,l)$ to
obtain a sequence with $n,l\to\infty$ meeting the following
requirements eventually. Consider the coordinates with $k,b\le l$.
At all these coordinates meet the request for each specified
singleton. At the old ones require membership in the chosen set,
and at the others avoid each specified row or earlier support.
There are fewer than $\mathfrak p$ requirements. Any finite list
can be met by fixing $l$ large enough and using the ultrafilter
for the resulting finitely many coordinate conditions.

Let $G_r$ be the finite set of values taken at the coordinates
under consideration that are not old, for the $r$th triple. Each
row and each earlier support eventually misses $G_r$. In particular
each such coordinate eventually avoids $o$. Thin so the $n_r$
increase strictly and the $G_r$ are disjoint, which is possible
since the union of finitely many earlier $G_r$ lies in finitely
many rows. With the new indexing set
$$
 P_{aj}=\bigcup_t G_{\langle a,t\rangle}.
$$
These supports are disjoint, row-finite and meet each earlier support
finitely. Every coordinate eventually lies within the cutoff.
The selected candidates therefore satisfy one of the alternatives
in condition 3 at each coordinate. The first alternative uses a set
that remains available at all later stages. Any array feasible for
the final supports was feasible at its own stage, proving condition 3.
$\blacksquare$
