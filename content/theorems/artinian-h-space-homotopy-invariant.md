---
name: Homotopy invariance of the existence of an H-space structure on Artinian spaces
kind: general
concerns: {properties: [artinian, h-space, contractible]}
status: lean
lean: TopologyByExample.ArtinianSpace.unit_iff_of_equiv
---
## Statement

If two [Artinian spaces](../properties/artinian.md) are homotopy
equivalent, one admits an [H-space structure](../properties/h-space.md)
if and only if the other does.

## Proof

Let $f:X\to Y$ and $g:Y\to X$ be homotopy inverses. By the
[component criterion](artinian-h-space-contractible-component.md)
it suffices to show that if the path component $C$ of $x$ in $X$
is contractible, then so is the path component $B$ of $f(x)$ in $Y$.

The map $g$ takes $B$ into $C$ because $g(f(x))$ is joined to $x$
by a path. The map $f$ takes $C$ into $B$. Thus the composite
$f\circ g$ on $B$ factors through the contractible space $C$ and
is nullhomotopic in $B$. Restricting a homotopy from $f\circ g$
to the identity to $B$ gives a homotopy in $B$, since the track
of each point is a path ending in $B$. The identity of $B$ is
therefore nullhomotopic. $\blacksquare$
