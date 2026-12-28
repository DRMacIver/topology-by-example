---
name: 'Continuous maps into the row space'
order: 8
status: lean
lean: TopologyByExample.DiamondRows.Construction.small_range
---
## Statement

Every continuous map $f:Y\to X_C$ from a first countable Lindelöf
space has countable image.

## Proof

Take a countable neighbourhood base at $y\in Y$. If each member has
uncountable image, then outside countably many exceptions each
[column splits](columns.md) every one of those images. Choose such
a column. Its composite with $f$ is a continuous binary function, so
one of the basic neighbourhoods has constant value there. This is a
contradiction.

Every point therefore has an open neighbourhood with countable
image. A countable subcover proves the assertion. $\blacksquare$
