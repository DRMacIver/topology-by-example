# Issue 46 formalisation audit

The audit started from main at `20de1aa7` on 11 December 2026. It covers the reports in
[issue 46](https://github.com/DRMacIver/topology-by-example/issues/46)
and uses the [detailed sweep](https://gist.github.com/lucaswiman/7cddb0af5e203b8481d90363225a8226)
to identify shared definitions and sibling problems. The catalogue records individual changes
with the audit date.

## Repairs already on main

The pilot's Ramsey property, nonempty members of point-discrete families, the order of
refinements for `(m,n)`-C spaces, the Borel cover families, the density-zero P-set, and
1-softness already had repairs. The sweep's corrections to Sokolov spaces, the timing of
the proximal game, strong Choquet strategies, SOCA, finite Borel order, width of continua,
and the separation assumption on orbit spaces were also present.

The batches merged in
[#155](https://github.com/DRMacIver/topology-by-example/pull/155),
[#180](https://github.com/DRMacIver/topology-by-example/pull/180),
[#194](https://github.com/DRMacIver/topology-by-example/pull/194) and
[#199](https://github.com/DRMacIver/topology-by-example/pull/199)
contain further fixes. In particular, #199 covers locally minimal groups, the missing
comparability in Johnstone's dcpo, the cardinal arithmetic premise in TBE-OP-4756,
punctured compacta (0826, 0828, 1077), the nontrivial Boolean-algebra premise in 0115,
and determined groups in 2009.

## Repairs in this audit

- TBE-OP-2122 now asks about ordered pairs, as in Watson's definition. The earlier Lean
  proof still establishes van Mill's theorem for unordered pairs. Its open-problem solution
  record was removed.
- The published dispersion-point space is the concrete quotient of the seed product. The
  quotient contains a verified closed copy of the Rubin–Schori–Walsh–Pol space. The four
  questions 5627–5630 now refer to that construction.
- The proof for TBE-OP-1927 now explicitly verifies narrowness on both sides. The proofs
  credited to 1900, 2318, 2321 and 2767 use bounded test functions on the countable subspace,
  as required by Mykhaylyuk's theorem and Tkachuk's problems.
- TBE-OP-1184 tests chains of cylinders on the common compact cross-section in Nyikos's
  question, with a compact submanifold with boundary as the bag. TBE-OP-3289 uses
  jointly continuous left actions in the universal property of the LUC compactification.
- TBE-OP-1562 and 1563 now assume the Definable Ideal Axiom stated by Hrušák and
  Shibakov. Their later paper uses a stronger principle for Theorem 14, which gives
  the strongly groomed conclusion under large cardinals. The DIA implication is
  the formulation used here. [Hrušák and Shibakov (2026)](https://doi.org/10.1017/jsl.2026.10184)
- TBE-OP-3393 now uses the forcing relation for an uncountable homogeneous set of
  either color, as in Todorčević's statement on pp. 58–59. The consistency question
  concerns that reflection principle. The existing consistency results for the
  finite-clique restriction of Martin’s axiom are retained under their own statement.
- Other shared definitions repaired here include K₀, weak initial compactness conditions
  based on total filters, Rudin sets, countable g-tightness, weak tightness, cs*-networks,
  Scott-domain representability, exponentiability of approach spaces, goldspectral spaces,
  the covering property E**ω, and families of uniform paths.

## Source wording and follow-ups

- The printed formulations of TBE-OP-0203, 1114, 2412, 3221, 3545, 3550, 3780, 4088,
  and 4257 account for the reported degeneracies. The catalogue annotations give the exact
  point of comparison where the source was checked. Lin explicitly chooses compact lifts
  for sequence-covering maps in the chapter containing TBE-OP-3832.
- TBE-OP-1707 matches the decomposition in the printed question. The one-point
  compactification example makes the literal statement false. The surrounding discussion
  suggests a restriction involving a Borel universal, with the intended restriction still
  to be determined.
- Solecki's printed definition for TBE-OP-1997 has the dense non-meagre orbit premise
  reported in the issue. The same passage cites locally compact groups as examples, which
  conflicts with the translation action on a one-point compactification. Resolving the
  discrepancy requires checking Hjorth's original definition.
- TBE-OP-1763 now tests Zapletal's section-generated candidate. The source asks more
  generally for a description of an ideal giving the forcing product. The coding of
  universally Baire ideals in the repaired orthogonality questions 0997 and 1762 still
  uses the library's Borel-generated ideal hypothesis.
- TBE-OP-1258 interprets the Handbook's “non-pathological” factors as non-discrete factors
  and asks for paracompactness, as in the printed passage.
- TBE-OP-0024, TBE-OP-1759 and TBE-OP-2165 were withdrawn from the active
  catalogue pending a choice-free model. The current transitive-model abstraction
  includes an internal well-ordering axiom. The IDs record Zapletal's questions on
  AD implying AD⁺ (§1.4.4), the bounded Borel-class dichotomy (Question 7.2.7),
  and the existence of a capacity that fails continuity under increasing
  well-ordered unions (Question 7.3.4). Zapletal's definition of AD⁺ requires
  ∞-Borel codes. Question 7.2.7 uses a countable ordinal bound and prints a
  small-subset alternative satisfied by the empty set.
- Further source or definition work remains for TBE-OP-0875 (distortion for the isometry
  action), 2995 (the spectrum of chain lengths), 3445
  (the higher-cardinal Efimov hypothesis), 3481 (the generalized σ-reaping number),
  4102 and 4436 (the non-additive interpretation), and 4701 (transfinite L-Ind).
  Halbeisen discusses generalized reaping in Related Result 72 without posing the
  catalogue’s σ-reaping equality.
  The full linked sweep contains additional reports that still need individual disposition.
  This audit does not close issue 46.

## Final disposition (18 December 2026)

A later pass went through every remaining report in the issue and in the sweep's
`defects-full.md`. The per-finding record is
[issue-46-disposition.md](issue-46-disposition.md). Most reported defects were already repaired
on main. About forty statements were corrected in place, among them TBE-OP-0220, 0625, 1248, 1725,
1817, 2271, 2405, 2624, 2954, 2995, 3024, 3365, 3383, 3844, 4045, 4056, 4236, 4714, 4740 and 4742.
Resolved problems keep their statements. TBE-OP-1957, 3999 and 4245 depend on a slip, so their notes
now say how each differs from the source, and follow-ups 11263, 11267 and 11268 state the source's
form. Follow-ups 11265, 11264, 11266, 11262 and 11269 give the probably intended form of questions
that are trivial as printed (3685, 2889, 3780, 1229, 4307). Findings that need a source not
available to that pass are recorded as unchecked in each entry's notes.

## Source comparisons (23 December 2026)

A comparison with the printed sources, made for pull request #1741, reported the following about
statements listed above.

- TBE-OP-1707 agrees with Question 1.12 of the Galway collection (Ch. 63, p. 683) as printed. The counterexample
  therefore concerns the printed question.
- TBE-OP-2995 is the length ω₁ case of Question 58 of Hart and van Mill (p. 18), which asks for
  which cardinals κ there is a strictly decreasing κ-chain of copies of βℕ with a one-point
  intersection.
- For TBE-OP-4102 the Encyclopedia (e-13, pp. 281–282) also asks whether the additivity condition
  can be dropped, and defines linearly closure-preserving variants that the catalogue does not encode.
- TBE-OP-3445 and 3481 stay in the catalogue. Their statements have since been refuted in Lean, with
  awards, and the notes explain how each differs from its source.
- TBE-OP-0875 and 1997 remain unsettled for the reasons given in the disposition.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The section "Final disposition" was added by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
The section "Source comparisons" records checks made by Antigravity (Google's AI model) and was written by
Claude (Anthropic's AI model), both working under the direction of David R. MacIver.
