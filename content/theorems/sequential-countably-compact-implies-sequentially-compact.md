---
name: Sequential countably compact spaces are sequentially compact
kind: implication
hypotheses: [sequential, countably-compact]
conclusion: sequentially-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000223]
---
## Statement

Every [sequential](../properties/sequential.md)
[countably compact](../properties/countably-compact.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $X$ be sequential and countably compact, and suppose that a sequence $(x_n)$
in $X$ has no convergent subsequence. We derive a contradiction. For a point $a$
and an index $n$, the statement $a \in \overline{\{x_n\}}$ means that every open
set containing $a$ contains $x_n$.

*Claim: for every $m$, the set $A_m = \bigcup_{n \ge m} \overline{\{x_n\}}$ is
closed.* Since $X$ is sequential, it suffices to show that $A_m$ is sequentially
closed. Let $a_k \in A_m$ with $a_k \to a$, and choose $n_k \ge m$ with
$a_k \in \overline{\{x_{n_k}\}}$.

- *Some index $n$ equals $n_k$ for infinitely many $k$.* The closed set
  $\overline{\{x_n\}}$ contains the terms $a_k$ of a subsequence converging to
  $a$, so it contains $a$, and $a \in A_m$.
- *Each index equals $n_k$ for only finitely many $k$.* Pass to a subsequence
  with $n_0 < n_1 < \cdots$. Let $U$ be an open set containing $a$. For all large
  $k$ we have $a_k \in U$, hence $x_{n_k} \in U$. So $x_{n_k} \to a$, and
  $(x_n)$ has a convergent subsequence, which is impossible.

*The contradiction.* By countable compactness, $(x_n)$ has a cluster point $a$.
Only finitely many $n$ satisfy $a \in \overline{\{x_n\}}$. Otherwise the
corresponding subsequence would converge to $a$, since every open set containing
$a$ contains each such $x_n$. Choose $m$ such that
$a \notin \overline{\{x_n\}}$ for all $n \ge m$. Then $a \notin A_m$, so by the
claim $X \setminus A_m$ is an open set containing $a$. It contains no $x_n$ with
$n \ge m$, so $a$ is not a cluster point of $(x_n)$, a contradiction.
$\blacksquare$
