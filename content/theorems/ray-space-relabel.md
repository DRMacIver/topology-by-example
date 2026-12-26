---
name: Maps of ray spaces that preserve height
kind: general
concerns: {operators: [ray-resolution]}
status: lean
lean: TopologyByExample.RayResolution.continuous_relabel_iff
---
## Statement

Let $f:X\to Y$ be a function. Order the labels by strict
specialisation as in the definition of the
[ray space](../operators/ray-resolution.md). The map
$$
 R(X)\longrightarrow R(Y),\qquad (p,t)\longmapsto(f(p),t)
$$
is continuous if and only if $p<q$ implies $f(p)<f(q)$.

## Proof

*Necessity.* The sequence $(q,1/(n+1))$ converges to $(p,1)$
precisely when $p<q$. For a strictly higher label, convergence
follows from the common positive bound in each basic neighbourhood.
Otherwise a basic neighbourhood at $(p,1)$ with central interval
$(1/2,2)$ misses a tail of the sequence. Apply continuity to
this test for $p<q$.

*Sufficiency.* The inverse image of the basic neighbourhood
$B(f(p),V,d)$ contains $B(p,V,d)$. The central ray maps into
the central ray with height unchanged, and strict order preservation
sends each higher ray to a higher ray. $\blacksquare$
