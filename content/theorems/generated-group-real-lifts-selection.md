---
name: From ordinary selection to ω-selection on a group with real extensions
kind: general
concerns:
  properties: [admits-topological-group-structure, menger, rothberger, omega-menger, omega-rothberger]
  operators: [free-topological-group, free-abelian-topological-group]
status: lean
lean: TopologyByExample.MarkovFree.omega_selection_of_point
---
## Statement

Let $\iota\colon X\to G$ be continuous into a topological group
generated algebraically by $\iota(X)$. Suppose each continuous
$f\colon X\to\mathbb R$ is $h\circ\iota$ for a continuous
homomorphism $h\colon G\to(\mathbb R,+)$.

* If $G$ is [Menger](../properties/menger.md), then $G$ is
  [$\omega$-Menger](../properties/omega-menger.md).
* If $G$ is [Rothberger](../properties/rothberger.md), then $G$ is
  [$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Give $X$ the topology induced by $\iota$, calling the resulting space
$X'$. This topology is coarser than or equal to the original one, so
each continuous real function on $X'$ still extends to a continuous
homomorphism on $G$.

The group $G$ is [completely regular](admits-group-implies-completely-regular.md).
So is $X'$. Indeed, a closed set in $X'$ has the form $\iota^{-1}(C)$
for some closed $C\subseteq G$. For a point outside $\iota^{-1}(C)$,
pull back a continuous function separating its image from $C$.

The [real homomorphism argument](group-real-lifts-omega-selection.md)
gives the corresponding $\omega$-selection property on $X'$. Since
$\iota\colon X'\to G$ is continuous, the property
[passes to the generated group](generated-group-omega-selection.md).
$\blacksquare$
