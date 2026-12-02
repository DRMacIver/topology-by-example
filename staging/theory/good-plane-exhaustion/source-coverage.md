# Brown monotone union: source correspondence

The inspected source is Daverman–Venema, *Embeddings in Manifolds* (2009),
Lemma 6.2.3 and Theorem 6.2.4, pp. 285–286, with historical notes on p. 292.
The source states a relative closed-cell theorem. Its historical note explicitly
distinguishes that statement from Brown's monotone union of **open** cells and
says the closed-cell presentation omits one step. The staged references describe
the source as the radial engulfing method and relative closed-cell version.
They do not attribute our exact proper-normed-space declaration to the source.

The source's compactly supported compression, outer radial expansion and
conjugation are implemented in `BrownMonotoneRadial` and
`BrownMonotoneEngulfing`. We use no relative knotting assertion. Extension by
identity is proved in `BrownMonotoneExtension`; compact support makes the
extension continuous in the ambient Hausdorff space.

`TopologyByExample.BrownMonotone.exists_compact_cover` supplies the compact
cover from the countable open-cell cover.
`BoundedChart.exists_grow` keeps each current chart image inside one open stage,
engulfs the next compact target set, and fixes the earlier closed coordinate
ball. These steps supply the open-cell case directly. The proof works for any
proper real normed space, including the zero-dimensional space, and places
the ambient carrier and coordinate space in independent universes.

`StabilizingEmbeddings.homeomorph` is a direct open-cover gluing proof.
Injectivity uses a common stabilized core; surjectivity uses the exhaustive
stabilized images; openness follows locally. It does not invoke convergence
of a sequence of homeomorphisms without control of their inverses.

The primary Brown publisher PDF was inaccessible. Uspenskij's alternative proof
(arXiv:math/0404372) was inspected but not used: its near-homeomorphism and Bing
shrinking prerequisites are not assumed. No unproved topological input, new
axiom, Schoenflies theorem, or manifold-classification theorem is involved.

Checked source location:
https://webhomes.maths.ed.ac.uk/~v1ranick/papers/davenema.pdf

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
