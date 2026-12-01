# Fully T₄ obstruction for chains of open sets

`Wip/ChainFullNormality.lean` compiles warning-free. The implication
hereditarily-connected + fully-T4 → compact is proved directly from the exact
point-star refinement definition. No ordinary star-refinement equivalence is
used. For any two points, two open cover members containing them are comparable,
so some member contains both. Every point-star is consequently the whole space.

The staged implication creates five new fully-T4 failures in current content:
left-ray-omega-one, nested-interval, nested-interval-continuum,
right-order-reals and right-order-reverse-naturals. These values are derived and
must not be separately stored.

Verification: copied the current content tree to work/chain-full-normality,
added this implication, invoked the real content_lean.render generator with the
Wip module included in its import inventory, and compiled the entire generated
ContentCheck.lean using lake env lean. Exit zero, no warnings or output.
The payoff script compares space_row derivations before and after; it reports
the five rows above. Source-layer files and canonical content were untouched.

Integrate the module under Theorems, add the library import, copy the implication,
and regenerate the canonical checks after independent mathematical/prose review.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
