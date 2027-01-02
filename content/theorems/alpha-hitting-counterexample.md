---
name: 'A countable $\alpha_2$ example from an $\omega$-hitting family when $\mathfrak b=\mathfrak c$'
kind: general
concerns:
  properties: [countable, alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.exists_two_not_one_of_not_hittingBelowBounding
---
## Statement

Suppose the [bounding number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak b=\mathfrak c$ and some
[$\omega$-hitting family](alpha-hitting-comparison.md) of infinite
subsets of $\mathbb N$ has no hitting subfamily of size below
$\mathfrak b$. Then some countable space has
[$\alpha_2$](../properties/alpha-2.md) and fails
[$\alpha_1$](../properties/alpha-1.md).

## Proof

*Graphs to avoid.* List the family as $(E_\xi)_{\xi<\mathfrak b}$,
allowing repetitions. It is nonempty by the hitting requirement.
Also list all functions $\mathbb N\to\mathbb N$ as
$(f_\xi)_{\xi<\mathfrak b}$. For each $\xi$ the earlier $E_\eta$
form a family of size below $\mathfrak b$, so some infinite
$Z_\xi\subseteq\mathbb N$ meets each of them finitely.

Put $\pi(n,k)=n+k$. For each $\xi$ take a graph $J_\xi$ containing
one point $(n,k)$ in each row $n$ of $\mathbb N^2$, choosing
$k>f_\xi(n)$ with $\pi(n,k)\in Z_\xi$. This is possible since
$Z_\xi$ is unbounded.

*The space.* Isolate the points of $\mathbb N^2$ and add a point
$x$. Use as basic neighbourhoods of $x$ the complements in the
space of finite unions of the graphs and finite subsets of
$\mathbb N^2$. These neighbourhoods are closed under finite
intersections. A set converges to $x$ exactly when it meets each
$J_\xi$ finitely.

Every row converges. If a converging set contained all but finitely
many points of every row, take $g(n)$ so that it contains $(n,k)$
for all $k>g(n)$. For $f_\xi=g$ the entire graph $J_\xi$ would
lie in that set. Thus $\alpha_1$ fails.

*Verifying $\alpha_2$.* Let $(A_i)$ be countably infinite sets
converging to $x$, deleting $x$ from each. Since $\pi$ is
finite-to-one, all $\pi[A_i]$ are infinite. Take one $E_\eta$
meeting all these images infinitely and put
$B_i=A_i\cap\pi^{-1}[E_\eta]$. Each $B_i$ is infinite. For
$\xi>\eta$ even $\bigcup_i B_i$ meets $J_\xi$ finitely, since
the intersection projects into the finite set $E_\eta\cap Z_\xi$.

Number the points of $\mathbb N^2$ without repetitions. For
$\xi\le\eta$ let $h_\xi(i)$ bound the numbers of points in
$B_i\cap J_\xi$, a finite set by convergence. There are fewer
than $\mathfrak b$ such functions, so choose $h$ eventually
dominating them all. Take the union over $i$ of the points of
$B_i$ numbered above $h(i)$. This meets every $A_i$ infinitely.
For each $\xi\le\eta$ only finitely many $i$ can contribute
points of $J_\xi$, each contributing finitely many. The union
therefore converges to $x$. At isolated points there are no
converging infinite sets to consider. $\blacksquare$
