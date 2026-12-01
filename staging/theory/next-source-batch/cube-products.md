# Continuum-cube products: verified construction brief

Sources checked: S000104 is exactly ω1×I^I, with book Example106, pp126–127;
S000173 is exactly the long ray S000038 times I^I. The long ray includes its left
endpoint and is the canonical ω1×[0,1) lexicographic order topology. No open-long-ray
substitution is permitted. The pinned source definitions and book prose agree.

Expected source properties include nonnormality for both products. The following
proof plan is independent of that assertion and uses existing verified results:

1. Embed [0,ω1] as a closed subset of I^I. For each ordinal bound a, its initial
   interval is clopen, so its indicator is a continuous interval-valued coordinate.
   These coordinates separate points. There are aleph1≤c coordinates; extend them
   to c coordinates by a surjective reindexing. Compactness of [0,ω1] makes the
   continuous injection a closed embedding.
2. The canonical ω1×[0,ω1] is not normal. Its product embedding into ω1×I^I is
   closed, so the latter is not normal.
3. The zero-height copy of ω1 is closed in the long ray. The complement is covered
   by the open gaps between consecutive zero-height ordinal points. Its product
   with the previous closed ordinal copy embeds the same nonnormal plank as a
   closed subset of the long-ray product.
4. Both products have cardinality2^c: the cube embeds as a fibre; the factors have
   cardinality at most c, giving the matching upper bound.
5. Countable compactness follows from countably compact×compact. The remaining
   current book properties should follow through existing product rules, and any
   residual cells must be audited rather than populated from source predictions.

Work is under Spaces/ContinuumCubeProducts.lean. Formal compilation, complete generated
checks, and source comparison will distinguish the completed proofs from this plan.
No additional π-Base properties are introduced.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
