---
name: Connected locally connected meta-Lindelöf spaces with a countable dispersion set are Lindelöf
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, connected, meta-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.DispersionOpenCovers.lindelof
---
## Statement

Every [connected](../properties/connected.md)
[locally connected](../properties/locally-connected.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Suppose the space has at least two points, and let $D$ be a countable
dispersion set. Take a point-countable open refinement of an arbitrary
open cover. Only countably many refinement members meet $D$. These
cover all isolated points, and every open set missing $D$ consists
of isolated points, by the [weak Lindelöf argument](locally-connected-has-countable-dispersion-set-connected-implies-weakly-lindelof.md).
Thus the chosen members cover the whole space. Passing back to the
original cover gives a countable subcover. The cases of at most one
point are immediate. $\blacksquare$
