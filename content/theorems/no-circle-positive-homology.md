---
name: "Positive singular homology of spaces without circles"
kind: general
concerns: {properties: [t2, trivial-first-homology, torsion-free-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.subsingleton_singularHomology
---
## Statement

If a Hausdorff space $X$ contains no simple closed curve, then
$H_n(X;R)=0$ for every $n>0$ and every commutative coefficient ring $R$.

## Proof

Each path component is [weakly contractible](no-circle-weak-contraction.md).
Within a component we can cone each singular simplex to a fixed point,
choosing the extensions by induction on dimension. The prescribed faces
of each cone form a sphere and so extend over the cone. The resulting
chain homotopy kills all positive homology. Each singular simplex lies
in a single path component, so the singular chain complex is the direct
sum of these complexes. $\blacksquare$
