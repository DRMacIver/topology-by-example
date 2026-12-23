---
name: Spaces of orbits of layered pairings
aliases: []
parameters: a regular Hausdorff space $X$, a countable partially ordered set $P$ with a least element and a layered pairing of $X$ with labels in $P$
conditions:
  - {id: no-maximal, statement: '$P$ has no maximal element', lean: 'NoMaxOrder P'}
  - {id: one-label, statement: '$P$ has only one element', lean: '(Subsingleton P)'}
  - {id: separative, statement: '$P$ is separative', lean: '∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s'}
  - {id: compatible, statement: 'some element of $P$ other than the least one is compatible with every element of $P$', lean: '∃ p : P, ¬ p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s'}
  - {id: ccc, statement: '$X$ satisfies the countable chain condition', lean: '∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable'}
  - {id: not-ccc, statement: '$X$ has an uncountable family of disjoint nonempty open subsets', lean: '∃ (ι : Type) (_ : Uncountable ι) (U : ι → Set X), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧ Pairwise (Function.onFun Disjoint U)'}
  - {id: countable-pi-weight, statement: '$X$ has a countable $\pi$-base', lean: 'TopologyByExample.CountablePiWeight X'}
  - {id: nonseparable, statement: '$X$ is not separable', lean: '¬ TopologicalSpace.SeparableSpace X'}
  - {id: fixed-limit, statement: 'some point $x\in X$ is in the closure of a set $A\subseteq X$ but not in the closure of a countable subset of $A$, and the points of $A\cup\{x\}$ are fixed by $\sigma$ and have the least label', lean: '(R.HasFixedLimit ⊥)'}
  - {id: continuum, statement: '$|X|=\mathfrak c$', lean: 'Cardinal.mk X = Cardinal.continuum'}
  - {id: power, statement: '$|X|=2^{\mathfrak c}$', lean: 'Cardinal.mk X = 2 ^ Cardinal.continuum'}
lean:
  binders: "(X P : Type) [TopologicalSpace X] [T2Space X] [RegularSpace X] [PerfectSpace X] [Nonempty X] [PartialOrder P] [OrderBot P] [Countable P] (R : TopologyByExample.LayeredPairing X P)"
  space: "TopologyByExample.LayeredPairing.Space R"
  module: TopologyByExample.Spaces.LayeredPairSpaces
forms:
  subject: a space of orbits of a layered pairing
---
## Definition

Let $X$ be a nonempty regular Hausdorff space without isolated points, let $P$ be a countable partially ordered set with a least element $\bot$, and let $(\sigma,\ell)$ be a [layered pairing](../../glossary/layered-pairing.md) of $X$ with labels in $P$. For $x\in X$ and an open set $U\subseteq X$ with $x\in U$ let
$$U_x=\{y\in U:\ell(y)\ge\ell(x)\}.$$
These sets are the basic neighbourhoods of the points $x$ in a finer topology on the set $X$, the *layered topology*.

The points of the **space of orbits** $X_{\sigma,\ell}$ are the sets $\{z,\sigma(z)\}$ with $z\in X$. For a subset $G$ of $X$ let $G^*$ be the set of all orbits that are contained in $G$. We have $G^*\cap H^*=(G\cap H)^*$. The sets $G^*$, where $G$ is open in the layered topology, form a base of the topology of $X_{\sigma,\ell}$. So the sets $(U_z\cup V_{\sigma(z)})^*$ for open $U\ni z$ and $V\ni\sigma(z)$ form a neighbourhood base at the orbit of $z$.

Two elements of $P$ are *compatible* if some element of $P$ is greater than or equal to both. The order is *separative* if for all $p,q\in P$ with $p\not\le q$ some $r\ge q$ is incompatible with $p$.

## Description

Let $G$ and $H$ be nonempty and open in the layered topology. By the second property of a layered pairing there is a point $z\in G$ with $\sigma(z)\in H$. Its orbit lies in the closures of $G^*$ and $H^*$. So the closures of any two nonempty open sets meet. This makes the space [strongly connected](values/strongly-connected.md) and [not Urysohn](values/urysohn.md), but it is [Hausdorff](values/t2.md) and [locally connected](values/locally-connected.md).

The first property of a layered pairing gives accumulation points. The space is [countably compact](values/countably-compact.md). Its convergent sequences are [eventually constant](values/sequentially-discrete.md), and its compact subsets are [finite](values/anticompact.md).

The order of $P$ decides about category and semiregularity in many cases. The space is [a countable union of nowhere dense sets](values/meagre.md) if $P$ has no maximal element, and it is [of the second category](values/second-category.md) if there is only one label. It is [semiregular](values/semiregular.md) if $P$ is separative.
