---
name: A connected zero-set F-space of size at most the continuum with a nonconstant real function
kind: general
concerns:
  properties: [connected, zero-set-f-space, strongly-connected, cardinality-at-most-c]
status: lean
lean: TopologyByExample.SignLimitTracks.exists_small_iff
---
## Statement

The following are equivalent.

* Some [connected](../properties/connected.md)
  [F-space in the zero-set sense](../properties/zero-set-f-space.md)
  has [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md)
  and admits a nonconstant continuous real function.
* [$2^{\aleph_1}=\mathfrak c$](../axioms/continuum-power-aleph-one.md).

## Proof

A space as in the first assertion must have at least $2^{\aleph_1}$
points. Otherwise it is
[strongly zero-dimensional](zero-set-f-space-below-power-aleph-one-strongly-zero-dimensional.md).
Choose two distinct values taken by the function. Their fibres are
disjoint nonempty zero sets, so a clopen set separates them, contradicting
connectedness. Thus $2^{\aleph_1}\le\mathfrak c$. The reverse inequality
follows from $\aleph_0\le\aleph_1$.

Conversely the [ultrafilter tracks with sign separation](../spaces/sign-limit-tracks/index.md)
form a [connected space](../spaces/sign-limit-tracks/connected.md)
satisfying the [zero-set condition](../spaces/sign-limit-tracks/zero-set-f-space.md)
and admitting a [nonconstant continuous real function](../spaces/sign-limit-tracks/strongly-connected.md).
Its [cardinality](../spaces/sign-limit-tracks/results/cardinality.md)
is exactly $2^{\aleph_1}$.
$\blacksquare$
