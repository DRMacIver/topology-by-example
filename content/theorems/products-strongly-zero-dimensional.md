---
name: 'Products of second-countable zero-dimensional spaces'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.strongly_zero
concerns:
  properties: [zero-dimensional, strongly-zero-dimensional, second-countable]
---
## Statement

Any product of second-countable zero-dimensional spaces is
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md).

## Proof

Let $A,B$ be disjoint zero sets in a nonempty product. By
[countable dependence](countable-dependence-products.md) their
defining continuous real functions depend on a common countable
set of coordinates. Fixing the other coordinates gives a section
of the projection onto this countable subproduct.

The subproduct is second-countable and zero-dimensional, hence
[ultraparacompact](zero-dimensional-lindelof-implies-ultraparacompact.md)
and [ultranormal](ultraparacompact-implies-ultranormal.md).
Separate the inverse images of $A$ and $B$ under the section by a
clopen set. Pulling this set back along the projection gives the
desired separator. For an empty product space the assertion is
immediate. $\blacksquare$
