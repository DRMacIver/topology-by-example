---
value: true
status: lean
lean: TopologyByExample.NegativeSplit.spectral
---
## Proof

Distinct points differ at a coordinate, so a negative test
distinguishes them. The space is compact as a continuous image
of the [compact space $K$](../split-compactum/compact.md).
Each basic open set is clopen in $K$, hence compact in $X$.
Any compact open set is a finite union of these and therefore
clopen in $K$. Intersections of two compact open sets are thus
compact in $X$.

Let $F$ be a nonempty irreducible closed subset of $X$. The basic
open sets meeting $F$ have the finite intersection property on $F$
by irreducibility. In $K$ they are closed and $F$ is compact.
Choose $x\in F$ in their intersection. Every neighbourhood in $X$
of any point of $F$ contains $x$, so $F$ is the closure of $\{x\}$.
The separation by coordinates makes $x$ unique. $\blacksquare$
