---
property: coherent
value: true
status: lean
lean: TopologyByExample.DoubleRay.Walk.coherent
lean_proof: "TopologyByExample.DoubleRay.Walk.coherent A"
---
For compact saturated $K$ its closed base trace $B$ is compact.
On each side either $K$ contains the cap or it misses the poles.
In the latter case let $T$ be its wing trace. It contains $q^{-1}(B)$
by saturation. Given an open cover of $T$ in the wing, finitely many
members cover this compact inverse image. Their union $V$ contains
$q^{-1}(U)$ for some open $U\supseteq B$, since $q$ is closed.
Remove $D(U)$ and the opposite cap from $K$. The compact remainder
lies in $T$, giving the rest of a finite subcover.

Intersect two such sets. Their base traces have compact intersection
by Hausdorffness, as do two compact wing traces. Intersection with a
whole cap leaves the other trace unchanged. The intersection is thus
a finite union of compact sets. $\blacksquare$
