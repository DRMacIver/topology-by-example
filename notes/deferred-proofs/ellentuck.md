# Ellentuck's theorem and analytic families

The T13 proofs concern the same `Ellentuck` as the existing topology.
A basic interval consists of the infinite sets between a finite stem s
and its union with an infinite set A. Deleting the initial segment through
the last element of s from A shows that thinning these intervals gives
the same Ramsey and Ramsey-null notions as thinning intervals in which
the stem must be an initial segment.

The fusion lemma keeps a finite list of selected points and a common
infinite remainder. Thin for each of the finitely many possible enlargements
of the stem by selected points. Then choose a new point above the current
stage number. Every finite portion of a branch through the resulting
infinite set is eventually covered by these decisions.

For an open set U, call an interval rejected if no thinning with its
stem lies inside U. One can thin a rejected interval until all one-point
enlargements are rejected. Otherwise iteratively choose a point and a
tail witnessing acceptance. The first chosen point belonging to a given
branch beyond the stem would then witness membership in U. The selected
points therefore give an accepted interval, a contradiction. Fusion now
avoids U, since membership in an open set is witnessed by a finite stem.

Apply this to dense open sets and fuse countably many avoidance conditions.
The meagre, nowhere dense and Ramsey-null families coincide. A completely
Ramsey set differs from its interior by a Ramsey-null set, and changing an
open set by a Ramsey-null set preserves complete Ramseyness.

The general analytic argument uses a hull for any subset S of a topological
space. Let V be the union of all open sets whose intersection with S is
meagre. By the local criterion V meets S in a meagre set. The union of S
with the complement of V has the Baire property and is minimal modulo
meagre sets among such supersets. Take these hulls at all nodes of a
Souslin scheme. Off a countable union of meagre exceptional sets one
can recursively follow a branch of the hulls inside the scheme. This
proves closure under the Souslin operation. For a continuous image of
Baire space use the closures of the images of the cylinders. In a
Hausdorff target the intersection along a branch recovers its image.
Pulling the scheme back by the continuous characteristic-function map
proves complete Ramseyness for analytic families in the usual topology.

The checked endpoints are in `Spaces/Ellentuck/Ramsey`,
`Spaces/Ellentuck/Silver` and `Theorems/BaireSouslin`.
They give Corollary 8, Theorem 9 and Corollary 11 in the T13 source list.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
