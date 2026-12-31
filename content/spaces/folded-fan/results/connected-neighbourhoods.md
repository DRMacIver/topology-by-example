---
name: Every connected neighbourhood contains the vertex
status: lean
lean: TopologyByExample.PlanarLipschitz.folded_neighbourhood
---
## Statement

Every connected neighbourhood of any point of the folded fan
contains the vertex $o$.

## Proof

The address map $F\setminus\{o\}\to C$ is continuous. Indeed,
the quotient map restricted to the open saturated set
$C\times(0,4]$ is a quotient map, and there the address is just the
first projection. Thus any connected set avoiding $o$ lies on a
single spoke, since $C$ is totally disconnected.

If a neighbourhood of $q(c,t)$ with $t>0$ avoided $o$, its
preimage would contain $(d,t)$ for every address $d$ in some
neighbourhood of $c$. Every neighbourhood of $c$ contains an
address other than $c$, so such a neighbourhood in the fan cannot
be connected. $\blacksquare$
