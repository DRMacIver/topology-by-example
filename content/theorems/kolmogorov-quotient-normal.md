---
name: A space is normal if and only if its Kolmogorov quotient is
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.normalSpace_iff
---
## Statement

Let $X$ be a space, call two points of $X$ *indistinguishable* when they have exactly the same
neighbourhoods, and let $q : X \to X_0$ be the quotient map onto the set $X_0$ of classes of
indistinguishable points, with the quotient topology. ($X_0$ is the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) of $X$; it is
[T₀](../properties/t0.md).) Then $X$ is [normal](../properties/normal.md) if and only if $X_0$ is.

## Proof

Three facts about $q$ come first.

1. *Every open set and every closed set of $X$ is a union of classes.* If $U$ is open and
   $x \in U$, then $U$ is a neighbourhood of $x$, hence of every point indistinguishable from
   $x$; so $U$ contains the class of $x$. The complement of a union of classes is again one.
   Thus $q^{-1}(q(S)) = S$ whenever $S$ is open or closed.
2. *$q$ is open and closed.* If $S$ is open (closed) in $X$, then $q^{-1}(q(S)) = S$ is open
   (closed), so $q(S)$ is open (closed) in the quotient topology.
3. *Neighbourhoods pull back.* If $W$ is an open set of $X_0$ containing $q(S)$, then
   $q^{-1}(W)$ is an open set of $X$ containing $S$, as $q$ is continuous.

Suppose $X_0$ is normal, and let $A$ and $B$ be disjoint closed sets of $X$. By (2), $q(A)$ and
$q(B)$ are closed. They are disjoint: a point of both would be $q(a) = q(b)$ with $a \in A$ and
$b \in B$, and then $b \in q^{-1}(q(A)) = A$ by (1). Normality of $X_0$ gives disjoint open
sets $W \supseteq q(A)$ and $V \supseteq q(B)$, and by (3) the disjoint open sets
$q^{-1}(W) \supseteq A$ and $q^{-1}(V) \supseteq B$ separate $A$ and $B$.

Conversely, suppose $X$ is normal, and let $C$ and $D$ be disjoint closed sets of $X_0$. Their
preimages are disjoint closed sets of $X$, so they lie in disjoint open sets $U$ and $V$. By (2),
$q(U)$ and $q(V)$ are open; they contain $C$ and $D$, since $q$ is surjective. They are
disjoint, since $q^{-1}(q(U)) = U$ and $q^{-1}(q(V)) = V$ by (1), and $U$ and $V$ are disjoint.
$\blacksquare$
