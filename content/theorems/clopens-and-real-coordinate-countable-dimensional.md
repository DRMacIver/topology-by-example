---
name: Clopen sets and one real coordinate give two zero-dimensional pieces
kind: general
concerns: {properties: [countable-dimensional, zero-dimensional]}
status: lean
lean: TopologyByExample.ClopenRealBasis.two_pieces
---
## Statement

Suppose $f:X\to\mathbb R$ is continuous, and the sets
$C\cap f^{-1}(V)$ with $C$ clopen and $V$ open in $\mathbb R$
form a basis. Then $X$ is the union of two disjoint
[zero-dimensional](../properties/zero-dimensional.md) subspaces. In
particular $X$ is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The basis condition is inherited by subspaces. In a subspace
where the range of $f$ has dense complement, consider a basic
neighbourhood $C\cap f^{-1}(V)$ of $x$. Find $a,b$ outside the
restricted range with
$f(x)\in(a,b)\subseteq V$. The inverse image of $(a,b)$
equals that of $[a,b]$ in this subspace, so intersecting it
with $C$ gives a clopen neighbourhood inside the given one.

The rationals and the irrationals each have dense complement in
$\mathbb R$. Hence the preimages under $f$ of these two sets are
zero-dimensional, and their union is $X$. $\blacksquare$
