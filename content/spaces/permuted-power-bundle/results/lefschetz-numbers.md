---
name: The three possible Lefschetz numbers
order: 9
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.lefschetzNumbers
---
## Statement

The set of Lefschetz numbers of continuous maps $E\to E$ is
$$
\{1,\chi(M),\chi(M)^{18}\}.
$$

## Proof

Every [self-map](self-maps.md) is homotopic to the identity or
to a map factoring through $M$. Every
[self-map of $M$](../../triangle-fibre-product-manifold/results/self-maps.md)
is homotopic to a constant or to the identity. Thus the
[Lefschetz numbers](../../../theorems/lefschetz-numbers-factorization.md)
belong to $\{1,\chi(M),\chi(E)\}$.

A constant map has Lefschetz number one, and the identity has
Lefschetz number $\chi(E)$. The map $s_m p$ has the same
Lefschetz number as $p s_m=\mathrm{id}_M$ by cyclicity of trace.
The [Euler characteristic formula](euler-characteristic.md) gives
$\chi(E)=\chi(M)^{18}$ with $\chi(M)\ge2$, so the three values
are distinct. $\blacksquare$
