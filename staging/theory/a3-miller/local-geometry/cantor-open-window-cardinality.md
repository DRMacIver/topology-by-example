---
name: Cardinality of an open Cantor window
kind: general
status: lean
lean: TopologyByExample.MillerPlane.cardinal_open_cantor
---
## Statement

Every nonempty open subset of the ternary Cantor set has cardinality
$\mathfrak c$.

## Proof

Identify the Cantor set with the product $\{0,1\}^{\mathbb N}$. A nonempty
open subset contains a basic neighborhood fixing only finitely many
coordinates. Choose $N$ larger than all of those coordinates. Keep the
coordinates below $N$ fixed and place an arbitrary binary sequence in the
remaining coordinates. This gives an injection of
$\{0,1\}^{\mathbb N}$ into the chosen open subset. The reverse cardinal
bound follows because the Cantor set is a subset of the real line.
$\blacksquare$
