# Pinched cylinders and TBE-OP-11693

The paper by Bardyla, Nyikos and Zdomskyy on countably compact extensions
[discusses the Franklin–Rajagopalan example on p. 1](https://arxiv.org/abs/2404.09004).
The published consistency hypothesis there concerns the original example.
We use the [first $\omega_1$ levels](../../content/spaces/franklin-rajagopalan-initial/index.md)
of the tower construction, whose relevant properties are unconditional.
The quotient below is our adaptation to the connectedness requirement.

Start with a dense sequence in a Hausdorff space and pinch together consecutive
verticals in its product with the real line, one pair at each nonnegative
integer height. Their connected union is dense. Saturating a closed set adds
a locally finite family of pairs, so the projection is closed. This lets
normality pass from the product, while the closed strip below zero detects
the need for normality and countable paracompactness of the original space.
The level at $-1$ also detects the two negative properties in the question.

The [family](../../content/families/pinched-cylinders/index.md) includes
enumerated discrete and rational examples and dense sequences in the Cantor
set and the initial tower space. Over a totally separated space the path
components can be read off from the sequence. The proof uses a bound on
the height of a path to reduce to finitely many identifications.

If the sequence is dense, the quotient has no partition into two or more, but
countably many, nonempty closed sets. It then has a cut point exactly when the
base has an isolated point. A point of negative height on an isolated line separates
a ray. Without isolated points, deleting a point leaves a dense connected
union of lines and upper rays. Separating the two closed sets of representatives
of nontrivial pinches gives a closed cover by two pieces embedded by the
projection. Thus the countable closed sum theorem bounds the covering
dimension by that of the product when the product is normal.

The tower example gives all seven conditions in the catalogue statement
in ZFC. The construction, examples and solution were checked in Lean.
A separate pass checked the mathematical prose against the declarations
and linked results. No comparison with a source required changing its record.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
