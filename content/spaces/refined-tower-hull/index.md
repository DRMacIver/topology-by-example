---
name: Refined convex hull of the Franklin–Rajagopalan space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RefinedTowerHull
  module: TopologyByExample.Spaces.TowerHull
forms:
  subject: the refined convex hull of the Franklin–Rajagopalan space
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md), with the notation of its page. Its points are the natural numbers and the indices $\alpha<\tau$. The sets $C_\alpha\subseteq\mathbb N$ have the property that $C_\alpha\setminus C_\beta$ is finite for $\alpha\le\beta$, and the sets $D_\alpha=\{\beta:\beta\le\alpha\}\cup C_\alpha$ are compact and open in $X$.

For $x\in X$ let $c(x)\in\mathbb R^X$ be the point with the coordinates
$$c(x)_n=\begin{cases}1&\text{if }x=n,\\0&\text{otherwise,}\end{cases}\qquad c(x)_\alpha=\begin{cases}1&\text{if }x\in D_\alpha,\\0&\text{otherwise}\end{cases}$$
for $n\in\mathbb N$ and $\alpha<\tau$. In $c(0),c(1),\dots$ the numerals always denote natural numbers, not indices. Since the sets $\{n\}$ and $D_\alpha$ are clopen, the map $c\colon X\to\mathbb R^X$ is continuous for the product topology on $\mathbb R^X$. Let $K$ be the closure of the convex hull of $\{c(x):x\in X\}$ in $\mathbb R^X$, and let $A=\{c(\alpha):\alpha<\tau\}$. The origin $0$ of $\mathbb R^X$ does not belong to $A$, since $c(\alpha)_\alpha=1$, but [it belongs to the closure of $A$, and it is the only such point outside $A$](results/closure-of-index-points.md). In particular $0\in K$.

The points of the space are those of $K$. A set $U$ is open if it is the union of a set that is open in $K$ and a set $V\setminus A$ with $V$ open in $K$. So the points other than $0$ keep their neighbourhoods in $K$, and the sets $V\setminus A$, with $V$ an open neighbourhood of $0$ in $K$, are a neighbourhood base at $0$. In other words, the space consists of [sheets over $K$ glued along $A$](../../glossary/sheets-glued-along-a-set.md) with one label. The space is called the **refined convex hull of the Franklin–Rajagopalan space**.

## Description

The set $K$ is [contained in $[0,1]^X$](results/inequalities.md) and closed, so it is compact. It is also [sequentially compact](results/hull-sequentially-compact.md).

The space is [functionally Hausdorff](functionally-hausdorff.md), but [not regular](regular.md) and [not semiregular](semiregular.md): the origin cannot be separated from the closed set $A$. It is [separable](separable.md), [sequentially compact](sequentially-compact.md), [path connected](path-connected.md) and [locally path connected](locally-path-connected.md). It [does not have countable tightness](countable-tightness.md). In particular it is not first countable, in agreement with the theorem that [first countable, countably compact Hausdorff spaces are regular](../../theorems/first-countable-t2-countably-compact-implies-regular.md).
