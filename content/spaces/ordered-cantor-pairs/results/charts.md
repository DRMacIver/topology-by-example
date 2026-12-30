---
name: 'Open Cantor neighbourhoods'
order: 1
status: lean
lean: TopologyByExample.OrderedCantorPairs.charts
---
## Statement

Every point has an open neighbourhood homeomorphic to Cantor space.

## Proof

For an old point take $C$ itself. For $p_{ab}$ take
$$
V=(C\setminus\{a,b\})\cup\{p_{ab}\}.
$$
This is open. The map $C\to V$ sending $a,b$ to $p_{ab}$ and fixing
all other points is a continuous surjection by the defining
neighbourhood condition. Thus $V$ is compact. A clopen set of $C$
avoiding $a,b$ stays clopen in $V$. Such sets separate any two
distinct points of $V$, so $V$ is totally separated and Hausdorff.

There are only countably many clopens of $C$, since each is a finite
union of basic cylinders. Taking preimages under the surjection
injects the clopens of $V$ into this countable family.
Compactness and total separation make them a basis. There are no
isolated points, since every deleted neighbourhood of either
endpoint meets the remaining Cantor space. Brouwer's characterization
of Cantor space gives the asserted homeomorphism. $\blacksquare$
