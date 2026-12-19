---
name: Baire para-Lindelöf locally Hausdorff spaces with open orbits are Hausdorff
kind: implication
hypotheses: [open-orbits, baire, para-lindelof, locally-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.OrbitRefinements.t2_of_paraLindelof
---
## Statement

A [Baire](../properties/baire.md)
[para-Lindelöf](../properties/para-lindelof.md)
[locally Hausdorff](../properties/locally-hausdorff.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
is [Hausdorff](../properties/t2.md).

## Proof

Take a locally countable open refinement $\mathcal V$ of the cover by
open Hausdorff subspaces. Given distinct points $x,y$, choose an open
neighbourhood $W$ of $x$ inside its orbit meeting only countably many
members of $\mathcal V$. The boundary of each of these members is
closed with empty interior. By the Baire property there is a point $p$
of $W$ outside all these boundaries. No other member has $p$ in its
closure, since it misses $W$.

Choose a homeomorphism $h$ taking $x$ to $p$. Take $V\in\mathcal V$
containing $h(y)$. Either $p\notin\overline V$, giving disjoint
neighbourhoods of the two images, or $p\in V$, allowing us to separate
them within the open Hausdorff subspace $V$. Pull back by $h$. $\blacksquare$
