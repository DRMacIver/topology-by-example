---
name: Private co-countable extensions in which retracts are closed
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~arg1.t2, ~arg2.closed-retracts, result.closed-retracts]
  - [~arg1.countable, ~arg1.closed-retracts, ~arg2.closed-retracts, result.closed-retracts]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.closedRetracts_of_countable_inter
lean_proof: >-
  ⟨fun h k ↦ @TopologyByExample.PrivateCocountableExtension.closedRetracts_of_t2Space X Y _ _ h k,
  fun h k l ↦ @TopologyByExample.PrivateCocountableExtension.closedRetracts_of_countable X Y _ _ h k l⟩
---
## Statement

Suppose that [every retract](../properties/closed-retracts.md) of $N$ is closed. Suppose also that $X$ is
[Hausdorff](../properties/t2.md), or that $X$ is [countable](../properties/countable.md) and every retract of $X$ is
closed. Then every retract of the [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is closed.

## Proof

Let $f$ be a retraction of $P(X,N)$ onto a set $A$. Suppose that $A$ is not closed. Choose $p\in\overline A\setminus
A$, and let $q=f(p)$. Then $q\in A$, so $q\ne p$. We use repeatedly that $f(z)=z$ for all $z\in A$.

*Both points lie in $X$.* Let $M$ be a copy of $N$. It is [open and
closed](../operators/private-cocountable-extension.md). If $M$ contains $p$ but not $q$, then $M\setminus f^{-1}(M)$
is a neighbourhood of $p$. If $M$ contains $q$ but not $p$, then $f^{-1}(M)\setminus M$ is a neighbourhood of $p$.
Neither set contains a point $z$ with $f(z)=z$. But every neighbourhood of $p$ meets $A$, so both cases are
impossible. Suppose that $M$ contains $p$ and $q$. Let $g\colon M\to M$ be equal to $f$ on $M\cap f^{-1}(M)$ and
constant with value $q$ on the rest of $M$. Then $g$ is a continuous retraction of $M$ onto $A\cap M$. So $A\cap M$ is
closed in $M$. As $M$ is open, $p$ lies in the closure of $A\cap M$. So $p\in A$, which is a contradiction. Hence no
copy contains $p$ or $q$.

*The Hausdorff case.* Let $\pi$ be the [projection](../operators/private-cocountable-extension.md) onto $X$, and let
$U$ and $V$ be disjoint open subsets of $X$ with $p\in U$ and $q\in V$. The neighbourhood $\pi^{-1}(U)\cap
f^{-1}(\pi^{-1}(V))$ of $p$ contains some $z\in A$. As $f(z)=z$, this gives $\pi(z)\in U\cap V$, which is a
contradiction.

*The countable case: the trace of $A$ on $X$.* Let $X$ be countable, and let all retracts of $X$ be closed. We show
that $A\cap X$ is closed in $X$. If it is empty, this holds. Otherwise let $a\in A\cap X$. The set $f(X)$ is
countable, so it meets only countably many copies. The union $S$ of these copies is open and closed. Let $h\colon X\to
X$ be equal to $f$ on $X\setminus f^{-1}(S)$ and constant with value $a$ on $X\cap f^{-1}(S)$. Then $h$ is a
continuous retraction of $X$ onto $A\cap X$. So $A\cap X$ is closed.

*The countable case: the copies.* Points of $X$ are closed in $X$, because they are retracts. Let $x\in X\setminus A$.
We show that $A$ meets only countably many of the copies that belong to $x$. Let $G=P(X,N)\setminus\pi^{-1}(x)$ if
$f(x)\in X$, and otherwise let $G$ be the copy that contains $f(x)$. If $f(x)\in X$, then $f(x)\ne x$, since $f(x)\in
A$. So $G$ is an open neighbourhood of $f(x)$ that contains at most one copy belonging to $x$ and is disjoint from the
others. The open set $f^{-1}(G)$ contains $x$ and hence all but countably many of the copies that belong to $x$. If
$z\in A$ lies in one of these, then $z=f(z)\in G$. So $A$ meets at most one of them.

Hence $A$ meets only countably many copies over the countable set $X\setminus A$. Let $T$ be their union. It is
closed. The set $X\setminus A$ is open in $X$, so $\pi^{-1}(X\setminus A)\setminus T$ is a neighbourhood of $p$. It is
disjoint from $A$. This contradicts $p\in\overline A$. $\blacksquare$
