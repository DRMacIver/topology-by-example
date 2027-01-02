---
name: 'A countable $\alpha_2$ space without $\alpha_1$ when $\mathfrak b<\mathfrak d$'
kind: general
concerns:
  properties: [countable, alpha-2, alpha-1]
references:
  - source: miller-tsaban-laver
    locator: 'Lemma 2.2 (folklore), p. 2, and Corollary 4.3 (Nyikos), p. 10'
    note: 'An unbounded tower under this inequality and the corresponding countable space. The proof here uses graphs directly.'
status: lean
lean: TopologyByExample.Alpha.exists_two_not_one_of_boundingNumber_lt
---
## Statement

Suppose the [bounding number is smaller than the dominating number](bounding-dominating-splitting-numbers.md).
There is a [countable](../properties/countable.md)
[$\alpha_2$](../properties/alpha-2.md) space without
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Take a [bounding scale](bounding-scales.md) $(f_\xi)_{\xi<\mathfrak b}$.
As $\mathfrak b<\mathfrak d$, some $g$ escapes eventual domination
by every $f_\xi$. We may increase $g$ to make it strictly increasing.
The sets
$$
 T_\xi=\{m:f_\xi(m)<g(m)\}
$$
are infinite and decrease modulo finite sets. Put
$q_\xi(n)=\min(T_\xi\setminus[0,n))$. There is no common eventual
upper bound $h$ for all the $q_\xi$. Otherwise
$$
 f_\xi(n)\le f_\xi(q_\xi(n))<g(q_\xi(n))\le g(h(n))
$$
eventually for each $\xi$, contradicting unboundedness. In
particular there is no infinite set almost contained in every
$T_\xi$, since its next-element function would be such a bound.

Isolate the points of $\mathbb N^2$. Put $\phi(n,k)=n+k$ and let
$$
 J_\xi=\{(n,k):\phi(n,k)=q_\xi(n)\}.
$$
Add a point $p$. A set containing $p$ is open if it almost contains
each set meeting every $J_\xi$ finitely. These prescriptions are
closed under finite intersections and arbitrary unions. A set
converges to $p$ exactly when it meets every $J_\xi$ finitely, since
the complement of each $J_\xi$ is a neighbourhood.

Each row with fixed $n$ converges to $p$. A converging set containing
a tail $k\ge h(n)$ of every row would imply $q_\xi(n)<n+h(n)$
eventually for every $\xi$. Thus $\alpha_1$ fails.

For $\alpha_2$ take infinite $S_i\subseteq\mathbb N^2$ converging
to $p$. The map $\phi$ has finite fibres. Thus $\phi[S_i]$ is
infinite and $\phi[S_i]\setminus T_{\xi_i}$ is infinite for some
$\xi_i$. By [regularity of $\mathfrak b$](bounding-number-regular.md)
take $\beta<\mathfrak b$ above all $\xi_i$. Then
$B_i=S_i\setminus\phi^{-1}(T_\beta)$ is infinite for each $i$.

For $\xi\le\beta$, bound $\phi[B_i\cap J_\xi]$ by $b_\xi(i)$.
Fewer than $\mathfrak b$ such functions have a common eventual
upper bound $b$. Set
$$
 A=\bigcup_i\{z\in B_i:\phi(z)>b(i)\}.
$$
Every $S_i$ meets $A$ infinitely, since $\phi$ has finite fibres.
For each $\xi\le\beta$ only finitely many terms can meet $J_\xi$
and each does so finitely. For $\xi>\beta$ the image of
$A\cap J_\xi$ lies in the finite set $T_\xi\setminus T_\beta$.
Thus $A$ converges to $p$. Including $p$ in some input sets makes
no difference, and isolated points satisfy the condition vacuously. $\blacksquare$
