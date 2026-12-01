# Bernstein's connected set and Miller's biconnected set

## Verified source definitions

The second-edition book, Example 124 p.142, and pinned S000121 construct a
subset of the Euclidean plane by a paired recursion of length continuum.
The enumeration is of all nondegenerate closed connected plane subsets,
not all perfect subsets. At each stage choose two distinct new points of
the current set, avoiding both earlier coordinate ranges. The first range
is the selected space; the second range lies in its complement. No CH
assumption is used. The scanned page was checked visually.

The source connectedness argument uses the planar separation theorem that
a closed separator of the plane contains a nondegenerate closed connected
subset. This is substantial topology; it is not yet formalised here and was
not found in the pinned Mathlib. It must be proved, not assumed or replaced
by a different Bernstein-set profile. First target: exact cardinal-length
recursion and its certified hitting/avoidance properties.

## Expected subsequent claims

Density of both sides follows from nondegenerate segments in every ball.
No nondegenerate compact connected set can lie in the selected subset.
Connectedness requires the separator theorem. Many metric/countability
and covering columns then follow from existing general theory. Other chart
claims must be checked for the exact choice construction; source gaps are
not proofs and should not be filled by an unrelated standard Bernstein set.

## Related Miller construction

The book Example131 pp.148–150 and pinned S000128 start inside an
indecomposable continuum meeting a square in Cantor-set-times-interval.
They impose composant and separating-curve constraints on the recursion.
The pinned description is marked ambiguous. Although the book's compressed
definition only says axiom of choice, Duda's 1961 primary research note
explicitly attributes Miller's construction to CH. The original Miller
paper and the continuum construction still need checking. No Miller
existence assertion is being entered from the compressed description.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
