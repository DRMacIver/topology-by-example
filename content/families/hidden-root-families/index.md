---
name: Spaces of families with hidden root values
aliases: []
parameters: an uncountable set $I$ and a countable partially ordered set $P$ with a least element
conditions:
  - {id: no-maximal, statement: '$P$ has no maximal element', lean: 'NoMaxOrder P'}
  - {id: separative, statement: '$P$ is separative', lean: '∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s'}
  - {id: compatible, statement: 'some element of $P$ other than the least one is compatible with every element of $P$', lean: '∃ p : P, ¬ p ≤ ⊥ ∧ ∀ r, ∃ s, p ≤ s ∧ r ≤ s'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
lean:
  binders: "(I P : Type) [Uncountable I] [PartialOrder P] [OrderBot P] [Countable P]"
  space: "TopologyByExample.HiddenValues.Tree I P"
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: a space of families with hidden root values
---
## Definition

Let $I$ be an uncountable set, and let $P$ be a countable partially ordered set with a least element $\bot$.

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set, let $0\in C$ be the sequence of zeros and let $\mathbf 1\in C$ be the sequence of ones. For $a,b\in C$ let
$$s(a,b)=\sum_{n=0}^\infty\frac{a_n+b_n}{3^{n+1}}.$$
This defines a continuous surjection $s:C\times C\to[0,1]$, since the digits $a_n+b_n$ can be any elements of $\{0,1,2\}$. For a fixed $a$ the map $b\mapsto s(a,b)$ is injective. For if $n$ is the least index with $b_n\ne b'_n$, then the terms with index $n$ contribute $3^{-(n+1)}$ to $|s(a,b)-s(a,b')|$, and all later terms together contribute at most $\frac12\cdot3^{-(n+1)}$. As $C$ is compact, the map is an embedding of $C$.

Let $T$ be the set of nonempty finite sequences in $I$. The *parent* of a sequence $t\in T$ of length at least two is the sequence $t'\in T$ that arises from $t$ by deleting the first term. So a sequence $t$ has the children $(i,t)$ with $i\in I$.

Consider pairs of a *root value* $u\in C$ and a family $x=(a_t,b_t)_{t\in T}$ in $C\times C$. Such a pair is *regular* at $t\in T$ if $(a_t,b_t)=(0,u)$ in case $t$ has length one, and $(a_t,b_t)=(0,a_{t'})$ in case $t$ has the parent $t'$. Let $X$ be the set of all pairs $(u,x)$ that are regular at all but countably many $t\in T$. We give $X$ the coarsest topology for which all maps
$$s_t:X\to[0,1],\qquad s_t(u,x)=s(a_t,b_t),$$
with $t\in T$ are continuous.

Fix a sequence $e_0,e_1,\dots$ in which every element of $P$ occurs, with $e_0=\bot$. For $u\in C$ let $\lambda(u)=e_n$, where $n$ is the least index with $u_n=1$, and let $\lambda(0)=\bot$. Every element of $P$ is a value of $\lambda$. The function $\lambda$ has the following continuity property. If $u^k$ converges to $u$ in $C$, then $\lambda(u)\le\lambda(u^k)$ for all but finitely many $k$. For if $u_n=1$ and $n$ is the least such index, then almost all $u^k$ agree with $u$ up to the index $n$, and so $\lambda(u^k)=\lambda(u)$. If $u=0$, then $\lambda(u)=\bot$.

The **space of families with hidden root values** is the set $X$ with the [layered topology](../../glossary/layered-topology.md) for the labels $\ell(u,x)=\lambda(u)$. When $P$ has only one element, this is the topology of $X$.

## Description

The points of $X$ have two properties that are used in all proofs.

*Extension.* Let $A\subseteq T$ be countable, let $u\in C$, and let elements $y_t\in C\times C$ for $t\in A$ be given. Then there is a point $(u,x)\in X$ with $x_t=y_t$ for all $t\in A$ that is regular outside $A$. It is defined by recursion on the length of $t$. In particular, the numbers $s_t(u,x)$ for $t\in A$ and the root value can be prescribed. So the maps $s_t$ map $X$ onto a dense subset of $[0,1]^T$, and $\ell$ has [dense layers](../../glossary/layered-topology.md). The root value cannot be seen in finitely many of the numbers $s_t$.

*Determination.* A point of $X$ is determined by all the numbers $s_t(u,x)$. Let $(u,x),(v,y)\in X$ be points for which these numbers agree, with $x=(a_t,b_t)$ and $y=(c_t,d_t)$. For every $t\in T$ there is some $i\in I$ such that both points are regular at the child $r=(i,t)$. Then $s(0,a_t)=s_r(u,x)=s_r(v,y)=s(0,c_t)$, so $a_t=c_t$. Now $s(a_t,b_t)=s(a_t,d_t)$ gives $b_t=d_t$. In the same way a sequence of length one at which both points are regular gives $u=v$. So $X$ is homeomorphic to a subspace of $[0,1]^T$. It is a completely regular Hausdorff space.

The spaces of the family are [connected](values/connected.md), [locally connected](values/locally-connected.md) and [functionally Hausdorff](values/functionally-hausdorff.md), and [all their paths are constant](values/totally-path-disconnected.md). They are [sequentially compact](values/sequentially-compact.md). They satisfy the [countable chain condition](values/countable-chain-condition.md), but they are [not separable](values/separable.md). If $P$ has no maximal element, then they are [unions of countably many nowhere dense sets](values/meagre.md).
