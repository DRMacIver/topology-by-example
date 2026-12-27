---
name: 'Products with a fixed ultrafilter'
order: 3
status: lean
lean: TopologyByExample.MichaelScale.Family.FastAlong.preserves
---
## Statement

Let $U$ be a free ultrafilter. Suppose $A$ is a family of infinite subsets of $\mathbb N$ such
that for each $g$ all but countably many $a\in A$ satisfy
$\{n:g(n)<a(n)\}\in U$. If $Y$ is [$U$-Menger](selection.md), so is
$M(A)\times Y$, where $M(A)$ is the Michael modification of
$\mathrm{Fin}\cup A$ isolating $A$.

## Proof

Use the $n$th cover on the compact set of subsets of size at most $n$
times a single $y\in Y$. Finitely many members cover it. By compactness
there are a neighbourhood $W_{n,y}$ of $y$ and a cutoff $m_{n,y}$ such
that these same members cover $(a,z)$ whenever $z\in W_{n,y}$ and
$a$ has at most $n$ entries below the cutoff. Indeed, use finitely many
basic rectangles on the compact set, intersect their second coordinates
and take the largest length of their initial segments.

Apply $U$-Menger selection on $Y$ to the covers by the $W_{n,y}$.
Keep the original cover members containing the finitely many
rectangles associated with the chosen neighbourhoods. Let $g(n)$ be the maximum of their cutoffs, or zero
for an empty selection. Except for countably many $a$, the indices
where $a(n)>g(n)$ form a member of $U$. Intersecting with the
successful indices at $z$ gives the desired conclusion at $(a,z)$.

Finally enumerate the exceptional rows together with $\mathrm{Fin}$.
On each of these copies of $Y$ make separate selections. Include
those for the first $n$ rows at step $n$. Every row loses at most
finitely many successes since $U$ is free. $\blacksquare$
