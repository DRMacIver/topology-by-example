---
name: Layered topologies
aliases: []
parameters: a Tychonoff space $X$, a countable partially ordered set $P$ and a spread function $\ell:X\to P$
conditions:
  - {id: least, statement: '$P$ has a least element', lean: '∃ p : P, ∀ q, p ≤ q'}
  - {id: finitely-compatible, statement: 'every element of $P$ lies above an element of a set $D\subseteq P$ such that each $q\in P$ is compatible with only finitely many elements of $D$', lean: '∃ D : Set P, (∀ q, ∃ p ∈ D, p ≤ q) ∧ ∀ q, {p ∈ D | ∃ r, p ≤ r ∧ q ≤ r}.Finite'}
  - {id: escaping, statement: 'there is a sequence of distinct elements of $P$, only finitely many of which lie above any given element', lean: '∃ p : ℕ → P, Function.Injective p ∧ ∀ q, {n | q ≤ p n}.Finite'}
  - {id: exhausted, statement: '$P$ is the union of an increasing sequence of upper sets, each of which omits an element below a fixed element $t$', lean: '∃ (t : P) (Q : ℕ → Set P), (∀ n, IsUpperSet (Q n)) ∧ Monotone Q ∧ (∀ p, ∃ n, p ∈ Q n) ∧ ∀ n, ∃ p ≤ t, p ∉ Q n'}
  - {id: minimal, statement: '$P$ has a minimal element', lean: '∃ p : P, IsMin p'}
  - {id: maximal, statement: '$P$ has a maximal element', lean: '∃ p : P, IsMax p'}
  - {id: no-maximal, statement: '$P$ has no maximal element', lean: 'NoMaxOrder P'}
  - {id: separative, statement: '$P$ is separative', lean: '∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s'}
  - {id: not-separative, statement: '$P$ is not separative', lean: '∃ p q : P, ¬ p ≤ q ∧ ∀ r, q ≤ r → ∃ s, p ≤ s ∧ r ≤ s'}
  - {id: branching, statement: 'some element of $P$ lies below two incompatible elements', lean: '∃ p q r : P, p ≤ q ∧ p ≤ r ∧ ∀ s, q ≤ s → ¬ r ≤ s'}
  - {id: ccc, statement: '$X$ satisfies the countable chain condition', lean: '∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable'}
  - {id: countable-pi-weight, statement: '$X$ has a countable $\pi$-base', lean: 'TopologyByExample.CountablePiWeight X'}
  - {id: nonseparable, statement: '$X$ is not separable', lean: '¬ TopologicalSpace.SeparableSpace X'}
  - {id: not-countably-tight, statement: '$X$ is not countably tight', lean: '¬ TopologyByExample.CountablyTightSpace X'}
  - {id: dispersion-point, statement: '$X$ has a dispersion point', lean: 'TopologyByExample.HasDispersionPoint X'}
  - {id: totally-separated, statement: '$X$ is totally separated', lean: 'TotallySeparatedSpace X'}
  - {id: continuum, statement: '$|X|=\mathfrak c$', lean: 'Cardinal.mk X = Cardinal.continuum'}
  - {id: power, statement: '$|X|=2^{\mathfrak c}$', lean: 'Cardinal.mk X = 2 ^ Cardinal.continuum'}
lean:
  binders: "(X P : Type) [TopologicalSpace X] [T35Space X] [PerfectSpace X] [Nonempty X] [PartialOrder P] [Countable P] [TopologyByExample.ConnectedOrder P] (ℓ : X → P) [TopologyByExample.Spread ℓ]"
  space: "TopologyByExample.Layered ℓ"
  module: TopologyByExample.Spaces.LayeredValues
forms:
  subject: a layered topology
---
## Definition

Let $X$ be a nonempty [Tychonoff](../../properties/tychonoff-space.md) space without isolated points. Let $P$ be a
countable partially ordered set with more than one element, in which any two elements are joined by
a finite chain of elements with neighbouring ones comparable. A function $\ell:X\to P$ is *spread* if every
infinite subset of $X$ has an accumulation point $x$ with $\ell(x)=p$, for each $p\in P$. Fix a
spread function $\ell$. The set $X_p=\{x\in X:\ell(x)=p\}$ is the *layer* of $p$, and $X_{\ge p}$ denotes
the union of the layers $X_q$ with $q\ge p$.

The **layered topology** on the set $X$ has as basic neighbourhoods of a point $x$ the sets
$U\cap X_{\ge\ell(x)}$, where $U$ is an open neighbourhood of $x$ in the given topology. If $y$ belongs to two sets $U\cap X_{\ge p}$ and $V\cap X_{\ge q}$ of this form, then both contain $U\cap V\cap X_{\ge\ell(y)}$,
so these sets form a base. The resulting space is denoted by $X_\ell$. Its topology is finer than that of $X$, and each $X_{\ge p}$ is
open in $X_\ell$.

Two elements of $P$ are *compatible* if some element of $P$ lies above both, where each element lies above and below itself. The order
is *separative* if for all $p,q$ with $p\not\le q$ some $r\ge q$ is incompatible with $p$.

## Description

Every nonempty open set $U$ of $X$ meets every layer in an infinite set. Otherwise remove the finitely many points of
$U\cap X_p$ from $U$. The rest is a nonempty open set $W$, and $W$ contains the closure in $X$ of some nonempty open set. That set is infinite, since $X$ is a Hausdorff space without
isolated points, and it has an accumulation point in $X_p\cap W$, a contradiction. It follows that, for $p\le q$, each point of $U\cap X_p$ lies in the closure of $U\cap X_q$ in $X_\ell$.

This makes the space $X_\ell$ [not regular](values/regular.md) and its compact sets [finite](values/anticompact.md).
The two topologies have [the same continuous functions into regular spaces](../../theorems/layered-topologies-regular-targets.md), so $X_\ell$
is [pseudocompact](values/pseudocompact.md). Covering properties, category and
semiregularity of $X_\ell$ depend on the order of $P$. For example, $X_\ell$ is [semiregular](values/semiregular.md) if $P$ is separative, and [not semiregular](values/not-semiregular.md) otherwise.
