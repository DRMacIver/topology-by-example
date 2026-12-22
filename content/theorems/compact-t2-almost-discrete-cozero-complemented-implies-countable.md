---
name: 'Cozero complemented compact Hausdorff almost discrete spaces are countable'
kind: implication
hypotheses: [compact, t2, almost-discrete, cozero-complemented]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_compact_almostDiscrete_cozeroComplemented
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [almost discrete](../properties/almost-discrete.md) space that is [cozero complemented](../properties/cozero-complemented.md) is [countable](../properties/countable.md).

## Proof

Let $X$ be such a space and let $p$ be its only point that is not isolated. If $U$ is an open set containing $p$, then
$X \setminus U$ is compact and discrete, so it is finite. The space $X$ is infinite, since the points of a finite Hausdorff space are isolated.

*A cozero set $V$ with $p \notin V$ is countable.* Let $V = \{x : g(x) \neq 0\}$ with $g : X \to \mathbb R$ continuous. Then
$g(p) = 0$, so for each $n$ the set $\{x : |g(x)| < 1/(n+1)\}$ is open and contains $p$, and its complement is
finite. The set $V$ is the union of these complements.

Choose distinct points $a_0, a_1, \ldots$ of $X \setminus \{p\}$ and put $U = \{a_n : n \in \mathbb N\}$. Let
$f(a_n) = 1/(n+1)$ and $f(x) = 0$ for $x \notin U$. The function $f$ is continuous at each isolated point. For
$\varepsilon > 0$ only finitely many points satisfy $f(x) \ge \varepsilon$, and $p$ is not one of them, so $f$ is
continuous at $p$. Hence $U$ is a cozero set. Let $V$ be a cozero set disjoint from $U$ such that $U \cup V$ is dense.
If $p \in V$, then $X \setminus V$ is finite, although it contains the infinite set $U$. So $p \notin V$, and $V$ is
countable. The dense set $U \cup V$ contains every isolated point, so $X = U \cup V \cup \{p\}$ is countable. $\blacksquare$
