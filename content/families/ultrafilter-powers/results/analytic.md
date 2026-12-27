---
name: 'Neither analytic nor coanalytic'
order: 20
status: lean
lean: TopologyByExample.Canjar.nonanalytic_power
references:
  - source: medini-milovich-2012-ultrafilters
    locator: '§2, p. 3'
    note: 'Nonanalyticity and noncoanalyticity of one ultrafilter.'
---
## Statement

In the ambient binary cube, neither $p^J$ nor its complement is
analytic. Here an analytic set is a continuous image of a Polish
space.

## Proof

First take one factor. Complementation is a homeomorphism of
Cantor space interchanging $p$ with its complement. If either
were analytic, so would be the other. By the separation theorem
for disjoint analytic sets, $p$ would then be Borel. Every Borel
set has the property of Baire, contradicting the
[ambient category argument](ambient-category.md).

Now map a binary sequence to the array whose every row is that
sequence. This is continuous, and its inverse images of $p^J$
and its complement are $p$ and its complement respectively.
Continuous inverse images of analytic sets between Polish spaces
are analytic. Indeed, if the analytic set is the image of a
Polish space, equate the two maps on the product of their
domains. The resulting closed subspace is Polish, and its projection
is the desired inverse image. $\blacksquare$
