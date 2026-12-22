---
name: Finite traces of an independent family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.ContinuumIndependentPowerset.nonempty}
lean:
  type: TopologyByExample.ContinuumIndependentPowerset
  module: TopologyByExample.Spaces.IndependentPowerset
forms:
  subject: the space of traces of an independent family
---
## Definition

Let $\mathcal A$ be a family of $2^{\mathfrak c}$ subsets of a set $D$ of cardinality
$\mathfrak c$ that is *independent*, meaning that no intersection of finitely many members is
contained in a further member. One choice takes for $D$ the pairs $(F,\mathcal G)$ of a finite subset $F$ of
$\mathbb R$ and a finite family $\mathcal G$ of finite subsets of $\mathbb R$. For
$S\subseteq\mathbb R$, let $A_S$ consist of the pairs with $S\cap F=G\cap F$ for some
$G\in\mathcal G$, and let $\mathcal A$ be the family of all the sets $A_S$. Given finitely many
sets $S_i$ and a set $T$ different from all of them, let $F$ contain a point of each
$S_i\mathbin\triangle T$, and let $\mathcal G$ consist of the sets $S_i\cap F$. Then
$(F,\mathcal G)$ is in every $A_{S_i}$ and not in $A_T$.

Let $X$ be the disjoint union of $D$ and the set of all subfamilies of $\mathcal A$. The
*trace* of a point $d\in D$ is $\{A\in\mathcal A:d\in A\}$, and the trace of a family
$y\subseteq\mathcal A$ is $y$ itself. For a finite $F\subseteq\mathcal A$ let $O_F$ be the set
of points whose trace contains $F$. The points of $D$ are isolated, and the sets $O_F$ with
$F\subseteq y$ finite form a neighbourhood basis at $y$.

## Description

The points of $D$ are dense, so the space has [density at most $\mathfrak c$](density-at-most-c.md),
but it has [more than $2^{\mathfrak c}$ points](cardinality-at-most-2-to-c.md). It is
[T₀](t0.md), [semiregular](semiregular.md), [compact](compact.md) and
[pseudoradial](pseudoradial.md).

A set of the form $O_F$ is regular open. Indeed, every point of $D$ in the closure of $O_F$ is
in $O_F$. If a family $y$ is in the interior of the closure, some finite $G\subseteq y$ has
$O_G\cap D\subseteq O_F\cap D$. By independence $F\subseteq G$, so $F\subseteq y$.
