---
name: Projections of paths and homotopies to the pseudocircle
order: 5
status: lean
lean: TopologyByExample.ThreeColourGraph.view_cont
---
## Statement

For each $k$, define a map $q_k$ from the
[three-colour graph](../index.md) to the
[pseudocircle](../../pseudocircle/index.md) as follows.

* Send $v_k$ to $a_1$.
* Send $e_k^4$ to $b_1$ and every other edge incident with $v_k$ to $b_0$.
* Send all remaining points to $a_0$.

If $f$ is continuous from a locally path connected space to the graph,
then $q_k\circ f$ is continuous.

## Proof

The image of each endpoint of an edge is below the image of that
edge in the pseudocircle order. Since open sets there are upper sets,
the [local description](local-star.md) gives continuity wherever
$f$ misses $\omega$.

The exceptional points sent to values other than $a_0$ are finite in
number. The union of their [closures](specialisation.md) is closed
and misses $\omega$. Hence $q_k$ is constant on a neighbourhood of
$\omega$, proving continuity of the composite also over that point.
$\blacksquare$
