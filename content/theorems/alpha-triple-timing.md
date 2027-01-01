---
name: 'One matrix attains every compatible timing rule'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Triple.Built.optimal
---
## Statement

Let $B\subseteq H\subseteq T$ be ideals containing every finite
set. Suppose a matrix has the [three bounds](alpha-triple-construction.md)
for a free P-point ultrafilter $p$, with the allowed sets as its
bounding ideal. Assume the matrix has [$\alpha_4$](../properties/alpha-4.md)
and satisfies both the cofinite amalgamation and the hit requirement
on the linked page.

Then the corner displays [$(B,H,T)$](alpha-triple-tests.md).
It has $\alpha_4$ whenever $T$ is tall, and the following hold for
every family $P\subseteq\mathcal P(\mathbb N)$.

1. If $P$ contains a finite set or both $H$ is full and $B$ admits
   disjoint subunions for $P$, then the
   [tail rule](alpha-triple-tails.md) for $P$ holds.
2. If $H,T$ pass the mixed test for $P$, then the
   [infinite-intersection rule](alpha-triple-infinite.md) for $P$ holds.

## Proof

The assertion on the three ideals is the computation for the
standard fibres in the linked matrix construction. The matrix
has $\alpha_4$ by hypothesis. If $P$ has a finite member, both
rules hold in every space by taking finitely many whole rows.

For any remaining $P$, let $s_n$ be converging rows. It suffices
to find an allowed set meeting the requested conditions. By the
same computation one can pass to a converging set losing only
finitely many points per row.

Write $s_{ni}=\{j:(i,j)\in s_n\}$. Call subsets of $\mathbb N$
outside the chosen [ultrafilter](../glossary/filter-and-ultrafilter.md) $p$
*small*. Countably many small sets can be almost contained in one
small set by applying the P-point property to their complements.

*Tail selection.* Suppose $H$ is full, so $T$ is also full. For
disjoint rows, the sets
$$
 a_n=\{i:s_{ni}\in p\}
$$
are disjoint members of $B$, since disjoint sections cannot both
belong to $p$. Choose $E\in P$ with $W=\bigcup_{n\in E}a_n\in B$.
Over $i\in W$ retain the entire fibre. Over each $i\notin W$
choose a small set $C_i$ almost containing $s_{ni}$ for every
$n\in E$. Enlarge it by the finitely many $s_{ni}$ with $n\in E$
and $n\le i$. It remains small.

The resulting set is allowed by the bound $W\in B$. For $n\in E$
it can miss points of $s_n$ only over $i<n$, with finitely many
exceptions in each of these sections.

*Infinite intersections.* Put $b_n=\{i:s_{ni}\ne\emptyset\}\in T$.
When $b_n$ is finite choose $g(n)$ with $s_{n,g(n)}$ infinite.
Otherwise put $g(n)=0$. Let $M\in H$, $L\in T$ and $E\in P$
witness the mixed test.

For each $i\in M$ choose a small set $C_i$ meeting every infinite
$s_{ni}$ infinitely. Indeed, take an infinite small subset of
each infinite section by splitting it into two infinite parts,
then almost contain all the chosen subsets in a small set. The
set with sections $C_i$ on $M$ and empty elsewhere is allowed.
It handles every $n\in E$ with $b_n$ finite.

For each $i\in L$ retain a point of $s_n$ over $i$ for each
$n\le i$ with $i\in b_n$. This second set has finite sections,
so is allowed by $L\in T$. If $b_n\cap L$ is infinite, infinitely
many of its labels are at least $n$. Thus the second set handles
all remaining $n\in E$. The union is allowed and meets every
required row infinitely. $\blacksquare$

## Necessity at an arbitrary point

Both implications reverse at any point displaying $(B,H,T)$.
The infinite-intersection rule implies the mixed test, and the
tail rule gives the disjoint subunion condition by the linked
criteria. If $P$ has no finite member, the tail rule also implies
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and hence fullness
of $H$ by the [five tests](alpha-triple-tests.md).
$\blacksquare$
