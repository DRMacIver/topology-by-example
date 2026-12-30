---
name: 'Fibre stability for Lindelöf Σ domains and connected metric parameters'
kind: general
concerns:
  properties: [lindelof-sigma, connected, second-countable, metrizable]
status: lean
lean: TopologyByExample.LuzinResolution.Thin.sigma_stable
---
## Statement

Suppose $M$ is a [Lindelöf $\Sigma$-space](../properties/lindelof-sigma.md)
and $P$ is a connected separable metric space. Let
$H:P\times M\to X_E$ be continuous into a
[resolved prism](resolved-prism.md) satisfying the
[Luzin condition](luzin-resolution-sites.md).
There is a countable set of sites such that, for every other site $x$
and every $m\in M$, the trajectory $H[P\times\{m\}]$ either misses the
exceptional fibre $F_x$ or lies inside it. The parameter space need
not be compact.

## Proof

If $P$ is empty there is nothing to prove. Otherwise fix a dense
sequence $(s_n)$ in $P$ and label $(s,m)$ by
$$
\left(s,\,(\pi H(s_n,m))_{n\ge0}\right),
$$
where $\pi$ projects onto the ordinary prism. The label space is
separable metrizable. The [countable network](countable-network-implies-lindelof-sigma.md)
of $P$ makes it Lindelöf $\Sigma$, and
[products preserve this property](lindelof-sigma-countable-products.md).
Apply [labelled saturation](resolved-prism-lindelof-sigma-labels.md)
to $H$ with these labels.

Fix a remaining site $x$ and $m\in M$. The set of $s$ with
$H(s,m)\in F_x$ is closed. At every such $s$, saturation gives a
second trajectory through a different point of $F_x$ at the same
time and with the same projected values at all $s_n$. The two
projections coincide everywhere by continuity. Their $z_x$ values
differ throughout a neighbourhood of $s$. This can happen only over
$(x,0,0)$, where $z_x$ is free. Thus the closed set is also open
and connectedness of $P$ finishes the proof. $\blacksquare$
