---
name: 'Countable metrizable spaces with a countable homeomorphism group are finite'
kind: implication
hypotheses: [countable, metrizable, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.CountableMetrizable.finite_of_countable
---
## Statement

Every [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

Let $X$ be an infinite countable metrizable space. We show that its homeomorphism group is uncountable.

*Infinitely many isolated points.* Let $S$ be the set of isolated points of $X$. If some $p \in X$ is a limit point of $S$, choose a sequence of
distinct points $a_n \in S \setminus \{p\}$ that converges to $p$. If $S$ has no limit points, choose any sequence of distinct points
$a_n \in S$. Let $A = \{a_n : n \in \mathbb N\}$, and for a permutation $\sigma$ of $\mathbb N$ let $f_\sigma$ send $a_n$ to $a_{\sigma(n)}$ and fix every
point outside $A$. The map $f_\sigma$ is continuous at the isolated points $a_n$. A point $x \notin A$ that is not a limit point of $A$ has a
neighbourhood that is disjoint from $A$, and $f_\sigma$ is the identity there. The only other case is $x = p$. Given a neighbourhood $V$ of $p$, only
finitely many $n$ satisfy $a_{\sigma(n)} \notin V$. Removing the corresponding points $a_n$ from $V$ gives a neighbourhood of $p$ that $f_\sigma$ maps into $V$.
So $f_\sigma$ is continuous, and $f_{\sigma^{-1}}$ is its inverse. Different permutations give different homeomorphisms, and $\mathbb N$ has
uncountably many permutations.

*Finitely many isolated points.* The set $F$ of isolated points is finite and open, so it is clopen, and $X \setminus F$ is infinite. The
subspace $X \setminus F$ is countable, metrizable and has no isolated points, so it is homeomorphic to $\mathbb Q$ by [Sierpiński's theorem](sierpinski-rationals-characterisation.md). Homeomorphisms of
$\mathbb Q$ extend by the identity on $F$ to homeomorphisms of $X$. The group of homeomorphisms of $\mathbb Q$ is
[uncountable](../spaces/rationals/countable-homeomorphism-group.md). $\blacksquare$
