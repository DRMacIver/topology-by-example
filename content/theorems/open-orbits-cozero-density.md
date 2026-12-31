---
name: 'A cozero set meeting every nonempty cozero set is dense in a pseudocompact Lindelöf space with open orbits'
kind: general
concerns: {properties: [open-orbits, pseudocompact, lindelof, cozero-complemented]}
status: lean
lean: TopologyByExample.CozeroOrbits.dense
---
## Statement

In a [pseudocompact](../properties/pseudocompact.md)
[Lindelöf](../properties/lindelof.md) space with
[open orbits](../properties/open-orbits.md), a
[cozero set](../properties/cozero-complemented.md) meeting every
nonempty cozero set is dense.

## Proof

Let $U$ be such a cozero set and let $O$ be a nonempty open set.
The union $S$ of $h^{-1}[O]$ over all self-homeomorphisms $h$ is
a union of orbits, as is its complement. Thus $S$ is clopen, so
its indicator is continuous and $S$ is a nonempty cozero set.
Since $S$ is closed, it is Lindelöf. Choose countably many of these
homeomorphisms whose inverse images of $O$ cover $S$.

Each corresponding $h^{-1}[U]$ still meets every nonempty cozero set,
since homeomorphisms preserve cozero sets. By the
[countable intersection property](pseudocompact-cozero-intersections.md)
there is a point of $S$ in all the chosen $h^{-1}[U]$.
It lies in some chosen $h^{-1}[O]$, so its image under that $h$
lies in $O\cap U$. $\blacksquare$
