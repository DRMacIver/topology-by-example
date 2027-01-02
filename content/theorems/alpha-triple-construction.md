---
name: 'Three simultaneous bounds in a converging matrix'
kind: general
concerns:
  properties: [alpha-4, countable, t2, almost-discrete, strongly-frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Triple.construct
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $B\subseteq H\subseteq T$ be ideals on $\mathbb N$ containing
all finite sets. Suppose $B$ is proper and $T$ is tall, so each
infinite set has an infinite subset in $T$.

On $D=\mathbb N^2$ write $R_i=\{i\}\times\mathbb N$ and
$A_i=\{j:(i,j)\in A\}$. For a
[free ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on
$\mathbb N$ call a set $A\subseteq D$ *allowed* if
$$
 \{i:A_i\in p\}\in B,\qquad
 \{i:A_i\text{ is infinite}\}\in H,\qquad
 \{i:A_i\ne\emptyset\}\in T.
$$

A free ultrafilter $p$ has the *P-point property* if each countable
family of its members has a pseudointersection in $p$, a member
almost contained in each of them.

There is such a $p$ with the P-point property and a
[matrix space](../families/power-alpha-matrices/index.md) on $D$
with the allowed sets as its bounding ideal. The space has
[$\alpha_4$](../properties/alpha-4.md). At its corner $o=(0,0)$
both of the following hold.

* For any [converging array](alpha-triple-tails.md) whose union
  is allowed, one converging set contains almost all of every row.
* For each $L\in T$, one converging set meets $R_i$ for every
  $i\in L$.

## Proof

*The ultrafilter.* Enumerate all subsets of $\mathbb N$ in order
type $\mathfrak c$. Build an almost decreasing sequence of infinite
sets. At each stage take an
infinite pseudointersection of the earlier sets by
$\mathfrak p=\mathfrak c$, then thin it inside the current subset
or its complement. At the first stage start with $\mathbb N$.
The sets almost containing some term form a free ultrafilter since
each subset was decided. Every countable set of stages is bounded
by [regularity of $\mathfrak p$](pseudo-intersection-number-regular.md),
giving the P-point property.

Equivalently, for each countable partition with no part in $p$,
some member of $p$ meets each part finitely. The pseudointersection
of the complements works. Conversely, for a sequence of members
of $p$, either the intersection belongs to $p$ or we can partition
$\mathbb N$ into the intersection and the sets of points omitted for
the first time at each stage. In the latter case, meeting each part
finitely gives the required pseudointersection. Indeed, the
complement of the $n$th member is contained in the union of the
parts first omitted at stages $0,\ldots,n$.

*The plan.* Allowed sets form an ideal containing all fibres.
For unions, use that if a union of two sets is in an ultrafilter,
one summand belongs to it. No allowed set contains almost all of
each fibre, since $B$ is proper.

From any sequence of infinite subsets of $D$ choose one fresh
point from each. If infinitely many chosen points lie in a single
fibre, keep those. Otherwise thin the first coordinates to an infinite
$T$-set using tallness, and keep the points over it. This gives an
allowed set meeting infinitely many inputs, the requirement for
$\alpha_4$.

*Prescribing hits.* Use the [matrix construction with extra selections](alpha-timing-matrix.md).
When the input sets are contained in distinct fibres whose labels
form a $T$-set, require a hit in every input. This remains possible
after deleting finitely many points from each input. One point per
input gives an allowed set since every section has at most one point.
In all other cases use the preceding thinning, choosing the fresh
points after the prescribed finite deletions. The construction gives
$\alpha_4$ and the first assertion. For infinite $L\in T$, enumerate
$L$ without repetitions and use the prescribed hits on the resulting
array of fibres. For finite $L$, take the finite union of the fibres.
This proves the second assertion. $\blacksquare$

## Reading the three ideals

Every converging set is allowed by the definition of a matrix space.
For any converging array $s$ and any allowed $A$ the rows
$(s_n\cap A)\cup R_0$ converge and their union is allowed.
The first assertion therefore gives a converging set containing
almost all of each $s_n\cap A$.

Consequently the standard fibres display the
[three row ideals](alpha-triple-tests.md) $B,H,T$. The bounds give
containment in these ideals, since every cofinite set belongs to $p$.
For the reverse inclusions, if $L\in B$ take $A$ to be the union of
the fibres with labels in $L$. If $L\in H$, take $A=L\times W$ with
$W$ infinite and outside $p$, obtained by splitting $\mathbb N$
into two infinite sets. In both cases $A$ is allowed, and losing
finitely many points in each fibre preserves the desired conclusion.
The second assertion gives the remaining inclusion for $T$.

The space is [countable](../properties/countable.md),
[Hausdorff](../properties/t2.md) and
[almost discrete](../properties/almost-discrete.md). Indeed, every
point other than $o$ is isolated and the complement of its singleton
is a neighbourhood of $o$, while $R_0$ witnesses nonisolation of $o$.
Its [countable power is Fréchet–Urysohn](../families/power-alpha-matrices/results/power.md),
hence [strongly Fréchet–Urysohn](countable-power-frechet-implies-strongly-frechet-urysohn.md).
$\blacksquare$
