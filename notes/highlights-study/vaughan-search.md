# Vaughan's space: what the paper says, and two side questions

Short research note (2026-11-30). Own words only; locators are printed pages unless marked PDF.
The search of our other references for a construction was stopped once the paper was obtained.

## The paper

- J. E. Vaughan, "A countably compact, first countable, nonnormal T₂-space", *Proceedings of the
  American Mathematical Society* **75**, no. 2 (July 1979), 339–342. Received 13 July 1978; presented
  to the Society 25 January 1979. MSC (1970) primary 54D15, 54A25; secondary 02K25.
- Copy: `references/S0002-9939-1979-0532163-0.pdf`, 4 PDF pages, good text layer (symbols mostly
  survive; a few OCR slips such as "«" for n, "0" for ◇). **Printed page = PDF page + 338.**
- **No DOI is printed** in the copy. The file name is the AMS PII; the corresponding DOI would be
  `10.1090/S0002-9939-1979-0532163-0` (inferred from the file name, not printed).

## What the example is (item 3)

- The space (pp. 339–341) is a subset X of ω₁ × (ω + 2): all of ω₁ × ω, plus a point at height ω
  over certain "even" countable ordinals (the set H) and a point at height ω + 1 over certain "odd"
  ones (the set K). Its topology is built by transfinite recursion on ω₁, in the style of
  Ostaszewski and Wage: at each stage the space built so far is a countable-base zero-dimensional
  locally compact Hausdorff space; at limits one takes the direct limit; at a successor of a limit λ
  one adds the column over λ and then a two-point compactification (Lemma, p. 340) that puts the new
  H-point and the new K-point in the closures of the H-part and the K-part respectively, keeping
  them closed and disjoint; at the other successors one adds a convergent sequence. The product
  topology of ω₁ × ω is kept open throughout. Non-normality (pp. 341–342) is a pressing-down style
  argument: neighbourhoods of H and of K each contain tails of uncountably many columns, and
  interleaving the two uncountable sets gives a limit ordinal whose ω₁ × ω-neighbourhoods meet both.
- Properties claimed (abstract, p. 339; verification p. 341): first countable, zero-dimensional,
  Hausdorff, **locally compact**, locally countable, ω-bounded (so countably compact, and not
  separable), cardinality ℵ₁, not normal. All in ZFC. The argument is complete but terse (the
  limit-step and Case 3–4 checks are "easy to verify").
- **Resolution of the Handbook disagreement: both descriptions are right, about different spaces.**
  The main example is locally compact Hausdorff, hence completely regular: this matches Rudin
  (Handbook ch. 17, p. 777). A closing remark (p. 342) says that applying F. B. Jones's construction
  (his 1974 paper on hereditarily separable non-completely-regular spaces, the paper's ref. 2) to the
  space gives a countably compact, first countable, regular space that is **not completely regular**:
  this is what ch. 12, p. 571 cites. The remark gives no details of that second space.
- Also found before the change of plan: the Encyclopedia (d-6, Vaughan, p. 175, refs [18], [11]) cites
  a **second, later paper**: J. E. Vaughan, "A countably compact, first-countable, nonnormal T₂-space
  which is almost compact", Glasnik Mat. 23 (1988) 147–152 (not in our references).
- Side observation: van Douwen's 1976 Topology Proc. paper is titled with "countably *paracompact*
  nonnormal space" in ch. 3's bibliography (pp. 165, PDF 163) and in another chapter's (PDF 224), but
  "countably *compact*" in ch. 17's (p. 779, PDF 758). Its space is Example 7.4 of ch. 3 (p. 135):
  the separable, first countable, locally compact gap space over an (ω₁, ω₁)-gap, claimed countably
  paracompact and non-normal (non-normality left as an exercise); countable compactness is **not**
  claimed. So research.md's description of that paper as a "nice countably compact nonnormal space"
  should be treated as a likely bibliographic slip in ch. 17.

## Side question 1: separable, first countable, countably compact, regular, non-normal

(Non-normal and countably compact Hausdorff already forces non-compact.)

- The paper itself (p. 339) poses the ZFC question as open and lists consistent examples: Rudin's
  unpublished CH example (based on her 1965 technique; stated to be separable); Ostaszewski under ◇
  (hereditarily separable; his 1975 Bull. Acad. Polon. paper, ref. 3, is titled as a first countable,
  countably compact, hereditarily separable regular space that is not completely regular); Wage under
  ◇ (hereditarily separable and perfect; ref. 5); Dahroug under MA + ¬CH (separable, unpublished);
  Weiss under other assumptions (separable, unpublished). **So the "non-normal Nyikos" combination is
  consistent (claims: CH, ◇, MA + ¬CH), and its ZFC status was open in 1979.** None of these
  constructions is in our references.
- Handbook ch. 12 (Vaughan), p. 575: even without non-normality, a ZFC first countable, countably
  compact, separable, regular, non-compact space is listed as an open problem (Nyikos's problem).
  So a ZFC non-normal separable example would in particular solve it.
- Handbook ch. 14 (Nyikos), Example 3.11, pp. 652–653 (PDF 634–635): a CH recursion of length ω₁
  giving a separable, locally compact, locally countable (hence first countable), countably compact,
  non-compact space, and an n-manifold version; Nyikos remarks that the manifold recursion can be
  rigged to give a normal or a non-normal space, without details. This is a usable sketch of the
  separable part under CH, not of the non-normal part.

## Side question 2: hereditary normality of Franklin–Rajagopalan-type spaces

- Nothing found in a bounded look. Handbook ch. 3 (van Douwen, §7, pp. 133–135) proves normality and
  local compactness of the FR space (any two disjoint closed subsets of the tower part, one is
  compact) but does not discuss hereditary normality; ch. 12 (Vaughan) has no mention of hereditary
  normality. Ch. 14 (Nyikos) discusses hereditary normality only for manifolds (e.g. Lemma 6.3,
  p. 671, a ω₁ × (ω + 1)-style argument showing certain ω-bounded manifolds are not hereditarily
  normal). The Encyclopedia d-6 (p. 175) lists PFA consequences for hereditarily normal countably
  compact spaces (Nyikos–Soukup–Veličković 1995, on hereditary normality of γN-spaces, not in our
  references), which is the likeliest literature on the question.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
