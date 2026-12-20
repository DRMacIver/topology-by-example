---
name: Refinement and locally finite family
aliases: [refinement, locally finite, point-finite, star-finite, discrete family, '$\sigma$-locally finite', open cover]
topics: [compactness, separation]
summary: Covers refining a given cover, and finiteness conditions (locally finite, point-finite, discrete, $\sigma$-locally finite) on families of subsets.
---
## Definition

Let $X$ be a topological space and let $\mathcal{U}$ and $\mathcal{V}$ be families of subsets of $X$.

- $\mathcal{V}$ **refines** $\mathcal{U}$ (or is a **refinement** of $\mathcal{U}$) if every $V \in \mathcal{V}$ is contained in some $U \in \mathcal{U}$. When $\mathcal{U}$ and $\mathcal{V}$ are covers of $X$ (that is, $\bigcup \mathcal{U} = \bigcup \mathcal{V} = X$), $\mathcal{V}$ is a covering refinement of $\mathcal{U}$; it is an *open refinement* if every $V \in \mathcal{V}$ is open.
- A family $\mathcal{A}$ of subsets of $X$ is **locally finite** if every point $x \in X$ has a neighbourhood meeting at most finitely many members of $\mathcal{A}$.
- $\mathcal{A}$ is **discrete** if every point $x \in X$ has a neighbourhood meeting at most one member of $\mathcal{A}$.
- $\mathcal{A}$ is **point-finite** if every point $x \in X$ belongs to at most finitely many members of $\mathcal{A}$.
- $\mathcal{A}$ is **star-finite** if every member $A \in \mathcal{A}$ meets at most finitely many members of $\mathcal{A}$.
- $\mathcal{A}$ is **$\sigma$-locally finite** (respectively **$\sigma$-discrete**) if it is a countable union of locally finite (respectively discrete) families.

## Role in covering and metrization theorems

Every discrete family is locally finite, and every locally finite family is point-finite. Requiring every open cover to have an open refinement of a given type defines the hierarchy of covering properties:

- locally finite open refinement: [paracompact](../properties/paracompact.md);
- point-finite open refinement: [metacompact](../properties/metacompact.md);
- $\sigma$-locally finite open refinement: [subparacompact](../properties/subparacompact.md);
- star-finite open refinement: [strongly paracompact](../properties/strongly-paracompact.md).

By the Nagata–Smirnov metrization theorem, a [regular](../properties/regular.md) [T₁](../properties/t1.md) space is [metrizable](../properties/metrizable.md) if and only if it has a [$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md) (equivalently, by Bing's theorem, a $\sigma$-discrete base). Discrete families of closed sets also govern [collectionwise normality](../properties/collectionwise-normal.md).
