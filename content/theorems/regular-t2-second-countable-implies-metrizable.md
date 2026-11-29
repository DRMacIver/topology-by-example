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
$\mathcal{B}$.

*Step 1: $X$ is normal.* Let $E$ and $F$ be disjoint closed sets. By
regularity, each $x \in E$ lies in a basic set $B$ with $\overline{B}$ disjoint
from $F$; enumerate these basic sets as $U_1, U_2, \dots$. Likewise enumerate
basic sets $V_1, V_2, \dots$ covering $F$ with closures disjoint from $E$. Put
$U_n' = U_n \setminus \bigcup_{i \le n} \overline{V_i}$ and
$V_n' = V_n \setminus \bigcup_{i \le n} \overline{U_i}$. These are open,
$\bigcup U_n' \supseteq E$, $\bigcup V_n' \supseteq F$, and $U_m' \cap V_n' = \emptyset$
for all $m, n$ (if $m \le n$, $V_n'$ misses $\overline{U_m} \supseteq U_m'$;
if $m > n$, $U_m'$ misses $\overline{V_n}$). So $E$ and $F$ have disjoint open
neighbourhoods.

*Step 2: countably many continuous functions separate points from closed sets.*
For each pair $(B, B')$ of basic sets with $\overline{B} \subseteq B'$, the
closed sets $\overline{B}$ and $X \setminus B'$ are disjoint, so by Urysohn's
lemma for the normal space $X$ there is a continuous $f_{B,B'} : X \to [0, 1]$
equal to $1$ on $\overline{B}$ and $0$ off $B'$. Given $x$ and an open set
$W \ni x$, choose a basic $B'$ with $x \in B' \subseteq W$ and then, by
regularity, a basic $B \ni x$ with $\overline{B} \subseteq B'$; then
$f_{B,B'}(x) = 1$ and $f_{B,B'} = 0$ off $W$. Enumerate these countably many
functions as $f_1, f_2, \dots$.

*Step 3: the embedding.* Define $d(x, y) = \sum_n 2^{-n} |f_n(x) - f_n(y)|$. It
is symmetric, satisfies the triangle inequality termwise, and $d(x, y) > 0$ for
$x \ne y$: by the Hausdorff property $W = X \setminus \{y\}$ is an open set
containing $x$ (singletons are closed), and some $f_n$ has $f_n(x) = 1$,
$f_n(y) = 0$. So $d$ is a metric. Each $f_n$ is continuous, and the series
converges uniformly, so $d$ is continuous on $X \times X$ and every ball
$B(x, r)$ is open in $X$. Conversely, if $W \ni x$ is open, choose $n$ with
$f_n(x) = 1$ and $f_n = 0$ off $W$; then $d(x, y) < 2^{-n}$ implies
$|f_n(x) - f_n(y)| < 1$, so $f_n(y) > 0$ and $y \in W$. Hence
$B(x, 2^{-n}) \subseteq W$, and the balls of $d$ form a base of the topology.
$\blacksquare$
