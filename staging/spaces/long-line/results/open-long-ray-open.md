---
name: The points above $0$ form an open copy of the open long ray
status: lean
lean: TopologyByExample.LongLine.isOpenEmbedding_ofOpenLongRay
order: 5
---
## Statement

The map $f : M \to \Lambda$, $f(p) = p$, is a homeomorphism of the open long ray onto the open subset
$\{x : x > 0\}$ of $\Lambda$.

## Proof

The image of $f$ is the open ray $R = \{x : x > 0\}$, which is open in $\Lambda$, and $f$ is an
order-preserving bijection from $M$ onto $R$. The open long ray carries
[the order topology of its order](../../open-long-ray/linearly-orderable.md). The subspace topology of
$R$ is the order topology of its order: an open ray of $\Lambda$ meets $R$ in an open ray of $R$, in $R$
itself, or in the empty set, and an open ray of $R$ is the trace on $R$ of the open ray of $\Lambda$
given by the same inequality. An order-preserving bijection maps the open rays of $M$ onto those of
$R$, so $f$ is a homeomorphism onto $R$. $\blacksquare$
