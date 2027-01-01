---
name: 'Convergent play makes an Alexandrov $T_0$ space a $d$-space'
kind: implication
hypotheses: [alexandrov, t0, convergently-strongly-choquet]
conclusion: d-space
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.dSpace_of_alexandrov
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [$T_0$](../properties/t0.md)
space that is [convergently strongly Choquet](../properties/convergently-strongly-choquet.md)
is a [$d$-space](../properties/d-space.md).

## Proof

An Alexandrov space is a [$B$-space](alexandrov-implies-b-space.md)
and hence a [$C$-space](b-space-implies-c-space.md).
Every principal upper set is open. By the
[chain criterion](convergent-choquet-chains.md), each increasing
sequence in the [specialisation order](../glossary/specialisation-preorder.md)
has an upper bound $x$ in the closure of its range. The open set
$\uparrow x$ then contains a term, which must equal $x$ by antisymmetry.
Thus no strictly increasing infinite sequence exists.

Every nonempty directed subset $D$ has a maximal element, since otherwise
one could recursively choose a strictly increasing sequence in $D$.
Directedness makes this element greatest. It is therefore a supremum
belonging to $D$ itself. $\blacksquare$
