---
name: Open parts with generic points in completely Baire σ-discrete spaces
kind: general
concerns: {properties: [completely-baire, sigma-discrete, has-generic-point]}
status: lean
lean: TopologyByExample.CompletelyBaire.open_generic
---
## Statement

In a [completely Baire](../properties/completely-baire.md)
[σ-discrete](../properties/sigma-discrete.md) space every nonempty
closed subspace has a nonempty relatively open subset with a
[generic point](../properties/has-generic-point.md).

## Proof

Let $F$ be nonempty and closed. Intersecting the discrete layers with
$F$ covers $F$ by countably many discrete sets. By the Baire property
some layer $D$ of this cover has closure in $F$ with nonempty interior.
Choose $x\in D$ in that interior and a relatively open neighbourhood
$W$ of $x$ inside it meeting $D$ only at $x$.

As $W$ is open in $F$ and $D$ is dense in its closure, $W\cap D$
is dense in $W$. Thus $x$ is a generic point of $W$. $\blacksquare$
