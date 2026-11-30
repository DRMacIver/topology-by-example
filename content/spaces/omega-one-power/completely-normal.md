---
value: false
status: lean
lean: TopologyByExample.OmegaOnePower.not_completelyNormalSpace
---
## Proof

For $\beta, \gamma \in \omega_1$ let $P(\beta, \gamma)$ be the sequence
$(\beta, \gamma, \beta, \beta, \dots)$, with $\gamma$ in coordinate $1$ and $\beta$
in every other coordinate. For fixed $\gamma$ the map $\beta \mapsto P(\beta, \gamma)$
is continuous, and so is $\gamma \mapsto P(\beta, \gamma)$ for fixed $\beta$, since
each coordinate is constant or the identity. Let $\omega$ be the least infinite
ordinal. Then the sequence $0, 1, 2, \dots$ converges to $\omega$ in $\omega_1$:
every neighbourhood of $\omega$ contains a set $\{s : \beta < s \le \omega\}$ with
$\beta < \omega$, so it contains every $m > \beta$.

Let
$$s = \{x : x_0 \text{ is isolated in } \omega_1,\ x_1 = \omega\}, \qquad
t = \{x : x_0 \text{ is not isolated in } \omega_1,\ x_1 \ne \omega\}.$$

*$s$ and $t$ are separated.* The set $\{x : x_1 = \omega\}$ is closed and contains
$s$, so it contains $\overline{s}$, and it misses $t$. For $x \in s$ the set
$\{y : y_0 = x_0\}$ is open, as $\{x_0\}$ is open in $\omega_1$, and it contains
$x$ and misses $t$; so $x \notin \overline{t}$.

*They have no disjoint neighbourhoods.* Suppose that $U \supseteq s$ and
$V \supseteq t$ are disjoint open sets. For $n \in \mathbb{N}$ let
$$W_n = \{\beta \in \omega_1 : P(\beta, m) \in U \text{ for all } m \ge n\}.$$

- Every isolated point $\beta$ of $\omega_1$ lies in some $W_n$. Indeed
  $P(\beta, \omega) \in s \subseteq U$, and $P(\beta, m) \to P(\beta, \omega)$ as
  $m \to \infty$, so $P(\beta, m) \in U$ for all large $m$.
- Every point of $\overline{W_n}$ is isolated in $\omega_1$. Suppose that
  $x \in \overline{W_n}$ is not. Then $P(x, n) \in t \subseteq V$, as $n \ne \omega$.
  The set $\{\beta : P(\beta, n) \in V\}$ is an open neighbourhood of $x$, so it
  contains some $\beta \in W_n$, and then $P(\beta, n) \in U \cap V$, a
  contradiction.

So each $\overline{W_n}$ is a closed set of isolated points, and it has an upper
bound $b_n$, since
[a closed set of isolated points of $\omega_1$ is bounded](../omega-one/results/closed-sets-of-isolated-points-bounded.md).
The countable set $\{b_n\}$ has an upper bound $b$, since
[countable sets of $\omega_1$ are bounded above](../omega-one/results/countable-sets-bounded.md).
Its successor $b + 1$ is isolated, since
[in a linear order without a greatest element, successors are isolated](../../theorems/successor-isolated.md).
So $b + 1 \in W_n$ for some $n$, and $b + 1 \le b_n \le b$, a contradiction.
$\blacksquare$
