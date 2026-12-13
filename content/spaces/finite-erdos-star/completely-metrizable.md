---
value: true
status: lean
lean: TopologyByExample.FiniteErdosStar.isCompletelyMetrizableSpace
---
The product metric $d$ is complete by the completeness of the chosen
metrics on [the branches](../complete-erdos-dispersion-space/completely-metrizable.md),
[the index space $R$](../rsw-two-coordinate-section/completely-metrizable.md) and the
two-point factor.

Consider a Cauchy sequence $q(u_n)$ for the [star metric](index.md).
If the distances $t(u_n)$ to the tip have a subsequence tending to zero,
the whole sequence converges to the tip. Otherwise these distances are
eventually bounded below by some $c>0$. For large $n,m$ the star
distance is less than $2c$, so it must equal $d(u_n,u_m)$. Thus the
representatives are Cauchy and converge in the product. Their images
converge by continuity of $q$. $\blacksquare$
