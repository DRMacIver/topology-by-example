---
name: 'A $B$-space with open homeomorphism orbits is Alexandrov'
kind: implication
hypotheses: [b-space, open-orbits]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_bSpace_of_openOrbits
---
## Statement

Every [$B$-space](../properties/b-space.md) with
[open homeomorphism orbits](../properties/open-orbits.md) is
[Alexandrov](../properties/alexandrov.md).

## Proof

For each point $x$ the orbit of $x$ is an open neighbourhood of $x$.
Choose an open [principal upper set](../glossary/specialisation-preorder.md)
$\uparrow y$ containing $x$ and contained in that orbit.
This is the smallest open neighbourhood of $y$.
Since $y$ lies in the orbit, a homeomorphism carries $y$ to $x$.
The image of $\uparrow y$ is the smallest open neighbourhood of $x$.
Thus every point has a smallest open neighbourhood. $\blacksquare$
