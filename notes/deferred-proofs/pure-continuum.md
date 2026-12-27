# A two-dimensional hereditarily indecomposable continuum

Call a compact space pure here when every closed subset of covering
dimension at most one has empty interior. The aim is a pure continuum
of covering dimension two in which intersecting subcontinua are nested.
We will use it to mark fibres by their dimension.

## The punctured plane criterion

The [two-pair argument](../../lean/TopologyByExample/Theorems/RigidHI/TwoPairs.lean)
proves that on a compact Hausdorff space of covering dimension at most
one, two pairs of disjoint closed sets admit partitions with disjoint
zero sets. Take the four intersections obtained by choosing an open
complement from each pair, and shrink to a cover of multiplicity at
most two. The first separating function has a zero set lying in both
unions corresponding to the two choices for the first pair. On that
zero set exactly one member with the first choice occurs. Use this
dichotomy to prescribe opposite signs for the second function on
two closed pieces, consistently with the second pair. Urysohn's
lemma supplies the function. Hence a prescription of nonzero complex
values on a closed set can be extended without zeros.

## A minimal obstruction

For a space of dimension greater than one, fix a prescription with
no such extension. Among the closed sets meeting the zero set of
every extension to the plane choose a minimal one, using compactness
for chains. This closed set is connected. Otherwise interpolate two
extensions that avoid zero on the respective parts of a separation.
It is pure. If a low-dimensional closed part has interior, first avoid
zero on the proper closed remainder and then avoid zero on the part,
preserving the prescribed values and the values on the remainder.

Apply this to the space obtained by the three-sheet folding construction
over a square in [HyperspaceDimension](../../lean/TopologyByExample/Theorems/HyperspaceDimension).
Its subcontinua have the required nesting. The light projection
gives dimension at most two. A punctured-plane extension property
would descend to the square and give dimension at most one there.
Thus the minimal obstruction exists, and its purity gives the lower
dimension bound.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
