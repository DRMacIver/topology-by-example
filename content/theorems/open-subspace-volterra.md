---
name: 'Open subspaces of Volterra spaces are Volterra'
kind: general
concerns:
  properties: [volterra]
status: lean
lean: TopologyByExample.VolterraSpace.of_isOpenEmbedding
---
## Statement

Every open subspace of a [Volterra](../properties/volterra.md)
space is Volterra.

## Proof

Let $U$ be open in a Volterra space $X$ and let $A,B$ be dense
$G_\delta$ sets in $U$. Each is a $G_\delta$ set in $X$ by openness
of $U$. Enlarge each by the open set $X\setminus\overline U$. The
resulting sets are $G_\delta$ sets dense in $X$, since their closures
contain $\overline U$ as well as its complement. Their intersection is
dense in $X$ and its trace on $U$ is exactly $A\cap B$. This trace is
dense in $U$ because $U$ is open. $\blacksquare$
