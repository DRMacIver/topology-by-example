---
property: proximal
value: true
when: [second-countable, completely-regular, sequentially-compact]
status: lean
lean: TopologyByExample.HomogeneousSigma.proximal
---
Use the [embedding](w-group.md) in the $\Sigma$-product of real
lines. This group is proximal. At inning $n$ monitor the first
$n$ support coordinates of each previous move, using fixed
enumerations and tolerances tending to zero. Any point common
to the resulting balls forces coordinatewise convergence to its
entries on the union of the supports. The limit is zero outside
that union, where the whole sequence vanishes.

The image is [sequentially compact](../results/compactness.md)
and hence closed in that Hausdorff Fréchet–Urysohn group. The
strategy restricts to a closed subspace. $\blacksquare$
