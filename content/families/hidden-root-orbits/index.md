---
name: Spaces of orbits of families with hidden root values
aliases: []
parameters: an uncountable set $I$ and a countable partially ordered set $P$ with a least element
conditions:
  - {id: no-maximal, statement: '$P$ has no maximal element', lean: 'NoMaxOrder P'}
  - {id: separative, statement: '$P$ is separative', lean: '∀ p q : P, ¬ p ≤ q → ∃ r, q ≤ r ∧ ∀ s, p ≤ s → ¬ r ≤ s'}
  - {id: continuum, statement: '$|I|=\mathfrak c$', lean: 'Cardinal.mk I = Cardinal.continuum'}
  - {id: power, statement: '$|I|=2^{\mathfrak c}$', lean: 'Cardinal.mk I = 2 ^ Cardinal.continuum'}
lean:
  binders: "(I P : Type) [Uncountable I] [PartialOrder P] [OrderBot P] [Countable P]"
  space: "TopologyByExample.HiddenValues.Swap I P"
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: a space of orbits of families with hidden root values
---
## Definition

Let $I$ be an uncountable set, and let $P$ be a countable partially ordered set with a least element $\bot$.

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set, let $0\in C$ be the sequence of zeros and let $\mathbf 1\in C$ be the sequence of ones. For $a,b\in C$ let $a+b\in C$ be the sequence of the sums $a_n+b_n$ modulo $2$. This is a continuous group operation in which every element is its own inverse.

Let $T$ be the set of nonempty finite sequences in $I$. The *parent* of a sequence $t\in T$ of length at least two is the sequence $t'\in T$ that arises from $t$ by deleting the first term. So a sequence $t$ has the children $(i,t)$ with $i\in I$.

Consider pairs of two *root values* $(u,v)\in C\times C$ and a family $x=(a_t,b_t)_{t\in T}$ in $C\times C$. Such a pair is *regular* at $t\in T$ if $(a_t,b_t)=(u+v,u)$ in case $t$ has length one, and $(a_t,b_t)=(0,a_{t'})$ in case $t$ has the parent $t'$. Let $X$ be the set of all pairs $(u,v,x)$ that are regular at all but countably many $t\in T$. We give $X$ the coarsest topology for which all maps $\beta_t:X\to C$, $\beta_t(u,v,x)=b_t$, with $t\in T$ are continuous.

Let $\sigma:X\to X$ be the map with
$$\sigma\big(u,v,(a_t,b_t)_{t\in T}\big)=\big(v,u,(a_t,b_t+a_t)_{t\in T}\big).$$
A point $z\in X$ is regular at $t$ if and only if $\sigma(z)$ is regular at $t$. For sequences of length one this follows from $u+(u+v)=v$, and for all others from $a_{t'}+0=a_{t'}$. So $\sigma$ is well defined. We have $\sigma\circ\sigma=\mathrm{id}$. The *orbit* of $z$ is the set $\{z,\sigma(z)\}$.

Fix a sequence $e_0,e_1,\dots$ in which every element of $P$ occurs, with $e_0=\bot$. For $u\in C$ let $\lambda(u)=e_n$, where $n$ is the least index with $u_n=1$, and let $\lambda(0)=\bot$. Every element of $P$ is a value of $\lambda$. The function $\lambda$ has the following continuity property. If $u^k$ converges to $u$ in $C$, then $\lambda(u)\le\lambda(u^k)$ for all but finitely many $k$. For if $u_n=1$ and $n$ is the least such index, then almost all $u^k$ agree with $u$ up to the index $n$, and so $\lambda(u^k)=\lambda(u)$. If $u=0$, then $\lambda(u)=\bot$.

We give the set $X$ the [layered topology](../../glossary/layered-topology.md) for the labels $\ell(u,v,x)=\lambda(u)$. The points of the **space of orbits of families with hidden root values** are the orbits of $\sigma$. For a subset $G$ of $X$ let $G^*$ be the set of all orbits that are contained in $G$. We have $G^*\cap H^*=(G\cap H)^*$. The sets $G^*$, where $G$ is open in the layered topology, form a base of the topology of the space of orbits.

## Description

The following three properties are used in the proofs.

*Extension.* Let $A\subseteq T$ be countable, let $u,v\in C$, and let elements $y_t\in C\times C$ for $t\in A$ be given. Then there is a point $(u,v,x)\in X$ with $x_t=y_t$ for all $t\in A$ that is regular outside $A$. It is defined by recursion on the length of $t$. In particular, the maps $\beta_t$ map $X$ onto a dense subset of $C^T$. The map $\sigma$ is not continuous in the topology of $X$. For $\beta_t(z)+\beta_t(\sigma(z))$ is the first member of the pair of $z$ at $t$, and every nonempty open subset of $X$ contains points for which this first member is any given element of $C$.

*Determination.* A point $z=(u,v,x)$ of $X$ is determined by the values $\beta_t(z)$ for all $t\in T$. Given two points of $X$ and some $t\in T$, there is a child $r=(i,t)$ of $t$ at which both points are regular, and then the values of $\beta_r$ are the first members of the pairs at $t$. So the values of the maps $\beta_r$ determine all pairs. A sequence of length one at which both points are regular gives $u+v$ and $u$. So $X$ is homeomorphic to a subspace of $C^T$, and it is a regular Hausdorff space.

*Orbits between open sets.* Let $U,V\subseteq X$ be nonempty open sets, let $p,q\in P$, and let $D\subseteq X$ be countable. Then there is a point $z\in U\setminus D$ with $\sigma(z)\in V$, $\ell(z)=p$ and $\ell(\sigma(z))=q$. To see this, let $F\subseteq T$ be a finite set and let $y\in U$ and $y'\in V$ be such that $U$ contains all points that agree with $y$ in the values $\beta_t$ for $t\in F$, and $V$ contains all points that agree with $y'$ in these values. Choose $i\in T\setminus F$ and an element $c\in C$ that is different from $\beta_i(d)$ for all $d\in D$. By the extension property there is a point $z$ with first root value in $\lambda^{-1}(p)$, second root value in $\lambda^{-1}(q)$, the pairs $(\beta_t(y)+\beta_t(y'),\beta_t(y))$ for $t\in F$, and the pair $(0,c)$ at $i$. Then $\beta_t(\sigma(z))=\beta_t(y')$ for all $t\in F$.

It follows that for any two nonempty sets $G$ and $H$ that are open in the layered topology and every countable set $D\subseteq X$ there is a point $z\in G\setminus D$ with $\sigma(z)\in H$. In particular, $G^*$ is not empty.

The spaces of the family are [strongly connected](values/strongly-connected.md), [locally connected](values/locally-connected.md) and [sequentially compact](values/sequentially-compact.md) [Hausdorff](values/t2.md) spaces. All their paths [are constant](values/totally-path-disconnected.md). They satisfy the [countable chain condition](values/countable-chain-condition.md), but they are [not separable](values/separable.md).
