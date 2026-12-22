---
name: A trivial stabilizer on a sum of homeomorphic rigid components
kind: general
concerns: {properties: [locally-connected, connected, rigid, abelian-homeomorphism-group, nontrivial-point-stabilizers]}
status: lean
lean: TopologyByExample.HomeoGroups.trivial_of_equal_components
---
## Statement

Let $X$ be a nonempty locally connected space whose connected
components are rigid and mutually homeomorphic. If its homeomorphism
group is abelian, $X$ has a point with trivial stabilizer.

## Proof

As in the [fixed-point argument](equal-components-homeomorphism-fixed.md),
write $X=I\times Y$ with $I$ discrete and $Y$ a component.
A homeomorphism fixing $(i,y)$ preserves $\{i\}\times Y$ and
is the identity there by rigidity. Since it commutes with each
exchange of this copy with another, it is the identity on every
copy. $\blacksquare$
