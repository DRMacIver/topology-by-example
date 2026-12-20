---
value: true
status: lean
lean: TopologyByExample.Thickening.Data.finiteGroup_iff
lean_proof: >-
  (@TopologyByExample.Thickening.Data.finiteGroup_iff _ _
  (TopologyByExample.Cayley.Compact.Profinite.large (Multiplicative (ZMod 2)) 0) inferInstance
  (TopologyByExample.Cayley.Compact.Profinite.metrizable (Multiplicative (ZMod 2)) 0)).mpr
  (TopologyByExample.Cayley.Compact.Profinite.homeo_finite (Multiplicative (ZMod 2)) 0)
---
The following argument applies to any of these compact metric networks.
The original space $X$ is compact metric, and the set $S$ of source vertices
is closed, totally disconnected and invariant under every homeomorphism.
In the [classification of the network](../profinite-cayley-cyclic-two/finite-homeomorphism-group.md)
the vertices on each side form a copy of their index space. Every vertex
lies in the closure of an incident edge with the endpoints removed, so
$X\setminus S$ is dense.

Recover $X\times\{o\}$ as the closure of the points having an open
neighbourhood of cardinality at most the continuum. Indeed this bound
holds off the attachments by second countability of $X$. At any point
over $S$ an open neighbourhood contains a nonempty relatively open part
of the attached $K$. Its preimage in the defining cube contains a basic
open box. Varying the unrestricted coordinates among the reserved rows
$A\times\mathbb N$ gives more than continuum many distinct images, since
the quotient never changes those coordinates.

The components outside this recovered core are exactly the punctured
attachments. Their first coordinates lie in $S$ and
[each puncture is connected](../punctured-large-rigid-dyadic-continuum/injectively-path-connected.md).
Each component closes up to a copy of $K$ meeting the core at its own
source. Rigidity forces any homeomorphism between such copies to preserve
the second coordinate. Conversely every homeomorphism of $X$ preserves
$S$ and therefore acts on the entire space by changing just the first
coordinate. This identifies the two groups.

Hence there are finitely many homeomorphisms, as for the [original
network](../profinite-cayley-cyclic-two/finite-homeomorphism-group.md). $\blacksquare$
