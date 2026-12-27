# Intersections of closures

Use the condition on two nonempty open sets from Juhász, Soukup and
Szentmiklóssy, [Anti-Urysohn spaces](https://arxiv.org/abs/1509.01420v1),
and the finite condition in Banakh and Stelmakh,
[A universal coregular countable second-countable space](https://arxiv.org/abs/2003.06293v3).
The definitions in the abstracts were checked. Both papers assume
Hausdorffness, the first also infinitude. Here the intersection tests
apply to all spaces, including the empty space. Take nonempty finite
families for the second. The [intersection laws](../../../lean/TopologyByExample/Theorems/ClosureIntersections.lean)
and [tests](../../../lean/TopologyByExample/Theorems/ClosureIntersectionTests.lean)
give the exact hypotheses. For the example see the proofs of
[the cardinality and weight bounds](../../../lean/TopologyByExample/Spaces/OrientationWeight.lean)
and [the tightness and π-character calculations](../../../lean/TopologyByExample/Spaces/OrientationTightness.lean).

* In a hyperconnected space every nonempty open set is dense so the
  finite condition holds. Conversely in a quasi-regular space shrink
  two given open sets to contain closures of nonempty open sets.
  The two-set condition then forces the original open sets to meet.
* A continuous map to a Urysohn space taking two values gives preimages
  of open neighbourhoods with disjoint closures. Thus the two-set
  condition forces all such maps to be constant.
* Under a continuous surjection pull back the family and take the
  image of a common point. In a product place an open box in each of
  the given open sets. In each coordinate choose a common point of the
  closures of the corresponding factors. The resulting point lies in
  every box closure. Nonempty factors are continuous images,
  and a sum of two nonempty spaces already fails the two-set test.
* In the orientation space choose one basic neighbourhood inside each
  of finitely many open sets. Only finitely many names occur among the
  targets, so a single plain vertex lies in all the closures.
* Encode terms by prefix lists over the names plus one constructor
  symbol. The basis of finite prescriptions then has size at most the
  number of names. In the closure of a set omitting the given point,
  every other target must occur on some extra arrow of a member of
  the set. The same estimate applies to one distinct point per member
  of a local π-base because no point is isolated.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
