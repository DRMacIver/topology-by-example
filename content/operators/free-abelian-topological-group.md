---
name: Free abelian topological group
arity: 1
lean: "TopologyByExample.FreeAbelianTopGroup {arg1}"
notation: 'A({arg1})'
phrase: "the free abelian topological group on {arg1}"
---
## Definition

The **free abelian topological group** $A(X)$ on a space $X$ is the
direct sum $\bigoplus_{x\in X}\mathbb Z$ with the finest group topology
for which the map sending each $x$ to the corresponding basis vector
is continuous. Its elements are finite formal integer combinations of
points of $X$.

A continuous map from $X$ to an abelian topological group determines a
unique homomorphism on $A(X)$ by taking the indicated integer combinations.
Adjoining inverse images of open sets under this homomorphism gives a group
topology still making the basis map continuous. By maximality this changes
nothing, so the homomorphism is continuous.

## Notes

For [Tychonoff](../properties/tychonoff-space.md) spaces,
[Markov’s theorem](../theorems/markov-free-abelian-topological-group.md)
makes the basis map a closed embedding into a Hausdorff group.

On a completely regular space, $A(X)$ and the
[free topological group](free-topological-group.md)
[are Lindelöf under the same condition](../theorems/free-groups-and-pointwise-tightness.md),
namely that every finite power of $X$ is Lindelöf.

For Tychonoff $X$, $A(X)$ has a
[countable network](../theorems/free-abelian-topological-group-countable-network.md)
exactly when $X$ does, and the same holds for
[separability](../theorems/free-abelian-topological-group-separable.md).
As soon as $X$ has a nonisolated point, $A(X)$ is
[meagre](../theorems/free-abelian-topological-group-baire.md),
[has no countable local base](../theorems/free-abelian-topological-group-first-countable.md)
and [has no compact neighbourhood](../theorems/free-abelian-topological-group-locally-compact.md).
