# C1 source and prerequisite map

The entire eight-page primary proof has been inspected visually: Mary Ellen
Rudin, “A normal space X for which X × I is not normal”, Fundamenta Mathematicae
73 (1971), 179–186. No announcement is being substituted for that proof.

## Exact definition

With positive-integer coordinates, the ambient functions satisfy f(n) ≤ ω_n.
The space consists of those functions for which some finite i satisfies
ω₀ < cf(f(n)) < ω_i simultaneously at every coordinate. The basic boxes impose
f(n) < h(n) ≤ g(n) at every coordinate. In an ℕ-indexed implementation the bound
is ω_(n+1), so the first coordinate has bound ω₁. Neither the ambient box product
nor the unrestricted uncountable-cofinality variant is the original space.
A small ordinal-interval representation keeps the carrier in Type,
so the same type can be used by the study certificates and C2's realcompactification.

## Existing reusable proofs

- Theorems/Paracompactness already proves the forward decreasing-closed-sequence
  criterion, including antitone open envelopes and empty intersection of closures.
- Theorems/Dowker already proves its converse and the full equivalence, as well
  as countable paracompactness of perfectly normal spaces. These are reused.
- Mathlib supplies normal shrinking, locally finite closed unions, countable
  cofinality bounds and small ordinal initial segments. Its partition-of-unity
  existence theorem assumes full paracompactness, so it cannot simply be applied
  under countable paracompactness.

## Completed proof sequence

1. A general normal-product obstruction: if the second factor has a nonconstant
   convergent sequence, normality of the product forces countable paracompactness
   of the first factor. Apply the existing closed-sequence criterion to the union
   of closed sets placed at successive sequence points. Then specialize to [0,1].
2. The converse for normal first factor and compact metrizable second factor,
   using countable refinements and finite metric covers. This completes T16.
3. Establish the exact Rudin carrier, its box neighbourhood basis, Hausdorffness
   and the P-space property (Lemma 4, countable suprema stay below the coordinates).
4. Follow §II: the closed decreasing sets record a top coordinate in each tail;
   their intersection is empty because the finite cofinality bound depends on the
   point. Lemmas 1–3 show every sequence of open envelopes has nonempty intersection.
5. Follow §III: disjoint open partitions refined through countable ordinals.
   Successor stages either separate a countable-cofinality coordinate or use the
   tail lemma (Lemmas 5–6). Countable limit stages use the P-space property.
   Strict coordinate decreases force stabilization along each point, yielding
   disjoint neighbourhoods for the whole discrete closed family. Preserve this
   collectionwise normal conclusion.
6. Complete the 57-main-property profile by proved direct facts and existing
   implications, with the source identity pinned; write exposition separately.

Section IV's unrestricted-cofinality space is reserved for C2. Its definition
will reuse the same ambient coordinate system and topology, rather than create
an unrelated replacement for Rudin's space.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
