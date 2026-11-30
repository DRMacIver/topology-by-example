---
value: false
status: lean
lean: TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace
---
## Proof

We use the notation of the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md)
$X$. Call an index a *successor* if it is $\beta + 1$ for some index $\beta$.

*Two auxiliary facts about $X$.*

- *A strictly increasing sequence of indices $c_0 < c_1 < \cdots$ converges to an
  index that is not a successor.* By the theorem that
  [every countable set of indices of a tower is bounded](../../theorems/tower-countable-sets-bounded.md)
  the sequence has an upper bound, and so a least upper bound $\lambda$. For a
  basic neighbourhood $B(\gamma, \lambda, F)$, the element $\gamma < \lambda$ is not
  an upper bound of the $c_n$, so $\gamma < c_n \le \lambda$ for all large $n$;
  hence $c_n \to \lambda$. If $\lambda = \beta + 1$, then $\beta < c_n$ for some
  $n$, so $\lambda \le c_n < c_{n+1} \le \lambda$, which is impossible.
- *For a successor $\beta + 1$, the open set $B(\beta, \beta + 1, \emptyset)$
  contains no index other than $\beta + 1$.*

The space $X$ is [sequentially compact](../franklin-rajagopalan-space/sequentially-compact.md),
so the sequence $0, 1, 2, \dots$ of natural numbers has a subsequence
$u_0, u_1, \dots$ converging to some point $w$. The point $w$ is not a natural
number, since natural numbers are isolated and each value occurs at most once
among the $u_n$; so $w$ is an index, and $u_n \ne w$ for every $n$.

For $\beta, \gamma \in X$ let $P(\beta, \gamma) \in X^{\mathbb{N}}$ be the sequence
$(\beta, \gamma, \beta, \beta, \dots)$, with $\gamma$ in coordinate $1$. For fixed
$\gamma$ the map $\beta \mapsto P(\beta, \gamma)$ is continuous, and so is
$\gamma \mapsto P(\beta, \gamma)$ for fixed $\beta$. Let
$$s = \{x : x_0 \text{ is a successor},\ x_1 = w\}, \qquad
t = \{x : x_0 \text{ is an index that is not a successor},\ x_1 \ne w\}.$$

*$s$ and $t$ are separated.* The closed set $\{x : x_1 = w\}$ contains $s$, hence
$\overline{s}$, and misses $t$. For $x \in s$ with $x_0 = \beta + 1$, the open set
$\{y : y_0 \in B(\beta, \beta + 1, \emptyset)\}$ contains $x$ and misses $t$, by the
second auxiliary fact; so $x \notin \overline{t}$.

*They have no disjoint neighbourhoods.* Suppose that $U \supseteq s$ and
$V \supseteq t$ are disjoint open sets. For $n \in \mathbb{N}$ let $W_n$ be the set
of indices $\beta$ with $P(\beta, u_m) \in U$ for all $m \ge n$.

- Every successor $\beta$ lies in some $W_n$: $P(\beta, w) \in s \subseteq U$ and
  $P(\beta, u_m) \to P(\beta, w)$, so $P(\beta, u_m) \in U$ for all large $m$.
- Each $W_n$ is bounded above. Otherwise choose $c_0 < c_1 < \cdots$ in $W_n$. By
  the first auxiliary fact, $c_k \to \lambda$ for an index $\lambda$ that is not a
  successor. Then $P(\lambda, u_n) \in t \subseteq V$, and the open set
  $\{\beta : P(\beta, u_n) \in V\}$ contains $\lambda$, so it contains some $c_k$.
  But $P(c_k, u_n) \in U$, as $c_k \in W_n$, a contradiction.

Let $b_n$ be an upper bound of $W_n$. By the theorem that
[every countable set of indices of a tower is bounded](../../theorems/tower-countable-sets-bounded.md)
there is an index $b$ with $b_n \le b$ for every $n$. Since $\tau$ has no greatest
element (see the definition of $X$), $b + 1$ is an index, and it is a successor.
So it lies in some $W_n$, and $b + 1 \le b_n \le b$, a contradiction.
$\blacksquare$
