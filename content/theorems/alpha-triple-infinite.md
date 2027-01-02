---
name: 'Infinite row intersections impose a joint condition on two ideals'
kind: general
concerns:
  properties: [alpha-2, alpha-3]
status: lean
lean: TopologyByExample.Alpha.Triple.infinite_iff
---
## Statement

For a [converging array](alpha-triple-tails.md) $s$ at $x$,
the *infinite-intersection ideal* $H(s)$ consists of the sets
$E\subseteq\mathbb N$ such that a single converging set $A$ meets
$s_i$ infinitely for each $i\in E$. The *hit ideal* $T(s)$ requires
only nonempty intersection in these rows.

Given $P\subseteq\mathcal P(\mathbb N)$, the *infinite-intersection
rule* for $P$ asks that $H(s)\cap P\ne\emptyset$ for every array,
allowing repetitions. This is the second condition of the
[rule with one extra time coordinate](alpha-timing-infinite.md).

A pair of ideals $H,T$ passes the *mixed test* for $P$ if for
every $g:\mathbb N\to\mathbb N$ and every sequence $b_n\in T$
there are $M\in H$, $L\in T$ and $E\in P$ such that for each
$n\in E$ at least one of the following holds.

* The set $b_n$ is finite and $g(n)\in M$.
* The set $b_n\cap L$ is infinite.

The infinite-intersection rule for $P$ holds at $x$ if and only if
$H(s),T(s)$ pass the mixed test for $P$ for every disjoint array
$s$ at $x$.

## Proof

*The mixed test gives infinite intersections.* Thin any array to
a disjoint one by visiting each row infinitely often and retaining
one fresh point at each visit. Take $b_n=\emptyset$ and $g(n)=n$.
The test gives $E\in P$ contained in an $H$-set. Restoring the
discarded points preserves infinite intersections.

*Infinite intersections give the mixed test.* Let $s$ be disjoint.
For each finite $b_n$ take the new row $t_n=s_{g(n)}$. For each
infinite $b_n$ take a converging set witnessing $b_n\in T(s)$.
Keep from it just one point of $s_i$ for each $i\in b_n$. These
points are distinct by disjointness, so they form a row $t_n$.

Choose $E\in P$ and a converging set $A$ meeting $t_n$ infinitely
for each $n\in E$. Put
$$
 M=\{i:|s_i\cap A|=\infty\},\qquad
 L=\{i:s_i\cap A\ne\emptyset\}.
$$
Then $M\in H(s)$ and $L\in T(s)$. For $n\in E$ with $b_n$ finite
we have $g(n)\in M$. Otherwise the infinitely many points of
$t_n\cap A$ come from distinct labels in $b_n\cap L$.
$\blacksquare$

## The case of infinitely many successes

For $P$ the family of infinite sets this rule is
[$\alpha_3$](../properties/alpha-3.md) at $x$. The mixed test is
equivalent to the conjunction of the following two conditions.

1. $H$ is *tall*, meaning every infinite set has an infinite subset in $H$.
2. For every sequence of infinite $T$-sets $b_n$, some $L\in T$
   has $b_n\cap L$ infinite for infinitely many indices $n$.

For necessity, first take all $b_n$ empty and let $g$ enumerate an
arbitrary infinite set without repetitions. Then take all $b_n$
infinite. For sufficiency, if infinitely many $b_n$ are infinite
apply 2 to that subsequence. Otherwise restrict to the finite $b_n$.
If some value of $g$ occurs infinitely often, take its singleton for
$M$. If each value occurs only finitely often, apply 1 to the range
on this subsequence. In either case $M$ handles infinitely many rows.
The unused ideal can supply the empty set. $\blacksquare$
