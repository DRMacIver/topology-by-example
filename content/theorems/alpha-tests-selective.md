---
name: 'A binary tree of selective ultrafilters under $\mathfrak p=\mathfrak c$'
kind: general
concerns:
  spaces: [stone-cech-remainder]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.many_selective
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There are $2^{\mathfrak c}$ distinct
[free](../glossary/filter-and-ultrafilter.md)
[selective ultrafilters](selective-ultrafilter-finite-partitions.md)
on $\mathbb N$.

## Proof

*The tree.* Enumerate all maps $\mathbb N\to\mathbb N$ as
$(f_\xi)_{\xi<\mathfrak c}$. At each stage $\xi$ along a branch
there is an earlier sequence of infinite subsets of $\mathbb N$,
each almost contained in every earlier term. Each finite subfamily
has infinite intersection, since all but finitely many points of its
last member lie in that intersection. At the first stage start with
$\mathbb N$. At every later stage take an infinite pseudointersection,
possible since there are fewer than $\mathfrak p$ earlier sets.

On an infinite subset of this pseudointersection the map $f_\xi$
is constant or injective. Use an infinite fibre if possible, and
otherwise take a point of each nonempty fibre. Split this subset
into two disjoint infinite pieces. The next bit of the branch chooses
one of them. Fix the choices at each node before branching, so
branches that agree up to this stage face the same two options.

For each branch extend its chosen sets together with the cofinite
filter to an ultrafilter. This is possible by the finite intersection
property just proved. The ultrafilter is free, and selective since
each map was made constant or injective on some member. Two different
branches have disjoint members at their first disagreement, hence
distinct ultrafilters. This gives $2^{\mathfrak c}$ ultrafilters,
the upper bound being the number of families of subsets of $\mathbb N$.
$\blacksquare$

## Counting preimages

For every free ultrafilter $p$ there are at most $\mathfrak c$
selective ultrafilters having $p$ as a
[Rudin–Keisler image](alpha-tests-first-gap.md). This bound needs
no cardinal assumption.

Suppose $p=f_*q$ is free and $q$ is selective.
The map $f$ cannot be constant on a member of $q$, so it is injective
on some $A\in q$. Extend its inverse on $f[A]$ to $g$ on all of
$\mathbb N$. Then $g_*p=q$ since $g\circ f$ fixes $A$ pointwise.
For a fixed $p$ there are only $\mathfrak c$ maps $g$.
$\blacksquare$
