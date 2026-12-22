---
name: Strong collectionwise normality and the Kolmogorov quotient
kind: transfer
operator: kolmogorov-quotient
rule: iff-all
property: strongly-collectionwise-normal
status: lean
lean: TopologyByExample.KolmogorovQuotient.stronglyCollectionwiseNormalSpace_iff
---
## Statement

A space is [strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
if and only if its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is strongly collectionwise normal.

## Proof

Write $q:X\to K$ for the quotient map and $s:K\to X$ for a right
inverse of $q$; both are continuous.

Suppose that $X$ is strongly collectionwise normal and let $R$ be a
neighbourhood of the diagonal of $K$. The relation
$R(q(x),q(y))$ is a neighbourhood of the diagonal of $X$, so there is
such a neighbourhood $T$ with $T\circ T$ contained in it. Then
$S=(s\times s)^{-1}(T)$ is a neighbourhood of the diagonal of $K$. If
$(a,b)$ and $(b,c)$ lie in $S$, then $(s(a),s(c))$ lies in
$T\circ T$, whence $R$ holds for $q(s(a))=a$ and $q(s(c))=c$.

Conversely, suppose that $K$ has the property and let $R$ be a
neighbourhood of the diagonal of $X$. Let $R'$ consist of the pairs
$(a,b)\in K^2$ for which $q^{-1}(a)\times q^{-1}(b)\subseteq R$. It is a
neighbourhood of the diagonal: if $x\in U$ with $U$ open and
$U\times U\subseteq R$, then $q(U)\times q(U)\subseteq R'$, since $U$ is
a union of fibres. Choose $T$ with $T\circ T\subseteq R'$ and put
$S=(q\times q)^{-1}(T)$. If $(x,y)$ and $(y,z)$ lie in $S$, then
$(q(x),q(z))$ lies in $R'$, so $(x,z)\in R$. $\blacksquare$
