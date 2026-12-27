---
name: Triangulating the symmetric square of an order complex
kind: general
concerns: {properties: [cw-complex, compact, t2]}
status: lean
lean: TopologyByExample.McCord.Realization.symmetricSquareQuotient
---
## Statement

Let $P$ be a finite order and let $f:|P|\times|P|\to Y$ be a
continuous surjection to a Hausdorff space identifying two pairs
exactly when they agree up to swapping coordinates. Then $Y$ is
homeomorphic to the order complex of the orbits of nonempty chains
in $P\times P$ under the swap, ordered by inclusion up to the swap.

## Proof

The [product homeomorphism](order-complex-product.md) sends a point
of $|P\times P|$ to its two marginal weight functions. Exchanging
the factors exchanges the marginals. Composing with $f$ thus gives
a continuous surjection whose fibres are the orbits of a group of
order automorphisms. Apply the
[orbit triangulation](order-complex-orbit-quotient.md).
$\blacksquare$
