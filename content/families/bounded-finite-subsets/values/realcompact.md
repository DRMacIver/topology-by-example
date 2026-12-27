---
property: realcompact
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_realcompact
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_realcompact h_positive h_several'
when: [several, positive]
---
Every continuous real function is constant on all but countably
many of the [vertices](pseudonormal.md). Indeed, discard vertices
in the inverse images of those rational intervals that contain
the values at only countably many vertices. Two remaining vertices
with different values would have disjoint open neighbourhoods
each meeting uncountably many vertices, which is impossible.

Suppose the space embedded as a closed subspace of a real power.
In each coordinate take this common value. Every basic neighbourhood
of the resulting tuple meets the image of the vertices even after
any one vertex has been discarded. Both the set of vertices and
the set left after any such deletion have closed images. The tuple
would therefore be the image of a vertex and also the image of a
different vertex. $\blacksquare$
