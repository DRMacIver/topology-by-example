---
name: 'Locally simply connected locally Hausdorff spaces with a countable dispersion set'
kind: implication
hypotheses: [locally-hausdorff, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.LocalSimpleExtensions.of_locallyHausdorff_dispersion
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) that is [locally path connected](../properties/locally-path-connected.md) and [semilocally simply connected](../properties/semilocally-simply-connected.md) is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Let $x \in X$ and let $W$ be a neighbourhood of $x$. By semilocal simple connectivity and local path connectedness, there is an open neighbourhood $U$ of $x$ such that every loop in $U$ is nullhomotopic in $X$.

We first claim that $U$ contains no continuous injective image of $S^1$. Suppose $e \colon S^1 \to X$ is continuous and injective with image in $U$. Then the loop $e$ contracts in $X$, yielding a continuous homotopy $F \colon [0, 1] \times S^1 \to X$ from $e$ to a constant map. Because $X$ is locally Hausdorff, $F$ admits a monotone–light factorisation $F = q \circ g$ through a compact Hausdorff space $Y$, where $q \colon Y \to X$ has totally disconnected fibres. Since $X$ is $T_1$ with a countable dispersion set, $Y$ has covering dimension at most one. The map $w \mapsto g(0, w)$ is a continuous injection $S^1 \to Y$, hence a closed embedding, so it admits a continuous retraction $r \colon Y \to S^1$. On the other hand, $g(\{1\} \times S^1)$ is a connected subset of a single fibre of $q$, hence a singleton. Thus $r \circ g$ is a contraction of $S^1$, which is impossible.

Now choose an open Hausdorff neighbourhood $H$ of $x$ and let $V$ be the path component of $x$ in an open neighbourhood $S \subseteq W \cap U \cap H$ of $x$. Then $V$ is an open path-connected neighbourhood of $x$ contained in $W$. As a subspace of $H$, $V$ is Hausdorff (hence has unique sequential limits) and inherits a countable dispersion set, while containing no continuous injective image of $S^1$. Consequently every loop in $V$ contracts in $V$, so $V$ is simply connected. $\blacksquare$
