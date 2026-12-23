---
name: Layered topology of a labelled space
aliases: [layered topology, dense layers]
topics: [basics]
summary: A finer topology on a space whose points are labelled by a preordered set. A neighbourhood of a point need only contain nearby points with greater or equal labels.
---
## Definition

Let $X$ be a space, let $P$ be a set with a reflexive and transitive relation $\le$, and let $\ell:X\to P$ be a function. The value $\ell(x)$ is the *label* of $x$. For an open set $U\subseteq X$ and $p\in P$ let
$$U_{\ge p}=\{y\in U:\ell(y)\ge p\}.$$
These sets form a base of a topology on the set $X$, the **layered topology**. For if $x\in U_{\ge p}\cap V_{\ge q}$, then $x\in(U\cap V)_{\ge\ell(x)}\subseteq U_{\ge p}\cap V_{\ge q}$. The sets $U_{\ge\ell(x)}$ for the open sets $U\ni x$ form a neighbourhood base at $x$. The layered topology is finer than the topology of $X$. On each set $\ell^{-1}(p)$ the two topologies induce the same subspace topology.

The function $\ell$ has **dense layers** if every nonempty open subset of $X$ contains points with every label.

## Two orders

For most applications $P$ is a countable partially ordered set with a least element. Two elements of $P$ are *compatible* if some element is greater than or equal to both. The order is *separative* if for all $p,q\in P$ with $p\not\le q$ there is some $r\ge q$ that is not compatible with $p$. The following two orders are used often.

- The set of finite sequences of $0$s and $1$s is ordered by extension. The empty sequence is the least element, and there is no maximal element. The order is separative. Let $p\not\le q$. If $p$ and $q$ are incomparable, then they are not compatible, since the elements below a given one form a chain. Otherwise $p$ is a proper extension of $q$, and extending $q$ by the other digit gives an element that is not compatible with $p$.
- The set of natural numbers has its usual order. There is no maximal element, and any two elements are compatible.
