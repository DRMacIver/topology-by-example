---
name: Prescribing a compact homotopy type while preserving the Menger game
kind: general
concerns:
  operators: [closed-extension, product]
  properties: [compact, menger, strategically-menger, 2-markov-menger, markov-menger]
status: lean
lean: TopologyByExample.ClosedExtension.menger_product_homotopy_type
---
## Statement

Let $K$ be nonempty and compact. Write $X^+$ for the
[closed extension](../operators/closed-extension.md) of $X$. For
each of the properties Menger, strategically Menger, 2-Markov Menger
and Markov Menger, $X^+\times K$ has the property if and only if
$X$ does. Moreover, $X^+\times K$ is homotopy equivalent to $K$.

## Proof

Adding the generic point leaves these games unchanged. Each cover
of $X$ extends by adding the point to every member. Conversely, each
cover of $X^+$ restricts to a cover of $X$, and every nonempty open
set in $X^+$ contains the generic point. Thus a selection covering
a nonempty $X$ already covers the new point. For empty $X$ the
extension is a singleton and the conclusions are immediate.

For the product use the [closed projection with compact fibres](menger-closed-map-fibres.md)
in one direction. In the other direction pull covers back by the
projection and project the responses down, using $K\ne\varnothing$.
The [contraction of the extension](closed-extension-contractible.md)
gives the homotopy equivalence with $K$. $\blacksquare$
