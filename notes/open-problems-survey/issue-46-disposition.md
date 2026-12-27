# Issue 46: disposition of every finding (18 December 2026)

This is the record of the pass that settled the remaining reports of
[issue 46](https://github.com/DRMacIver/topology-by-example/issues/46): the pilot report and
all its comments, and the complete sweep report in the
[linked gist](https://gist.github.com/lucaswiman/7cddb0af5e203b8481d90363225a8226) (`defects-full.md`;
literature findings belong to issue 47). Each line gives the problem, its disposition, the reason,
and what changed. Dispositions: *already fixed* (the current Lean no longer has the defect),
*fixed* (statement corrected in place; the problem had no award), *variation* (the problem is resolved,
its statement is kept and its notes say how it differs from the source, with a follow-up where one is
warranted), *literal-only* (faithful to the printed question, which has an elementary answer),
*not a defect*, *catalogue only* (notes, locators, labels, duplicates), and *undetermined* (needs a
source not available here; the catalogue note records the report as unchecked).

Four overlaps were settled when merging: TBE-OP-3558, 3232, 1929 and 1504 follow the book's
left-translate definition of τ-narrowness (as the issue's later amendment says), so they carry no
variation note; TBE-OP-4619 keeps its printed statement, with a note that RH(κ) is vacuous for large κ.

## Sweep, shared definitions §1.1–1.20


## Sweep, shared definitions §1.21–1.50

- 3979, 3980 (§1.22) — already-fixed | IsCountablyCompleteSpace now intersects closures | –
- 4415, 4574 (§1.23) — already-fixed | IsDieudonneCompletion now requires T35Space Y | –
- 3984, 3309 (§1.24) — already-fixed | V ∈ 𝓝 1, polar uses Re ≥ 0, injective φ | –
- 4446 (§1.25) — already-fixed (vacuity); resolved, variation noted | nondegenerate C and nonempty pieces now. Residual departure: only infinite decompositions are tested. The Pyrih record also settles the source wording (L is homeomorphic to an open interval, so connected), so no follow-up | catalogue
- 4205 (§1.25) — already-fixed | nondegenerate subcontinua. Lean requires L nonempty, so its ¬P is stronger than the source's ¬P | –
- 2853, 3288 (§1.26) — already-fixed | uses IsOmegaMonolithic | –
- 2162, 3019 (§1.27) — already-fixed | rothbergerGameCovers lets the empty space take γ = 0 | –
- 4131, 4132 (§1.28) — already-fixed | closure under intersections only when the intersection is nonempty | –
- 1028, 1798 (§1.29) — already-fixed | weakTightness has the 2^κ-closure clause | –
- 2602, 3013 (§1.30) — already-fixed | F_d is now the density-zero P-set | –
- 1773 (§1.31) — already-fixed | x ∉ A added | –
- 2675 (§1.32) — already-fixed | IsClosed (B n) added | –
- 4137 (§1.33) — already-fixed | statement assumes T2Space X; compact K is closed, so closed in K = closed in X | –
- 1007 (§1.34) — already-fixed | Souslin scheme indexed by α\|n | –
- 1594 (§1.35) — already-fixed | x ≠ z | –
- 3754 (§1.36) — already-fixed (repaired def; not checked against Bukovský–Haleš) | the connected-space degeneracy is gone | –
- 1997 (§1.37) — undetermined | catalogue already says Solecki prints this wording, which conflicts with locally compact examples; needs Hjorth's original definition | –
- 3103 (§1.38) — already-fixed; catalogue stale | IsHypotopology corrected, and resolved against it (Mynard–Wojciechowski). status_notes said "not yet formalised / defect unchecked"; rewritten | catalogue
- 1184 (§1.39) — already-fixed | IsLongPipe gone; chains of N×ℝ cylinders | –
- 3289 (§1.40) — already-fixed | joint continuity on uG and on test semigroups | –
- 1248 (§1.41) — still-present → fixed | antichain clause used SetTheory.Compatible (common upper bound), against lower-bound IsMLinked; now pairwise no common lower bound. Unresolved; no other uses | lean/.../EncyclopediaAndHandbook.lean; catalogue
- 3009 (§1.42) — already-fixed | 1 ≤ n | –
- 3317 (§1.43) — already-fixed | t₁.IsOpen used explicitly | –
- 2269 (§1.44) — already-fixed | IsRudinSet is a minimal closed set meeting a filtered family | –
- 3656 (§1.45) — already-fixed | Todorov–Valov Def. 1.3 form | –
- 3063 (§1.46) — already-fixed | strict bound < #A; for i ≠ j this already rules out repeated dense sets | –
- 0187 (§1.47) — already-fixed | Y.Nonempty | –
- 1297 (§1.48) — already-fixed | shared StarCompactSpace changed to the finite-subfamily notion; 1297 is its only use | –
- 4561, 4560, 4659, 4730 (§1.49) — resolved; variation noted, no follow-ups | IsZScottOpen differs from Def. 13 (as reported; not read here). The two give the same t_1^Z when the Z-open sets are closed under finite ∪ and ∩. Every recorded example lies in that case (Z = Bool: clopens; for 4730, t_1^Y with Y = X ⊕ Unit, where all opens of X are Y-open), so the records settle the source wording too | catalogue
- 2856, 3965, 3191, 3522, 3294, 3291 (§1.50 Ramsey) — already-fixed | HasRamseyProperty is now the Tsaban–Zdomskyy notion | –
- 4557, 4655 (§1.50 point-discrete) — already-fixed | empty members ignored; the gist refutations target the old definition | –
- 4050, 3651, 4048 (§1.50 MNC) — already-fixed | order bounded with encard; the gist reductions target the old definition | –
- 3442, 3740, 3758, 3742, 4291 (§1.50 Borel covers) — already-fixed | Borel cover families countable in both modules | –

## Sweep §2.2–2.4: degenerate witnesses, cardinal floors, separation axioms

- TBE-OP-0250 — already-fixed (degenerate part); undetermined (⊆ vs ∩) | the fixed-point disjunct now covers one-point W, so the arc/id counterexample fails; whether Bellamy asks f(W) ⊆ W is unchecked; resolved, the proof is for the statement as written | catalogue note only
- TBE-OP-0808 — still-present, resolved, proof does not depend on it | the empty lattice is admitted and refutes trivially, but the disproof uses M₃, so it answers the source too | catalogue note only
- TBE-OP-1048 — already-fixed | `Infinite X` present; the order conventions (⊓ = discrete join, ⊔ = cofinite meet) are correct | none
- TBE-OP-1258 — already-fixed | non-discrete factors and paracompactness; the disproof (Lawrence) does not use the old slip | none
- TBE-OP-1323 — already-fixed | Gaussian marginals `gaussianReal 0 v` with `0 < v` | none
- TBE-OP-1361 — already-fixed | `Nonempty X` present | none
- TBE-OP-1670 — already-fixed | `A.Nonempty`, `B.Nonempty` present | none
- TBE-OP-1707 — undetermined | the counterexample holds (one-point compactification of an uncountable discrete space); the lost hypothesis needs OPIT II Q1.12, which was not read; the Type C conjunction form is the usual encoding | catalogue note only
- TBE-OP-2257 — already-fixed | `Nonempty X` present | none
- TBE-OP-2889 — not-a-defect as printed (vacuous), follow-up added | open plus closed quotient: dense pairing makes a countable nonempty open set, so it is vacuously true; kept, with the usc version added as follow-up | HoustonAndNadlerContinua.lean (new `MayerLelekFanUscEndpointPairIdentificationUnique`)
- TBE-OP-2904 — already-fixed | `Nontrivial D` present | none
- TBE-OP-3151 — already-fixed | `Y.Nonempty` present | none
- TBE-OP-3425 — already-fixed | ordinal index with uncountable cofinality, ≤ 𝔠; the intersection is nonempty by compactness | none
- TBE-OP-3470 — already-fixed | the infimum in q(X) is the greatest lower bound, so the empty family gives the discrete quasi-uniformity | none
- TBE-OP-3600 — already-fixed | both pieces nonempty | none
- TBE-OP-3657, 3658 — already-fixed (the reported slip) | `Nontrivial ↥M` present; resolved for nondegenerate M. See checklist: the resolution's argument suggests the definition may make Q2.8 trivial | none
- TBE-OP-3685 — literal-only (as printed, per the issue), follow-up added | SMALL = ∅ satisfies every condition; kept, with the SMALL-nonempty version added as follow-up | Opit1SetTheoretic.lean (new `WatsonChLargeSmallFamiliesOmegaOneNonemptySmall`)
- TBE-OP-3693 — already-fixed | `Infinite X` present; the Shakhmatov–Tkachenko lead is already in the notes | none
- TBE-OP-3757 — already-fixed | δ_p is now closure under p-limits | none
- TBE-OP-3949 — already-fixed | `Nonempty G` present | none
- TBE-OP-4026 — already-fixed | `Nonempty X` in both conjuncts | none
- TBE-OP-4088 — not-a-defect | the catalogue already records that the printed fixed-ambient variant fails for H = K; 3026 is the substantive question | none
- TBE-OP-4257 — not-a-defect | the catalogue already records the literal three-point answer; no infinite-X follow-up was added (whether it is open was not checked) | none
- TBE-OP-4341 — literal-only, still trivially refuted | even after the 12-09 rewrite, a constant map on the two-point discrete space is (θ,ξ)-expansive and not surjective; the issue says this is Borges's printed Def. 8(a); the intended definition is unknown, so no follow-up | catalogue note only
- TBE-OP-4348 — already-fixed | `Nonempty X` present | none
- TBE-OP-4557, 4655 — already-fixed (point-discrete repair); undetermined (T1/regular standing assumption) | empty members are ignored, so the excluded-point refutation no longer works | catalogue notes only
- TBE-OP-0403 — already-fixed | `max ℵ₀` on both weights | none
- TBE-OP-1369 — already-fixed (concurrently, apparently by another part of this pass) | the working tree now has `2 ^ max ℵ₀ (c·πχ)`; I made no edit and no catalogue op, so another part of this pass should carry the note | none by me
- TBE-OP-3391 — already-fixed | `max (t ·) ℵ₀` | none
- TBE-OP-3392 — already-fixed | `max ℵ₀` on χ and St-l | none
- TBE-OP-0892 — already handled | resolved; follow-ups TBE-OP-11158 and 11159 exist | none
- TBE-OP-3054 — already-fixed | the Fell-compactification clause rules out the subspace-topology witness unless X \ U is one point | none
- TBE-OP-3948 — already-fixed | compactness dropped; resolved on the corrected statement | none
- TBE-OP-3965 — already-fixed | the Ramsey property is the iterated-limit form | none
- TBE-OP-4048 — already-fixed | `encard`; for n = 1 this is pairwise disjoint | none
- TBE-OP-4110, 4643 — already-fixed | the statements are now S-/GS-ifiability (reflection) of semispectral spaces, with no T0 requirement on X; the indiscrete space reflects to a point | none
- TBE-OP-4236 — still-present, fixed | a countable non-regular Hausdorff space with ind ≤ 1 is Lindelöf, hence completely paracompact, but not normal, hence not wid; `RegularSpace X` added | QagtPartQ1.lean

## Sweep §2.5: other slips

- TBE-OP-0220 — still-present, fixed | towers lacked the strong intersection property (t(ℵ₁) = ℵ₀); SIP added to towers | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-0625 — still-present, fixed | same as 0220 for regular κ | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-0768 — already-fixed | capacity now uses measures with full energy (atoms have infinite energy); resolved against current statement | none
- TBE-OP-1424 — already-fixed | both filters ≤ cofinite; prose still said "proper filters", corrected | catalogue (prose)
- TBE-OP-1713 — already-fixed | genuine C-sequence, ρ₁ recursion, walk-tree specialness (2026-12-09); resolution is against this statement | none
- TBE-OP-1761 — still-present, not fixable here | capacity defect fixed; but the ZF+DC consistency question is stated as the proposition itself, which is false in ZFC (Bernstein set); needs a choice-free framework, like 0024/1759/2165 | catalogue (note)
- TBE-OP-1762 — already-fixed | orthogonality now via Zapletal Def. 3.2.3 rectangles | none
- TBE-OP-1817 — already-fixed | countable levels and Aronszajn line (2026-12-09/11) | none
- TBE-OP-2100 — already-fixed | replaced by Todorcevic's KH_{ℵ_ω} family definition | none
- TBE-OP-2208 — already-fixed | σ-additive measure; stale self-contradictory status note rewritten | catalogue (status_notes set)
- TBE-OP-2412 — not-a-defect (literal-only) | printed M-closedness via xy⁻¹z (already noted); literal answer positive; intended form unknown, no follow-up | catalogue (note)
- TBE-OP-2624 — still-present, fixed | H = univ worked; sections of H now required meagre | SelectionAndReals.lean, catalogue
- TBE-OP-2634 — already-fixed | lives in (ℕ∪{∞})^ℕ with Q, indexed by 𝔟.ord; stale docstring and prose rewritten | SpmAndArxivSurveys.lean (docstring only), catalogue
- TBE-OP-2844 — already-fixed | Borel hierarchy levels now include open sets | none
- TBE-OP-2954 — still-present, fixed | finite cellularity allowed; now κ = (max ℵ₀ c(X))⁺ | PearlTopologyProceedings2.lean, catalogue
- TBE-OP-3023 — already-fixed | generators now "agree infinitely often" | none
- TBE-OP-3032 — already-fixed | direction corrected 2026-12-08 | none
- TBE-OP-3230 — undetermined | resolved; settled by counting (discrete subspaces have size ≤ ℵ₁); possible mistranscription of AT 4.6.3, book unavailable | catalogue (note)
- TBE-OP-3231 — undetermined | resolved; same, AT 4.6.5 discrete case | catalogue (note)
- TBE-OP-3250 — not-a-defect (literal) | resolved; matches wording of Tkachenko's 2019 report (per solution record); elementary Sorgenfrey answer noted; book unchecked | catalogue (note)
- TBE-OP-3387 — still-present, not fixed | Lean statement false in ZFC (heights < 𝔠⁺); the natural restriction is consistent trivially under CH; intended question needs source; docstring Type label B→C fixed | CardinalInvariantsAndPartitions.lean (docstring only), catalogue (note)
- TBE-OP-3411 — already-fixed | #D = ℵ₁ required (2026-12-11) | none
- TBE-OP-3414 — already-fixed | scalars ℂ | none
- TBE-OP-3426 — already-fixed | replaced by source's power-duality question | none
- TBE-OP-3442 — already-fixed | Borel covers countable | none
- TBE-OP-3454 — already-fixed | set-indexed family; resolved against it; stale "Open"/dangling text in status note cleaned | catalogue (status_notes set)
- TBE-OP-3473 — still-present, fixed | Michael line refuted it; GO-space now assumed perfectly normal (side note on IsGOSpace is wrong: T2 + convex base already gives open rays) | PearlTopologyProceedings2.lean, catalogue
- TBE-OP-3554 — undetermined | resolved; elementary bounding argument; possible mistranscription of AT 4.6.2 | catalogue (note)
- TBE-OP-3555 — undetermined | resolved; same, AT 4.6.5 locally compact case | catalogue (note)
- TBE-OP-3780 — not-a-defect (literal), follow-up added | resolved via finite exponents, faithful to Pearl's literal definition; follow-up TBE-OP-11266 with exponents ≥ ℵ₀ | PearlTopologyProceedings1.lean (new Prop), catalogue
- TBE-OP-3845 — already-fixed | countable intersections; stale prose/docstring ("fewer than 𝔠 points") corrected | PorterWoodsMonkSetTheory.lean (docstring), catalogue (prose)
- TBE-OP-3923 — undetermined | resolved; same as 3554, AT 4.6.4 | catalogue (note)
- TBE-OP-3999 — resolved, depends on defect: variation + follow-up | solution uses a connected non-closed fibre; follow-up TBE-OP-11267 requires closed fibres | HoustonAndNadlerContinua.lean (new Prop), catalogue
- TBE-OP-4045 — still-present, fixed | the 2026-12-11 "eventually correct" fix made both numbers 𝔠 (trivially true); now Blass predictors (D infinite, correct a.a. on D) | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-4064 — already-fixed (with note) | splitting added; level-size / no-branch questions noted, unchecked | catalogue (note)
- TBE-OP-4130 — already-fixed | direction corrected 2026-12-08 | none
- TBE-OP-4196 — undetermined | trivial only with regular G or the image definition of Lindelöf Σ; here G only T2 and Nagami closed networks; source unchecked | catalogue (note)
- TBE-OP-4201 — still-present, fixed | (H∩K)ᶜ connected forced H = Y or K = Y; now H \ K and K \ H connected | HoustonAndNadlerContinua.lean, catalogue
- TBE-OP-4274 — already-fixed | sequences must differ from their limits d-almost everywhere (constant witness gone) | none
- TBE-OP-4332 — still-present, fixed | Dieudonné reading refuted by ℚ; now Tychonoff + Čech-complete (inline: G_δ in βX); Borges not consulted | PearlTopologyProceedings1.lean, catalogue
- TBE-OP-4334 — not-a-defect (literal-only) | identity from discrete Y works; audit says printed B36 has same gap; map class unchecked, no follow-up | catalogue (note)
- TBE-OP-4340 — already-fixed | conclusion is universal now; printed question has elementary negative answer (solution record) | catalogue (note)
- TBE-OP-4366 — already-fixed | condition only for f ∉ A | none
- TBE-OP-4427 — undetermined | Lean statement trivially true (checked: o-tightness passes to dense subspaces); source wording (maybe converse) unchecked | catalogue (note)
- TBE-OP-4445 — not-a-defect | resolved; refutation uses the comb, a metric continuum, so the suggested continuum hypothesis does not change the answer | catalogue (note)
- TBE-OP-4642 — already-fixed | transitivity universal, real exponentiability (2026-12-11); resolved against it | none
- TBE-OP-4690 — undetermined | resolved; literal statement trivial; solution record cites printed G32; missing condition unidentified | catalogue (note)

## Sweep §3.1–3.3 (first part)

- TBE-OP-0571 — not-a-defect (literal) | Matches Pearl. It holds vacuously under CH (no uncountable Q-sets), and the version where Q-sets exist holds under MA + ¬CH (argument, not formalised), so no follow-up. Type label set to C to match the docstring and prose | catalogue
- TBE-OP-1007 — already-fixed | The Souslin scheme is now indexed by initial segments | none
- TBE-OP-1321 — already-fixed | Player II now plays Borel `I_β`-positive sets | none
- TBE-OP-1741 — already-fixed | Inherits the 0279 fix (`𝒞 ⊆ 𝒜 \ ℬ`). Its solution (2026-12-15) postdates the fix | none
- TBE-OP-1997 — undetermined | The predicate fails for (ℝ,+). Solecki prints it that way, and Hjorth's original was not read. Note appended | catalogue
- TBE-OP-2675 — already-fixed | `IsASpace` now requires `IsClosed (B n)` | none
- TBE-OP-3002 — already-fixed | Stick members must be countably infinite | none
- TBE-OP-3317 — already-fixed | `t₁.IsOpen` is explicit | none
- TBE-OP-3651, 4050 — already-fixed | `IsMNCSpace` order now uses `encard` | none
- TBE-OP-3689, 4256 — already-fixed (resolved) | The Lean now assumes T2 and floored invariants. Prose still said T_1, now corrected | catalogue (prose)
- TBE-OP-3716 — already-fixed / undetermined | Genuine Tukey maps are now used. But the hypothesis seems to force 𝔟 = 𝔡 = ℵ₂, and van Douwen's theorem (recalled) would then make the statement a ZFC theorem. Note appended | catalogue
- TBE-OP-4619 — still-present, fixed | κ was unbounded, which made RH(κ) vacuous above the number of P-points (the statement was then equivalent to "no P-points"). Now `κ < 𝔠`, a bound taken from the issue's report and not checked against the source | Opit1SetTheoretic.lean, catalogue
- TBE-OP-0281, 2601 — not-a-defect (resolved) | The catalogue already records the statement as a false variant. The non-pseudocompact follow-up is not added because it may be in the literature | catalogue (note)
- TBE-OP-1141, 1522 — not-a-defect (resolved) | The printed wording was checked for the solution. The separable variant is also settled (argument). The hereditarily separable variant would need an S-space, and there are none under PFA (recalled). No follow-up | catalogue (note)
- TBE-OP-1229 — not-a-defect (literal), follow-up | False as printed (two disjoint circles). Follow-up for continua | PearlTopologyProceedings1.lean (new `PearlG31HomogeneousContinuumLcInfTwoHomog`), catalogue `TBE-OP-11262`
- TBE-OP-4307 — not-a-defect (literal), follow-up | True as printed with n = 0 (two circles). Follow-up for continua | PearlTopologyProceedings1.lean (new `PearlH39HomogContinuumLcNDimLtNPlusTwo`), catalogue `TBE-OP-11269`
- TBE-OP-1763 — already-fixed | The diagonal now has countable sections and lies in the ideal, so the issue's counterexample no longer applies | catalogue (note)
- TBE-OP-2741 — already-fixed | The exact class M₃ \ A₃ excludes finite X | none
- TBE-OP-2849 — not-a-defect (resolved) | Faithful. The solver read the source. No follow-up without a source formulation | catalogue (note)
- TBE-OP-0089 — catalogue defect, fixed | Status notes now record the reported Shelah 2004 result (consistency relative to a measurable) | catalogue
- TBE-OP-0129 — already-fixed | `ht` is now the true height (downward surjective, strictly monotone) | none
- TBE-OP-0138 — already-fixed | Notes say the statement is equivalent to CH. Recorded as independent | none
- TBE-OP-0427 — undetermined (resolved) | The issue says the source's open question is the poset version (Def. 4.1). Not checked, so no follow-up yet. Note appended | catalogue
- TBE-OP-0555 — already-fixed | Catalogue already Type C and consistent | none
- TBE-OP-0572 — still-present, fixed | The Boolean-algebra version follows from Miller's Theorem 4.2 (as reported). Now rings of sets with alternating countable ∪/∩ | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-0770, 1001 — already-fixed (resolved) | Topology now from metric balls (`∃ r < ε`) | none
- TBE-OP-0818, 1064 — already-fixed | Lean restricted to irrationals. Prose updated to match | catalogue (prose)
- TBE-OP-0875 — undetermined | The encoding is false for ℓ² by Gromov–Milman (recalled). Needs Pestov's definition from the source. Note appended | catalogue
- TBE-OP-0911 — still-present, fixed | ℝ × ℝ (max metric) replaced by `EuclideanSpace ℝ (Fin 2)` | HoustonAndNadlerContinua.lean, catalogue
- TBE-OP-0922 — already-fixed | Euclidean plane (sibling 7 also fixed) | none
- TBE-OP-0993 — already-fixed | Separability dropped | none
- TBE-OP-1228 — still-present, fixed | Added `PathConnectedSpace ↥M` (the pseudo-circle satisfied the old hypothesis) | PearlTopologyProceedings1.lean, catalogue
- TBE-OP-1250 — still-present, fixed | The ℵ₂-Suslin tree algebra in L met every condition. Now the algebra must also add a new subset of ω₁ (the issue's reading, Kunen not checked) | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-1324 — already-fixed | Genuine product-random ideal via σ-homomorphism | none
- TBE-OP-1382 — still-present, fixed | The Souslin copy now uses the order topology of the induced order | Opit2Ch01To17.lean, catalogue
- TBE-OP-1397 — still-present, undetermined | Doubling argument checked: consistently false. Not restated, because Halbeisen RR 92 is unread. Note appended | catalogue
- TBE-OP-1831, 2242 — still-present, fixed | Doughnut lower sets are now arbitrary (as in the Halbeisen Ch. 4 glossary and the RR 74 textbook import) | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-1832 — still-present, fixed | Almost coarser now means all but finitely many blocks are unions of finer blocks | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-2112 — already-fixed | `V ∈ 𝓝 y` | none
- TBE-OP-2148 — still-present, fixed | Now a strictly RF-increasing map from `𝔠.ord.ToType` with no upper bound | BetaNatAndUltrafilters.lean, catalogue
- TBE-OP-2183 (and 4292) — already-fixed | Conjunction form | none
- TBE-OP-2271 — still-present, fixed | `IsMeetContinuousDCPO` (one use only) is now the general Kou–Liu–Luo notion on `PartialOrder`, with Scott closure via `IsScottOpen`. Statement over `PartialOrder` | SpmAndArxivSurveys.lean, catalogue
- TBE-OP-2573 — already-fixed | `0 < μ` | none
- TBE-OP-2994 — undetermined (catalogue) | The source question is reported to differ (not checked). The statement fails under CH (ℕ* is not a union of ℵ₁ closed nowhere dense sets; argument). Note appended, statement kept | catalogue
- TBE-OP-2999 — still-present, fixed | Added the conjunct that the Archimedean quotient has cardinality 𝔠 | BetaNatAndUltrafilters.lean, catalogue
- TBE-OP-3291 — already-fixed | Ramsey property repaired | none

## Sweep §3.3 (rest), §4, Appendix A

- TBE-OP-3294 — already-fixed | HasRamseyProperty is now the Nogura–Shakhmatov iterated-limit property | none
- TBE-OP-3315 — already-fixed | fibre clause is now "every nondegenerate subcontinuum of a fibre is indecomposable" (the suggested form) | none
- TBE-OP-3365 — still-present, fixed | curves were in ℝ × ℝ (sup metric); now EuclideanSpace ℝ (Fin 2), bounded via ‖p‖ | PearlTopologyProceedings2.lean, catalogue
- TBE-OP-3374 — resolved (half award, CH), departs from source | i.o. global predictors: number in [ℵ₁, non(M)], so independent; variation note added, no follow-up (Blass's definition not read here) | catalogue
- TBE-OP-3383 — still-present, fixed | n = 0 instance met by empty B^∞; added BInf.Nonempty | RecentProgress2.lean, catalogue
- TBE-OP-3433 — undetermined | hypothesis/conclusion do not carry universal Baireness as reported; needs Zapletal's §4.2 definitions to fix; note added | catalogue
- TBE-OP-3649 — resolved (half award, CH), departs from source | "evades" = eventually wrong gives e_fin ≥ cov(M), so independent; variation note added, no follow-up (source not read) | catalogue
- TBE-OP-3736 — already-fixed | clopen clause ∀ x ∈ 𝒜, (x \ A).Finite ∨ (x ∩ A).Finite present | none
- TBE-OP-3740, 3742, 3758, 4291 — already-fixed | Borel cover families now countable in both SpmAndArxivSurveys and Opit2Ch01To17 | none
- TBE-OP-3777 — still-present, fixed | η and naturality now only over compact Hausdorff X | Opit2Ch57To70.lean, catalogue
- TBE-OP-3844 — still-present, fixed | finite lower parts gave r₀; doughnut lower parts now arbitrary Set ℕ | PorterWoodsMonkSetTheory.lean, catalogue
- TBE-OP-3953 — still-present, fixed (source as reported) | countable tightness replaced by inline countable o-tightness | PearlTopologyProceedings1.lean, catalogue (title, prose)
- TBE-OP-4056 — still-present, fixed | shared IsVnContinuum: for n < 2 the class is now the empty spaces (no proof uses IsVnContinuum; 1667 unaffected since n ≥ 2) | QagtPartQ1.lean, catalogue
- TBE-OP-4072 — still-present, fixed | added Ordinal.type (· < ·) = (#I).ord so the chain has order type κ | Opit1SetTheoretic.lean, catalogue
- TBE-OP-4073 — undetermined | reported to be a consistency question (OCA+MA plus Gryzlov, unread); note added, type unchanged | catalogue
- TBE-OP-4139 — already-fixed | arbitrary products via univ.pi | none
- TBE-OP-4233 — still-present, fixed (source as reported) | retraction now almost continuous as a map into D (Set.inclusion); ∀ D kept, noted | PearlTopologyProceedings2.lean, catalogue
- TBE-OP-4242 — already-fixed | IsEquiLCnOn tests only points of ⋃𝒮 | none
- TBE-OP-4245 — resolved (half award, GCH), departs from source | bare dichotomy trivially consistent; variation note + follow-up TBE-OP-11268 (CH ∧ 2^ℵ₁ > ℵ₂ ∧ dichotomy) | CardinalInvariantsAndPartitions.lean, catalogue
- TBE-OP-4472 — already-fixed | normal T₁ spaces with closed (U,V)-refinements | none
- TBE-OP-4506, 4617 — already-fixed | exceptions indexed by RK classes, classes counted | none
- TBE-OP-4585 — still-present, fixed | dropped T2Space Q | RecentProgress3Part2.lean, catalogue
- TBE-OP-4586 — still-present, fixed | dropped RegularSpace Q, T1Space Q | RecentProgress3Part2.lean, catalogue
- TBE-OP-4714 — still-present, fixed | added α < (Order.succ τ).ord | QagtPartQ2.lean, catalogue (prose, assumptions)
- TBE-OP-4810 — already-fixed | GCH ∧ implication | none
- TBE-OP-0166 — not-a-defect (§4 note) | note added: D × 𝕋 reduces the nondiscrete case to the discrete one (conditional) | catalogue
- TBE-OP-0466 — literal-only (§4) | note added; no follow-up (JvMS answer the cardinality refinement too) | catalogue
- TBE-OP-0511 — literal-only / mis-catalogued (§4) | stale note replaced | catalogue
- TBE-OP-0750 — literal-only (§4) | note already accurate; follow-ups 4953/4954 exist | none
- TBE-OP-1493, 1916, 1917 — not-a-defect (§4) | self-contradictory "open / not yet formalised / since formalised" notes replaced | catalogue
- TBE-OP-4244 — literal-only (§4) | stale note replaced; recorded counterexample is compact Hausdorff, so "regular" is not the missing class | catalogue
- TBE-OP-4387 — literal-only (§4) | stale note replaced | catalogue
- TBE-OP-4633 — literal-only (§4) | stale "open / not yet corrected" note replaced | catalogue
- TBE-OP-2143 — literal-only, undetermined (§4.2) | note rewritten: faithful to printed one-directional ≡ (as reported); kept, no follow-up | catalogue
- TBE-OP-3330 — literal-only (§4.2) | stale note replaced (resolved, tent map) | catalogue
- TBE-OP-4385 — literal-only (§4.2) | stale note replaced (resolved, ℵ_ω) | catalogue
- TBE-OP-1611 — not-a-defect (App. A) | recorded disproof uses discrete t, where both readings agree; note added | catalogue
- TBE-OP-3011 — not-a-defect (App. A) | scoping note added | catalogue
- TBE-OP-3289 — already-fixed (App. A) | LUC universal property uses joint continuity | none
- TBE-OP-0403, 3391 — already-fixed (App. A) | weight / tightness compared with max ℵ₀ | none
- TBE-OP-1369 — still-present, fixed (App. A) | exponent now max ℵ₀ (c·πχ) | SpmAndArxivSurveys.lean, catalogue

## Pilot report, sweep summary, four further statement issues

- TBE-OP-0997 — already-fixed (plus a catalogue-only fix) | the Lean was rewritten on 2026-12-11 (rectangle orthogonality, `HasIdealOrthogonality`). The Borel-hull argument no longer applies: it would need a Borel `I`-positive subset of the UB set `B`, not a Borel superset of a small set. But `statement_prose` still described the old partition form, and `status_notes` said both "not yet corrected" and "corrected". Both fields are rewritten | catalogue
- TBE-OP-2609 — already-fixed | the right-hand side now ranges over countable large covers. The second point, the ∈/⊇ reading of ω-groupability, is already recorded in `status_notes` as unchecked against the source; there is no source copy here | none
- TBE-OP-3013 — already-fixed | `F` is now the set of free ultrafilters all of whose members have positive upper density, which is `ℕ* \ ⋃{A* : d(A) = 0}` | none
- TBE-OP-3420 — already-fixed | 1-softness now assumes `(closure (e '' A) ∩ closure (e '' Aᶜ)).Nonempty` | none
- TBE-OP-3440 — already-fixed | the hypothesis is now p-sequential: each non-closed `A` has an `f ∉ A` that is a p-limit of a sequence in `A` | none
- TBE-OP-4094 — already-fixed | `IsSigmaSigmaStarSpace` is now Bukovský's pseudo-normal series condition, and the conclusion is QN-bar (an arbitrary pointwise limit `g`). another part of this pass also lists 4094 | none
- TBE-OP-3003 — already-fixed | adds `∀ i, #(Iio i) < 𝔠`. The half award (CH, 2026-12-15) postdates the fix and uses it | none
- TBE-OP-4501 — already-fixed | the universality clause requires `∀ β < δ, (Yᵈ[β]).Nonempty` | none
- TBE-OP-1196 — already-fixed | `K : Set (EuclideanSpace ℝ (Fin 2))` | none
- TBE-OP-1527 — already-fixed (plus a catalogue-only fix) | `IsProjectivelyMoscow` no longer requires `Surjective π`. `status_notes` was self-contradictory and repeated a sentence; it is rewritten. Cross-references to TBE-OP-4189 were added on both entries: the same question from Arhangel'skii's survey, but with the neighbourhood (quotient) definition of projectively Moscow. The formulations were not compared | catalogue
- TBE-OP-4701 — not-a-defect | resolved (record by lucaswiman, PR 273, which reports reading the source). `TrLIndLe` has Fedorchuk's shape: an open `U ⊇ F` over which the map extends, and the closed remainder `S \ U` has smaller dimension. A note was appended | catalogue
- TBE-OP-4388 — not-a-defect | faithful; resolved (literature_resolution, PR 53) | none
- TBE-OP-4299 — not-a-defect | faithful; resolved (PR 53). The 1977 original has no extra hypothesis, and no clearly interesting follow-up hypothesis is identified, so no follow-up was added | none
- TBE-OP-4387 — deferred to another part of this pass | listed in another part of this pass §4 | none
- TBE-OP-3445 — deferred to another part of this pass | listed in another part of this pass (still "not yet corrected" in the catalogue) | none
- TBE-OP-2879 — not-a-defect (catalogue-only fix) | the Lean is faithful to its own prose, but the ring version is the catalogue's own variant of Shell's field question 0328. The negative answer is immediate: the field counterexample `Solutions.TbeOp0328.disproved` is a ring, so `fun h => disproved (fun K _ _ hT ha hn hm _ htd => h K hT ha hn hm htd)` refutes it. I wrote that one-liner but could not run it, because the Resolved modules are not built here. The issue also reports a square-zero extension ℤ ⊕ E as a counterexample. The stale "not yet corrected, not verified" note is replaced. No follow-up: the source's formulation is 0328 itself | catalogue
- TBE-OP-0521 — catalogue-only | resolved, and the Lean proof exists. `axioms_or_forcing_note` still said "the Hausdorff bound remains open" and `status_notes` began "Open in ZFC". Both are rewritten. The locator discrepancy (pp. 30–31 vs 37–38, as reported) is recorded but not changed | catalogue

## Entries counted in #47; findings from literature formalisation; follow-up comment

- TBE-OP-3221 / 3550 — not-a-defect | universal "every infinite G" follows the printed wording (earlier pass); notes already record the refutation by ℤ; no follow-up, since the existential (Boolean-group) reading relates to Malykhin's problem, which was not checked here | none
- TBE-OP-3393 — already-fixed | reformulated 2026-12-11 with the forcing relation (RFA as in Todorčević) | none
- TBE-OP-0747 — still-present (resolved, depends on the departure) | statement is the Dow–Porter theorem, not the Porter–Woods question; variation note added; axioms note "Open in ZFC" replaced; no follow-up (an internal characterization has no single statement to formalize) | catalogue only
- TBE-OP-0543 — still-present (locator) | locator still cited p. 775, which the note says does not pose it; locator marked as cited in error | catalogue only
- TBE-OP-3057 — already-fixed | `Dense` dropped 2026-12-11; stale docstring ("dense subspace") corrected | Opit1MobiOrderedCpMauldin.lean (docstring)
- TBE-OP-2099 — already-fixed | caliber κ for all regular uncountable κ; stale docstring and axioms note ("precaliber ℵ₁") corrected | CardinalInvariantsAndPartitions.lean (docstring)
- TBE-OP-2116 — already-fixed | `#ι = ℵ₁` in Lean; statement_prose ("at most aleph_1") corrected | catalogue only
- TBE-OP-2995 — still-present (fixed) | `¬CH ∧ ω₁-chain` consistency follows from van Douwen in any model with cf 𝔠 = ω₁ < 𝔠; now the ZFC question for length ω₁ (Type A); title, prose, axioms note updated | BetaNatAndUltrafilters.lean
- TBE-OP-0203 — not-a-defect (resolved, faithful as printed) | meagre ideal as printed, refuted by Miller; stale axioms note "full ZFC remains open" replaced; note on the null-ideal reading (reported answered by Shelah 2000, unchecked), no follow-up | catalogue only
- TBE-OP-3759 — still-present (catalogue) | logical_type already Type C; axioms note "ZFC separation conjecture" corrected; docstring now says Type C and asks the consistency question | SpmAndArxivSurveys.lean (docstring)
- TBE-OP-0752 — already-fixed | `¬ 𝒜.Countable` present; resolved | none
- TBE-OP-0784 — already-fixed | `ℵ₂ ≤ 𝔠` present; status_notes had the correction sentence three times, deduplicated | catalogue only
- TBE-OP-2175 — still-present (catalogue) | the cardinal is 𝔰 (argument verified, sketched in the note), so the statement says 𝔰 = 𝔱, settled (independent); axioms note's "{0,1} version equals t" was wrong; note added; statement unchanged (no source to retarget to) | catalogue only
- TBE-OP-2639 — undetermined | "when?" source wording and Dow's consistent counterexample not checkable; note added | catalogue only
- TBE-OP-1828 — undetermined | refutation by Bing's involution (argument sound given Bing's example) and the source's wording not checked; note added, statement unchanged | catalogue only
- TBE-OP-2607 — still-present (locator) | docstring p. 91 (chapter start) changed to p. 95 to match the catalogue; 95 vs 96 (TBE-OP-4093) unresolved, noted | Opit2Ch01To17.lean (docstring)
- TBE-OP-1756 — already-fixed | catalogue and docstring both p. 105 | none
- TBE-OP-2253 — already-fixed | `a.1 = b.1 ∨ n ≤ b.1` | none
- TBE-OP-4756 — already-fixed | `2^ℵ₀ < 2^ℵ₁` conjunct present, note updated | none
- TBE-OP-3185 — already-fixed | resolved as printed; note records the ω+1 counterexample and why no follow-up | none
- TBE-OP-0826, 0828, 1077 — already-fixed | "not" and "non-isolated" restored, resolved | none
- TBE-OP-0115 — already-fixed | `IsCompleteBoolAlg` requires `⊥ ≠ ⊤` | none
- TBE-OP-2009 — already-fixed | uses `Opit2Ch38To55.IsDeterminedAbelianGroup` | none
- TBE-OP-4781, 4782, 4783 — already-fixed (axioms note) / not-a-defect (label) | axioms note already records apparent independence; Type A labels the question form, left; status note added (reduction checked by hand, Kojman–Shelah not checked) | catalogue only
- TBE-OP-4784 — undetermined | reported "probably the same"; note added | catalogue only
- TBE-OP-2831 — already-fixed | Type C, split recorded | none
- TBE-OP-4820/1776/4821/4822, 4841–4843 — already-fixed / cross-ref | 4820–4822 and 4841–4843 notes cross-reference; added the reverse reference on 1776 | catalogue only
- TBE-OP-0048 = 0148 — still-present (duplicate) | identical Lean (checked); cross-references added | catalogue only
- TBE-OP-0408 = 1368 — still-present (duplicate) | `Iic ω₁` vs `OnePoint ω₁` (checked); cross-references added | catalogue only
- TBE-OP-0411 = 1017 — still-present (duplicate) | factor order swapped (checked); cross-references added | catalogue only
- TBE-OP-2716 ⊂ 0827 — still-present (near-duplicate) | checked; cross-references added | catalogue only
- TBE-OP-1757 — already-fixed | p. 105 in catalogue and docstring | none
- TBE-OP-2482 — already-fixed | docstring p. 164 | none
- TBE-OP-2083 (attribution) — undetermined | Krzemińska–Prajs attribution reported, not checked; note added, title/authors unchanged | catalogue only
- TBE-OP-0939 — undetermined | Prajs 2015 Adv. Math. attribution reported; note added | catalogue only
- TBE-OP-0722 — already-fixed | axioms note records Kato's one direction | none
- TBE-OP-0289 — already-fixed | self-contradictory sentence no longer present | none
- TBE-OP-4182, 3960 — already-fixed | axioms notes already say cf |G| = ω is immediate and the open case is uncountable cofinality | none
- TBE-OP-1114 — already-fixed (resolved, faithful as printed) | note records the discrete counterexample; added note that the non-discrete version is reported answered by Michalewski (unchecked), no follow-up | catalogue only
- TBE-OP-1596 / 2021 — already-fixed | resolved for compact Hausdorff continua (proofs avoid metrizability); notes say so | none
- TBE-OP-0613 — refuted in ZFC (2026-12-26) | the conflict is settled in `notes/deferred-proofs/inductive-perfect.md` | catalogue only
- TBE-OP-1189 = 1662 — still-present (duplicate) | cross-references added (equivalence reported Lean-checked; definitions inspected) | catalogue only
- TBE-OP-3324 = 4227 — still-present (duplicate) | cross-references added (equivalence reported Lean-checked, not reproduced) | catalogue only
- TBE-OP-3642 ⊂ 1596, 4033 ⊂ 2021 — still-present (near-duplicate) | cross-references added | catalogue only
- TBE-OP-3103 — still-present (metadata) | origin_authors set to Jerzy Wojciechowski (matches bibliography) | catalogue only
- TBE-OP-2039 = 4037, 1633 = 3364 — still-present (duplicates) | checked by reading the Lean; cross-references added | catalogue only
- TBE-OP-3708 — still-present (note) | Bardyla–Nyikos–Zdomskyy consistent example recorded as reported (unchecked) | catalogue only
- TBE-OP-2829, 3261, 2828 — already-fixed | all have solution records ("Disproved in ZFC") | none
- TBE-OP-4257 — already-fixed | locator p. 66 and note on the finite counterexample already present | none
- TBE-OP-0119 — undetermined | Sipacheva 2008 answer reported, not checked; note added | catalogue only

## Codex-triage comment; TBE-OP-4094; TBE-OP-4109

- 3949, 4348, 0624, 3855, 2656, 0921, 3657, 3658, 4274, 1361, 2204, 3049, 2257, 3151, 4026, 3466, 3829, 3019 — already-fixed | Nonempty/Nontrivial/non-constant clause present in current Lean | none
- 0187 — already-fixed (owned: IsTurbulentAction) | Y.Nonempty present | none
- 1248 — already-fixed (owned: IsMLinked) | [Nonempty P] present | none
- 4064 — already-fixed; others (another part of this pass) | branching clause present | none
- 2904 — already-fixed; others (another part of this pass, locator) | Nontrivial D present | none
- 2405 — still-present -> fixed | {0} is I₀ but in no ε-Kronecker set (z^0 = 1); now `0 ∉ E` | Opit2Ch38To55.lean; catalogue prose+note
- 2135, 1826, 2231, 1709, 0834, 2297, 3521, 1562, 1563, 3594, 3411, 1037, 1207, 4139, 4242, 4185, 1762, 1258, 0665, 4592, 4457 — already-fixed | current Lean has the hypothesis (instance shadowing gone, T2, metrizable Y, DIA, κ, exactly ℵ₁, non-closed pieces, X×X graphs, arbitrary families, intrinsic equi-LCⁿ, F(X)→F(μX), boundary-fixing, per-member hyperspaces) | none
- 3689, 4256, 0818, 1064, 1424 — already-fixed; others (another part of this pass/another part of this pass prose) | — | none
- 4088 — not-a-defect | faithful to Debs as annotated | none
- 3445 — still-present, undetermined | verified false via compact ordinals (no ακ, no βκ); Hart's "large enough" needs the source; note added | catalogue note
- 3392, 0403 — already-fixed | max ℵ₀ floor | none
- 3780 — not-a-defect; others (another part of this pass follow-up) | literal finite exponents, annotated | none
- 0993, 1107, 1554, 1841, 2258, 0770, 1001, 1386, 4643, 1853, 3470, 2861, 3023, 1612, 4642, 1827, 1192 — already-fixed | current definitions repaired (0770/1001 proof uses statedTopology_eq = metric topology) | none (1841, 4642: lit. notes only)
- 4196, 3845, 4045, 1763, 2634 — already-fixed / others (another part of this pass, another part of this pass) | — | none
- 4415, 4574, 3656, 2106, 3398, 2675, 1773, 1594, 4721, 4310, 4635, 4436, 4102, 2269, 3754 — owned (another part of this pass/another part of this pass) | definitions in gist §1; no problem-specific defect beyond the definition | none
- 3481 — still-present, undetermined | verified: σ-version infimum is sInf ∅ = 0 (coordinate sets of an injection ω₁ → 2^ℕ split every ℵ₁-set), so false; no source definition to fix to | catalogue note
- 0875 — still-present, undetermined; others (another part of this pass note) | finite-oscillation encoding, false for ℓ² (Gromov–Milman) | none here
- 1817 — still-present (partly) -> fixed | order needed not be lexicographic on incomparable nodes; added that clause (the issue's real-embeddable example was already excluded by IsAronszajnOrder) | Opit2Ch01To17.lean; catalogue note
- 4205, 4446 — already-fixed (owned: IsLocalSeparatingPoint) | nondegenerate subcontinua | none
- 4366 — already-fixed (owned: HasReznichenkoProperty) | — | none
- 4131, 4132 — already-fixed | closure under nonempty intersections | none
- 3716 — still-present; others (another part of this pass note) | I verified independently that no Tukey map (ℕ^ℕ, ≤) → ℕ × ω₂ exists (bounds stabilise along ω₂, giving ℕ^ℕ as a countable union of bounded sets) | none here
- 3755 — still-present, undetermined | current (2026-12-11) version is trivially false: κ = 0 makes the hypothesis vacuous, conclusion cov(M) ≤ 0; source definition of add(X,D) needed | catalogue note
- 4306, 3480, 1110, 4253, 3471 — literal-only (verified false) | Y = ℝ×2 components; sum of compacta of ℚ; 2^X for uncountable discrete X; graph y = x+1/2 on [0,1]; σ-compactness vs ℝ^ℕ | catalogue notes
- 1883, 2311, 3707, 3705, 4151, 4395 (§8) — undetermined | audit claim not checked; notes record the report | catalogue notes
- 4742, 4740 — still-present -> fixed | Lean had only the (sum-argument) inclusion; now the class equality (iff) | QagtPartQ1.lean; title, prose, assumptions, note
- 0892, 0891, 3545, 3323, 1205 — not-a-defect | already annotated, follow-ups exist where needed | none
- 3585 — literal-only (resolved) | retract = quotient reduction, as in solution record; note | catalogue note
- 4332, 4714, 3777, 4201, 4334, 4341, 4427, 1229, 4307, 2624, 3685, 2143, 2889 — others (another part of this pass/another part of this pass/another part of this pass/another part of this pass) | handled, including follow-ups for 1229/4307/3685/2889 | none here
- 2820, 3938, 2364 — literal-only (resolved; printed wording checked by the solvers) | note that a stronger question was probably intended | catalogue notes
- 1141, 1522 — others (another part of this pass) | — | none
- 1205 — not-a-defect | annotated (Illanes 2017) | none
- 4643 — already-fixed | goldspectral definition now T_D-based, so no longer reduces to 4110 | none
- 3716, 4341 — others | — | none
- 4637, 2660, 4642 — catalogue-only | notes said "Open" though solved; appended pointer to the solution sources | catalogue notes
- 0374 — still-present, undetermined | verified false (analytic relation with one non-Borel class) | catalogue note
- 3926 — still-present, undetermined | verified false (ℝ × nested group of cofinality ω₁) | catalogue note
- 3196 — not-a-defect (resolved) | — | none
- 0692 — resolved; note | Kato n = 1 report recorded | catalogue note
- 1841 — literature lead recorded | — | catalogue note
- 4094 — already-fixed | conclusion is now overlined QN; appended note superseding the stale "conclusion is unchanged" | catalogue note
- 4109 — resolved, variation | docstring and note now say it is a reconstruction (largest pullback-stable subclass, Barr-extension encoding); no follow-up because the printed form is trivially negative; p. 374 recorded as reported, unchecked | Opit2Ch38To55.lean (docstring only); catalogue note

## Arhangel'skii–Tkachenko follow-up; five more issues; Hart–van Mill; OPIT 1990; HighDimDispersionPolishSpace


This record was compiled by Claude (Anthropic's AI model) working under the direction of David R. MacIver, from the reports of parallel Claude agents; it has not been checked line by line by a human.
