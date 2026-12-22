---
name: Net
aliases: [subnet, cluster point, sequential closure, sequentially closed]
topics: [countability, basics]
summary: A function indexed by a directed set generalising sequences, together with subnets, cluster points, and sequential closure.
---
## Definition

A **net** in a set $X$ is a function $x : D \to X$ (written $(x_d)_{d \in D}$) whose domain $(D, \le)$ is a nonempty [directed](dcpo.md) preordered set (every $d_1, d_2 \in D$ have an upper bound $d_3 \in D$). Sequences are the special case $D = \mathbb{N}$.

In a topological space $X$:

- A net $(x_d)_{d \in D}$ *converges* to $x \in X$ if for every neighbourhood $U$ of $x$ there exists $d_0 \in D$ such that $x_d \in U$ for all $d \ge d_0$.
- A point $x \in X$ is a **cluster point** of $(x_d)_{d \in D}$ if for every neighbourhood $U$ of $x$ and every $d_0 \in D$ there exists $d \ge d_0$ with $x_d \in U$.
- A net $(y_e)_{e \in E}$ is a **subnet** of $(x_d)_{d \in D}$ if there is a map $\varphi : E \to D$ such that $y_e = x_{\varphi(e)}$ for all $e \in E$ and for every $d_0 \in D$ there exists $e_0 \in E$ with $\varphi(e) \ge d_0$ whenever $e \ge e_0$.

Nets completely capture general topologies: $x \in \overline{A}$ if and only if some net in $A$ converges to $x$; $f : X \to Y$ is continuous if and only if it preserves net convergence; $X$ is [Hausdorff](../properties/t2.md) if and only if every net converges to at most one point; and $X$ is [compact](../properties/compact.md) if and only if every net has a convergent subnet.

## Sequential closure

A subset $A \subseteq X$ is **sequentially closed** if every convergent sequence in $A$ has all of its limits in $A$. The **sequential closure** of $A$ is the set of all limits of convergent sequences in $A$. A space is [sequential](../properties/sequential.md) if every sequentially closed set is closed, and [Fréchet–Urysohn](../properties/frechet-urysohn.md) if the sequential closure of every subset equals its closure. Replacing sequences by nets indexed by well-ordered sets (transfinite sequences) yields [radial](../properties/radial.md) and [pseudoradial](../properties/pseudoradial.md) spaces.
