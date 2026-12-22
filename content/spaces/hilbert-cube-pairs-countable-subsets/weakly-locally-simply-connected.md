---
value: true
status: lean
lean: TopologyByExample.AnchoredPairs.weakLocalSimple
---
Every nonempty countable subset of $X$ lies in a contractible
open set. In the space of continuous real functions on the Hilbert
cube with the uniform norm, the affine functions form a closed
subspace. For each pair, distinguishing its two points is an open
dense condition there. If their values agree, add a small multiple
of a coordinate on which the points differ. The closed subspace
is complete, so by the [Baire category theorem](../../theorems/completely-metrizable-implies-baire.md)
a single affine function $g$ distinguishes the entries of
every pair in the subset.

The pairs distinguished by $g$ form an open set $T$ homeomorphic
to the convex set of ordered pairs $(x,y)$ with $g(x)<g(y)$, since
the [projection](../hilbert-cube-pairs/results/double-covering.md)
is open and injective on that set. This proves the assertion.

For $p_D$ apply it to $D\cup\{o\}$. The set $r^{-1}(T)$ is a
neighbourhood since $T$ together with the points $p_E$ for
$E\subseteq D$ is open. Every continuous map from a sphere into $r^{-1}(T)$
[projects continuously](aspherical.md) into $T$. The original
map is homotopic to its projection by changing to the projected
values at every positive time, since all neighbourhoods of
each added point contain $o$. The projection contracts in $T$.
Taking the zero-sphere gives path connectedness, and taking the
circle gives simple connectedness. At an original point one can
use the contractible open set itself. $\blacksquare$
