# Cohen's modified ordinal product (S000207)

Exact pinned carrier: omega-one times (omega-one plus one). All points below
the top horizontal edge are isolated. At (alpha,top), alpha>0, basic
neighbourhoods are (beta,alpha] times (gamma,top], with beta<alpha and
gamma<omega-one; at (0,top), replace the first interval by {0}.
This is the original product topology refined by making each interior point
isolated, not the product of omega-one with a Fortissimo space.

The pinned references are Cohen, Sur un problème de M. Dieudonné, C.R. Acad.
Sci. Paris234 (1952),290–292, and explanatory discussions. The original publication could not be retrieved through the available web
interface; the exact construction was checked against the pinned source. Pinned explicit claims include normality strengthened
to monotone normality, failure of first countability, scatteredness, aleph-one
cardinality and failure of sequential discreteness. Each will require a proof
for the exact topology; no external statement is accepted as a theorem.

Structural proof plan (now formalised except the optional Baire observation):
- The top horizontal edge is closed and retains the omega-one order topology.
  Interior points form a dense open discrete subset. This gives scatteredness,
  Baire/second category, and failure of the countable chain condition.
- Rectangles at top-edge points form a clopen basis. Their first-coordinate
  right endpoints give the monotone-neighbourhood intersection criterion:
  intersecting chosen rectangles contain at least one of their distinguished
  top-edge centres. This yields complete normality directly, without
  introducing a new pi-Base property.
- The countably compact top edge plus isolated complement supplies countable
  paracompactness. Its closed omega-one copy obstructs metacompactness and
  paracompactness. Hausdorff full normality then fails as well.
- The vertical slice over zero has the Fortissimo topology on omega-one plus
  one: countable sets of countable ordinals are bounded. This supplies the
  first-countability and local-compactness obstructions.
- Underlying cardinality is aleph one, so the existing CH and not-CH cardinal
  cases apply. No new set-theoretic axiom is needed.

The staged space resolves all 57 main properties. The module compiles without
warnings; the full generated-content Lean check and strict-site build pass. The source
comparison reports no differences requiring a new pin.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
