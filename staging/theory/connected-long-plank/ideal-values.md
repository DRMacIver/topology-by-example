---
name: Equality at the ideal ends of the connected long-plank corkscrew
kind: general
status: lean
lean: TopologyByExample.ConnectedLongPlank.ideal_values_eq
references:
  - source: willard
    locator: Exercise 18G(1)–(3)
    note: Equality at the ideal ends for the ordinal-plank corkscrew.
---
## Statement

Every continuous map from the connected long-plank corkscrew to a metric space
takes the same value at $a^-$ and $a^+$.

## Proof

Map the closed ordinal ray to the closed long ray by sending
$\alpha<\omega_1$ to $(\alpha,0)$ and the final endpoint to $\infty$.
The map on the ordinal ray is continuous and cofinal, so its extension
to the one-point compactifications is continuous. Map the compactified natural
numbers to $[0,1]$ by $n\mapsto1-1/(n+1)$ and $\infty\mapsto1$.
These two maps give a continuous map from the deleted ordinal plank into $P$.
The preimages of its top and right edges are exactly the original top and
right edges.

Apply this map to every integer-labelled copy and fix the ideal endpoints.
Preservation of the gluing sets makes it a well-defined continuous map of
corkscrews. Composing any continuous metric-valued map on the connected
long-plank corkscrew with this map gives a continuous map on the ordinal-plank
corkscrew. Such a map has equal values at its two ideal ends, and therefore
so does the original map.
$\blacksquare$
