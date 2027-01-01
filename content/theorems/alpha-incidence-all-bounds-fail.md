---
name: 'One $\alpha_{1.5}$ space defeats every divergent row bound'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.lower_separation
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a countable [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space with
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md) whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
One point $o$ has the following property for every positive
$g:\mathbb N\to\mathbb N$ tending to infinity.

There are countably infinite sets $S_n$ converging to $o$, with
[row bound](alpha-incidence-row-bounds.md) $g$, for which no set
converging to $o$ contains almost all of each of infinitely many
$S_n$.

## Proof

*Marking the matrix.* In each row $R_i=\{i\}\times\mathbb N$ of
$D=\mathbb N^2$, choose disjoint infinite sets $B(i,F)$ indexed
by all finite subsets $F$ of $\mathbb N$. Given $g$, let
$$
S_n^g=\bigcup\{B(i,F):i\le n,\ n\in F,\ |F|\le g(n)\}.
$$
The set $B(n,\{n\})$ is included since $g(n)>0$. A point in
$B(i,F)$ can occur only at indices in $F$, so $g$ is a row bound.

*One ultrafilter.* Require the ultrafilter to contain the complements
of all standard rows, every set cofinite on each standard row,
and every set containing almost all of $S_n^g$ for infinitely many
$n$, for every $g$ as in the statement.

To meet finitely many requirements, choose a standard row $i$
outside the excluded rows. For each of the $m$ requirements of the
last kind choose a captured index $n\ge i$ where the corresponding
$g(n)\ge m$. This is possible because each bound tends to infinity.
Let $F$ consist of the chosen indices, allowing $F=\varnothing$
when $m=0$. All the required sets contain almost all of $B(i,F)$.
This proves the finite intersection property, so an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $u$ as
required exists.

*Applying the construction.* For a disjoint array, splitting its
indices into two infinite sets gives two disjoint subunions.
At least one lies outside $u$. Apply the
[matrix theorem](alpha-incidence-matrix.md) with the class of
disjoint arrays. Each $S_n^g$ is contained in a finite union of
standard rows, so it converges to the corner $o$. Any successful
selection would belong to $u$, whereas all sets converging to $o$
lie outside $u$. $\blacksquare$
