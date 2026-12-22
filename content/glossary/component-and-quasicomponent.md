---
name: Connected component and quasicomponent
aliases: [connected component, path component, quasicomponent]
topics: [connectedness]
summary: Maximal connected subsets, maximal path-connected subsets, and intersections of clopen neighbourhoods of a point.
---
## Definition

Let $X$ be a topological space and $x \in X$.

- The **connected component** of $x$ in $X$ is the largest [connected](../properties/connected.md) subset of $X$ containing $x$ (equivalently, the union of all connected subsets containing $x$). Connected components are always closed and partition $X$.
- The **path component** of $x$ in $X$ is the largest [path-connected](../properties/path-connected.md) subset of $X$ containing $x$ (equivalently, the set of points joined to $x$ by a continuous path $[0, 1] \to X$). Path components partition $X$ but need not be closed.
- The **quasicomponent** of $x$ in $X$ is the intersection of all [clopen](clopen-set.md) subsets of $X$ containing $x$. Quasicomponents are always closed and partition $X$.

## Inclusion and separation

For every point $x \in X$,
$$\text{path component of } x \;\subseteq\; \text{connected component of } x \;\subseteq\; \text{quasicomponent of } x.$$
Both inclusions can be strict: in the [closed topologist's sine curve](../spaces/topologists-sine-curve/index.md), the space is connected (one connected component) but has two path components; in non-compact spaces, a quasicomponent need not be connected, distinguishing [totally disconnected](../properties/totally-disconnected.md) spaces (singleton connected components) from [totally separated](../properties/totally-separated.md) spaces (singleton quasicomponents). In every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space, however, connected components and quasicomponents coincide (giving [connected quasicomponents](../properties/connected-quasicomponents.md)).
