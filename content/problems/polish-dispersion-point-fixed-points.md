---
name: Fixed points and dimension of Polish spaces with a dispersion point
origin: here
literature_search: We checked fixed-point arguments for one-point connectifications of complete Erdős space, but have not made an exhaustive search for other Polish examples.
status: open
studies: [polish-spaces]
properties: [has-dispersion-point, fixed-point-property, weakly-infinite-dimensional, countable-dimensional, completely-metrizable, separable]
combinations:
  - [has-dispersion-point, ~fixed-point-property, weakly-infinite-dimensional, ~countable-dimensional]
---
## Statement

Can a [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
[Polish space](../properties/polish.md) with a
[dispersion point](../properties/has-dispersion-point.md) admit
a continuous self-map without a fixed point if the space is
not [countable-dimensional](../properties/countable-dimensional.md)?

Without the dimension requirements there are examples, even with
covering dimension at most one. The restriction here asks for the
intermediate case between countable dimension and strong infinite
dimension.

## Restrictions on a counterexample

Every [homeomorphism has a fixed point](../theorems/t1-dispersion-implies-hfpp.md).
Indeed, the dispersion point is unique and hence fixed by all
homeomorphisms. A fixed-point-free continuous map $f$ must move the
dispersion point $p$, and $p$ must belong to its image. Otherwise the
connected image of the whole space is contained in the totally
disconnected complement of $p$, making $f$ constant.

In the [complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/fixed-point-property.md)
a stronger fact holds. Every continuous self-map that moves the dispersion
point is constant. The proof uses clopen sets controlling the diameters
of parts of the fibre over the dispersion point. Total disconnectedness
alone gives no such control.
