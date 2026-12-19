---
name: Injective paths in strongly Choquet subparacompact spaces
kind: implication
hypotheses: [strongly-choquet, subparacompact, coherent, k2-space, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.StronglyChoquetSpace.injectivelyPathConnected_of_subparacompact
---
## Statement

Let $X$ be [strongly Choquet](../properties/strongly-choquet.md),
[subparacompact](../properties/subparacompact.md),
[coherent](../properties/coherent.md) and
[compactly generated](../properties/k2-space.md).
If $X$ is [connected](../properties/connected.md) and
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Relate two points when they have a common specialisation. Fix $x$
and take a [least point](choquet-subparacompact-irreducible-least.md)
$p$ of $\overline{\{x\}}$. Every point related to $x$ specialises
to $p$. Given a continuous map $f$ from a compact Hausdorff space,
suppose $t$ lies in the closure of the parameters where $f$ takes
values related to $x$. At each of these parameters the value is a
common generalisation of itself and $p$. By the
[compact test](choquet-subparacompact-compact-contact.md) applied
to $f$ and the constant map at $p$, the points $f(t)$ and $p$ have
a common specialisation. Thus $f(t)$ is related to $x$ as well.
Compact generation shows that the section at $x$ is closed.

Follow the [splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md).
Closed sections suffice for the preliminary detours that keep
each endpoint unrelated to every point of the opposite path.
For the two resulting paths $\alpha,\beta$, use the compact set
$$F=\overline{\{(t,s):\alpha(t),\beta(s)\text{ are comparable by specialisation}\}}.$$
The paths meet, so $F$ is nonempty. Comparable points have a
common generalisation. Applying the compact test on the parameter
square shows that every pair in $F$ gives related values.

Take the least first coordinate in $F$ and then the greatest second
coordinate above it. Follow the first path strictly before the
first time and the second strictly after the second time, inserting
a common specialisation of the two values at the join. The endpoint
conditions leave both pieces nonempty. Every neighbourhood of the
inserted point contains both values, giving continuity. An overlap
of the retained pieces or a second occurrence of the join would
give a comparable pair contradicting extremality. This proves
transitivity of joinability, allowing equality. Its classes are
open by the local hypothesis, so connectedness gives just one class
when $X$ is nonempty. $\blacksquare$
