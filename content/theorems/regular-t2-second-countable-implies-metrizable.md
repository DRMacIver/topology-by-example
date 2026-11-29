---
name: Regular Hausdorff second countable spaces are metrizable
kind: implication
hypotheses: [regular, t2, second-countable]
conclusion: metrizable
status: lean
lean: instance
cross_ids:
  pi-base: [T000118, T000119, T000148, T000516]
references:
  - {source: willard, locator: "23.1", note: "the Urysohn metrization theorem"}
---
## Statement

Every [regular](../properties/regular.md) Hausdorff second countable space is
metrizable (the Urysohn metrization theorem).

## Proof

Let $X$ be regular, Hausdorff and second countable, with countable base
$\mathcal{B}$. Adding the empty set to $\mathcal{B}$ if necessary, we may
assume that $\emptyset \in \mathcal{B}$; every countable nonempty family below
is then listed as a sequence, with repetitions if it is finite. We show that
$X$ is normal, that countably many continuous functions separate points from
closed sets, and that these functions give a metric inducing the topology.

*Claim 1: $X$ is normal.* Let $E$ and $F$ be disjoint closed sets. The basic
sets whose closure is disjoint from $F$ form a countable family containing
$\emptyset$; list them as $U_1, U_2, \dots$. They cover $E$, since by
regularity each $x \in E$ lies in such a basic set. Likewise list the basic
sets whose closure is disjoint from $E$ as $V_1, V_2, \dots$; they cover $F$.
Put
$$U_n' = U_n \setminus \bigcup_{i \le n} \overline{V_i}, \qquad
V_n' = V_n \setminus \bigcup_{i \le n} \overline{U_i}.$$
These sets are open. Also $\bigcup_n U_n' \supseteq E$, since the closures
$\overline{V_i}$ miss $E$, and likewise $\bigcup_n V_n' \supseteq F$.
Moreover $U_m' \cap V_n' = \emptyset$ for all $m$ and $n$. If $m \le n$, then
$V_n'$ misses $\overline{U_m} \supseteq U_m'$. If $m > n$, then $U_m'$ misses
$\overline{V_n}$. So $\bigcup_n U_n'$ and $\bigcup_n V_n'$ are disjoint open
neighbourhoods of $E$ and $F$.

*Claim 2: there are countably many continuous functions $X \to [0, 1]$ such
that for every $x$ and every open $W \ni x$, one of them is $1$ at $x$ and $0$
off $W$.* For each pair $(B, B')$ of basic sets with $\overline{B} \subseteq B'$,
the closed sets $\overline{B}$ and $X \setminus B'$ are disjoint. By Urysohn's
lemma for the normal space $X$ there is a continuous $f_{B,B'} : X \to [0, 1]$
equal to $1$ on $\overline{B}$ and $0$ off $B'$. Now let $x \in W$ with $W$ open.
Choose a basic set $B'$ with $x \in B' \subseteq W$, and then, by regularity, a
basic set $B \ni x$ with $\overline{B} \subseteq B'$. Then $f_{B,B'}(x) = 1$ and
$f_{B,B'} = 0$ off $W$. These functions are countably many, and there is at
least one (for the pair $(\emptyset, \emptyset)$); list them as
$f_1, f_2, \dots$.

*Claim 3: the metric.* Define
$d(x, y) = \sum_n 2^{-n} |f_n(x) - f_n(y)|$. It is symmetric, vanishes when
$x = y$, and satisfies the triangle inequality, since each term does. If
$x \ne y$, then $X \setminus \{y\}$ is an open set containing $x$, since $X$ is
Hausdorff and so its singletons are closed. So some $f_n$ has $f_n(x) = 1$ and
$f_n(y) = 0$, and $d(x, y) > 0$. Thus $d$ is a metric. It remains to show that
$d$ induces the topology of $X$.

- *Balls are open in $X$.* The series converges uniformly and each $f_n$ is
  continuous, so $d$ is continuous on $X \times X$. Hence each ball $B(x, r)$ is
  open in $X$.
- *Open sets of $X$ are unions of balls.* Let $W \ni x$ be open. Choose $n$ with
  $f_n(x) = 1$ and $f_n = 0$ off $W$. If $d(x, y) < 2^{-n}$, then
  $|f_n(x) - f_n(y)| < 1$, so $f_n(y) > 0$ and $y \in W$. Hence
  $B(x, 2^{-n}) \subseteq W$.

So the balls of $d$ form a base of the topology of $X$. $\blacksquare$
