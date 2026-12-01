---
name: Two connected colour classes
status: lean
lean: TopologyByExample.MisraAllPairs.isConnected_colour_fibre
---
## Statement

Colour the two sheets and their respective apices of $X_0=E_0$ with colours $0$ and $1$, and give its row points colour $0$. At every subsequent attachment, retain the old colours, give each apex its attachment point's colour, and give all non-apex points of a new copy the colour of its first attachment point. These assignments define a colouring of the limit. Each colour class is connected and contains at least two points.

## Proof

The colouring agrees at the identified apices and along the bonding maps, so it descends to the limit. Each class contains an initial apex and a cell of the same sheet; these remain distinct by the [initial-stage embedding](closed-stages.md).

Let $C$ be one colour class and let $f:C\to\mathbb R$ be continuous. Any two points of $C$ can be represented at a common finite stage, where they have the same colour. The copy of $E_0$ attached to that ordered pair at the next stage is entirely of this colour. Its canonical map into the limit therefore factors continuously through $C$. Composing with $f$ gives a continuous real function on $E_0$, which [takes equal values at its two apices](../../../theorems/misra-e0-apex-identification.md). Thus $f$ takes equal values at the chosen points.

Every continuous real function on $C$ is constant. Consequently $C$ is connected: a nontrivial clopen partition would give a nonconstant continuous function with values $0$ and $1$. $\blacksquare$
