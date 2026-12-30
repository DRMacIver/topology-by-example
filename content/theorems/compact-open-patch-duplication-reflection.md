---
name: 'The Hausdorff reflection of a space with duplicated patches'
kind: general
concerns:
  properties: [t2, closed-retracts]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.factor
---
## Statement

Consider [duplication in compact open patches](compact-open-patch-duplication.md).
If $M\setminus i[P]$ is dense in $M$, the projection $\pi:X\to M$
is the Hausdorff reflection. Every continuous map $f:X\to Z$
to a [Hausdorff](../properties/t2.md) space has a unique
continuous factorisation $f=g\circ\pi$.

## Proof

The ordinary copy $o[M]$ is dense. Indeed the inverse image of
$M\setminus i[P]$ lies inside that copy and is dense because
$\pi$ is open. Put $g=f\circ o$. Then $g\circ\pi$ agrees with
$f$ on the dense ordinary copy, so they agree everywhere by the
Hausdorff property of $Z$. Any factorisation must give
$g=f\circ o$ by restriction to the ordinary copy. $\blacksquare$
