# Orientations and closed pseudocharacter

## Question

TBE-OP-2548 asks about the closed pseudocharacter of a Hausdorff space in
which the union of every family of open sets lies in the union of the
closures of countably many of them. The closures are taken in the ambient
space. The [counterexample](../../../lean/TopologyByExample/OpenProblems/Resolved/OrientationPseudocharacter.lean)
uses the [orientation space](../../../lean/TopologyByExample/Spaces/Orientations.lean).
The [selection argument](../../../lean/TopologyByExample/Spaces/OrientationSelection.lean)
chooses a subfamily of the original family.

## Construction

Take a set of vertices containing arbitrarily many plain vertices, and
also formal terms that encode finite lists of directed edges between
simpler vertices. Each vertex records an arrow from itself to every
other vertex. It may also record finitely many arrows between simpler
vertices. Keep this extra list only if it contains no loop or reversed
pair. Every finite list without a loop or reversed pair occurs together
in some record, by using the list as a term.

A basic open set prescribes finitely many arrows. Intersect by combining
the prescriptions. Two vertices are separated by prescribing the two
possible directions on the edge between them. A vertex lies in the
closure of a nonempty basic open set exactly when its record reverses
none of the prescribed arrows. Indeed, any further finite prescription
at the vertex is then compatible with the first and the combined list is
realised. A reversed arrow gives a disjoint neighbourhood.

## Selecting countably many closures

For a family of finite sets choose countably many of them so that every
finite set avoided by some member is avoided by one of the chosen
members. For sets to avoid of size at most n one needs only finitely
many representatives. Choose a first member. For each of its elements
recurse on the subfamily omitting that element, with bound n minus one.
If the first member fails, remove one offending element of the finite
set to avoid and apply the corresponding smaller problem.

Refine an arbitrary family of open sets point by point to basic opens
and apply the selection to their finite prescriptions. For any vertex
outside the countably many endpoints mentioned in the selected
prescriptions, the arrows out of the vertex cannot conflict with those
prescriptions. Forbid the reversals of the finitely many extra arrows
in its record. If the vertex belonged to the original union, the open
set selected at that vertex itself avoids these reversals. Thus one of
the countably many prescriptions already suffices to put the vertex in
its closure. Add one original member for each exceptional vertex still
to cover, and pass from the selected basic opens to their original
members.

## Lower bound

At any fixed vertex, a family of at most continuum many neighbourhoods
can use at most continuum many vertices in finite basic refinements.
Choose a different plain vertex outside this set. Its record has only
its own outgoing arrows and so is compatible with every refinement.
It belongs to every closure. Use a set of plain vertices of cardinality
strictly above the continuum and also check the general cardinal version.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
