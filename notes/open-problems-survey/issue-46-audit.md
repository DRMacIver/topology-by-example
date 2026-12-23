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
- TBE-OP-3445 and TBE-OP-3481 were withdrawn from the active catalogue on 2026-12-23
  (keeping their Lean declarations as uncredited history, matching `0024`/`1759`/`2165`).
  Hart's Ch. 18 Question 4 (`TBE-OP-3445`, p. 175) asks informally what "large enough" should
  mean and explicitly rules out raw cardinality via ordinal spaces $\kappa + 1$, so it has no
  single formal predicate. Halbeisen's Ch. 9 Related Result 72 (`TBE-OP-3481`, printed p. 242)
  treats $\mathfrak{b}(\kappa)$ and $\mathfrak{d}(\kappa)$ rather than the stated
  $\sigma$-reaping equality at $\aleph_1$, whose Lean formulation is vacuous via an injection
  $\omega_1 \hookrightarrow 2^\omega$.
- Disposition of the remaining six entries checked on 2026-12-23:
  - `TBE-OP-0875` matches Pestov Ch. 44 Question 26 (p. 445): distortion (failure of
    approximate finite oscillation stability) for the $\mathrm{Iso}(E)$-action on the unit
    sphere of a separable Banach space $E$ with norm-uniformly continuous bounded real functions.
  - `TBE-OP-1707` matches Galway Ch. 63 Question 1.12 (p. 683) verbatim as printed; the
    surrounding $\Sigma^0_\omega$ discussion remains noted in `status_notes`.
  - `TBE-OP-1997` stays as printed per Solecki's wording; resolving the conflict with locally
    compact groups still requires inspecting Hjorth's original paper directly.
  - `TBE-OP-2995` encodes the $\kappa = \omega_1$ under $\neg\mathsf{CH}$ instance of the
    Hart–van Mill Question 58 / 1990 Question 73 spectrum problem (van Douwen settled $\kappa = \mathfrak{c}$).
  - `TBE-OP-4102` and `TBE-OP-4436` retain the repaired $\kappa$-additive (`P_{\omega_\mu}`)
    `IsKappaStratifiable` definition from 2026-12-09; `status_notes` now notes Encyclopedia
    e-13 (pp. 281–282)'s distinction from the non-additive and linearly-closure-preserving variants.
  The full linked sweep contains additional reports that still need individual disposition.
  This audit does not close issue 46.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
