---
name: The Stone–Čech compactification of an infinite discrete space admits a fixed-point-free involution
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.ultrafilter_exists_free_involution
concerns:
  properties: [homeomorphism-fixed-point-property]
  spaces: [stone-cech-naturals, stone-cech-omega-one, stone-cech-uncountable]
---
## Statement

For every infinite discrete space $D$, its Stone–Čech compactification $\beta D$
admits a homeomorphism $h$ such that $h \circ h$ is the identity and $h(u) \ne u$
for every $u \in \beta D$.

## Proof

Regard $\beta D$ as the space of ultrafilters on $D$, with basic clopen sets
$\widehat{S} = \{u : S \in u\}$ for $S \subseteq D$. Since $D$ is infinite,
$|D| + |D| = |D|$. Partition $D$ into two sets $A$ and $B$ of equal cardinality
and pair their points by a bijection $A \to B$. Let $s$ interchange the two
points of each pair.

Define $h(u) = \{S \subseteq D : s^{-1}(S) \in u\}$. This is an ultrafilter
because inverse images preserve inclusions, finite intersections, complements
and the empty set. Applying $h$ twice gives back $u$, since $s \circ s$ is
the identity. The equality $h^{-1}(\widehat{S}) = \widehat{s^{-1}(S)}$ gives
continuity, so $h$ is a homeomorphism.

Every ultrafilter contains exactly one of $A$ and $B$, and $h$ interchanges
$\widehat{A}$ and $\widehat{B}$. Hence $h$ has no fixed point. $\blacksquare$
