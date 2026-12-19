---
value: true
status: lean
lean: TopologyByExample.RepeatedBouquet.Chart.compactOpen
lean_proof: by have := TopologyByExample.RepeatedBouquet.Uniform.metrizable 2; exact TopologyByExample.RepeatedBouquet.Chart.compactOpen (TopologyByExample.RepeatedBouquet.Uniform.chart 2)
---
Each compact set $C$ lies in a compact invariant set $L$. Indeed, take
the union of its images under the finitely many permutations applied
identically at all heights. This contains the image of $C$ under every
[homeomorphism](torsion-homeomorphism-group.md).

Suppose $h[g[C]]\subseteq U$ with $U$ open. Take an open set $V$
containing $g[C]$ whose closure lies in $h^{-1}[U]$. The compact-open
conditions $g'[C]\subseteq V$ and $h'[L\cap\overline V]\subseteq U$
ensure $h'[g'[C]]\subseteq U$. If $h^{-1}[C]\subseteq U$, the condition
$h'[L\setminus U]\subseteq X\setminus C$ ensures $(h')^{-1}[C]\subseteq U$.
Thus composition and inversion are continuous. $\blacksquare$
