---
name: 'A greatest grade over the other colour'
order: 40
status: lean
lean: TopologyByExample.RankedTrace.capped_profile
---
## Statement

Give the [colour $S$](cap.md) grades mapping it onto $\omega_1$.
Give the remaining branches one further greatest grade.
The resulting trace is hereditarily separable and Lindelöf but is
not hereditarily Lindelöf.

## Proof

Use the [least grade argument](least.md) for hereditary separability.
On $S$ the [ascending cover](ascending.md) has no countable subcover.
In any cover of the whole trace, each point of the greatest grade has
an ordinary open neighbourhood inside a member of the cover.
The union of these neighbourhoods is the union of countably many
of them, since Cantor space has a countable base. The remainder is
[closed in Cantor space and contained in $S$](sparse.md), hence countable.
Cover it by countably many more members. $\blacksquare$
