---
name: Pseudonormality in hyperconnected spaces
kind: general
concerns:
  properties: [hyperconnected, pseudonormal, ultraconnected]
status: lean
lean: TopologyByExample.hyperconnected_pseudo_iff
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space is
[pseudonormal](../properties/pseudonormal.md) if and only if it is
[ultraconnected](../properties/ultraconnected.md) or every nonempty
closed set is uncountable.

## Proof

Suppose the space is pseudonormal. A nonempty countable closed set
$C$ must meet every nonempty closed set $F$. Otherwise they would
have disjoint nonempty open neighbourhoods. The same argument with
$C\cap F$ in place of $C$ shows that $C\cap F$ meets every nonempty
closed set $G$. Thus $F$ meets $G$, proving ultraconnectedness when
such a $C$ exists.

Conversely, under either condition two disjoint closed sets, one
countable, include the empty set. They can therefore be separated
by disjoint open neighbourhoods. $\blacksquare$
