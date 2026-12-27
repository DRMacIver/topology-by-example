---
name: "Testing an almost P duplicate on singletons"
kind: general
concerns: {properties: [almost-p-space, t1, gdelta-points]}
status: lean
lean: TopologyByExample.AlexandroffDuplicate.almostP_iff_t1
---
## Statement

For a [$T_1$ space](../properties/t1.md) $X$, the
[Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of $X$ is an [almost P-space](../properties/almost-p-space.md)
if and only if each $G_\delta$ singleton of $X$ is open.

## Proof

Apply the [countable set criterion](alexandroff-duplicate-almost-p-criterion.md)
to obtain necessity. Conversely each point of a countable
$G_\delta$ set is itself $G_\delta$, since one can intersect
with the open complements of the other singletons. If every
such point is isolated, the criterion holds. $\blacksquare$
