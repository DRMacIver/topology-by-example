---
name: Borel’s conjecture and products of metrizable Rothberger spaces
kind: general
status: lean
axioms: [borel-conjecture]
lean: TopologyByExample.SelectionPrinciples.BorelConjecture.rothberger_product
concerns: {properties: [metrizable, rothberger]}
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds
and $X,Y$ are metrizable [Rothberger](../properties/rothberger.md)
spaces, then $X\times Y$ is both Hurewicz and Rothberger.

The *Hurewicz property* is the
[selection principle](selection-principles.md)
$U_{\mathrm{fin}}(\mathcal O,\Gamma)$. Given any sequence of open
covers without finite subcovers, one can choose a finite subfamily
from each so that their respective unions form a
[$\gamma$-cover](gamma-and-omega-covers.md).

## Proof

Apply the [countability theorem](borel-conjecture-rothberger-images.md)
to the identity maps of both factors. Their product is countable.

Write the product as the union of an increasing sequence of finite
sets $F_n$. Given a sequence of open covers without finite subcovers,
cover $F_n$ by finitely many members of the $n$th cover. Their union
is proper. Each point lies in all sufficiently late unions, so no
proper set occurs infinitely often. Thus the family of unions is
an infinite $\gamma$-cover.

For the Rothberger property of a nonempty countable space, list
its points, repeating them if necessary. Choose from the $n$th
open cover a member containing the $n$th point. For the empty
space any choices suffice. $\blacksquare$
