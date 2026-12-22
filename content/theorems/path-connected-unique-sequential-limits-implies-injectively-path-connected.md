---
name: 'Erasing loops with unique sequential limits'
kind: implication
hypotheses: [path-connected, unique-sequential-limits]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.arc_of_us
cross_ids:
  pi-base: [T000709]
---
## Statement

Every path connected space with unique sequential limits is injectively path connected.

## Proof

Take a path joining two distinct points. Identify parameters with equal images.
This equivalence relation is closed in the square. Indeed, for a convergent
sequence of equivalent pairs, the common images converge to both endpoint
images of the limiting pair, which must therefore agree.

The quotient of the interval by this closed relation is Hausdorff. Erase
loops from the quotient path to obtain an injective path between the
classes of the endpoints. Its composite with the continuous injection
from the quotient into the space is the required injective path.
$\blacksquare$
