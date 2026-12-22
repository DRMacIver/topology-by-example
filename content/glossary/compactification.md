---
name: Compactification
aliases: [remainder, Wallman compactification, Hewitt realcompactification, realcompactification]
topics: [compactness]
summary: A compact space containing a given space as a dense subspace, together with its remainder and the ordering of Hausdorff compactifications.
---
## Definition

A **compactification** of a topological space $X$ is a pair $(Y, e)$ consisting of a [compact](../properties/compact.md) space $Y$ and an [embedding](perfect-and-proper-maps.md) $e : X \to Y$ whose image $e(X)$ is dense in $Y$. Identifying $X$ with $e(X)$, the complement $Y \setminus X$ is called the **remainder** of the compactification.

In most contexts one considers *Hausdorff compactifications*, where $Y$ is additionally [Hausdorff](../properties/t2.md). A space $X$ admits a Hausdorff compactification if and only if $X$ is [Tychonoff](../properties/tychonoff-space.md) (completely regular and $T_1$).

## Ordering and canonical compactifications

Given two Hausdorff compactifications $Y_1$ and $Y_2$ of $X$, one writes $Y_1 \le Y_2$ if there is a continuous map $f : Y_2 \to Y_1$ fixing $X$ pointwise; such a map is automatically surjective and unique. Two compactifications are *equivalent* if there is a homeomorphism between them fixing $X$ pointwise.

- Every Tychonoff space $X$ has a largest Hausdorff compactification up to equivalence, the [Stone–Čech compactification](stone-cech-compactification.md) $\beta X$.
- A non-compact Hausdorff space $X$ has a smallest Hausdorff compactification if and only if $X$ is [locally compact](../properties/locally-compact.md), in which case it is the [one-point compactification](../operators/one-point-compactification.md) $\alpha X = X \cup \{\infty\}$.
- For any $T_1$ space $X$, the **Wallman compactification** $wX$ is constructed from ultrafilters of closed subsets of $X$; it is always compact and $T_1$, and it is Hausdorff (and coincides with $\beta X$) precisely when $X$ is [normal](../properties/normal.md).
- Inside $\beta X$, the **Hewitt realcompactification** $\upsilon X$ is the subspace of points $p \in \beta X$ such that every continuous function $f : X \to \mathbb{R}$ extends continuously to $X \cup \{p\}$; $X$ is [realcompact](../properties/realcompact.md) if and only if $X = \upsilon X$.
