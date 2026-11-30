---
name: Metrizable spaces are perfectly normal
kind: implication
hypotheses: [metrizable]
conclusion: perfectly-normal
status: lean
lean: instance
cross_ids:
  pi-base: [T000264, T000268]
---
## Statement

Every [metrizable](../properties/metrizable.md) space is
[perfectly normal](../properties/perfectly-normal.md).

## Proof

Let $d$ be a metric inducing the topology of $X$. For a nonempty set
$S \subseteq X$ put $d(x, S) = \inf_{s \in S} d(x, s)$. Then
$|d(x, S) - d(y, S)| \le d(x, y)$ by the triangle inequality, so
$x \mapsto d(x, S)$ is continuous, and $d(x, S) = 0$ exactly when
$x \in \overline{S}$.

*Normal.* Let $A$ and $B$ be disjoint closed sets. If one of them is empty,
$\emptyset$ and $X$ separate them. Otherwise put
$U = \{x : d(x, A) < d(x, B)\}$ and $V = \{x : d(x, B) < d(x, A)\}$. These are
disjoint open sets. A point $a \in A$ has $d(a, A) = 0$ and $d(a, B) > 0$,
because $a \notin B = \overline{B}$; so $A \subseteq U$, and likewise
$B \subseteq V$.

*Closed sets are $G_\delta$.* Let $F$ be closed. If $F$ is empty it is open. Otherwise
$F = \bigcap_n \{x : d(x, F) < 1/(n+1)\}$, since $d(x, F) = 0$ exactly when
$x \in \overline{F} = F$, and each of these sets is open. $\blacksquare$
