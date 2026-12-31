---
name: Countable-to-one pullbacks of ccc complexes are ccc complexes
kind: general
concerns: {properties: [countable-chain-condition, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.lift_complex
---
## Statement

Let $\mathcal C$ be a [ccc complex](punctured-ccc-complex-extent.md) on
$E$ and let $p:A\to E$ be countable-to-one, meaning that
every fibre is countable. The finite $F\subseteq A$
such that $p[F]\in\mathcal C$ form a ccc complex on $A$.

## Proof

The new family contains the singletons and is hereditary. In an
uncountable family of its faces, two with the same projection are
compatible. If the projections are all distinct, ccc of $\mathcal C$
again gives two with compatible projections, hence compatible faces.
Finally, any set all of whose finite subsets are new faces has
countable projection by the third condition for $\mathcal C$, and so is
countable because $p$ is countable-to-one. $\blacksquare$
