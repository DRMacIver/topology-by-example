---
name: Every map from a compact space to a finite-range space contracts
kind: general
concerns:
  properties: [compact, weakly-contractible]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.null_of_compact
---
## Statement

For any $A$, every continuous map $f$ from a compact space $Y$
to the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$ is nullhomotopic.

## Proof

The compact image meets the [closed](finite-range-closed.md)
[discrete](finite-range-discrete.md) set of evaluations in a
finite set, say with labels $F$. Put $g(y)(S)=f(y)(S\cap F)$.
The map $g$ is continuous into the uniform metric, since only
finitely many coordinates are read, and agrees with $f$ whenever
$f(y)$ is principal. The straight homotopy from $f$ to $g$ is
continuous at such points by coordinatewise continuity, and
elsewhere by continuity of the vector operations for the uniform
metric. Now contract $g$ to zero by scalar multiplication.
$\blacksquare$
