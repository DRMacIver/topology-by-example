---
name: 'The cofinite mapping torus of a homeomorphism is paracompact exactly when the base is'
kind: general
concerns:
  properties: [paracompact, compact, t1, first-countable, second-countable, nowhere-locally-compact, has-cofinite-topology]
  operators: [product]
status: lean
lean: TopologyByExample.CofiniteTorus.mapping_torus

---
## Statement

Let $g:X\to X$ be a homeomorphism. Give an infinite set $C$ the
[cofinite topology](../properties/has-cofinite-topology.md) and
mark two distinct points $a,b$ of $C$. Write $T(g,C)$ for the
quotient of $X\times C$ identifying $(x,b)$ with $(g(x),a)$,
and write $q$ for the quotient map. We call $T(g,C)$ the *cofinite
mapping torus* of $g$, the points $q(x,a)$ its *vertices* and the sets
$L_x=q(\{x\}\times C)$ its *vertical sections*.

The quotient map is closed with finite fibres. The torus is
[paracompact](../properties/paracompact.md) precisely when $X$
is, and [nowhere locally compact](../properties/nowhere-locally-compact.md)
precisely when $X$ is. It inherits [$T_1$](../properties/t1.md)
from $X$. For countable $C$ it also inherits
[first](../properties/first-countable.md) and
[second countability](../properties/second-countable.md).

## Proof

The saturation of a closed set adds two closed sets. Take its
trace at $b$ over to the slice at $a$ by $g$ and its trace at
$a$ over to $b$ by $g^{-1}$. Thus $q$ is closed. Each fibre is a
singleton or a pair, and each constant height embeds $X$ as a
closed subspace. Closedness gives the $T_1$ assertion.

A compact factor preserves paracompactness. Apply the
[compact family criterion](proper-map-compact-family-paracompactness.md)
to $q$ with the identity and the two maps
$$
(x,t)\mapsto(g(x),a),\qquad (x,t)\mapsto(g^{-1}(x),b).
$$
The converse follows from the closed copy of $X$.

Use the [open projection and proper quotient](proper-image-nowhere-locally-compact.md)
for nowhere local compactness. Conversely, if $K$ is compact with
nonempty interior in $X$, then $q(K\times C)$ is compact and
contains the nonempty open set
$q(\operatorname{int}K\times(C\setminus\{a,b\}))$.

For countable $C$, the product inherits first and second
countability from $X$. Use the
[finite-to-one closed map theorem](closed-surjection-countable-character.md)
for first countability. Given a countable base of the product,
take finite unions of its members. For each such union $U$ the
points whose fibre lies in $U$ form an open set. These sets form
a countable base by compactness of the fibres. $\blacksquare$
