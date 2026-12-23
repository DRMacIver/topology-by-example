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

In a $d$-space every set directed by the [specialisation order](../glossary/specialisation-preorder.md) has a supremum, and the set converges to it. These spaces, also called monotone convergence spaces, are the topological form of the directed complete orders used in domain theory. Every [T₁](../theorems/t1-implies-d-space.md) space is a $d$-space, since its specialisation order is trivial, and so is every [T₀ well-filtered](../theorems/well-filtered-t0-implies-d-space.md) space, in particular every [sober](sober.md) one. The [right order topology on the reals](../spaces/right-order-reals/index.md) is T₀ but not a $d$-space.
