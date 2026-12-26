---
name: Pseudocharacter
status: lean
lean: TopologyByExample.KojmanShelah.pseudocharacter_eq
---
## Statement

The pseudocharacter of $X$ is $\aleph_\omega$.

## Proof

Fix $k\in S$ and take $x$ with $x(k)=\omega_k$ by changing one
coordinate. Shrink any family of fewer than $\aleph_k$ neighbourhoods
at $x$ to basic boxes. Their lower endpoints at $k$ have supremum
$\beta<\omega_k$. Replacing $x(k)$ by $\beta+\omega_1$ gives a different
point in every box. Thus pseudocharacter is at least $\aleph_k$ for
every $k\in S$. A local base isolates its centre by intersection, since
$X$ is [Hausdorff](../t2.md), so [character](character.md) gives the
upper bound. $\blacksquare$
