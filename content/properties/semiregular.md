---
name: Semiregular
aliases: []
cross_ids:
  steen-seebach: semiregular
  pi-base: P000010
book_bundles: [t2]
lean: TopologyByExample.SemiregularSpace X
lean_invariant: TopologyByExample.Homeomorph.semiregularSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class (TopologyByExample.semiregularSpace_iff); TopologyByExample.semiregularSpace_iff_isRegularOpen states it with the regular open sets.
  lean: [TopologyByExample.semiregularSpace_iff, TopologyByExample.semiregularSpace_iff_isRegularOpen]
references:
  - {source: steen-seebach-2e, locator: "p. 16", note: "requires semiregular spaces to be Hausdorff"}
  - {source: engelking, locator: "1.7.8(a), p. 58", note: "requires semiregular spaces to be Hausdorff"}
  - {source: willard, locator: "14E", note: "definition, with no separation axiom"}
  - {source: encyclopedia-general-topology, locator: "Article a-2, p. 8", note: "definition, with no separation axiom"}
forms:
  adjective: semiregular
  predicate: is semiregular
  negation: is not semiregular
  plural: are semiregular
  plural_negation: are not semiregular
---
## Definition

A set $U \subseteq X$ is *[regular open](../glossary/regular-open-set.md)* if it is the interior of its closure:
$U = \operatorname{int} \overline{U}$. A regular open set is open. A space $X$
is **semiregular** if its regular open sets form a base for its topology.

Equivalently, for every point $x$ and every open set $W \ni x$ there is an open
set $V \ni x$ with $\operatorname{int} \overline{V} \subseteq W$.

For any set $A$ the set $U = \operatorname{int} \overline{A}$ is regular open:
$U \subseteq \overline{A}$ gives
$\operatorname{int} \overline{U} \subseteq \operatorname{int} \overline{A} = U$,
and $U \subseteq \operatorname{int} \overline{U}$ because $U$ is open. So, given
such a $V$, the regular open set $\operatorname{int} \overline{V}$ contains $V$,
hence $x$, and lies in $W$. Conversely, a regular open $V$ with
$x \in V \subseteq W$ satisfies $\operatorname{int} \overline{V} = V \subseteq W$.

## Motivation

A semiregular space has a base of regular open sets. This weakens [regularity](../theorems/regular-implies-semiregular.md), and differs from it even for Hausdorff spaces: the [Golomb space](../spaces/golomb-space/index.md) is Hausdorff and semiregular but not regular, and the [half-disc topology](../spaces/half-disc/index.md) is Hausdorff but not semiregular. With the [T₁](../theorems/t1-semiregular-implies-semi-hausdorff.md) axiom it gives the semi-Hausdorff axiom. A [semiregular hyperconnected space is indiscrete](../theorems/hyperconnected-semiregular-implies-indiscrete.md), since its only regular open sets are the empty set and the whole space.

## Conventions

- Some authors also require semiregular spaces to be Hausdorff.
