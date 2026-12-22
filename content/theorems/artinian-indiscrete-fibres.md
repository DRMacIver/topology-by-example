---
name: Artinian spaces and indiscrete fibres
kind: general
concerns: {properties: [artinian]}
status: lean
lean: TopologyByExample.ArtinianSpace.iff_of_surjective_inducing
---
## Statement

Let $f\colon X\to Y$ be surjective and give $X$ the topology induced by
$f$. Then $X$ is [Artinian](../properties/artinian.md) if and only if $Y$ is.

## Proof

The open sets of $X$ are precisely the sets $f^{-1}(U)$ with $U$ open
in $Y$. Surjectivity gives $f^{-1}(U)\subseteq f^{-1}(V)$ if and only if
$U\subseteq V$. Thus the two partially ordered sets of opens are isomorphic.
$\blacksquare$
