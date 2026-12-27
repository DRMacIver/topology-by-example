---
name: Singleton selections from members of a free ultrafilter
kind: general
axioms: [tower-number-continuum]
concerns:
  spaces: [single-ultrafilter-with-selections]
status: lean
lean: TopologyByExample.UltrafilterSelection.exists_selecting
---
## Statement

If [the tower number equals the continuum](../axioms/tower-number-continuum.md),
there exists a free [ultrafilter](../glossary/filter-and-ultrafilter.md)
$U$ on $\mathbb N$ with the following property. From each sequence
$(S_n)$ of members of $U$ one can choose $x_n\in S_n$ with
$\{x_n:n\in\mathbb N\}\in U$.

## Proof

For each sequence $S$ of subsets of $\mathbb N$, let $\mathcal D_S$
consist of the sets disjoint from some $S_n$ and the ranges of all
sequences $(x_n)$ with $x_n\in S_n$. Each infinite $A\subseteq\mathbb N$
has an infinite subset in $\mathcal D_S$. If $A\cap S_n$ is finite
for some $n$, use $A\setminus S_n$. Otherwise choose
$x_n\in A\cap S_n$ with $x_n>n$ for every $n$. The range is unbounded.

There are $\mathfrak c$ sequences $S$. The
[dense family theorem](tower-number-dense-families.md) gives a free
ultrafilter $U$ meeting all the $\mathcal D_S$. When $S_n\in U$ for
every $n$, no member of $U$ can be disjoint from any $S_n$. A member
of $U\cap\mathcal D_S$ therefore supplies the desired range.
$\blacksquare$
