---
name: A homomorphism on the eventual value preserves the Fréchet–Urysohn property
kind: general
concerns:
  properties: [admits-topological-group-structure, frechet-urysohn, first-countable, t2]
status: lean
lean: TopologyByExample.FrechetJoin.tested_frechet
---
## Statement

Let $L$ be an abelian group and $h:L\to G$ a homomorphism to a
Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md) abelian topological group. On the
[group of eventually constant sequences](eventual-sequence-coarse.md)
take the topology induced by
$$
(\ell,s)\longmapsto(h(\ell),s)\in G\times L_d^{\mathbb N}.
$$
It is a Hausdorff Fréchet–Urysohn group topology.

## Proof

This is an injective homomorphism into a Hausdorff topological group.
The discrete power is first countable, so the
[product is Fréchet–Urysohn](product-frechet-group-first-countable.md).
A sequence from a subset converging in the product to a point of the
subgroup also converges there in the induced topology. $\blacksquare$
