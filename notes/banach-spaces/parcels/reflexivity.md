# Weak compactness and reflexivity

`Banach.Reflexivity.Smulian` proves that surjectivity onto the bidual,
weak compactness of the closed unit ball, and the nested intersection
condition for nonempty bounded closed convex sets agree. This bridges
the target hypotheses in TBE-OP-0426 and TBE-OP-2618.

The proof of the selection theorem in `Banach.Selection.Reflexive`
uses a Markushevich basis to build approximate selections and then
takes a uniform limit. It applies on countably paracompact collectionwise
normal spaces. The approximate selection step allows nonclosed values.
The final step uses closedness of each value. The existing awards on
the main branch for both questions are preserved.

See also `Banach.Reflexivity.EberleinSmulian` for the sequential tests,
`Banach.Reflexivity.Krein` for convex hulls, and
`Banach.Reflexivity.DFJPFactor` for the operator factorisation.
The [guide](../library.md) lists related duality and quotient results.

This brief was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
