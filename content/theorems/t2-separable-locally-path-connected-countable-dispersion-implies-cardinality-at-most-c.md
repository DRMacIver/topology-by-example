---
name: Hausdorff separable locally path-connected spaces with a countable dispersion set have cardinality at most $\mathfrak{c}$
kind: implication
hypotheses: [t2, separable, locally-path-connected, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.cardinalityAtMostContinuum_of_locallyPathConnected_countableDispersion
---
## Statement

Every [Hausdorff](../properties/t2.md), [separable](../properties/separable.md),
[locally path-connected](../properties/locally-path-connected.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) has
[cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md).

## Proof

Let $D$ be a countable dispersion set of $X$ and let $E$ be a countable dense subset of $X$, so that $S = D \cup E$ is countable. We show that every point $x \in X$ is the limit of a sequence in $S$.

If $\{x\}$ is open, then $x \in E \subseteq S$ by density of $E$, so the constant sequence at $x$ converges to $x$. Otherwise, local path-connectedness provides a path-connected neighbourhood $U$ of $x$ containing a point $y \ne x$, and hence a continuous path $\gamma : [0, 1] \to X$ with $\gamma(0) = y$ and $\gamma(1) = x$. Set
$$s = \inf \{t \in [0, 1] : \gamma(r) = x \text{ for all } r \in [t, 1]\}.$$
By continuity of $\gamma$ and Hausdorffness of $X$, $\gamma(s) = x$; since $\gamma(0) = y \ne x$, we have $s > 0$. For each $n \in \mathbb{N}$, put $a_n = \max(0, s - 1/(n+1)) < s$. By definition of the infimum, $\gamma([a_n, s])$ is a nondegenerate connected subset of $X$, so it cannot lie in the totally disconnected set $X \setminus D$ and therefore contains a point $\gamma(t_n) \in D \subseteq S$ with $t_n \in [a_n, s]$. As $n \to \infty$, $t_n \to s$ and hence $\gamma(t_n) \to \gamma(s) = x$.

Because $X$ is Hausdorff, each sequence in $S$ has at most one limit, so assigning to each $x \in X$ a sequence in $S$ converging to $x$ defines an injection $X \hookrightarrow S^{\mathbb{N}}$. Thus $|X| \le |S|^{\aleph_0} \le \aleph_0^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
