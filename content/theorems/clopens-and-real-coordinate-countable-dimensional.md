---
name: Clopen sets and one real coordinate give countable dimension
kind: general
concerns: {properties: [countable-dimensional, zero-dimensional, regular]}
status: lean
lean: TopologyByExample.ClopenRealBasis.countable_dimensional
---
## Statement

Suppose $f:X\to\mathbb R$ is continuous, and the sets
$C\cap f^{-1}(V)$ with $C$ clopen and $V$ open in $\mathbb R$
form a basis. Then $X$ is [countable-dimensional](../properties/countable-dimensional.md).
In fact $X$ is the union of two
[zero-dimensional](../properties/zero-dimensional.md) subspaces.

## Proof

The basis condition is inherited by subspaces. In a subspace
where the range of $f$ has dense complement, consider a basic
neighbourhood $C\cap f^{-1}(V)$ of $x$. Find $a,b$ outside the
restricted range with
$f(x)\in(a,b)\subseteq V$. The inverse image of $(a,b)$
equals that of $[a,b]$ in this subspace, so intersecting it
with $C$ gives a clopen neighbourhood inside the given one.

Apply this to the rational and irrational preimages separately. $\blacksquare$
