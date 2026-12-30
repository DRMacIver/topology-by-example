---
name: 'The projection from a space with duplicated points is its Hausdorff reflection if the points without a duplicate are dense'
kind: general
concerns:
  properties: [t2, closed-retracts]
status: lean
lean: TopologyByExample.BoundaryGerms.Attachment.factor
---
## Statement

Let $X$, $\pi:X\to M$, $i:P\to M$ and the copies $o[M]$, $e[P]$ be as in
[duplication in compact open patches](compact-open-patch-duplication.md). Suppose that
$M\setminus i[P]$ is dense in $M$. Then $\pi$ is the Hausdorff reflection of
$X$: for every continuous map $f$ from $X$ to a
[Hausdorff](../properties/t2.md) space $Z$ there is exactly one continuous map
$g:M\to Z$ with $f=g\circ\pi$.

## Proof

The ordinary copy $o[M]$ is dense. Indeed the inverse image of
$M\setminus i[P]$ lies inside that copy and is dense because
$\pi$ is open. Put $g=f\circ o$. Then $g\circ\pi$ agrees with
$f$ on the dense ordinary copy, so they agree everywhere by the
Hausdorff property of $Z$. Any factorisation must give
$g=f\circ o$ by restriction to the ordinary copy. $\blacksquare$
