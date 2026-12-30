---
name: Deleting the empty face exposes a closed discrete set
kind: general
concerns: {properties: [countable-chain-condition, countable-extent, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.not_countableExtent
---
## Statement

A *ccc complex* on $E$ is a collection $\mathcal C$ of finite subsets,
called faces, satisfying the following conditions.

* It contains the singletons and is closed under taking subsets.
* Any uncountable family of faces contains two distinct faces whose union is a face.
* Every subset of $E$ all of whose finite subsets are faces is countable.

Write $K(\mathcal C)$ for the subspace of $\{0,1\}^E$ consisting of points
whose support has all finite subsets in $\mathcal C$. This is a
[Corson compactum](../properties/corson-compact.md) satisfying the
[countable chain condition](../properties/countable-chain-condition.md).
Let $X(\mathcal C)=K(\mathcal C)\setminus\{0\}$. When $E$ is uncountable,
$X(\mathcal C)$ fails [countable extent](../properties/countable-extent.md).

## Proof

The first condition puts all singleton supports in $X(\mathcal C)$.
They have no accumulation point. Every point has a neighbourhood
requiring one chosen coordinate to be present, which meets at most one
singleton support. This last point can itself be excluded from the
neighbourhood if it is different from the given point. $\blacksquare$
