# Remaining book definitions: source audit

Status: research, 2026-11-30. No assertion below is marked Lean-verified.
The second-edition text was checked directly at printed pages 23, 29–30,
33, 37 and 165. Source id: `steen-seebach-2e`. This note paraphrases it.

## Exact conventions

- **Fully T4:** every open cover admits an **open point-star refinement**.
  For each point x, the union of all refinement members containing x must
  lie in one original cover member. This is the point-star condition, not
  the stronger-looking condition on the union of members meeting an entire
  refinement member. Page 23 omits the word open; page 165 explicitly
  includes it and calls the refinement a point-star refinement. Omitting
  openness would trivialise the property using singleton covers.
- **Fully normal:** fully T4 together with T1 (page 23). Page 165 instead
  starts with Hausdorff spaces. Keep the chart convention as the conjunction
  with T1; prove any claimed equivalence to the Hausdorff presentation.
  Do not confuse this with collectionwise normality. The book and π-Base
  names for fully normal/fully T4 are swapped in the existing crosswalk.
- **Arc connected:** for distinct x and y there exists an injective continuous
  map from [0,1] with those endpoints. Equality of endpoints is allowed as a
  separate reflexive case. Page 29 explicitly uses injective paths, not
  topological embeddings. No Hausdorff assumption is bundled. In particular
  do not replace this by embedded arcs on non-Hausdorff rows.
- **Locally arc connected:** a topological basis of arc-connected subsets,
  using the same injective-path convention (page 30).
- **Biconnected:** connected and not partitionable into two disjoint connected
  subsets each containing at least two points (page 33). The two sets must
  cover the space; merely containing two disjoint nondegenerate connected
  subsets does not refute biconnectedness.
- **Has a dispersion point:** connected and there exists p whose complement
  is totally disconnected (page 33). Connectedness is part of the definition,
  so an arbitrary discrete space does not qualify just because puncturing it
  leaves a totally disconnected set.
- **Sigma-locally finite base:** a topological basis expressible as the union
  of countably many locally finite families (page 37). Local finiteness is
  measured in the ambient space. Neither T1 nor regularity is bundled.

## Empty and small spaces

The project's connected predicate is preconnectedness, admitting the empty
space, in agreement with the separation-based definition on page 28.
Under the definitions above, the empty space is arc connected, locally arc
connected and biconnected, but has no dispersion point. All singleton spaces
satisfy those four predicates. These are deductions from the definitions,
not source chart values, and need Lean proofs before publication.

## Pinned Mathlib and implementation plan

A search of the pinned topology library found no existing declarations named
for arc connectedness, star refinements or sigma-locally finite bases.
`Topology/Connected/PathConnected.lean` supplies `Path`, `Joined`, and
`JoinedIn`; `PathConnectedSpace` includes nonemptiness, so use the project's
unbundled path-connected predicate for implications. Existing
`TopologicalSpace.IsTopologicalBasis` and `LocallyFinite` provide the natural
basis and family machinery. These are implementation candidates, not proofs
that the required API is already sufficient.

Suggested first definitions: arc connectedness as
`∀ x y, x ≠ y → ∃ p : Path x y, Function.Injective p`; local arc connectedness
via a basis of subtype spaces satisfying it; biconnectedness through
`IsPreconnected`, disjoint covering sets and `Set.Subsingleton`; dispersion
points through `IsTotallyDisconnected` of the punctured set. Using injective
paths directly avoids an unnecessary embedding theorem.

Start with homeomorphism invariance and elementary implications: arc connected
implies path connected, local arc connected implies local path connected,
dispersion point implies biconnected, and biconnected implies connected.
Countable arc-connected spaces must be subsingleton: an injective nonconstant
arc would inject the unit interval into a countable set. Coordinate this with
the cardinality parcel. Finite discrete spaces give immediate small-space tests.

For the base property, second countability should imply a sigma-locally finite
base by splitting a countable basis into singleton families. The converse
under Lindelofness, and the regular T1 metrisation equivalence, need their own
proofs; the latter must not be used to redefine the unbundled property.

For fully T4, retain an explicit open-cover definition. Prove the point-star
condition yields normality, then develop its relation to paracompactness under
appropriate separation assumptions. Page 165 states the equivalence in
Hausdorff spaces, not arbitrary spaces. This is likely the largest theory
parcel among these definitions.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
