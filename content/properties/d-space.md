---
name: '$d$-space'
aliases: [monotone convergence space]
role: secondary
lean: TopologyByExample.DSpace X
lean_invariant: TopologyByExample.Homeomorph.dSpace_iff
forms:
  adjective: '$d$-space'
  predicate: 'is a $d$-space'
  negation: 'is not a $d$-space'
  plural: 'are $d$-spaces'
  plural_negation: 'are not $d$-spaces'
---
## Definition

In a topological space $X$, the *[specialisation preorder](../glossary/specialisation-preorder.md)* is defined by $x \le_\tau y$ if and only if $x \in \overline{\{y\}}$, or equivalently every open set containing $x$ contains $y$. A subset $D \subseteq X$ is *[directed](../glossary/dcpo.md)* with respect to $\le_\tau$ if it is nonempty and any two elements $a, b \in D$ have an upper bound $c \in D$ with $a \le_\tau c$ and $b \le_\tau c$.

A space $X$ is a **$d$-space** (or **monotone convergence space**) if it is [T₀](t0.md) and every nonempty directed subset $D \subseteq X$ has a least upper bound $s$ in $(X, \le_\tau)$ such that $s \in \overline{D}$.

Equivalently, $(X, \le_\tau)$ is a [directed-complete partial order](../glossary/dcpo.md) and every open subset of $X$ is [Scott-open](../glossary/scott-topology.md) in $(X, \le_\tau)$: because every open set is upward-closed under $\le_\tau$, the condition $s \in \overline{D}$ means that every open neighbourhood of $s$ meets $D$ and therefore contains a tail of $D$.

## Motivation

$d$-spaces arise in domain theory and non-Hausdorff topology as the spaces in which directed families in the specialisation order converge to their suprema. Every [sober](sober.md) space and every [T₁](t1.md) space is a $d$-space, so the property sits strictly between T₀ and sobriety in the non-Hausdorff hierarchy. Because $d$-spaces are closed under products, retracts, and function spaces, they form a convenient Cartesian-closed-friendly setting for order-theoretic topology.
