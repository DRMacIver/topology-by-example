---
name: Specialisation preorder
aliases: [specialization preorder, specialisation order, specialization order, saturated set, upper set, lower set, principal upper set]
topics: [order-and-domain, basics]
summary: The preorder on a topological space defined by $x \le_\tau y$ if and only if $x \in \overline{\{y\}}$.
---
## Definition

In a topological space $X$, the **specialisation preorder** $\le_\tau$ is defined by
$$x \le_\tau y \iff x \in \overline{\{y\}}.$$
Equivalently, $x \le_\tau y$ if and only if every open set containing $x$ also contains $y$, since $x \in \overline{\{y\}}$ means every open neighbourhood of $x$ meets $\{y\}$.

The relation $\le_\tau$ is reflexive and transitive. It is antisymmetric (hence a partial order, the **specialisation order**) if and only if $X$ is [T₀](../properties/t0.md), and it is the equality relation if and only if $X$ is [T₁](../properties/t1.md).

## Upper sets, lower sets, and saturated sets

For a preordered set $(P, \le)$ and $S \subseteq P$:

- $S$ is an **upper set** (or *upward-closed*) if $x \in S$ and $x \le y$ imply $y \in S$. The **principal upper set** of $x$ is $\uparrow x = \{y \in P : x \le y\}$.
- $S$ is a **lower set** (or *downward-closed*) if $y \in S$ and $x \le y$ imply $x \in S$. The *principal lower set* of $y$ is $\downarrow y = \{x \in P : x \le y\}$.

In a topological space $X$, every open set is an upper set and every closed set is a lower set under $\le_\tau$; in particular, $\downarrow y = \overline{\{y\}}$ and $\uparrow x$ is the intersection of all open neighbourhoods of $x$. A subset $S \subseteq X$ is **saturated** if it equals the intersection of all open sets containing it, which holds if and only if $S$ is an upper set under $\le_\tau$. Compact saturated sets are the central objects in the definition of [well-filtered](../properties/well-filtered.md) and [coherent](../properties/coherent.md) spaces, and in the [Smyth powerdomain](../operators/smyth-powerdomain.md).
