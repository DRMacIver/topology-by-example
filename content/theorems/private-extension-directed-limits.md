---
name: Ultrafilter limits in private extensions
kind: general
status: lean
lean: TopologyByExample.PrivateExtension.directed_limits
concerns:
  operators: [private-extension]
  properties: [coherent]
---
## Statement

Suppose that whenever an ultrafilter on $X$ converges to $x$ and $y$,
it also converges to a point in every neighbourhood of $x$ and of $y$.
Then the [private extension](../operators/private-extension.md)
has the same property.

## Proof

A principal ultrafilter converges to its generating point, which belongs
to every neighbourhood of every limit. A nonprincipal ultrafilter
cannot converge to an isolated leaf. If it converges to original
points $x,y$, its projection to $X$ converges to both. Choose a common
generalisation $z$ to which the projection converges. Since expansions
of open neighbourhoods of $z$ form a neighbourhood basis, the original
ultrafilter converges to $z$ in the extension. Every neighbourhood of
$x$ or $y$ still contains $z$, as seen by taking its trace on $X$.
$\blacksquare$
