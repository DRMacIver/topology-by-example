---
name: The pseudo-arc is not pseudo-contractible
status: lean
lean: TopologyByExample.PseudoArcConstruction.not_pseudoContractible
---
## Statement

There are no compact connected space $C$, points $a, b \in C$, point $x_0 \in P$ and
continuous map $F : P \times C \to P$ with $F(x, a) = x$ and $F(x, b) = x_0$ for every
$x \in P$. In particular $P$ is not pseudo-contractible.

## Proof

Choose a fine map $u : P \to [0, 1]$ sending the two ends of the construction to $0$ and $1$.
Hereditary indecomposability lets us fold $u$ into a continuous map with three monotone arms.
On $P \times P$ the folded coordinates give boundary data that would extend, along $F$, to a
continuous field with no zeros pointing outwards on all four sides. Pushed down to the square
$[0, 1]^2$, such a field contradicts the Brouwer fixed point theorem. $\blacksquare$
