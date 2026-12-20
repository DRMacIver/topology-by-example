---
name: Alexandrov topology
aliases: [Alexandroff topology, upper-set topology, upper topology, lower topology]
topics: [order-and-domain]
summary: The topology on a preordered set whose open sets are all upper sets, and the related upper and lower topologies.
---
## Definition

Let $(P, \le)$ be a preordered set. The **Alexandrov topology** (or **upper-set topology**) on $P$ is the topology in which a subset $U \subseteq P$ is open if and only if $U$ is an [upper set](specialisation-preorder.md). Because arbitrary intersections and arbitrary unions of upper sets are upper sets, this is the finest topology on $P$ whose specialisation preorder is $\le$, and the principal upper sets $\uparrow x = \{y \in P : x \le y\}$ form the minimal neighbourhood base at each $x \in P$.

This sets up a bijection between preorders on a set $X$ and topologies on $X$ that are [Alexandrov](../properties/alexandrov.md) (arbitrary intersections of open sets are open); restricting to partial orders gives a bijection with [T₀](../properties/t0.md) Alexandrov spaces, and in particular with all finite T₀ spaces.

## Upper and lower topologies

Two coarser topologies are also defined from a preorder $(P, \le)$:

- The **upper topology** $\upsilon(P)$ is the coarsest topology on $P$ in which every principal lower set $\downarrow x = \{y \in P : y \le x\}$ is closed. It is the coarsest topology whose specialisation preorder is $\le$.
- The **lower topology** $\omega(P)$ is the coarsest topology on $P$ in which every principal upper set $\uparrow x$ is closed; its specialisation preorder is the reverse preorder $\ge$.

Between the two extremes for $\le$ sits the [Scott topology](scott-topology.md):
$$\upsilon(P) \subseteq \sigma(P) \subseteq \alpha(P),$$
where $\alpha(P)$ denotes the Alexandrov topology. When $P$ is finite, every directed subset has a maximum element, so $\sigma(P) = \alpha(P)$. Examples of Alexandrov topologies include the [Sierpiński space](../spaces/sierpinski-space/index.md) and the [divisor topology](../spaces/divisor-topology/index.md).
