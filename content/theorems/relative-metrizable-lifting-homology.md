---
name: Singular homology from relative lifting of metrizable spaces
kind: general
concerns: {properties: [metrizable, acyclic, rationally-acyclic, torsion-free-homology]}
status: lean
lean: TopologyByExample.LiftsMetrizablePairs.isIso_singularHomologyMap
---
## Statement

Suppose a continuous surjection $f:E\to B$ has the
[relative lifting property for metrizable spaces](relative-metrizable-lifting-homotopy.md).
For every commutative ring $R$ and $n\geq0$ it induces an
isomorphism
$$
 f_*:H_n(E;R)\longrightarrow H_n(B;R)
$$
on [singular homology](../glossary/singular-homology.md).

## Proof

It suffices to check the [compact metrizable homotopy tests](compact-metrizable-homotopy-tests.md).
Fix a compact metrizable $A$. Every map $A\to B$ lifts by taking
the prescribed subset empty. If $E$ is empty, surjectivity forces
$B$ to be empty as well and only the empty domain admits such a map.

If $g,h:A\to E$ satisfy $fg\simeq fh$, lift a homotopy on
$[0,1]\times A$ prescribing $g$ and $h$ on the two ends. The
product is metrizable and the union of its ends is closed. The
lift gives $g\simeq h$, proving injectivity on homotopy classes.
$\blacksquare$
