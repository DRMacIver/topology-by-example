---
property: countable-dense-homogeneous
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.cdh
lean_proof: 'TopologyByExample.LeftDeletion.Line.cdh I'
references:
  - source: van-mill-2013-n-homogeneity
    locator: '§6, Lemma 6.2, p. 868'
    note: 'The proof for the dyadic rule.'
---
Two countable dense sets are [ordinarily dense](../results/density.md).
Use the [increasing bi-Lipschitz matching theorem](../../../theorems/increasing-bilipschitz-dense-match.md)
to carry one onto the other by a homeomorphism $h$ of the ordinary
line with both Lipschitz constants at most two.

If $F$ is an allowed deletion at $x$, then $h[F]$ is small at $h(x)$
by the transport assumption. It lies below $h(x)$ by monotonicity
and becomes closed on adjoining $h(x)$. Thus $h$ sends basic
neighbourhoods to basic neighbourhoods. The inverse has the same
properties, so $h$ is also a homeomorphism of $X_{\mathcal I}$. $\blacksquare$
