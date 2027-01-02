---
name: 'Infinitely many branches with converging sets prevent $\alpha_4$'
kind: general
concerns:
  properties: [alpha-4, countably-infinite]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.not_four
---
## Statement

Let $I$ be infinite with $|I|<\mathfrak b$, the
[bounding number](bounding-dominating-splitting-numbers.md).
For each $i\in I$ let $\tau_i$ be a topology on $\mathbb N$ and
let $e_i$ inject $\mathbb N$ into the positive integers. Suppose
their ranges $B_i$ have pairwise finite intersections.

Fix $a\in\mathbb N$ and take the
[space $Z$ on the branches](transversal-groupwise-branches.md)
with prescribed sets $e_i[A]$ for $A\to_{\tau_i}a$. If for every
$i$ some infinite set converges to $a$ in $\tau_i$, then
$Z$ [fails $\alpha_4$](../properties/alpha-4.md).

## Proof

Choose distinct $i_n\in I$ for $n\in\mathbb N$ and an infinite
prescribed set $S_n\subseteq B_{i_n}$ for each $n$.
Use the thinning in the [finite support proof](transversal-groupwise-support.md).
For every $i$ let $f_i(n)$ bound $S_n\cap B_i$ if $i\ne i_n$,
using zero if the intersection is empty or $i=i_n$.
Choose $g$ eventually dominating every $f_i$ and put
$$
 T_n=\{m\in S_n\mid m>\max\{n,g(n)\}\}.
$$
These rows are infinite and converge to $0$. Each $B_i$ misses
every sufficiently late $T_n$, since $i=i_n$ at most once.

If $A\to 0$ meets infinitely many $T_n$, choose one point from
each of these intersections. The resulting set $P$ is infinite
since its chosen points exceed the corresponding indices.
It misses $0$ and meets each branch in a finite set. Hence
$Z\setminus P$ is a neighbourhood of $0$, since it contains
almost all of each prescribed set. This contradicts $A\to 0$.
Thus no converging set meets infinitely many of the $T_n$.
$\blacksquare$
