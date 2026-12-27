# A nonanalytic two-dimensional kernel in three-space

TBE-OP-3665 asks the literal analyticity question. The answer is negative,
already in covering dimension two. This follows the construction in Steve
Jackson and R. Daniel Mauldin, *Some complexity results in topology and
analysis*, Fundamenta Mathematicae 141 (1992), 75–83,
[DOI 10.4064/fm-141-1-75-83](https://doi.org/10.4064/fm-141-1-75-83),
Theorem 2(b), pp. 76–79, read in full for this proof. The separate
Question 1 in that paper concerns coanalyticity. The result here settles
analytical membership exactly as formulated in the catalogue. It does
not answer the coanalyticity question or assert completeness in a
pointclass.

## Construction

Index planar sections by Cantor space. In each square take vertical
strips between the lines at x-coordinate 1 − 2⁻ⁿ and 1 − 2⁻⁽ⁿ⁺¹⁾.
Dyadically subdivide the height interval downwards into successively
halved pieces, alternately closed solid bands and gaps. Subdivide every
gap the same way. Gap words are finite sequences of natural numbers.
The code in Cantor space determines a tree of such words by a
continuous test at each word. For each admitted word of length n+1,
delete the open rectangle that its gap cuts from the nth strip. All
the deletions together are open in the product, so the union of the
remaining sections is compact. Embed the Cantor coordinate in the real
line to obtain a compactum in three-space. The upper dimension bound
comes from the square times a zero-dimensional space. A single closed
band supplies the matching lower bound.

The tree test is diagonal, using one sequence both as a code for
finite predicates and as the binary input. The first digit is free.
If the codes giving well-founded trees formed an analytic set, an
analytic tree representing that set could be coded by a sequence z.
The section at z would have a branch exactly when z is a well-founded
code. This proves nonanalyticity.

For a well-founded tree take all solid bands, together with the
rectangles across the missing gaps, each extending from its own strip
to the right edge. Their closure contains the bottom right corner.
A closed totally disconnected set cannot separate a closed rectangle.
Consequently a continuous two-coloring after such a deletion gives a
single color to the remainder of each band. Consecutive bands with a
missing child gap have the same color by the joining rectangle. For
a present child use well-founded induction on its successive bands.
The top one meets the upper parent band, and the sequence converges
along an edge of the lower one. Every shared edge retains a point,
so all the parent colors agree as well. The same reasoning shows the
entire union has one color. Taking closures gives the required Cantor
manifold through the corner.

An infinite branch has a common height lying strictly inside all its
gaps, by nested compactness. The free initial digit allows the height
to be positive and arbitrarily small. At that height the planar
section meets only the countably many strip boundaries and the right
edge. This supplies a closed countable cut without any separate
closedness assertion about an arbitrary countable set of removed
points. A Cantor manifold through the corner lies in one section by
connectedness and must attain a positive height by dimension. Taking
the cut below that height contradicts its defining property.

Along the Cantor set of bottom right corners, the kernel thus tests
exactly well-foundedness. Analyticity would be preserved on pulling
back along this continuous map.

## Formal statements

The main endpoints are `JacksonMauldin.exists_compact_nonanalytic`
and `JacksonMauldin.kernel_trace`. The catalogue version uses the existing
comparison between the two definitions of covering dimension and applies
the example with n = 2.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
