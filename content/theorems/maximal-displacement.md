---
name: The points moved by a homeomorphism lie in three translates of a set disjoint from its image
kind: general
concerns:
  properties: [homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.exists_displaced_set
---
## Statement

For every homeomorphism $h$ of a space onto itself there is a set $A$
disjoint from $h(A)$ such that $h$ fixes every point outside
$A\cup h(A)\cup h^{-1}(A)$.

## Proof

Choose a maximal set $A$ disjoint from its image. Zorn's lemma applies
since the union of a chain of such sets is again disjoint from its
image. Indeed, if the union contained both $x$ and $h(x)$ then some
member of the chain would contain both.

Suppose $x$, $h(x)$ and $h^{-1}(x)$ all lie outside $A$. If $h(x)\ne x$
then $A\cup\{x\}$ is disjoint from its image. This contradicts maximality,
so $h(x)=x$. $\blacksquare$
