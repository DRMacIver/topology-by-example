---
value: false
status: lean
lean: TopologyByExample.LongCircle.not_hspace
---
Every self-map $f$ homotopic to the identity fixes $\infty$.
Otherwise $f(\infty)$ lies in the open long ray and has a neighbourhood
homeomorphic to an [open interval](../open-long-ray/locally-one-euclidean.md).
The preimage $U$ of this neighbourhood is a neighbourhood of $\infty$.
The inclusion $U\hookrightarrow M^*$ is homotopic to $f|_U$, which is
nullhomotopic since its image lies in a contractible interval.
This contradicts the [obstruction at infinity](semilocally-contractible.md).

Suppose $\mu$ is an H-space multiplication. Every translation on either
side is homotopic to the identity, since one can
[join](injectively-path-connected.md) its parameter to the unit by a
path and then use the corresponding unit homotopy. Thus
$\mu(x,\infty)=\infty$ for all $x$. The translation $x\mapsto\mu(x,\infty)$
is constant and homotopic to the identity, contradicting
[noncontractibility](semilocally-contractible.md). $\blacksquare$
