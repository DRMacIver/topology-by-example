---
name: Double lower Vietoris extension
arity: 1
lean: TopologyByExample.DoubleLower {arg1}
notation: 'D_2({arg1})'
phrase: the double lower Vietoris extension of {arg1}
---
## Definition

Let $Y$ be the [private extension](private-extension.md) of the
[finite lower Vietoris hyperspace](finite-lower.md) of $X$.
The map $f:X\to Y$ sends $x$ to the original point corresponding to
$\{x\}$. It is an embedding by the
[singleton embedding](../theorems/finite-lower-frechet-urysohn.md)
and the [description of the private extension](private-extension.md).

The **double lower Vietoris extension** consists of a base copy of $X$
and two further disjoint copies of $Y$, called sheets. A set is open
if its traces on the three copies are open and, for every base point
$x$ it contains, it contains $f(x)$ on both sheets. These conditions
are preserved by arbitrary unions and finite intersections.

Each sheet is open and keeps its original topology. The base is closed
and keeps its original topology too, since any open subset of the base
extends to an open set by adjoining both sheets.
