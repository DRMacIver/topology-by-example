---
name: Adding finitely many points to an Artinian space
kind: general
concerns: {properties: [artinian]}
status: lean
lean: TopologyByExample.ArtinianSpace.of_cover
---
## Statement

A space covered by two continuous images of [Artinian](../properties/artinian.md)
spaces is Artinian. In particular, a space with an Artinian subspace of
finite complement is Artinian.

## Proof

Let $f\colon X\to Z$ and $g\colon Y\to Z$ be continuous maps with images
covering $Z$, where $X$ and $Y$ are Artinian. Given a nonempty family of
open subsets of $Z$, choose a minimal preimage under $f$. Among the sets
with that preimage choose one with minimal preimage under $g$. Any smaller
member of the family would have to have both preimages unchanged, so it
would agree with the chosen member throughout $Z$.

For the second assertion take the inclusion maps of the given subspace
and its complement. The latter is finite and so has only finitely many opens.
$\blacksquare$
