---
name: Spaces of sequences with at most one infinite term
aliases: []
parameters: a countable partially ordered set $P$ with a least element
conditions:
  - {id: no-maximal, statement: '$P$ has no maximal element', lean: 'NoMaxOrder P'}
  - {id: separative, statement: '$P$ is separative', lean: '∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s'}
  - {id: compatible, statement: 'some element of $P$ other than the least one is compatible with every element of $P$', lean: '∃ p : P, ¬ p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s'}
lean:
  binders: "(P : Type) [PartialOrder P] [OrderBot P] [Countable P]"
  space: "TopologyByExample.HiddenValues.Single P"
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: a space of sequences with at most one infinite term
---
## Definition

Let $P$ be a countable partially ordered set with a least element $\bot$. Let $Y$ be the [Franklin–Rajagopalan space](../../spaces/franklin-rajagopalan-space/index.md), and let $Y^*=Y\cup\{\infty\}$ be its [one-point compactification](../../operators/one-point-compactification.md). Let $X$ be the set of all sequences $x=(x_k)_{k\in\mathbb N}$ in $Y^*$ such that $x_k=\infty$ for at most one index $k$, as a subspace of the countable power of $Y^*$.

Fix a sequence $e_0,e_1,\dots$ in which every element of $P$ occurs, with $e_0=\bot$, and a sequence $m_0,m_1,\dots$ of natural numbers in which every natural number occurs infinitely often, with $m_0=0$. If $x_k=\infty$, then the label of $x$ is $\ell(x)=e_{m_k}$. If no term of $x$ is equal to $\infty$, then $\ell(x)=\bot$.

The **space of sequences with at most one infinite term** is the set $X$ with the [layered topology](../../glossary/layered-topology.md) for the labels $\ell$.

## Description

The function $\ell$ has [dense layers](../../glossary/layered-topology.md). Let $U\subseteq X$ be a nonempty open set, and let $p=e_m$ be an element of $P$. Since $Y$ is dense in $Y^*$, there are a number $N$ and elements $y_0,\dots,y_{N-1}\in Y$ such that $U$ contains all $x\in X$ with $x_k=y_k$ for all $k<N$. There is an index $k\ge N$ with $m_k=m$. So $U$ contains a sequence whose term with index $k$ is $\infty$, and the label of this sequence is $p$.

Since $Y$ is [sequentially compact](../../spaces/franklin-rajagopalan-space/sequentially-compact.md), no sequence in $Y$ converges to $\infty$. So the position of an infinite term is preserved in limits of sequences, and this is the reason why the space is [sequentially compact](values/sequentially-compact.md). It is [totally separated](values/totally-separated.md) and [separable](values/separable.md). If $P$ has no maximal element, then it is [a union of countably many nowhere dense sets](values/meagre.md).
