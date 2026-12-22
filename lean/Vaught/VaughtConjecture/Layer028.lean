/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Karp.All
public import VaughtConjecture.Layer004
public import VaughtConjecture.Layer006
public import VaughtConjecture.Layer010
public import VaughtConjecture.Layer012
public import VaughtConjecture.Layer014
public import VaughtConjecture.Layer015
public import VaughtConjecture.Layer017
public import VaughtConjecture.Layer019
public import VaughtConjecture.Layer020
public import VaughtConjecture.Layer021
public import VaughtConjecture.Layer024
public import VaughtConjecture.Layer025
public import VaughtConjecture.Layer027

/-!
# `VaughtConjecture.Layer028`

DAG-level consolidated bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReductModel
section _Consolidated_001

/-! # Reduction of models: Def. 3.2.1 under strict vertical reduction (#101)

Knight's §5.1 (Def. 5.1.1): for limit stages `α ≤ β`, a model `N` of `S^β` **reduces** to the
realization `S^{ι_{α,β}} ∘ N` of `S^α` — here `R.reduct h` (`TypeTower.Realization.reduct`),
whose labels are `reduceType` = strict truncation `truncExt α` of every label, rows and schemes
fixed.  This module audits Def. 3.2.1 at `α` for the reduct of an **arbitrary** model at `β`,
clause by clause (the diagnostic of #101; `docs/CONCORDANCE.md` §5.1):

* clauses (2) consistency and (3) covering are generic (`IsModel.consistent_reduct`,
  `IsModel.covering_reduct`, from `TypeTower/Basic.lean`);
* **(4)(a)(i) generalised saturation** (`IsModel.reduct_genSat`): reduction fixes schemes, so
  `ExtendsDomain (reduce p) D` is literally `ExtendsDomain p D`, and the reduction of a coface of
  `p` with domain `D` is a coface of `reduce p` with domain `D` (`RealizesSome.reduct`, from
  `typeMap_reduceType_comm`);
* **(4)(b) uniformity** (`IsModel.reduct_uniformity`): for a non-successor `γ < α` the band
  `[γ, γ + ω)` lies below `α` (`add_omega0_le_of_lt_isSuccLimit`: `α` is a limit), and
  `truncExt α` is the identity there (`truncExt_id_of_lt`);
* **(4)(c) high-grade dominance** (`IsModel.reduct_highGradeDominance`): `truncExt α` is
  inflationary (`truncExt_le_self`), so a label `> γ` stays `> γ`; the grade is untouched;
* **(4)(a)(ii) prescribed `−∞`-pattern** (`IsModel.reduct_bottomPattern`) — the clause flagged
  **at risk** in #101.  The α-level request gives `q'` respecting `D.rows` and extending the
  **truncated** `p`, `q' ∘ cellOf = truncExt α ∘ p.label`; to use the β-level clause one needs a
  respecting `q''` extending the **untruncated** `p` with the same `⊥`-pattern.  This holds for
  **arbitrary** models, by the bountifulness of `D` itself (Def. 2.5.14, a field of `SemScheme`)
  at the **positive** cutoff `γ = n + 1` (`StageType.exists_respects_extends_of_truncated`, via
  `Knight/Coface.lean`'s capped bountifulness engine `StageType.exists_respects_extends_capped`,
  of which the B4 lemma `exists_respects_extends` is the case `γ = ⊥`):
  - the capped-agreement premise `(q' ∧ γ) ↾ dom p = p ∧ γ` holds because `γ = n + 1 < ω ≤ α`:
    on a face cell with `p d < α` truncation is the identity, and on one with `p d ≥ α` both
    sides cap to `γ`;
  - `γ` is self-visible at the threshold `n + 1` of the full-grade pair `⟨n+1, n+1⟩`
    (`extVisibilityReplace_natCast_succ_self`: its finite part is `n + 1`);
  - the conclusion `q'' ∧ γ = q' ∧ γ` with `γ > ⊥` gives `q'' Θ = ⊥ ↔ q' Θ = ⊥` on **every**
    cell of `D` (a fortiori on `D^{≤ n}`), and `q'' ↾ dom p = p` literally.
  The β-level witness `q ∈ BottomPatternFamily D q''` then reduces to a member of
  `BottomPatternFamily D q'`, since `truncExt α` preserves and reflects `⊥`
  (`truncExt_eq_bot_iff`).

Hence **every clause of `IsModel` is preserved by reduction for arbitrary models**
(`IsModel.reduct`); nothing is receipt-only.  The intermediate predicate
`IsModelExceptBottomPattern` (all clauses but (a)(ii)) records what is preserved **without**
invoking bountifulness (`IsModel.reduct_exceptBottomPattern`); (a)(ii) is the only clause whose
transfer uses the semantics of `D` at all.

This is the reduction half of §5.1 only; the converse (that a model of `S^α` expands) is the
content of §5.3–5.5 and is not claimed (KVC-d23's stage-bounded `−∞`-pattern reroute is not
needed here: the faithful clause, with unbounded `q'`, transfers as it stands).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd TypeTower

/-! ### Ordinal and label preliminaries -/

/-- The finite part of a natural number is itself. -/
theorem finitePart_natCast (k : ℕ) : finitePart (k : Ordinal.{0}) = k := by
  have h := finitePart_limitPart_add_nat 0 k
  rwa [limitPart, Ordinal.zero_div, mul_zero, zero_add] at h

/-- The label `n + 1` is self-visible at the threshold `n + 1` (`γ = γ ⊔⁺_{n+1} (n+1)`, Lemma
2.2.4: its finite part is `n + 1`). -/
theorem extVisibilityReplace_natCast_succ_self (n : ℕ) :
    extVisibilityReplace (ofOrd (n + 1 : ℕ)) (n + 1) (n + 1) = ofOrd (n + 1 : ℕ) := by
  rw [extVisibilityReplace_self_iff]
  exact Or.inr (Or.inr ⟨_, rfl, (finitePart_natCast (n + 1)).symm.le⟩)

/-- Capping at a label `γ ≠ ⊥` preserves and reflects `⊥`. -/
theorem min_eq_bot_iff_of_ne_bot {x γ : ExtOrd} (hγ : γ ≠ ⊥) : min x γ = ⊥ ↔ x = ⊥ := by
  rw [min_eq_bot]
  exact or_iff_left hγ

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- **The `−∞`-pattern transfers across truncation of the face.**  For `p : S β n` (any stage
`β`), `D` an extension domain of `dom p`, a limit `α`, and `q'` respecting `D.rows` and
extending the **truncated** `p` (`q' ∘ cellOf = truncExt α ∘ p.label`), there is `q''`
respecting `D.rows`, extending the **untruncated** `p`, with the same `⊥`-pattern as `q'` on
every cell of `D`.  This is `exists_respects_extends_capped` at the positive cutoff
`γ = n + 1`: the capped-agreement premise holds since `n + 1 < ω ≤ α` (on a face cell either
truncation is the identity, or both sides cap to `γ`), and `q'' ∧ γ = q' ∧ γ` with `γ > ⊥`
preserves and reflects `⊥`. -/
theorem exists_respects_extends_of_truncated {β : Ordinal.{0}} (hα : Order.IsSuccLimit α)
    {p : S β n} {D : SemScheme (n + 1)} (hD : ExtendsDomain p D)
    {q' : Cell D.scheme → ExtOrd} (hq' : RespectsSemantics D.rows q')
    (hext : ∀ d, q' (hD.cellOf d) = truncExt α (p.label d)) :
    ∃ q'' : Cell D.scheme → ExtOrd, RespectsSemantics D.rows q'' ∧
      (∀ d, q'' d = ⊥ ↔ q' d = ⊥) ∧ ∀ d, q'' (hD.cellOf d) = p.label d := by
  have hγα : ofOrd (n + 1 : ℕ) ≤ ofOrd α :=
    ofOrd_le_ofOrd.mpr
      ((Ordinal.natCast_lt_omega0 _).le.trans (Ordinal.omega0_le_of_isSuccLimit hα))
  have hne : ofOrd (n + 1 : ℕ) ≠ ⊥ := ofOrd_ne_bot _
  obtain ⟨q'', hq'', hcap, hext''⟩ := exists_respects_extends_capped hD hq'
    (extVisibilityReplace_natCast_succ_self n) (fun d => by
      rw [hext d]
      rcases le_or_gt (ofOrd α) (p.label d) with h | h
      · rw [truncExt_eq_top_of_ge h, min_eq_right le_top, min_eq_right (hγα.trans h)]
      · rw [truncExt_id_of_lt h])
  refine ⟨q'', hq'', fun d => ?_, hext''⟩
  rw [← min_eq_bot_iff_of_ne_bot (x := q'' d) hne, hcap d, min_eq_bot_iff_of_ne_bot hne]

end StageType

/-! ### Reducts of realizations: labels and realized families -/

namespace KnightRealization

universe w

variable {M : Type w} {n : ℕ} {α β : LimitStage}

/-- A label of the reduct is the reduction of a label of the original. -/
theorem eval_reduct_eq_some (h : α ≤ β) {R : KnightRealization β M} {t : Fin n ↪ M}
    {p' : S α.1 n} (hp' : (R.reduct h).eval t = some p') :
    ∃ p : S β.1 n, R.eval t = some p ∧ reduceType α.2 h p = p' := by
  have hp'' : (R.eval t).map (reduceType α.2 h) = some p' := hp'
  exact Option.map_eq_some_iff.mp hp''

/-- **Realized families reduce.**  If `R` realizes some member of `U` over `t` as a coface of
`p`, and reduction sends `U` into `U'`, then the reduct realizes some member of `U'` over `t`
as a coface of `reduce p` (the coface condition by `typeMap_reduceType_comm`). -/
theorem RealizesSome.reduct (h : α ≤ β) {R : KnightRealization β M} {t : Fin n ↪ M}
    {p : S β.1 n} {U : Set (S β.1 (n + 1))} {U' : Set (S α.1 (n + 1))}
    (hU : ∀ q ∈ U, reduceType α.2 h q ∈ U') (hR : R.RealizesSome t p U) :
    RealizesSome (R.reduct h) t (reduceType α.2 h p) U' := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := hR
  refine ⟨y, hy, reduceType α.2 h q, hU q hqU, ?_, ?_⟩
  · exact (typeMap_reduceType_comm α.2 h Fin.castSuccEmb q).trans
      (congrArg (Option.map (reduceType α.2 h)) hqc)
  · exact congrArg (Option.map (reduceType α.2 h)) hq

/-! ### Def. 3.2.1 under reduction, clause by clause -/

variable {R : KnightRealization β M}

/-- **(4)(a)(i) generalised saturation is preserved by reduction**: reduction fixes schemes, so
an extension domain of `reduce p` is one of `p`, and the reduction of a coface of `p` with
domain `D` is a coface of `reduce p` with domain `D`. -/
theorem IsModel.reduct_genSat (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ D : SemScheme (n + 1), ExtendsDomain p D →
        RealizesSome (R.reduct h) t p (GenSatFamily D) := by
  intro n t p' hp' D hD
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  have hD' : ExtendsDomain p D := ⟨hD.visible, hD.restrict⟩
  exact (hR.genSat t p hp D hD').reduct h fun q hq => hq

/-- **(4)(b) uniformity is preserved by reduction**: for a non-successor `γ < α` the band
`[γ, γ + ω)` lies below the limit `α` (`add_omega0_le_of_lt_isSuccLimit`), where `truncExt α` is
the identity. -/
theorem IsModel.reduct_uniformity (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ γ : Ordinal.{0}, IsNonSuccessor γ → γ < α.1 →
        RealizesSome (R.reduct h) t p (UniformityFamily γ) := by
  intro n t p' hp' γ hγ hγα
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  refine (hR.uniformity t p hp γ hγ (hγα.trans_le (show α.1 ≤ β.1 from h))).reduct h ?_
  rintro q ⟨Sig, h1, h2⟩
  have hlt : q.label Sig < ofOrd α.1 :=
    h2.trans_le (ofOrd_le_ofOrd.mpr (add_omega0_le_of_lt_isSuccLimit α.2 hγα))
  exact ⟨Sig, le_of_le_of_eq h1 (truncExt_id_of_lt hlt).symm,
    lt_of_eq_of_lt (truncExt_id_of_lt hlt) h2⟩

/-- **(4)(c) high-grade dominance is preserved by reduction**: `truncExt α` is inflationary
(`truncExt_le_self`) and grades are untouched. -/
theorem IsModel.reduct_highGradeDominance (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ γ : Ordinal.{0}, γ < α.1 →
        RealizesSome (R.reduct h) t p (HighGradeDominanceFamily γ) := by
  intro n t p' hp' γ hγα
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  refine (hR.highGradeDominance t p hp γ (hγα.trans_le (show α.1 ≤ β.1 from h))).reduct h ?_
  rintro q ⟨Sig, hg, hl⟩
  exact ⟨Sig, hg, hl.trans_le (truncExt_le_self _ _)⟩

/-- **(4)(a)(ii) the prescribed `−∞`-pattern is preserved by reduction** (the clause flagged at
risk in #101): the α-level pattern source `q'` extends the truncated `p`; by bountifulness at
the cutoff `n + 1` (`StageType.exists_respects_extends_of_truncated`) there is a β-level
source `q''` extending `p` with the same `⊥`-pattern, and the β-level witness reduces to one
with the pattern of `q'`, since `truncExt α` preserves and reflects `⊥`. -/
theorem IsModel.reduct_bottomPattern (hR : R.IsModel) (h : α ≤ β) :
    ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (R.reduct h).eval t = some p →
      ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
        RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
        RealizesSome (R.reduct h) t p (BottomPatternFamily D q') := by
  intro n t p' hp' D hD q' hq' hext
  obtain ⟨p, hp, rfl⟩ := eval_reduct_eq_some h hp'
  have hD' : ExtendsDomain p D := ⟨hD.visible, hD.restrict⟩
  obtain ⟨q'', hq'', hpat, hext''⟩ :=
    StageType.exists_respects_extends_of_truncated α.2 hD' hq' fun d => hext d
  refine (hR.bottomPattern t p hp D hD' q'' hq'' hext'').reduct h ?_
  rintro q ⟨hqD, hq⟩
  refine ⟨hqD, fun Θ => ?_⟩
  change truncExt α.1 (q.label (SemScheme.castCell hqD.symm Θ.1)) = ⊥ ↔ q' Θ.1 = ⊥
  rw [truncExt_eq_bot_iff, hq Θ, hpat]

/-! ### The partial predicate and the full theorem -/

variable (R) in
/-- **A model except for the `−∞`-pattern clause**: Def. 3.2.1 with clause (4)(a)(ii)
omitted.  This is what reduction preserves **without** appealing to the semantics of the
request domains (clauses (2), (3), (4)(a)(i), (b), (c) transfer by label arithmetic alone);
(4)(a)(ii) transfers too (`IsModel.reduct_bottomPattern`), but through bountifulness. -/
structure IsModelExceptBottomPattern : Prop where
  /-- The domain `M` is nonempty. -/
  nonempty : Nonempty M
  /-- Clause (2), consistency. -/
  consistent : R.IsExactParentConsistent
  /-- Clause (3), covering. -/
  covering : R.IsInitialSegmentCovering
  /-- Clause (4)(a)(i), generalised saturation. -/
  genSat : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ D : SemScheme (n + 1), ExtendsDomain p D → R.RealizesSome t p (GenSatFamily D)
  /-- Clause (4)(b), uniformity. -/
  uniformity : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, IsNonSuccessor γ → γ < β.1 → R.RealizesSome t p (UniformityFamily γ)
  /-- Clause (4)(c), high-grade dominance. -/
  highGradeDominance : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
    ∀ γ : Ordinal.{0}, γ < β.1 → R.RealizesSome t p (HighGradeDominanceFamily γ)

/-- A model is a model except for the `−∞`-pattern clause. -/
theorem IsModel.exceptBottomPattern (hR : R.IsModel) : R.IsModelExceptBottomPattern :=
  ⟨hR.nonempty, hR.consistent, hR.covering, hR.genSat, hR.uniformity, hR.highGradeDominance⟩

/-- The partial predicate together with the `−∞`-pattern clause is modelhood. -/
theorem IsModelExceptBottomPattern.isModel (hR : R.IsModelExceptBottomPattern)
    (hb : ∀ {n : ℕ} (t : Fin n ↪ M) (p : S β.1 n), R.eval t = some p →
      ∀ (D : SemScheme (n + 1)) (hD : ExtendsDomain p D) (q' : Cell D.scheme → ExtOrd),
        RespectsSemantics D.rows q' → (∀ d, q' (hD.cellOf d) = p.label d) →
        R.RealizesSome t p (BottomPatternFamily D q')) : R.IsModel :=
  ⟨hR.nonempty, hR.consistent, hR.covering, hR.genSat, hb, hR.uniformity,
    hR.highGradeDominance⟩

/-- **Reduction preserves every clause but (4)(a)(ii) by label arithmetic alone**: the reduct of
a model at `β` to a limit stage `α ≤ β` is a model except for the `−∞`-pattern clause. -/
theorem IsModel.reduct_exceptBottomPattern (hR : R.IsModel) (h : α ≤ β) :
    IsModelExceptBottomPattern (R.reduct h) :=
  ⟨hR.nonempty, hR.consistent_reduct h, hR.covering_reduct h, hR.reduct_genSat h,
    hR.reduct_uniformity h, hR.reduct_highGradeDominance h⟩

/-- **The reduct of a model is a model** (the reduction half of Knight's §5.1, for arbitrary
models at arbitrary limit stages `α ≤ β`): every clause of Def. 3.2.1 is preserved by strict
vertical reduction. -/
theorem IsModel.reduct (hR : R.IsModel) (h : α ≤ β) : IsModel (R.reduct h) :=
  (hR.reduct_exceptBottomPattern h).isModel (hR.reduct_bottomPattern h)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.ExtensionSets
section _Consolidated_002

/-! # Extension sets over a tuple: syntactic, realized, reduced

Three different sets of one-point extensions of a stage type `p : S α n` are in play, and the
Scott-process reading of the tower (Larson, Def. 3.1) must not identify them:

* the **syntactic coface fibre** `cofaceSet p = {q | IsCoface p q}`: every same-stage type
  restricting to `p` along the initial face, with no model in sight;
* the extensions **actually realized** over a tuple `t` in a realization `R`,
  `R.realizedExt t = {q | ∃ y ∉ range t, R (t⌢y) = some q}`;
* the **lower-stage extensions obtained by reducing higher-stage cofaces**,
  `reducedExt h p = reduceType '' cofaceSet p`, for `p` at the higher stage.

Laws proved here, unconditionally or under exact parent consistency / modelhood only:

* realized extensions are cofaces (`realizedExt_subset_cofaceSet`), and Knight's
  `RealizesSome` is nonemptiness of `realizedExt ∩ U` (`realizesSome_iff`);
* restriction along a coordinate embedding `e`, through `onePointProj e`, for each of the
  three sets (`cofaceSet_restrict`, `realizedExt_restrict`, `reducedExt_restrict`);
* reduction: the reduct realizes exactly the reductions of what `R` realizes
  (`realizedExt_reduct`, an equality), reduced cofaces are cofaces of the reduced type
  (`reducedExt_subset_cofaceSet`), and what a reduct realizes over `t` is the reduction of a
  higher-stage coface of the label of `t` (`realizedExt_reduct_subset_reducedExt`);
* class-wide eligibility: `eligible α p` is the set of extensions realized over some tuple of
  type `p` in some model; `eligible_subset_cofaceSet`, `realizedExt_subset_eligible`, and
  reduction maps eligible to eligible (`reduceType_mem_eligible`, via `IsModel.reduct`).

**What is not proved: the lifting clause.**  Larson's coherence condition (2b) for a Scott
process reads, for `α < β`, `E(V_{α+1,β} φ) ⊆ V_{α,β}[{ψ ∈ Φ^{n+1}_β | H(ψ, i_n) = φ}]`: every
extension asserted at the lower stage by the reduction of `φ` is the reduction of a
higher-stage coface of `φ`.  Its analogue here is `LiftingLaw h`:
`eligible α (reduceType p) ⊆ reducedExt h p` for every `p` at the higher stage, with the
realized strengthening `RealizedLiftingLaw h` (the lift is realized over the given tuple).
Nothing in this file supplies either: the tower's existential clauses (`genSat`,
`bottomPattern`, uniformity, dominance) assert realization of *some* member of prescribed
families only, and the converse inclusion `reducedExt ⊆ eligible` is likewise not asserted.
`RealizedLiftingLaw` is the form a cross-stage back-and-forth argument should consume directly:
it speaks only of tuples realized in a model.  `LiftingLaw` is its type-level shadow; passing
from one to the other (`LiftingLaw.of_realized`) needs every type to be realized in some model,
which is **not** to be added as a hypothesis merely to reach the all-types interface.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

universe w

variable {n : ℕ}

/-! ### The syntactic coface fibre -/

section Syntactic

variable {α : Ordinal.{0}}

/-- The syntactic coface fibre of `p`, as a set: every same-stage type restricting to `p` along
the initial face `Fin.castSuccEmb`. -/
def cofaceSet (p : S α n) : Set (S α (n + 1)) := {q | IsCoface p q}

@[simp] theorem mem_cofaceSet {p : S α n} {q : S α (n + 1)} :
    q ∈ cofaceSet p ↔ IsCoface p q := Iff.rfl

/-- The initial face of `onePointProj e` is `e` followed by the initial face. -/
theorem castSuccEmb_trans_onePointProj {m : ℕ} (e : Fin m ↪ Fin n) :
    Fin.castSuccEmb.trans (onePointProj e) = e.trans Fin.castSuccEmb :=
  Function.Embedding.ext fun i => onePointProj_castSucc e i

/-- **Restriction of cofaces**: a coface of `p` restricts along `onePointProj e`, when the face
is visible, to a coface of the restriction of `p` along `e`. -/
theorem cofaceSet_restrict {m : ℕ} (e : Fin m ↪ Fin n) {p : S α n} {p₀ : S α m}
    (hp : typeMap e p = some p₀) {q : S α (n + 1)} (hq : q ∈ cofaceSet p) {q₀ : S α (m + 1)}
    (hq₀ : typeMap (onePointProj e) q = some q₀) : q₀ ∈ cofaceSet p₀ := by
  have h1 : typeMap Fin.castSuccEmb q₀ = typeMap (Fin.castSuccEmb.trans (onePointProj e)) q :=
    typeMap_trans _ _ q q₀ hq₀
  have h3 : typeMap e p = typeMap (e.trans Fin.castSuccEmb) q := typeMap_trans e _ q p hq
  change typeMap Fin.castSuccEmb q₀ = some p₀
  rw [h1, castSuccEmb_trans_onePointProj, ← h3, hp]

end Syntactic

/-! ### Lower-stage extensions obtained by reducing higher-stage cofaces -/

section Reduced

variable {α β : LimitStage}

/-- The extensions of the reduced type obtained by **reducing higher-stage cofaces**: the image
under `reduceType` of the coface fibre of `p` at the higher stage `β`. -/
noncomputable def reducedExt (h : α ≤ β) (p : S β.1 n) : Set (S α.1 (n + 1)) :=
  reduceType α.2 h '' cofaceSet p

/-- Reduced cofaces are cofaces of the reduced type (reduction commutes with restriction). -/
theorem reducedExt_subset_cofaceSet (h : α ≤ β) (p : S β.1 n) :
    reducedExt h p ⊆ cofaceSet (reduceType α.2 h p) := by
  rintro _ ⟨q, hq, rfl⟩
  change typeMap Fin.castSuccEmb (reduceType α.2 h q) = some (reduceType α.2 h p)
  rw [typeMap_reduceType_comm α.2 h, mem_cofaceSet.mp hq]
  rfl

/-- **Restriction of reduced extensions** along `onePointProj e`, when the face is visible. -/
theorem reducedExt_restrict (h : α ≤ β) {m : ℕ} (e : Fin m ↪ Fin n) {p : S β.1 n}
    {p₀ : S β.1 m} (hp : typeMap e p = some p₀) {q' : S α.1 (n + 1)} (hq' : q' ∈ reducedExt h p)
    {r : S α.1 (m + 1)} (hr : typeMap (onePointProj e) q' = some r) : r ∈ reducedExt h p₀ := by
  obtain ⟨q, hq, rfl⟩ := hq'
  rw [typeMap_reduceType_comm α.2 h] at hr
  rcases hq₀ : typeMap (onePointProj e) q with _ | q₀
  · rw [hq₀] at hr
    cases hr
  · rw [hq₀, Option.map_some, Option.some.injEq] at hr
    exact ⟨q₀, cofaceSet_restrict e hp hq hq₀, hr⟩

end Reduced

/-! ### Extensions actually realized over a tuple -/

namespace KnightRealization

variable {M : Type w} {α β : LimitStage}

/-- The extensions **actually realized** over `t` in `R`: the labels of the concatenations
`t⌢y`, `y` off `t`. -/
def realizedExt (R : KnightRealization α M) (t : Fin n ↪ M) : Set (S α.1 (n + 1)) :=
  {q | ∃ (y : M) (hy : y ∉ Set.range t), R.eval (snoc t y hy) = some q}

variable {R : KnightRealization α M} {t : Fin n ↪ M} {p : S α.1 n}

/-- Under exact parent consistency, realized extensions of a labelled tuple are cofaces of its
label. -/
theorem realizedExt_subset_cofaceSet (hR : R.IsExactParentConsistent) (hp : R.eval t = some p) :
    R.realizedExt t ⊆ cofaceSet p := by
  rintro q ⟨y, hy, hq⟩
  exact isCoface_of_consistent hR hp hq

/-- Knight's `RealizesSome` is nonemptiness of the realized coface set within `U`
(unconditional form). -/
theorem realizesSome_iff_nonempty (U : Set (S α.1 (n + 1))) :
    R.RealizesSome t p U ↔ (R.realizedExt t ∩ cofaceSet p ∩ U).Nonempty := by
  constructor
  · rintro ⟨y, hy, q, hU, hc, hq⟩
    exact ⟨q, ⟨⟨y, hy, hq⟩, hc⟩, hU⟩
  · rintro ⟨q, ⟨⟨y, hy, hq⟩, hc⟩, hU⟩
    exact ⟨y, hy, q, hU, hc, hq⟩

/-- Under exact parent consistency the coface condition is redundant: `RealizesSome` is
nonemptiness of `realizedExt ∩ U`. -/
theorem realizesSome_iff (hR : R.IsExactParentConsistent) (hp : R.eval t = some p)
    (U : Set (S α.1 (n + 1))) : R.RealizesSome t p U ↔ (R.realizedExt t ∩ U).Nonempty := by
  rw [realizesSome_iff_nonempty]
  constructor
  · rintro ⟨q, ⟨hq, -⟩, hU⟩
    exact ⟨q, hq, hU⟩
  · rintro ⟨q, hq, hU⟩
    exact ⟨q, ⟨hq, realizedExt_subset_cofaceSet hR hp hq⟩, hU⟩

/-- **Restriction of realized extensions**: under exact parent consistency, a realized extension
of `t` restricts along `onePointProj e`, when the face is visible, to a realized extension of
`e.trans t` (by the same witness point). -/
theorem realizedExt_restrict (hR : R.IsExactParentConsistent) {m : ℕ} (e : Fin m ↪ Fin n)
    (t : Fin n ↪ M) {q : S α.1 (n + 1)} (hq : q ∈ R.realizedExt t) {q₀ : S α.1 (m + 1)}
    (hq₀ : typeMap (onePointProj e) q = some q₀) : q₀ ∈ R.realizedExt (e.trans t) := by
  obtain ⟨y, hy, hq⟩ := hq
  obtain ⟨hy', _, heval⟩ := restrict_actual_extension hR e rfl hy hq hq₀
  exact ⟨y, hy', heval⟩

/-- **Reduction of realized extensions** (an equality): the reduct realizes over `t` exactly the
reductions of what `R` realizes over `t`. -/
theorem realizedExt_reduct (h : α ≤ β) (R : KnightRealization β M) (t : Fin n ↪ M) :
    KnightRealization.realizedExt (R.reduct h) t = reduceType α.2 h '' R.realizedExt t := by
  ext q'
  constructor
  · rintro ⟨y, hy, hq'⟩
    rw [TypeTower.Realization.reduct_eval] at hq'
    rcases hq : R.eval (snoc t y hy) with _ | q
    · rw [hq] at hq'
      cases hq'
    · rw [hq, Option.map_some] at hq'
      exact ⟨q, ⟨y, hy, hq⟩, Option.some_injective _ hq'⟩
  · rintro ⟨q, ⟨y, hy, hq⟩, rfl⟩
    exact ⟨y, hy, by rw [TypeTower.Realization.reduct_eval, hq]; rfl⟩

/-- What a reduct realizes over a labelled tuple is the reduction of a higher-stage coface of
the label (exact parent consistency at the higher stage). -/
theorem realizedExt_reduct_subset_reducedExt (h : α ≤ β) {R : KnightRealization β M}
    (hR : R.IsExactParentConsistent) {t : Fin n ↪ M} {p : S β.1 n} (hp : R.eval t = some p) :
    KnightRealization.realizedExt (R.reduct h) t ⊆ reducedExt h p := by
  rw [realizedExt_reduct]
  exact Set.image_mono (realizedExt_subset_cofaceSet hR hp)

end KnightRealization

/-! ### Class-wide eligibility and the unsupplied lifting clause -/

section Eligible

variable {α β : LimitStage}

/-- **Eligible extensions** of `p`: the extensions realized over some tuple of type `p` in some
model of `S^α` (carriers in `Type w`; countable models live in `Type`).  This is the
model-theoretic extension set, as opposed to the syntactic fibre `cofaceSet p`; nothing here
identifies the two. -/
def eligible (α : LimitStage) (p : S α.1 n) : Set (S α.1 (n + 1)) :=
  {q | ∃ (M : Type w) (R : KnightRealization α M) (t : Fin n ↪ M),
    R.IsModel ∧ R.eval t = some p ∧ q ∈ R.realizedExt t}

/-- Eligible extensions are cofaces. -/
theorem eligible_subset_cofaceSet (p : S α.1 n) : eligible.{w} α p ⊆ cofaceSet p := by
  rintro q ⟨M, R, t, hR, hp, hq⟩
  exact KnightRealization.realizedExt_subset_cofaceSet hR.consistent hp hq

/-- What a model realizes over a tuple of type `p` is eligible for `p`. -/
theorem KnightRealization.realizedExt_subset_eligible {M : Type w} {R : KnightRealization α M}
    (hR : R.IsModel) {t : Fin n ↪ M} {p : S α.1 n} (hp : R.eval t = some p) :
    R.realizedExt t ⊆ eligible.{w} α p :=
  fun _ hq => ⟨M, R, t, hR, hp, hq⟩

/-- **Reduction preserves eligibility**: the reduction of an eligible extension of `p` is an
eligible extension of the reduction of `p` (the reduct of a model is a model). -/
theorem reduceType_mem_eligible (h : α ≤ β) {p : S β.1 n} {q : S β.1 (n + 1)}
    (hq : q ∈ eligible.{w} β p) : reduceType α.2 h q ∈ eligible.{w} α (reduceType α.2 h p) := by
  obtain ⟨M, R, t, hR, hp, hq⟩ := hq
  refine ⟨M, R.reduct h, t, hR.reduct h, ?_, ?_⟩
  · rw [TypeTower.Realization.reduct_eval, hp]
    rfl
  · rw [KnightRealization.realizedExt_reduct]
    exact ⟨q, hq, rfl⟩

/-- Eligible extensions of a reduced type that are reductions of higher-stage cofaces: the
inclusion `reducedExt h p ∩ eligible α (reduceType p) ⊆ eligible` is trivial; the substantive
question is the **lifting clause** below. -/
theorem eligible_reduceType_subset_cofaceSet (h : α ≤ β) (p : S β.1 n) :
    eligible.{w} α (reduceType α.2 h p) ⊆ cofaceSet (reduceType α.2 h p) :=
  eligible_subset_cofaceSet _

/-- **The lifting clause (analogue of Larson's coherence condition (2b)), not supplied.**
Every eligible extension of the reduction of `p` is the reduction of a higher-stage coface of
`p`.  This is the existence clause a cross-stage back-and-forth argument must consume: nothing
in the tower's existential clauses supplies it, and it is stated here only so that its use is
visible. -/
def LiftingLaw (h : α ≤ β) : Prop :=
  ∀ {n : ℕ} (p : S β.1 n), eligible.{w} α (reduceType α.2 h p) ⊆ reducedExt h p

/-- The lifting clause, unfolded: for every eligible lower-stage extension `q'` of the reduced
type there is a higher-stage coface `q` of `p` reducing to `q'`. -/
theorem liftingLaw_iff (h : α ≤ β) :
    LiftingLaw.{w} h ↔ ∀ {n : ℕ} (p : S β.1 n) (q' : S α.1 (n + 1)),
      q' ∈ eligible.{w} α (reduceType α.2 h p) →
        ∃ q : S β.1 (n + 1), IsCoface p q ∧ reduceType α.2 h q = q' := by
  constructor
  · intro H n p q' hq'
    obtain ⟨q, hq, rfl⟩ := H p hq'
    exact ⟨q, hq, rfl⟩
  · intro H n p q' hq'
    obtain ⟨q, hq, rfl⟩ := H p q' hq'
    exact ⟨q, hq, rfl⟩

/-- **The realized lifting clause, not supplied**: the lift is realized over the given tuple.
For every model `R` at the higher stage and every tuple `t` of type `p`, every eligible
extension of the reduced type is realized over `t` by the reduct.  Strictly stronger than
`LiftingLaw` (`LiftingLaw.of_realized`). -/
def RealizedLiftingLaw (h : α ≤ β) : Prop :=
  ∀ {M : Type w} {R : KnightRealization β M}, R.IsModel → ∀ {n : ℕ} {t : Fin n ↪ M}
    {p : S β.1 n}, R.eval t = some p →
      eligible.{w} α (reduceType α.2 h p) ⊆ KnightRealization.realizedExt (R.reduct h) t

/-- The realized lifting clause implies the lifting clause, provided the type `p` is realized in
some model at the higher stage.  Consumers should use `RealizedLiftingLaw` directly rather than
assume this realizability to pass through `LiftingLaw`. -/
theorem LiftingLaw.of_realized (h : α ≤ β) (H : RealizedLiftingLaw.{w} h)
    (hreal : ∀ {n : ℕ} (p : S β.1 n), ∃ (M : Type w) (R : KnightRealization β M)
      (t : Fin n ↪ M), R.IsModel ∧ R.eval t = some p) : LiftingLaw.{w} h := by
  intro n p
  obtain ⟨M, R, t, hR, hp⟩ := hreal p
  exact (H hR hp).trans (KnightRealization.realizedExt_reduct_subset_reducedExt h hR.consistent hp)

end Eligible

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.LimitOfChain
section _Consolidated_003

/-! # Limits of coherent chains under strict reduction (#46 bounded probe)

The bounded strict-reduction limit probe of #46.  The rebuild's reduction (`Knight/Reduction`)
fixes the scheme and all rows and strictly truncates the finitely many labels (`truncExt α`:
ordinals `≥ α` become `⊤`, ordinals `< α` are kept).  For a coherent chain this forces
**finite-stage stabilization**: a cell label that is ever not `⊤` is strictly below its stage
bound, hence literally constant from there on (`ExtOrd.IsTruncChain.eq_of_ne_top`); schemes are
finite, so past a single index (`stabIndex`) the whole chain of types is constant modulo the
stage bound.  The probe's decisive observation is that "modulo the stage bound" is a triviality
here: a stage type strictly bounded at `γ` **is** a stage type at every `δ ≥ γ`
(`StageType.castLE` — same scheme, same labels, same `respects` proof; only the strict bound
weakens), and reduction of such a lift is again a lift (`reduceType_castLE`,
by `truncExt_id_of_bound`).  So the limit of a coherent chain is `castLE` of one sufficiently
high stage, its `RespectsSemantics` proof is **definitionally** the proof at that stage
(`limitOfChain_label` is `rfl`), and no semantic inverse-limit argument occurs anywhere.
**The #46 stop condition does not fire.**

Contents:

* `StageType.castLE` and its laws (`reduceType_castLE`: reduction of a lift is a lift);
* `ExtOrd.IsTruncChain` / `ExtOrd.limitOfTruncChain` — the limit of a coherent label chain
  (the eventual constant if the chain is ever not `⊤`, else `⊤`), with the exact reduct
  equation `truncExt (c i) (lim v) = v i` and the strict bound at every upper stage;
* `StageType.IsReduceChain` / `StageType.limitOfChain` — the limit of a coherent chain of
  stage types at an upper bound `δ` of the stages, with `reduceType_limitOfChain`
  (**reductions equal the chain entries**) and cofinal-reduction injectivity
  (`eq_of_forall_reduceType_eq`: the limit is canonical when the stages are cofinal in `δ` —
  finite label arithmetic, unrelated to uniqueness of prolongations, which stays avoided);
* `KnightRealization.IsReductChain` / `KnightRealization.limitOfChain` — the fixed-carrier
  limit of a coherent chain of realizations under literal reduct equations (the shape every
  certified link normalizes to, `prolongsToIn_isModelClass_iff_on` via `IsModel.map`), with
  `reduct_limitOfChain`: lower reducts of the limit **equal** the chain entries;
* modelhood at the limit (`IsModel.limitOfChain`): if every chain entry is a model and the
  stages are cofinal in `δ`, the limit is a model of `S^δ`.  Every clause of Def. 3.2.1 is a
  bounded request — it mentions one tuple and finitely many cells — so it is served by
  choosing one sufficiently high stage and transporting the witness: consistency and the
  request families ride on the reduct equations plus `truncExt` arithmetic
  (`truncExt_eq_bot_iff` for the `−∞`-pattern, `γ + ω ≤ c i` for uniformity,
  inflationarity for dominance); cofinality supplies the stage for the ordinal-parameter
  clauses and for the `−∞`-pattern's label-fixing stage.

Only ω-indexed chains are treated: the #46 outer limit is a *countable*-cofinal assembly, and
every countable `LimitStage` has cofinality `ω`, so an ω-subchain always exists; the bounded probe
does not need a general chain index.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd TypeTower

universe w

/-! ### Stage weakening of stage types -/

namespace StageType

variable {α β γ : Ordinal.{0}} {n : ℕ}

/-- **Stage weakening**: a stage type strictly bounded at `α` is literally one at every
`β ≥ α` — same scheme, same labels, same respect proof; only the strict label bound weakens.
(Not a section of anything by fiat: `reduceType_castLE` proves reduction undoes it.) -/
def castLE (h : α ≤ β) (t : S α n) : S β n where
  scheme := t.scheme
  label := t.label
  label_bound d := (t.label_bound d).imp (fun hlt => hlt.trans_le (ofOrd_le_ofOrd.mpr h)) id
  respects := t.respects

@[simp] theorem castLE_scheme (h : α ≤ β) (t : S α n) : (castLE h t).scheme = t.scheme := rfl

@[simp] theorem castLE_label (h : α ≤ β) (t : S α n) (d : Cell t.scheme.scheme) :
    (castLE h t).label d = t.label d := rfl

theorem castLE_refl (t : S α n) : castLE le_rfl t = t := rfl

theorem castLE_castLE (h₁ : α ≤ β) (h₂ : β ≤ γ) (t : S α n) :
    castLE h₂ (castLE h₁ t) = castLE (h₁.trans h₂) t := rfl

/-- **Reduction undoes stage weakening**: reducing the lift of `t : S α n` to any intermediate
limit stage `β` with `α ≤ β ≤ γ` is again the lift of `t` — the labels are already strictly
bounded at `α` (`truncExt_id_of_bound`).  At `β = α` this is a one-sided inverse:
`reduceType ∘ castLE = id`. -/
theorem reduceType_castLE (hβ : Order.IsSuccLimit β) (hαβ : α ≤ β) (hαγ : α ≤ γ)
    (hβγ : β ≤ γ) (t : S α n) :
    reduceType hβ hβγ (castLE hαγ t) = castLE hαβ t :=
  StageType.ext rfl (heq_of_eq (funext fun d =>
    truncExt_id_of_bound ((t.label_bound d).imp
      (fun hlt => hlt.trans_le (ofOrd_le_ofOrd.mpr hαβ)) id)))

end StageType

/-! ### Cell transport calculus -/

/-- Cell transports compose (`Fin.cast` composition; the proofs are irrelevant). -/
theorem SemScheme.castCell_castCell {n : ℕ} {X Y Z : SemScheme n} (h₁ : X = Y) (h₂ : Y = Z)
    (d : Cell X.scheme) :
    SemScheme.castCell h₂ (SemScheme.castCell h₁ d) = SemScheme.castCell (h₁.trans h₂) d := by
  subst h₁ h₂; rfl

/-- Cell transport does not depend on the equality proof. -/
theorem SemScheme.castCell_irrel {n : ℕ} {X Y : SemScheme n} (h h' : X = Y)
    (d : Cell X.scheme) : SemScheme.castCell h d = SemScheme.castCell h' d := rfl

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- Reading a stage-type equality at one cell (the pointwise inverse of
`ext_of_scheme_label`). -/
theorem label_congr {t₁ t₂ : S α n} (h : t₁ = t₂) (d : Cell t₁.scheme.scheme) :
    t₁.label d = t₂.label (SemScheme.castCell (congrArg StageType.scheme h) d) := by
  subst h; rfl

/-- `HEq`-free extensionality: two stage types are equal when their schemes are equal and
their labels agree across the cell transport. -/
theorem ext_of_scheme_label {t₁ t₂ : S α n} (hs : t₁.scheme = t₂.scheme)
    (hl : ∀ d : Cell t₁.scheme.scheme, t₁.label d = t₂.label (SemScheme.castCell hs d)) :
    t₁ = t₂ := by
  obtain ⟨X₁, l₁, b₁, r₁⟩ := t₁
  obtain ⟨X₂, l₂, b₂, r₂⟩ := t₂
  revert hl
  change X₁ = X₂ at hs
  subst hs
  intro hl
  exact StageType.ext rfl (heq_of_eq (funext fun d => hl d))

end StageType

/-! ### Limits of coherent label chains -/

namespace ExtOrd

/-- **Coherence of a label chain** along the stage sequence `c` under strict truncation
(Def. 3.1.2 at a single cell): every entry is the truncation of every later entry. -/
def IsTruncChain (c : ℕ → Ordinal.{0}) (v : ℕ → ExtOrd) : Prop :=
  ∀ ⦃i j : ℕ⦄, i ≤ j → v i = truncExt (c i) (v j)

open Classical in
/-- **The limit of a coherent label chain**: the eventual constant value if the chain is ever
not `⊤` (`IsTruncChain.eq_of_ne_top`: such a value never changes again), and `⊤` otherwise. -/
noncomputable def limitOfTruncChain (v : ℕ → ExtOrd) : ExtOrd :=
  if h : ∃ i, v i ≠ ⊤ then v h.choose else ⊤

variable {c : ℕ → Ordinal.{0}} {v : ℕ → ExtOrd}

/-- Each entry of a coherent chain satisfies the strict bound of its own stage (coherence at
`i = j` is `v i = truncExt (c i) (v i)`). -/
theorem IsTruncChain.self_bound (hv : IsTruncChain c v) (i : ℕ) :
    v i < ofOrd (c i) ∨ v i = ⊤ := by
  have h := hv (le_refl i)
  rw [h]
  exact truncExt_bound (c i) (v i)

/-- **Finite-stage stabilization at one cell**: an entry that is not `⊤` is strictly below its
stage bound, so strict truncation fixes it — every later entry equals it. -/
theorem IsTruncChain.eq_of_ne_top (hv : IsTruncChain c v) {i j : ℕ} (hij : i ≤ j)
    (hi : v i ≠ ⊤) : v j = v i := by
  have h := hv hij
  have hlt : v j < ofOrd (c i) := by
    by_contra hle
    exact hi (h.trans (truncExt_eq_top_of_ge (not_lt.mp hle)))
  rw [h, truncExt_id_of_lt hlt]

theorem limitOfTruncChain_eq_of_ne_top (hv : IsTruncChain c v) {i : ℕ} (hi : v i ≠ ⊤) :
    limitOfTruncChain v = v i := by
  have hex : ∃ j, v j ≠ ⊤ := ⟨i, hi⟩
  simp only [limitOfTruncChain, dite_eq_left hex]
  rcases le_total hex.choose i with h | h
  · exact (hv.eq_of_ne_top h hex.choose_spec).symm
  · exact hv.eq_of_ne_top h hi

/-- **The limit truncates back to every stage**: the exact reduct equation at one cell. -/
theorem IsTruncChain.truncExt_limitOfTruncChain (hc : Monotone c) (hv : IsTruncChain c v)
    (i : ℕ) : truncExt (c i) (limitOfTruncChain v) = v i := by
  by_cases hex : ∃ j, v j ≠ ⊤
  · obtain ⟨j, hj⟩ := hex
    rw [limitOfTruncChain_eq_of_ne_top hv hj]
    rcases le_total i j with hij | hji
    · exact (hv hij).symm
    · have hji_eq : v i = v j := hv.eq_of_ne_top hji hj
      have hlt : v j < ofOrd (c j) := (hv.self_bound j).resolve_right hj
      rw [hji_eq, truncExt_id_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr (hc hji)))]
  · have hall : ∀ j, v j = ⊤ := by push Not at hex; exact hex
    simp only [limitOfTruncChain, dite_eq_right hex, truncExt_top]
    exact (hall i).symm

/-- The limit label is strictly bounded at every upper bound of the stages. -/
theorem IsTruncChain.limitOfTruncChain_bound (hv : IsTruncChain c v) {δ : Ordinal.{0}}
    (hδ : ∀ i, c i ≤ δ) :
    limitOfTruncChain v < ofOrd δ ∨ limitOfTruncChain v = ⊤ := by
  by_cases hex : ∃ j, v j ≠ ⊤
  · obtain ⟨j, hj⟩ := hex
    rw [limitOfTruncChain_eq_of_ne_top hv hj]
    exact Or.inl (((hv.self_bound j).resolve_right hj).trans_le (ofOrd_le_ofOrd.mpr (hδ j)))
  · simp only [limitOfTruncChain, dite_eq_right hex]
    exact Or.inr trivial

/-- **Cofinal truncation-injectivity**: two labels strictly bounded at `δ` with equal
truncations at stages cofinal in `δ` are equal.  Finite label arithmetic, not an
inverse-limit argument. -/
theorem eq_of_forall_truncExt_eq {x y : ExtOrd} {δ : Ordinal.{0}} {c : ℕ → Ordinal.{0}}
    (hcof : ∀ γ : Ordinal.{0}, γ < δ → ∃ i, γ < c i)
    (hx : x < ofOrd δ ∨ x = ⊤) (hy : y < ofOrd δ ∨ y = ⊤)
    (h : ∀ i, truncExt (c i) x = truncExt (c i) y) : x = y := by
  have key : ∀ {z : ExtOrd}, z < ofOrd δ → ∃ i, z < ofOrd (c i) := by
    intro z hz
    rcases ExtOrd.cases z with rfl | rfl | ⟨β, rfl⟩
    · exact ⟨0, bot_lt_ofOrd _⟩
    · exact absurd hz (not_lt.mpr le_top)
    · obtain ⟨i, hi⟩ := hcof β (ofOrd_lt_ofOrd.mp hz)
      exact ⟨i, ofOrd_lt_ofOrd.mpr hi⟩
  rcases hx with hx | rfl
  · obtain ⟨i, hi⟩ := key hx
    have hxi := h i
    rw [truncExt_id_of_lt hi] at hxi
    rcases lt_or_ge y (ofOrd (c i)) with hyi | hyi
    · rwa [truncExt_id_of_lt hyi] at hxi
    · rw [truncExt_eq_top_of_ge hyi] at hxi
      exact absurd (hxi ▸ hi) not_top_lt
  · rcases hy with hy | rfl
    · obtain ⟨i, hi⟩ := key hy
      have hyi := h i
      rw [truncExt_top, truncExt_id_of_lt hi] at hyi
      exact hyi
    · rfl

end ExtOrd

/-! ### Limits of coherent chains of stage types -/

namespace StageType

variable {n : ℕ} {c : ℕ → LimitStage}

/-- A monotone sequence of limit stages, read at the underlying ordinals. -/
theorem stage_le (hc : Monotone c) {i j : ℕ} (h : i ≤ j) : (c i).1 ≤ (c j).1 := hc h

variable {p : ∀ i, S (c i).1 n} {hc : Monotone c}

/-- **Coherence of a chain of stage types under strict reduction** along the monotone limit
stages `c`: every entry is the vertical reduction of every later entry (Knight's
`S^{ι_{α,β}}`-compatibility, Def. 5.1.1 shape). -/
def IsReduceChain (hc : Monotone c) (p : ∀ i, S (c i).1 n) : Prop :=
  ∀ ⦃i j : ℕ⦄ (h : i ≤ j), reduceType (c i).2 (stage_le hc h) (p j) = p i

/-- Reduction fixes schemes, so the schemes of a coherent chain are all equal. -/
theorem IsReduceChain.scheme_eq (hp : IsReduceChain hc p) {i j : ℕ} (h : i ≤ j) :
    (p j).scheme = (p i).scheme :=
  congrArg StageType.scheme (hp h)

/-- A cell of the base entry, transported to stage `i` of the chain. -/
noncomputable def IsReduceChain.cell (hp : IsReduceChain hc p) (i : ℕ)
    (d : Cell (p 0).scheme.scheme) : Cell (p i).scheme.scheme :=
  SemScheme.castCell (hp.scheme_eq (Nat.zero_le i)).symm d

/-- The label chain of one transported cell is a coherent label chain. -/
theorem IsReduceChain.isTruncChain (hp : IsReduceChain hc p) (d : Cell (p 0).scheme.scheme) :
    ExtOrd.IsTruncChain (fun i => (c i).1) (fun i => (p i).label (hp.cell i d)) := by
  intro i j hij
  exact (label_congr (hp hij) (hp.cell j d)).symm

open Classical in
/-- A stage index past which every cell's label chain has stabilised: for each of the finitely
many cells, an index witnessing a non-`⊤` value if there is one (the chain is constant from
there on), joined over the cells. -/
noncomputable def IsReduceChain.stabIndex (hp : IsReduceChain hc p) : ℕ :=
  Finset.univ.sup fun d : Cell (p 0).scheme.scheme =>
    if h : ∃ i, (p i).label (hp.cell i d) ≠ ⊤ then h.choose else 0

/-- Past `stabIndex`, every cell's label agrees with its value at `stabIndex`. -/
theorem IsReduceChain.label_stab (hp : IsReduceChain hc p) (d : Cell (p 0).scheme.scheme)
    {j : ℕ} (hj : hp.stabIndex ≤ j) :
    (p j).label (hp.cell j d) = (p hp.stabIndex).label (hp.cell hp.stabIndex d) := by
  classical
  have hvc := hp.isTruncChain d
  by_cases hex : ∃ i, (p i).label (hp.cell i d) ≠ ⊤
  · have hle : hex.choose ≤ hp.stabIndex := by
      refine le_trans ?_ (Finset.le_sup (f := fun d : Cell (p 0).scheme.scheme =>
        if h : ∃ i, (p i).label (hp.cell i d) ≠ ⊤ then h.choose else 0) (Finset.mem_univ d))
      rw [dite_eq_left hex]
    have h1 := hvc.eq_of_ne_top hle hex.choose_spec
    have h2 := hvc.eq_of_ne_top (hle.trans hj) hex.choose_spec
    exact h2.trans h1.symm
  · push Not at hex
    rw [hex j, hex hp.stabIndex]

/-- **Finite-stage stabilization**: past `stabIndex`, the chain is literally constant modulo
stage weakening. -/
theorem IsReduceChain.eq_castLE_stab (hp : IsReduceChain hc p) {j : ℕ}
    (hj : hp.stabIndex ≤ j) :
    p j = castLE (stage_le hc hj) (p hp.stabIndex) := by
  refine ext_of_scheme_label (hp.scheme_eq hj) fun d => ?_
  exact hp.label_stab (SemScheme.castCell (hp.scheme_eq (Nat.zero_le j)) d) hj

/-- **The limit of a coherent chain of stage types** at an upper bound `δ` of the stages: the
stabilized entry, stage-weakened to `δ`.  Its scheme, labels and — decisively — its
`RespectsSemantics` proof are **literally** those of the sufficiently high stage
`p stabIndex` (`limitOfChain_scheme`, `limitOfChain_label` are `rfl`): respect is inherited
by finite-stage stabilization, and the #46 stop condition does not fire. -/
noncomputable def limitOfChain (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) : S δ.1 n :=
  castLE (hδ hp.stabIndex) (p hp.stabIndex)

theorem limitOfChain_def (hp : IsReduceChain hc p) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    limitOfChain hp δ hδ = castLE (hδ hp.stabIndex) (p hp.stabIndex) := rfl

@[simp] theorem limitOfChain_scheme (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) : (limitOfChain hp δ hδ).scheme = (p hp.stabIndex).scheme := rfl

@[simp] theorem limitOfChain_label (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (d : Cell (p hp.stabIndex).scheme.scheme) :
    (limitOfChain hp δ hδ).label d = (p hp.stabIndex).label d := rfl

/-- **Lower reductions of the limit equal the chain entries** — the acceptance equation
("reductions equal stages"). -/
theorem reduceType_limitOfChain (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) :
    reduceType (c i).2 (hδ i) (limitOfChain hp δ hδ) = p i := by
  rcases le_total i hp.stabIndex with hii | hii
  · calc reduceType (c i).2 (hδ i) (limitOfChain hp δ hδ)
        = reduceType (c i).2 (stage_le hc hii) (p hp.stabIndex) := rfl
      _ = p i := hp hii
  · rw [hp.eq_castLE_stab hii, limitOfChain_def]
    exact reduceType_castLE (c i).2 (stage_le hc hii) (hδ hp.stabIndex) (hδ i)
      (p hp.stabIndex)

/-- The limit's scheme equals the scheme of every chain entry. -/
theorem limitOfChain_scheme_eq (hp : IsReduceChain hc p) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) : (limitOfChain hp δ hδ).scheme = (p i).scheme :=
  congrArg StageType.scheme (reduceType_limitOfChain hp δ hδ i)

/-- A stage of the sequence past which strict truncation fixes every label of a stage-`δ`
type: finitely many cells, and cofinality supplies a stage above each non-`⊤` label. -/
theorem exists_truncExt_label_id (hc : Monotone c) {δ : LimitStage}
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) (q : S δ.1 n) :
    ∃ i₀ : ℕ, ∀ d : Cell q.scheme.scheme, truncExt (c i₀).1 (q.label d) = q.label d := by
  classical
  choose g hg using fun d : Cell q.scheme.scheme =>
    show ∃ i, q.label d = ⊤ ∨ q.label d < ofOrd (c i).1 from by
      rcases q.label_bound d with hlt | htop
      · rcases ExtOrd.cases (q.label d) with hbot | htop' | ⟨β, hβ⟩
        · exact ⟨0, Or.inr (by rw [hbot]; exact bot_lt_ofOrd _)⟩
        · exact ⟨0, Or.inl htop'⟩
        · obtain ⟨i, hi⟩ := hcof β (by rw [hβ] at hlt; exact ofOrd_lt_ofOrd.mp hlt)
          exact ⟨i, Or.inr (by rw [hβ]; exact ofOrd_lt_ofOrd.mpr hi)⟩
      · exact ⟨0, Or.inl htop⟩
  refine ⟨Finset.univ.sup g, fun d => ?_⟩
  rcases hg d with htop | hlt
  · rw [htop, truncExt_top]
  · exact truncExt_id_of_lt (hlt.trans_le (ofOrd_le_ofOrd.mpr
      (stage_le hc (Finset.le_sup (Finset.mem_univ d)))))

/-- **Cofinal-reduction injectivity**: two stage-`δ` types with equal reductions at a chain of
stages cofinal in `δ` are equal (schemes are fixed by reduction; labels by
`ExtOrd.eq_of_forall_truncExt_eq`).  This makes the limit canonical under cofinality.  It is
finite label arithmetic — in particular *not* Knight's uniqueness of expansions (Lemma 5.5.2),
which stays avoided. -/
theorem eq_of_forall_reduceType_eq {δ : LimitStage} {q₁ q₂ : S δ.1 n}
    (hδ : ∀ i, c i ≤ δ) (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1)
    (h : ∀ i, reduceType (c i).2 (hδ i) q₁ = reduceType (c i).2 (hδ i) q₂) : q₁ = q₂ := by
  have hs0 := congrArg StageType.scheme (h 0)
  have hs : q₁.scheme = q₂.scheme := hs0
  refine ext_of_scheme_label hs fun d => ?_
  refine ExtOrd.eq_of_forall_truncExt_eq (c := fun i => (c i).1) hcof (q₁.label_bound d)
    (q₂.label_bound (SemScheme.castCell hs d)) fun i => ?_
  have hli := label_congr (h i) d
  exact hli

end StageType

/-! ### Limits of coherent fixed-carrier chains of realizations -/

namespace KnightRealization

variable {M : Type w} {c : ℕ → LimitStage} {hc : Monotone c}

/-- **A coherent fixed-carrier chain of realizations** under literal reduct equations: every
entry is the reduct of every later entry, on one carrier `M`.  This is the shape every chain
of certified links normalizes to (`prolongsToIn_isModelClass_iff_on`, via `IsModel.map`). -/
def IsReductChain (hc : Monotone c) (R : ∀ i, KnightRealization (c i) M) : Prop :=
  ∀ ⦃i j : ℕ⦄ (h : i ≤ j), (R j).reduct (hc h) = R i

variable {R : ∀ i, KnightRealization (c i) M}

theorem IsReductChain.eval_eq (hR : IsReductChain hc R) {i j : ℕ} (h : i ≤ j) {n : ℕ}
    (t : Fin n ↪ M) :
    (R i).eval t = ((R j).eval t).map (reduceType (c i).2 (StageType.stage_le hc h)) := by
  rw [← hR h]; rfl

/-- Definedness is constant along a coherent chain. -/
theorem IsReductChain.exists_eval_eq_some_iff (hR : IsReductChain hc R) {n : ℕ}
    (t : Fin n ↪ M) (i j : ℕ) :
    (∃ q, (R i).eval t = some q) ↔ (∃ q, (R j).eval t = some q) := by
  have key : ∀ {a b : ℕ}, a ≤ b → (∃ q, (R b).eval t = some q) →
      ∃ q, (R a).eval t = some q := by
    intro a b hab h
    obtain ⟨q, hq⟩ := h
    exact ⟨reduceType (c a).2 (StageType.stage_le hc hab) q,
      by rw [hR.eval_eq hab t, hq]; rfl⟩
  have key2 : ∀ {a b : ℕ}, a ≤ b → (∃ q, (R a).eval t = some q) →
      ∃ q, (R b).eval t = some q := by
    intro a b hab h
    obtain ⟨q, hq⟩ := h
    have heq := hR.eval_eq hab t
    rw [hq] at heq
    cases hcase : (R b).eval t with
    | none => rw [hcase] at heq; exact absurd heq (Option.some_ne_none q)
    | some r => exact ⟨r, rfl⟩
  rcases le_total i j with h | h
  · exact ⟨key2 h, key h⟩
  · exact ⟨key h, key2 h⟩

theorem IsReductChain.forall_exists_of_eval_eq_some (hR : IsReductChain hc R) {n : ℕ}
    {t : Fin n ↪ M} {i : ℕ} {q : S (c i).1 n} (hq : (R i).eval t = some q) :
    ∀ j, ∃ q', (R j).eval t = some q' :=
  fun j => (hR.exists_eval_eq_some_iff t i j).mp ⟨q, hq⟩

/-- The stage-type chain of one everywhere-defined tuple is a coherent chain. -/
theorem IsReductChain.isReduceChain_choose (hR : IsReductChain hc R) {n : ℕ}
    {t : Fin n ↪ M} (ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    StageType.IsReduceChain hc fun i => (ht i).choose := by
  intro i j hij
  have h := hR.eval_eq hij t
  rw [(ht i).choose_spec, (ht j).choose_spec, Option.map_some] at h
  exact (Option.some_inj.mp h).symm

open Classical in
/-- **The limit of a coherent fixed-carrier chain of realizations**: on each tuple, `none` if
the chain is (equivalently: anywhere) undefined there, else the limit of the stage-type chain
of its labels (`StageType.limitOfChain`). -/
noncomputable def limitOfChain (hc : Monotone c) (R : ∀ i, KnightRealization (c i) M)
    (hR : IsReductChain hc R) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    KnightRealization δ M where
  eval {n} t :=
    if ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q then
      some (StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ)
    else none

theorem limitOfChain_eval_pos (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) {n : ℕ} {t : Fin n ↪ M}
    (ht : ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    (limitOfChain hc R hR δ hδ).eval t
      = some (StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ) :=
  dite_eq_left ht

theorem limitOfChain_eval_neg (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) {n : ℕ} {t : Fin n ↪ M}
    (ht : ¬ ∀ i, ∃ q : S (c i).1 n, (R i).eval t = some q) :
    (limitOfChain hc R hR δ hδ).eval t = none :=
  dite_eq_right ht

/-- **Lower reducts of the limit equal the chain entries literally** — the acceptance test of
the probe ("the union is a model; reductions equal stages", equation half). -/
theorem reduct_limitOfChain (hR : IsReductChain hc R) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (i : ℕ) :
    (limitOfChain hc R hR δ hδ).reduct (hδ i) = R i := by
  refine Realization.ext fun {n} t => ?_
  rw [Realization.reduct_eval]
  by_cases ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q
  · rw [limitOfChain_eval_pos hR δ hδ ht, (ht i).choose_spec]
    exact congrArg some (StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i)
  · rw [limitOfChain_eval_neg hR δ hδ ht]
    push Not at ht
    obtain ⟨j, hj⟩ := ht
    cases hcase : (R i).eval t with
    | none => rfl
    | some q =>
      exact absurd ((hR.exists_eval_eq_some_iff t i j).mp ⟨q, hcase⟩) (not_exists.mpr hj)

/-- Elimination for a label of the limit: the tuple is everywhere defined and the label is the
stage-type limit of its chain. -/
theorem IsReductChain.exists_eq_limit (hR : IsReductChain hc R) {δ : LimitStage}
    {hδ : ∀ i, c i ≤ δ} {n : ℕ} {t : Fin n ↪ M} {p : S δ.1 n}
    (hp' : (limitOfChain hc R hR δ hδ).eval t = some p) :
    ∃ ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q,
      p = StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ := by
  by_cases ht : ∀ j, ∃ q : S (c j).1 n, (R j).eval t = some q
  · rw [limitOfChain_eval_pos hR δ hδ ht] at hp'
    exact ⟨ht, (Option.some_inj.mp hp').symm⟩
  · rw [limitOfChain_eval_neg hR δ hδ ht] at hp'
    exact absurd hp'.symm (Option.some_ne_none p)

/-! ### Def. 3.2.1 at the limit, clause by clause -/

/-- **Exact parent consistency passes to the limit** (clause (2)): on a visible face the two
labels have equal reductions at every stage — the chain's consistency plus
`typeMap_reduceType_comm` — hence are equal by cofinal-reduction injectivity; on an invisible
face both sides are undefined (visibility reads the scheme, which the whole chain shares). -/
theorem IsReductChain.isExactParentConsistent_limit (hR : IsReductChain hc R)
    (hcons : ∀ i, (R i).IsExactParentConsistent) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ)
    (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) :
    (limitOfChain hc R hR δ hδ).IsExactParentConsistent := by
  intro m n t q f hq
  obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hq
  set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
  change (limitOfChain hc R hR δ hδ).eval (f.trans t) = typeMap f L
  by_cases hvis : Finset.univ.image f ∈ L.scheme.scheme.plan
  · -- the face is visible at every stage
    have hvis_j : ∀ j, Finset.univ.image f ∈ ((ht j).choose).scheme.scheme.plan := fun j =>
      StageType.limitOfChain_scheme_eq (hR.isReduceChain_choose ht) δ hδ j ▸ hvis
    have htf : ∀ j, ∃ q' : S (c j).1 m, (R j).eval (f.trans t) = some q' := by
      intro j
      refine ⟨((ht j).choose).restrictFace f (hvis_j j), ?_⟩
      rw [hcons j t _ f (ht j).choose_spec]
      exact typeMap_eq_some f _ (hvis_j j)
    rw [limitOfChain_eval_pos hR δ hδ htf, typeMap_eq_some f L hvis]
    refine congrArg some (StageType.eq_of_forall_reduceType_eq hδ hcof fun i => ?_)
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose htf) δ hδ i]
    -- compute the reduction of the restriction through `typeMap_reduceType_comm`
    have h1 := typeMap_reduceType_comm (c i).2 (hδ i) f L
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i,
      typeMap_eq_some f L hvis, Option.map_some] at h1
    have h4 : (htf i).choose = ((ht i).choose).restrictFace f (hvis_j i) := by
      have hcomb := ((htf i).choose_spec).symm.trans (hcons i t _ f (ht i).choose_spec)
      exact Option.some_inj.mp (hcomb.trans (typeMap_eq_some f _ (hvis_j i)))
    rw [h4]
    exact Option.some_inj.mp ((typeMap_eq_some f _ (hvis_j i)).symm.trans h1)
  · -- the face is invisible at every stage
    rw [typeMap_eq_none f L hvis]
    refine limitOfChain_eval_neg hR δ hδ fun hall => ?_
    obtain ⟨q0, hq0⟩ := hall 0
    have h0 := hcons 0 t _ f (ht 0).choose_spec
    rw [hq0] at h0
    have hvis0 : Finset.univ.image f ∈ ((ht 0).choose).scheme.scheme.plan := by
      by_contra hno
      exact Option.some_ne_none q0 (h0.trans (typeMap_eq_none f _ hno))
    exact hvis
      ((StageType.limitOfChain_scheme_eq (hR.isReduceChain_choose ht) δ hδ 0).symm ▸ hvis0)

/-- **Initial-segment covering passes to the limit** (clause (3)): the covering witness of any
one stage is everywhere defined, hence defined at the limit. -/
theorem IsReductChain.isInitialSegmentCovering_limit (hR : IsReductChain hc R)
    (hcov : (R 0).IsInitialSegmentCovering) (δ : LimitStage) (hδ : ∀ i, c i ≤ δ) :
    (limitOfChain hc R hR δ hδ).IsInitialSegmentCovering := by
  intro n t
  obtain ⟨k, s, hst, hsome⟩ := hcov t
  obtain ⟨q, hq⟩ := Option.isSome_iff_exists.mp hsome
  refine ⟨k, s, hst, ?_⟩
  rw [limitOfChain_eval_pos hR δ hδ (hR.forall_exists_of_eval_eq_some hq)]
  rfl

/-- **Realized families lift to the limit**: a witness for the tuple `t` at one stage `i`
of the chain is everywhere defined; the limit label of the extended tuple reduces at stage `i`
to the stage-`i` witness, so any family closed under "reduction lands in `U`" is realized at
the limit.  The coface condition is exact parent consistency of the limit. -/
theorem IsReductChain.realizesSome_limit (hR : IsReductChain hc R) {δ : LimitStage}
    {hδ : ∀ i, c i ≤ δ}
    (hcons : (limitOfChain hc R hR δ hδ).IsExactParentConsistent)
    {n : ℕ} {t : Fin n ↪ M} {p : S δ.1 n}
    (hpt : (limitOfChain hc R hR δ hδ).eval t = some p) (i : ℕ)
    {U : Set (S (c i).1 (n + 1))} {U' : Set (S δ.1 (n + 1))}
    (hU : ∀ q' : S δ.1 (n + 1), reduceType (c i).2 (hδ i) q' ∈ U → q' ∈ U')
    (h : (R i).RealizesSome t (reduceType (c i).2 (hδ i) p) U) :
    RealizesSome (limitOfChain hc R hR δ hδ) t p U' := by
  obtain ⟨y, hy, q, hqU, hqc, hq⟩ := h
  have hts : ∀ j, ∃ q', (R j).eval (snoc t y hy) = some q' :=
    hR.forall_exists_of_eval_eq_some hq
  have hq' : (limitOfChain hc R hR δ hδ).eval (snoc t y hy)
      = some (StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ) :=
    limitOfChain_eval_pos hR δ hδ hts
  have hred : reduceType (c i).2 (hδ i)
      (StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ) = q := by
    rw [StageType.reduceType_limitOfChain (hR.isReduceChain_choose hts) δ hδ i]
    exact Option.some_inj.mp ((hts i).choose_spec.symm.trans hq)
  refine ⟨y, hy, StageType.limitOfChain (hR.isReduceChain_choose hts) δ hδ,
    hU _ (by rw [hred]; exact hqU), ?_, hq'⟩
  exact isCoface_of_consistent hcons hpt hq'

/-- **Modelhood passes to the limit of a coherent chain of models** whose stages are cofinal
in `δ`: every clause of Def. 3.2.1 is a bounded request — one tuple, finitely many cells, at
most one ordinal parameter — served by choosing a sufficiently high stage of the chain and
transporting its witness up.  Uniformity and dominance pick a stage above `γ` (cofinality);
the `−∞`-pattern picks a stage fixing every label of the source type
(`exists_truncExt_label_id`) so the pattern source transfers verbatim, and reduction
preserves and reflects `⊥` (`truncExt_eq_bot_iff`); generalised saturation is scheme-only and
uses stage `0`. -/
theorem IsModel.limitOfChain (hc : Monotone c) {R : ∀ i, KnightRealization (c i) M}
    (hR : IsReductChain hc R) (hmod : ∀ i, (R i).IsModel) (δ : LimitStage)
    (hδ : ∀ i, c i ≤ δ) (hcof : ∀ γ : Ordinal.{0}, γ < δ.1 → ∃ i, γ < (c i).1) :
    IsModel (KnightRealization.limitOfChain hc R hR δ hδ) := by
  have hcons : (KnightRealization.limitOfChain hc R hR δ hδ).IsExactParentConsistent :=
    hR.isExactParentConsistent_limit (fun i => (hmod i).consistent) δ hδ hcof
  refine ⟨(hmod 0).nonempty, hcons,
    hR.isInitialSegmentCovering_limit (hmod 0).covering δ hδ, ?_, ?_, ?_, ?_⟩
  · -- (4)(a)(i) generalised saturation: scheme-only request, served at stage 0
    intro n t p hp' D hD
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ 0
    have heval : (R 0).eval t = some (reduceType (c 0).2 (hδ 0) L) := by
      rw [hred]; exact (ht 0).choose_spec
    have hD0 : ExtendsDomain (reduceType (c 0).2 (hδ 0) L) D := ⟨hD.visible, hD.restrict⟩
    exact hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) 0
      (fun q' hq' => hq') ((hmod 0).genSat t _ heval D hD0)
  · -- (4)(a)(ii) prescribed `−∞`-pattern: served at a label-fixing stage
    intro n t p hp' D hD q' hq' hext
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₀, hi₀⟩ := StageType.exists_truncExt_label_id hc hcof L
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₀
    have heval : (R i₀).eval t = some (reduceType (c i₀).2 (hδ i₀) L) := by
      rw [hred]; exact (ht i₀).choose_spec
    have hD0 : ExtendsDomain (reduceType (c i₀).2 (hδ i₀) L) D := ⟨hD.visible, hD.restrict⟩
    have hext0 : ∀ d, q' (hD0.cellOf d) = (reduceType (c i₀).2 (hδ i₀) L).label d := by
      intro d
      change q' (hD0.cellOf d) = truncExt (c i₀).1 (L.label d)
      rw [hi₀ d]
      exact hext d
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₀ ?_
      ((hmod i₀).bottomPattern t _ heval D hD0 q' hq' hext0)
    rintro q'' ⟨hsch, hpat⟩
    refine ⟨hsch, fun Θ => ?_⟩
    exact truncExt_eq_bot_iff.symm.trans (hpat Θ)
  · -- (4)(b) uniformity: served at a stage above `γ`, where the band `[γ, γ+ω)` is fixed
    intro n t p hp' γ hγ hγδ
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₁, hi₁⟩ := hcof γ hγδ
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₁
    have heval : (R i₁).eval t = some (reduceType (c i₁).2 (hδ i₁) L) := by
      rw [hred]; exact (ht i₁).choose_spec
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₁ ?_
      ((hmod i₁).uniformity t _ heval γ hγ hi₁)
    rintro q'' ⟨Sig, h1, h2⟩
    have h1' : ofOrd γ ≤ truncExt (c i₁).1 (q''.label Sig) := h1
    have h2' : truncExt (c i₁).1 (q''.label Sig) < ofOrd (γ + Ordinal.omega0) := h2
    have hne : truncExt (c i₁).1 (q''.label Sig) ≠ ⊤ := ne_top_of_lt h2'
    have hlt : q''.label Sig < ofOrd (c i₁).1 := by
      by_contra hle
      exact hne (truncExt_eq_top_of_ge (not_lt.mp hle))
    rw [truncExt_id_of_lt hlt] at h1' h2'
    exact ⟨Sig, h1', h2'⟩
  · -- (4)(c) high-grade dominance: served at a stage above `γ`; truncation only raises labels
    intro n t p hp' γ hγδ
    obtain ⟨ht, rfl⟩ := hR.exists_eq_limit hp'
    set L := StageType.limitOfChain (hR.isReduceChain_choose ht) δ hδ with hLdef
    obtain ⟨i₁, hi₁⟩ := hcof γ hγδ
    have hred := StageType.reduceType_limitOfChain (hR.isReduceChain_choose ht) δ hδ i₁
    have heval : (R i₁).eval t = some (reduceType (c i₁).2 (hδ i₁) L) := by
      rw [hred]; exact (ht i₁).choose_spec
    refine hR.realizesSome_limit hcons (limitOfChain_eval_pos hR δ hδ ht) i₁ ?_
      ((hmod i₁).highGradeDominance t _ heval γ hi₁)
    rintro q'' ⟨Sig, hg, hl⟩
    refine ⟨Sig, hg, ?_⟩
    have hl' : ofOrd γ < truncExt (c i₁).1 (q''.label Sig) := hl
    rcases lt_or_ge (q''.label Sig) (ofOrd (c i₁).1) with hlt | hge
    · rwa [truncExt_id_of_lt hlt] at hl'
    · exact lt_of_lt_of_le (ofOrd_lt_ofOrd.mpr hi₁) hge

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.OneBlockComparison
section _Consolidated_004

/-! # Logical comparison from one-block receiving

A common labelled chart at `blockStage (ω * η)` gives back-and-forth equivalence
through `η`, and hence agreement on sentences of quantifier rank at most `η`.
A finite cover costs one block per added point. No terminal classification,
stopping-rank boundedness, or descriptive thinness result is used here.

The old `OneBlockReadback` module reexports this API together with its historical
rank applications. All moved theorem statements and proofs are unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower FirstOrder Language Structure KnightRealization Cardinal

universe w u v u'

/-! ## Common charts: reduction and symmetry -/

theorem HasCommonChart.reduct {α β : LimitStage} (h : β ≤ α) {M N : Type w}
    {R : KnightRealization α M} {R' : KnightRealization α N} {n : ℕ} {a : Fin n → M}
    {b : Fin n → N} (hc : HasCommonChart R R' a b) :
    HasCommonChart (R.reduct h) (R'.reduct h) a b := by
  obtain ⟨m, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨m, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem HasCommonChart.symm {α : LimitStage} {M N : Type w} {R : KnightRealization α M}
    {R' : KnightRealization α N} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (hc : HasCommonChart R R' a b) : HasCommonChart R' R b a := by
  obtain ⟨m, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨m, tb, ta, σ, p, htb, hta, hb, ha⟩

/-! ## Extending an embedding of coordinates by one coordinate -/

/-- A one-coordinate extension of a coordinate embedding, transported to a tuple, is the
one-point extension of the transported tuple. -/
theorem snoc_trans {M : Type w} {n m : ℕ} (f : Fin n ↪ Fin m) (c : Fin m) (hc : c ∉ Set.range f)
    (u : Fin m ↪ M) :
    (snoc f c hc).trans u =
      snoc (f.trans u) (u c) (by rintro ⟨i, hi⟩; exact hc ⟨i, u.injective hi⟩) := by
  ext i
  induction i using Fin.lastCases with
  | last => simp [Function.Embedding.trans_apply]
  | cast j => simp [Function.Embedding.trans_apply]

/-! ## The multi-point transfer: one block per point -/

/-- **Transfer of a labelled cover, one block per point.**  At `blockStage (β + r)`, with a
labelled tuple `u` of type `Q` whose coordinate face `f` is labelled `p` and matched by `tb` on
the other side, `r` applications of OBR along a saturated visible chain of `Q`'s plan produce a
tuple `ub` over `tb` whose reduction to `blockStage β` is that of `Q`. -/
theorem transfer_of_obr (h : OneBlockReadback.{w}) (β : Ordinal.{0}) (r : ℕ) :
    ∀ {M N : Type w} (W : KnightRealization (blockStage (β + r)) M)
      (W' : KnightRealization (blockStage (β + r)) N), W.IsModel → W'.IsModel →
      ∀ {n m : ℕ} (u : Fin m ↪ M) (Q : S (blockStage (β + r)).1 m), W.eval u = some Q →
        ∀ (f : Fin n ↪ Fin m), n + r = m →
          ∀ (tb : Fin n ↪ N) (p : S (blockStage (β + r)).1 n),
            W.eval (f.trans u) = some p → W'.eval tb = some p →
            ∃ (ub : Fin m ↪ N) (Q' : S (blockStage (β + r)).1 m), f.trans ub = tb ∧
              W'.eval ub = some Q' ∧
              reduceType (blockStage β).2 (blockStage_mono le_self_add) Q' =
                reduceType (blockStage β).2 (blockStage_mono le_self_add) Q := by
  induction r with
  | zero =>
    intro M N W W' hW hW' n m u Q hu f hcard tb p hta htb
    subst hcard
    have hbij : Function.Bijective f := Finite.injective_iff_bijective.mp f.injective
    let e : Fin n ≃ Fin (n + 0) := Equiv.ofBijective f hbij
    let g : Fin (n + 0) ↪ Fin n := e.symm.toEmbedding
    have hfg : f.trans g = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.symm_apply_apply i
    have hgf : g.trans f = Function.Embedding.refl _ :=
      Function.Embedding.ext fun i => e.apply_symm_apply i
    refine ⟨g.trans tb, Q, ?_, ?_, rfl⟩
    · rw [← Function.Embedding.trans_assoc, hfg, Function.Embedding.refl_trans]
    · have h1 := hW'.consistent tb p g htb
      have h2 : typeMap f Q = some p := by
        have := hW.consistent u Q f hu
        rw [hta] at this
        exact this.symm
      rw [h1]
      change typeMap g p = some Q
      rw [typeMap_trans g f Q p h2, hgf, typeMap_refl]
  | succ r ih =>
    intro M N W W' hW hW' n m u Q hu f hcard tb p hta htb
    -- the visible face of `f` and a one-coordinate visible superface
    have hp : typeMap f Q = some p := by
      have := hW.consistent u Q f hu
      rw [hta] at this
      exact this.symm
    have hvis : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
      (typeMap_isSome_iff f Q).mp (by rw [hp]; rfl)
    have hcardF : (Finset.univ.image f).card = n := by
      rw [Finset.card_image_of_injective _ f.injective, Finset.card_univ, Fintype.card_fin]
    have hne : Finset.univ.image f ≠ (Finset.univ : Finset (Fin m)) := by
      intro heq
      rw [heq, Finset.card_univ, Fintype.card_fin] at hcardF
      omega
    obtain ⟨C, hC, hsub, hcardC⟩ :=
      Q.scheme.scheme.isPlan.exists_visible_card_succ_superface hvis hne
    obtain ⟨c, hcC, hcF⟩ := Finset.exists_of_ssubset hsub
    have hcf : c ∉ Set.range f := by
      rintro ⟨i, rfl⟩
      exact hcF (Finset.mem_image_of_mem f (Finset.mem_univ i))
    have himage : Finset.univ.image (snoc f c hcf) = C := by
      apply Finset.eq_of_subset_of_card_le
      · intro x hx
        obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
        induction i using Fin.lastCases with
        | last => rw [snoc_apply_last]; exact hcC
        | cast j =>
          rw [snoc_apply_castSucc]
          exact hsub.subset (Finset.mem_image_of_mem f (Finset.mem_univ j))
      · rw [hcardC, hcardF, Finset.card_image_of_injective _ (snoc f c hcf).injective,
          Finset.card_univ, Fintype.card_fin]
    have hvis' : (typeMap (snoc f c hcf) Q).isSome :=
      (typeMap_isSome_iff _ Q).mpr (himage ▸ hC)
    obtain ⟨p', hp'⟩ := Option.isSome_iff_exists.mp hvis'
    have hc' : u c ∉ Set.range (f.trans u) := by
      rintro ⟨i, hi⟩
      exact hcf ⟨i, u.injective hi⟩
    have hta' : W.eval (snoc (f.trans u) (u c) hc') = some p' := by
      rw [← snoc_trans f c hcf u]
      have := hW.consistent u Q (snoc f c hcf) hu
      rw [this]
      exact hp'
    -- OBR at block `β + r`
    have hδ : blockStage (β + ↑(r + 1)) = blockStage (β + ↑r + 1) := by
      rw [Nat.cast_succ, add_assoc]
    have hγ : blockStage (β + ↑r) ≤ blockStage (β + ↑(r + 1)) :=
      blockStage_mono (by rw [Nat.cast_succ, ← add_assoc]; exact le_self_add)
    obtain ⟨y', hy', q', hq', hred⟩ :=
      h.at (β + ↑r) hδ hγ W W' hW hW' (f.trans u) tb p hta htb (u c) hc' p' hta'
    -- reduce one block and apply the induction hypothesis
    have hu₁ : (W.reduct hγ).eval u = some (reduceType (blockStage (β + ↑r)).2 hγ Q) := by
      rw [Realization.reduct_eval, hu]; rfl
    have hta₁ : (W.reduct hγ).eval ((snoc f c hcf).trans u) =
        some (reduceType (blockStage (β + ↑r)).2 hγ p') := by
      rw [snoc_trans, Realization.reduct_eval, hta']; rfl
    have htb₁ : (W'.reduct hγ).eval (snoc tb y' hy') =
        some (reduceType (blockStage (β + ↑r)).2 hγ p') := by
      rw [Realization.reduct_eval, hq', ← hred]; rfl
    obtain ⟨ub, Q₁', hfub, hub, hred₁⟩ := ih (W.reduct hγ) (W'.reduct hγ) (hW.reduct hγ)
      (hW'.reduct hγ) u _ hu₁ (snoc f c hcf) (by omega) (snoc tb y' hy') _ hta₁ htb₁
    rw [Realization.reduct_eval] at hub
    obtain ⟨Q', hQ', hQ'red⟩ := Option.map_eq_some_iff.mp hub
    have hQ'red' : reduceType (blockStage (β + ↑r)).2 hγ Q' = Q₁' := hQ'red
    refine ⟨ub, Q', ?_, hQ', ?_⟩
    · have hf : f = Fin.castSuccEmb.trans (snoc f c hcf) := (castSuccEmb_trans_snoc f c hcf).symm
      rw [hf, Function.Embedding.trans_assoc, hfub, castSuccEmb_trans_snoc]
    · have e1 : reduceType (blockStage β).2 (blockStage_mono le_self_add) Q' =
          reduceType (blockStage β).2 (blockStage_mono le_self_add)
            (reduceType (blockStage (β + ↑r)).2 hγ Q') :=
        (reduceType_trans _ _ _ _ Q').symm
      have e2 : reduceType (blockStage β).2 (blockStage_mono le_self_add) Q =
          reduceType (blockStage β).2 (blockStage_mono le_self_add)
            (reduceType (blockStage (β + ↑r)).2 hγ Q) :=
        (reduceType_trans _ _ _ _ Q).symm
      rw [e1, e2, hQ'red']
      exact hred₁

/-! ## Back-and-forth equivalence with the `ω · η` budget -/

/-- **The forth step at depth `η + 1`**: from a common chart at `blockStage (ω · (η + 1))`, an
arbitrary carrier element is included through a labelled cover, transferred one block per point
down to `blockStage (ω · η)`, where the induction hypothesis applies. -/
theorem forth_of_obr (h : OneBlockReadback.{w}) (η : Ordinal.{0})
    (ih : ∀ {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
      (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N), W.IsModel → W'.IsModel →
      ∀ {n : ℕ} {a : Fin n → M} {b : Fin n → N}, HasCommonChart W W' a b →
        @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
          (structureOf (W'.reduct (omegaStage_le _))) η n a b)
    {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * (η + 1))) M)
    (W' : KnightRealization (blockStage (Ordinal.omega0 * (η + 1))) N) (hW : W.IsModel)
    (hW' : W'.IsModel) {n : ℕ} {a : Fin n → M} {b : Fin n → N} (hcc : HasCommonChart W W' a b)
    (m : M) :
    ∃ m' : N, @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
      (structureOf (W'.reduct (omegaStage_le _))) η (n + 1)
      (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') := by
  have h₁ : blockStage (Ordinal.omega0 * η) ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
    blockStage_mono (mul_le_mul_right le_self_add _)
  -- a common chart at `blockStage (ω · η)` for the extended pair gives the conclusion
  have key : ∀ (m' : N), HasCommonChart (W.reduct h₁) (W'.reduct h₁)
      (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') →
      @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
        (structureOf (W'.reduct (omegaStage_le _))) η (n + 1)
        (Fin.snoc (α := fun _ => M) a m) (Fin.snoc (α := fun _ => N) b m') := by
    intro m' hc
    have := ih (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) hc
    rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hcc
  by_cases hmem : m ∈ Set.range ta
  · -- a repeated point of the container
    obtain ⟨j₀, hj₀⟩ := hmem
    refine ⟨tb j₀, key (tb j₀) ?_⟩
    refine (HasCommonChart.reduct h₁ ⟨k, ta, tb, Fin.snoc (α := fun _ => Fin k) σ j₀, p, hta, htb,
      ?_, ?_⟩)
    · funext i
      induction i using Fin.lastCases with
      | last => simp [hj₀]
      | cast j => simp [← ha]
    · funext i
      induction i using Fin.lastCases with
      | last => simp
      | cast j => simp [← hb]
  · -- a fresh point: cover it, transfer the cover one block per point
    obtain ⟨k', s, hs, hsome⟩ := hW.covering (snoc ta m hmem)
    obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
    have hseg : (initSeg k k').trans s = ta := initSeg_trans_of_castAdd hmem hs
    set δ₂ : LimitStage := blockStage (Ordinal.omega0 * η + ↑(k' + 1)) with hδ₂
    have h₂ : δ₂ ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
      blockStage_mono (by rw [mul_add_one]; gcongr; exact (Ordinal.natCast_lt_omega0 _).le)
    have hu₂ : (W.reduct h₂).eval s = some (reduceType δ₂.2 h₂ P) := by
      rw [Realization.reduct_eval, hP]; rfl
    have hta₂ : (W.reduct h₂).eval ((initSeg k k').trans s) = some (reduceType δ₂.2 h₂ p) := by
      rw [hseg, Realization.reduct_eval, hta]; rfl
    have htb₂ : (W'.reduct h₂).eval tb = some (reduceType δ₂.2 h₂ p) := by
      rw [Realization.reduct_eval, htb]; rfl
    obtain ⟨ub, Q', hfub, hub, hred⟩ := transfer_of_obr h (Ordinal.omega0 * η) (k' + 1)
      (W.reduct h₂) (W'.reduct h₂) (hW.reduct h₂) (hW'.reduct h₂) s _ hu₂ (initSeg k k')
      (by omega) tb _ hta₂ htb₂
    have h₃ : blockStage (Ordinal.omega0 * η) ≤ δ₂ := blockStage_mono le_self_add
    refine ⟨ub (newPos k k'), key _ ?_⟩
    have hcomp : (W.reduct h₂).reduct h₃ = W.reduct h₁ := Realization.reduct_reduct _ _ W
    have hcomp' : (W'.reduct h₂).reduct h₃ = W'.reduct h₁ := Realization.reduct_reduct _ _ W'
    rw [← hcomp, ← hcomp']
    refine ⟨k + 1 + k', s, ub, Fin.snoc (α := fun _ => Fin (k + 1 + k'))
      (fun i => initSeg k k' (σ i)) (newPos k k'),
      reduceType (blockStage (Ordinal.omega0 * η)).2 h₃ (reduceType δ₂.2 h₂ P), ?_, ?_, ?_, ?_⟩
    · rw [Realization.reduct_eval, hu₂]; rfl
    · rw [Realization.reduct_eval, hub, ← hred]; rfl
    · funext i
      induction i using Fin.lastCases with
      | last =>
        have := congrArg (fun t : Fin (k + 1) ↪ M => t (Fin.last k)) hs
        simp only [Function.Embedding.trans_apply, snoc_apply_last] at this
        simpa [newPos] using this
      | cast j =>
        have := congrArg (fun t : Fin k ↪ M => t (σ j)) hseg
        simp only [Function.Embedding.trans_apply] at this
        simp [this, ← ha]
    · funext i
      induction i using Fin.lastCases with
      | last => simp
      | cast j =>
        have := congrArg (fun t : Fin k ↪ N => t (σ j)) hfub
        simp only [Function.Embedding.trans_apply] at this
        simp [this, ← hb]

/-- **Back-and-forth equivalence from OBR with the `ω · η` budget**: a common chart at
`blockStage (ω · η)` gives back-and-forth equivalence through `η` in Knight's language on the
`ω`-reducts. -/
theorem bfEquiv_of_obr (h : OneBlockReadback.{w}) (η : Ordinal.{0}) :
    ∀ {M N : Type w} (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
      (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N), W.IsModel → W'.IsModel →
      ∀ {n : ℕ} {a : Fin n → M} {b : Fin n → N}, HasCommonChart W W' a b →
        @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
          (structureOf (W'.reduct (omegaStage_le _))) η n a b := by
  induction η using Ordinal.limitRecOn with
  | zero =>
    intro M N W W' hW hW' n a b hcc
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    rw [BFEquiv.zero]
    exact sameAtomicType_of_commonChart (hW.consistent_reduct _) (hW'.consistent_reduct _)
      (hcc.reduct _)
  | add_one η ih =>
    intro M N W W' hW hW' n a b hcc
    have h₁ : blockStage (Ordinal.omega0 * η) ≤ blockStage (Ordinal.omega0 * (η + 1)) :=
      blockStage_mono (mul_le_mul_right le_self_add _)
    have hlow : @BFEquiv knightLang M (structureOf (W.reduct (omegaStage_le _))) N
        (structureOf (W'.reduct (omegaStage_le _))) η n a b := by
      have := ih (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) (hcc.reduct h₁)
      rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    have hs := BFEquiv.succ (L := knightLang) (M := M) (N := N) η a b
    rw [Order.succ_eq_add_one] at hs
    refine hs.mpr ⟨hlow, fun m => forth_of_obr h η ih W W' hW hW' hcc m, fun m' => ?_⟩
    obtain ⟨m, hm⟩ := forth_of_obr h η ih W' W hW' hW hcc.symm m'
    exact ⟨m, hm.symm⟩
  | limit η hlim ih =>
    intro M N W W' hW hW' n a b hcc
    let _ : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
    let _ : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
    rw [BFEquiv.limit η hlim]
    intro β hβ
    have h₁ : blockStage (Ordinal.omega0 * β) ≤ blockStage (Ordinal.omega0 * η) :=
      blockStage_mono (mul_le_mul_right hβ.le _)
    have := ih β hβ (W.reduct h₁) (W'.reduct h₁) (hW.reduct h₁) (hW'.reduct h₁) (hcc.reduct h₁)
    rwa [Realization.reduct_reduct, Realization.reduct_reduct] at this

/-! ## Compatibility with the general formula-rank theorem -/

/-- The quantifier rank of an `L_{ω₁ω}` formula (countable branching) is a countable ordinal. -/
theorem qrank_lt_ord_aleph_one {L : Language.{u, v}} {γ : Type u'} :
    ∀ {n : ℕ} (φ : L.BoundedFormulaInf ℕ γ n), φ.qrank < (aleph 1).ord :=
  VaughtConjecture.qrank_lt_ord_aleph_one

/-! ## Sentence agreement -/

/-- **Models at `blockStage (ω · η)` agree on Knight's sentences of rank at most `η`**, on the
theory's structures of their `ω`-reducts: the empty tuples carry the same (unique) label. -/
theorem agree_sentence_of_obr (h : OneBlockReadback.{0}) {η : Ordinal.{0}} {M N : Type}
    (W : KnightRealization (blockStage (Ordinal.omega0 * η)) M)
    (W' : KnightRealization (blockStage (Ordinal.omega0 * η)) N) (hW : W.IsModel)
    (hW' : W'.IsModel) (φ : knightLang.Sentenceω) (hφ : φ.qrank ≤ η) :
    (@Sentenceω.Realize knightLang φ M (structureOf (W.reduct (omegaStage_le _))) ↔
      @Sentenceω.Realize knightLang φ N (structureOf (W'.reduct (omegaStage_le _)))) := by
  let instM : knightLang.Structure M := structureOf (W.reduct (omegaStage_le _))
  let instN : knightLang.Structure N := structureOf (W'.reduct (omegaStage_le _))
  -- the empty common chart
  obtain ⟨p, hp⟩ := exists_eval_empty_at hW
  obtain ⟨p', hp'⟩ := exists_eval_empty_at hW'
  have hcc : HasCommonChart W W' (Fin.elim0 : Fin 0 → M) (Fin.elim0 : Fin 0 → N) := by
    refine ⟨0, Function.Embedding.ofIsEmpty, Function.Embedding.ofIsEmpty, Fin.elim0, p, hp, ?_,
      funext fun i => i.elim0, funext fun i => i.elim0⟩
    rw [hp', Subsingleton.elim p' p]
  have hbf := bfEquiv_of_obr h η W W' hW hW' hcc
  have key := BFEquiv_implies_agreeQR η Fin.elim0 Fin.elim0 hbf (ι := ℕ)
    (φ.relabelFree (Empty.elim : Empty → Fin 0))
    (by rw [BoundedFormulaInf.qrank_relabelFree]; exact hφ)
  have eM : (Fin.elim0 : Fin 0 → M) ∘ (Empty.elim : Empty → Fin 0) = Empty.elim :=
    funext fun e => e.elim
  have eN : (Fin.elim0 : Fin 0 → N) ∘ (Empty.elim : Empty → Fin 0) = Empty.elim :=
    funext fun e => e.elim
  change BoundedFormulaInf.Realize (φ.relabelFree Empty.elim) Fin.elim0 Fin.elim0 ↔
    BoundedFormulaInf.Realize (φ.relabelFree Empty.elim) Fin.elim0 Fin.elim0 at key
  rw [BoundedFormulaInf.realize_relabelFree, BoundedFormulaInf.realize_relabelFree, eM, eN] at key
  exact key

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.Rank
section _Consolidated_005

/-! # Knight's stopping rank along the canonical block levels

The Knight façade of `Approximation/Rank.lean` (issue #70): the generic intrinsic
prolongability-through-a-block predicate and stopping rank, instantiated at

* the tower `knightTower` over the limit stages;
* the target class `C := IsModel` (Def. 3.2.1; `KnightRealization.IsModelClass`) — the rank
  measures **certified** prolongation through actual models (`ProlongsToIn IsModel`,
  `ProlongsToClassIn IsModel`, #111), never raw `ProlongsTo`;
* the schedule `blockStage ξ := ⟨blockLevel ξ, _⟩ : LimitStage`, the canonical block levels
  `ω + ω·ξ` of `Knight/Value.lean` (monotone — indeed strictly — by `blockLevel_strictMono`).

Reduct-closure of the target class is the strict model-reduction theorem `IsModel.reduct`
(#101/#112, `Knight/ReductModel.lean`), proved for arbitrary models, so downward closure of
`KnightRealization.ProlongsThroughBlock` is **unconditional** (`prolongsThroughBlock_mono`) —
no receipt, no selected history.

**Endpoint convention** (the `ξ = 0` sanity lemma `prolongsThroughBlock_zero_iff`,
`not_prolongsThroughBlock_zero_iff`): block `ξ` has *terminal level* `blockLevel ξ` and *failed
target* `blockLevel (ξ + 1) = blockLevel ξ + ω`; sources are models of `S^ω`, i.e. live at
`blockStage 0` (`blockStage_zero : blockStage 0 = ⟨ω, _⟩`), and
`¬ ProlongsThroughBlock R 0 ↔ NoProlongationToIn IsModel (blockStage 0 ≤ blockStage 1)` — from
`ω` to `ω + ω` (`blockStage_one_toOrdinal`) — is Knight-VC's `FailsAtAlphaOmega` at `α = ω`.

**Guard.**  `stopRank` is `sInf` of the failure set, so `sInf ∅ = 0`: it is a genuine first
failed block only under `HasFailure` (`stopRank_mem`, `prolongsThroughBlock_iff_lt_stopRank`,
`stopRank_eq_zero_iff`).  `HasFailure` is **termination** (a failure exists); the counting
kernel additionally needs `stopRank R < ω₁` (totality).  That every model of `S^ω` has a
countable failure — both facts — is the theorem of the history / linked-stop layer (#30/#31),
not assumed here.
`stopLevel R := blockLevel (stopRank R)` is the *terminal* level of the stopping block
(TERMINOLOGY: stopping index / stopping level), not the failed target.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value

universe w

namespace KnightRealization

variable {M : Type w}

/-- The model class is closed under reduction (`IsModel.reduct`, #101/#112): the reduct-closure
hypothesis of the generic layer, discharged once for Knight. -/
theorem isModelClass_reduct {δ δ' : LimitStage} (h : δ ≤ δ') {N : Type w}
    (R' : KnightRealization δ' N) (hR' : IsModelClass R') : IsModelClass (R'.reduct h) :=
  hR'.reduct h

/-! ### Prolongation through a block -/

/-- A model of `S^ω` (a realization at `blockStage 0`) **prolongs through block `ξ`**: it
prolongs, through actual models, to the failed target `blockStage (ξ + 1)` of block `ξ`
(terminal level `blockStage ξ`).  Intrinsic — defined from `ProlongsToIn IsModel`, not from a
selected history. -/
def ProlongsThroughBlock (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0}) : Prop :=
  Realization.ProlongsThroughBlock IsModelClass blockStage blockStage_mono R ξ

theorem prolongsThroughBlock_iff (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0})
    (h : blockStage 0 ≤ blockStage (ξ + 1)) :
    R.ProlongsThroughBlock ξ ↔ R.ProlongsToIn IsModelClass h := Iff.rfl

/-- **Endpoint sanity lemma**: through block `0` means certified prolongation from the terminal
level `blockStage 0` (`= ω`) to the failed target `blockStage 1` (`= ω + ω`). -/
theorem prolongsThroughBlock_zero_iff (R : KnightRealization (blockStage 0) M) :
    R.ProlongsThroughBlock 0 ↔
      R.ProlongsToIn IsModelClass (blockStage_mono (zero_le : (0 : Ordinal.{0}) ≤ 1)) :=
  Realization.prolongsThroughBlock_zero_iff R

/-- **Knight-VC's `FailsAtAlphaOmega` at `α = ω`**: failure at block `0` is no model prolongation
from `ω` to `ω + ω`. -/
theorem not_prolongsThroughBlock_zero_iff (R : KnightRealization (blockStage 0) M) :
    ¬ R.ProlongsThroughBlock 0 ↔
      R.NoProlongationToIn IsModelClass (blockStage_mono (zero_le : (0 : Ordinal.{0}) ≤ 1)) :=
  Realization.not_prolongsThroughBlock_zero_iff R

/-- **Unconditional downward closure** (reduct-closure of `IsModel` is `IsModel.reduct`). -/
theorem prolongsThroughBlock_mono {R : KnightRealization (blockStage 0) M}
    {ξ η : Ordinal.{0}} (hηξ : η ≤ ξ) (h : R.ProlongsThroughBlock ξ) :
    R.ProlongsThroughBlock η :=
  Realization.ProlongsThroughBlock.mono isModelClass_reduct hηξ h

theorem not_prolongsThroughBlock_of_le {R : KnightRealization (blockStage 0) M}
    {ξ η : Ordinal.{0}} (hηξ : η ≤ ξ) (h : ¬ R.ProlongsThroughBlock η) :
    ¬ R.ProlongsThroughBlock ξ :=
  fun h' => h (prolongsThroughBlock_mono hηξ h')

theorem IsIso.prolongsThroughBlock_iff {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e)
    (ξ : Ordinal.{0}) : R.ProlongsThroughBlock ξ ↔ R₂.ProlongsThroughBlock ξ :=
  Realization.IsIso.prolongsThroughBlock_iff hi ξ

theorem prolongsThroughBlock_iff_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) (ξ : Ordinal.{0}) :
    R.ProlongsThroughBlock ξ ↔ R₂.ProlongsThroughBlock ξ :=
  Realization.prolongsThroughBlock_iff_of_iso h ξ

/-- Prolongation through block `ξ` of an **isomorphism class of stage-`ω` realizations with
model-certified prolongation targets** (lift of the certified `ProlongsToClassIn IsModel`;
`IsModelClass` constrains the target, not the source — the quotient contains all stage-`ω`
realizations; restricting/transporting to `knightModelSetoid` and the sentence-model quotient
is #77). -/
def ProlongsThroughBlockClass (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M))
    (ξ : Ordinal.{0}) : Prop :=
  Realization.ProlongsThroughBlockClass IsModelClass blockStage blockStage_mono q ξ

@[simp]
theorem prolongsThroughBlockClass_mk (R : KnightRealization (blockStage 0) M) (ξ : Ordinal.{0}) :
    ProlongsThroughBlockClass (Quotient.mk _ R) ξ ↔ R.ProlongsThroughBlock ξ := Iff.rfl

theorem ProlongsThroughBlockClass.mono
    {q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)} {ξ η : Ordinal.{0}}
    (hηξ : η ≤ ξ) (h : ProlongsThroughBlockClass q ξ) : ProlongsThroughBlockClass q η :=
  Realization.ProlongsThroughBlockClass.mono isModelClass_reduct hηξ h

/-! ### The stopping rank -/

/-- `R` **has a failure**: some block is not prolonged through.  Totality (every model of `S^ω`
has a failure below `ω₁`) is #30/#31's theorem. -/
def HasFailure (R : KnightRealization (blockStage 0) M) : Prop :=
  Realization.HasFailure IsModelClass blockStage blockStage_mono R

/-- The **stopping rank** (stopping index) of a model of `S^ω`: the least block it does not
prolong through, `sInf {ξ | ¬ R.ProlongsThroughBlock ξ}`.  Caveat: `sInf ∅ = 0`, so without
`HasFailure` the value `0` carries no information; under `HasFailure` it is the first failed
block (`stopRank_mem`, `prolongsThroughBlock_iff_lt_stopRank`).  Its terminal level is
`stopLevel R = blockLevel (stopRank R)`; its failed target is `blockLevel (stopRank R + 1)`. -/
noncomputable def stopRank (R : KnightRealization (blockStage 0) M) : Ordinal.{0} :=
  Realization.stopRank IsModelClass blockStage blockStage_mono R

/-- The **stopping level**: the terminal level `ω + ω · stopRank R` of the stopping block (where
a terminal witness lives), not the failed target `stopLevel R + ω`. -/
noncomputable def stopLevel (R : KnightRealization (blockStage 0) M) : Ordinal.{0} :=
  blockLevel (stopRank R)

theorem stopLevel_def (R : KnightRealization (blockStage 0) M) :
    stopLevel R = Ordinal.omega0 + Ordinal.omega0 * stopRank R := rfl

theorem stopRank_le_of_not {R : KnightRealization (blockStage 0) M} {ξ : Ordinal.{0}}
    (h : ¬ R.ProlongsThroughBlock ξ) : stopRank R ≤ ξ :=
  Realization.stopRank_le_of_not h

/-- Under `HasFailure`, `R` fails at its stopping rank. -/
theorem stopRank_mem {R : KnightRealization (blockStage 0) M} (h : HasFailure R) :
    ¬ R.ProlongsThroughBlock (stopRank R) :=
  Realization.stopRank_mem h

theorem prolongsThroughBlock_of_lt_stopRank {R : KnightRealization (blockStage 0) M}
    {ξ : Ordinal.{0}} (h : ξ < stopRank R) : R.ProlongsThroughBlock ξ :=
  Realization.prolongsThroughBlock_of_lt_stopRank h

/-- **First-failure characterisation** under `HasFailure` (downward closure is unconditional). -/
theorem prolongsThroughBlock_iff_lt_stopRank {R : KnightRealization (blockStage 0) M}
    (hR : HasFailure R) (ξ : Ordinal.{0}) : R.ProlongsThroughBlock ξ ↔ ξ < stopRank R :=
  Realization.prolongsThroughBlock_iff_lt_stopRank isModelClass_reduct hR ξ

theorem not_prolongsThroughBlock_iff_stopRank_le {R : KnightRealization (blockStage 0) M}
    (hR : HasFailure R) (ξ : Ordinal.{0}) : ¬ R.ProlongsThroughBlock ξ ↔ stopRank R ≤ ξ :=
  Realization.not_prolongsThroughBlock_iff_stopRank_le isModelClass_reduct hR ξ

/-- Under `HasFailure`, rank `0` is failure at block `0`: no model prolongation from `ω` to
`ω + ω` (`FailsAtAlphaOmega`). -/
theorem stopRank_eq_zero_iff {R : KnightRealization (blockStage 0) M} (hR : HasFailure R) :
    stopRank R = 0 ↔ ¬ R.ProlongsThroughBlock 0 :=
  Realization.stopRank_eq_zero_iff hR

theorem stopRank_eq_zero_of_not_hasFailure {R : KnightRealization (blockStage 0) M}
    (h : ¬ HasFailure R) : stopRank R = 0 :=
  Realization.stopRank_eq_zero_of_not_hasFailure h

theorem HasFailure.of_stopRank_pos {R : KnightRealization (blockStage 0) M}
    (h : 0 < stopRank R) : HasFailure R :=
  Realization.HasFailure.of_stopRank_pos h

/-! ### Isomorphism invariance and the class rank -/

theorem IsIso.hasFailure_iff {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    HasFailure R ↔ HasFailure R₂ :=
  Realization.IsIso.hasFailure_iff hi

/-- **The stopping rank is an isomorphism invariant** (unconditional). -/
theorem IsIso.stopRank_eq {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} {e : M ≃ N} (hi : R.IsIso R₂ e) :
    stopRank R = stopRank R₂ :=
  Realization.IsIso.stopRank_eq hi

theorem stopRank_eq_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) :
    stopRank R = stopRank R₂ :=
  Realization.stopRank_eq_of_iso h

theorem stopLevel_eq_of_iso {N : Type w} {R : KnightRealization (blockStage 0) M}
    {R₂ : KnightRealization (blockStage 0) N} (h : Nonempty (R.Iso R₂)) :
    stopLevel R = stopLevel R₂ :=
  congrArg blockLevel (stopRank_eq_of_iso h)

/-- Termination (`HasFailure`) on isomorphism classes of stage-`ω` realizations with
model-certified prolongation targets. -/
def HasFailureClass (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)) : Prop :=
  Realization.HasFailureClass IsModelClass blockStage blockStage_mono q

@[simp]
theorem hasFailureClass_mk (R : KnightRealization (blockStage 0) M) :
    HasFailureClass (Quotient.mk _ R) ↔ HasFailure R := Iff.rfl

/-- The **stopping rank of an isomorphism class of stage-`ω` realizations with model-certified
prolongation targets** — the rank the counting kernel consumes once the `stopRank < ω₁` bound
(totality) and countable fibres are supplied (#30/#31; #77 transports the `< ω₁` theorem, not
merely `HasFailure`). -/
noncomputable def stopRankClass
    (q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)) : Ordinal.{0} :=
  Realization.stopRankClass IsModelClass blockStage blockStage_mono q

@[simp]
theorem stopRankClass_mk (R : KnightRealization (blockStage 0) M) :
    stopRankClass (Quotient.mk _ R) = stopRank R := rfl

theorem prolongsThroughBlockClass_iff_lt_stopRankClass
    {q : Quotient (Realization.isoSetoid knightTower (blockStage 0) M)} (hq : HasFailureClass q)
    (ξ : Ordinal.{0}) : ProlongsThroughBlockClass q ξ ↔ ξ < stopRankClass q :=
  Realization.prolongsThroughBlockClass_iff_lt_stopRankClass isModelClass_reduct hq ξ

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.TopWitness
section _Consolidated_006

/-! # The source `⊤`-flag and its production from certified prolongability (#47)

The forward half of the progress-or-stop branch of #47, lowered out of the rank layer so the
producer (`Knight/SelfCopyProducer.lean`, #42) can consume it without reaching `Knight/Rank`:

* `KnightRealization.SourceTopProduction` — the supplied `⊤`-flag obligation of the
  finite-block step (#42/#151), as a predicate on the source: over every labelled source
  tuple, a one-point extension carrying an `∞` cell of full grade is realized.

* `KnightRealization.sourceTopProduction_of_prolongsToIn` — certified prolongability
  produces the flag, by the three-move route: same-carrier normalization
  (`prolongsToIn_isModelClass_iff_on`), high-grade dominance of the normalized target at
  `γ = A₀` (clause (4)(c) of Def. 3.2.1), and the forcing certificate
  (`truncExt_eq_top_of_ge`) under reduction.

The contrapositive (`noProlongationToIn_of_not_sourceTopProduction`) and the stopping-rank
corollaries (`HasFailure`, `stopRank = 0`) remain in `Knight/TopProduction.lean`, which
legitimately imports the rank layer they are about.  This module imports only the
normalization layer and the reduct-of-a-model layer (the same boundary as
`Knight/EndogenousExtension.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

namespace KnightRealization

variable {A₀ : LimitStage} {M : Type w}

/-- **The `⊤`-flag production** (the FIRST unresolved producer obligation of the #146
verdict, isolated as supplied data): over every labelled source tuple, the source realizes
a one-point extension carrying an `∞` cell of full grade.  No compiled clause of
`IsModel` produces this (clauses (4)(b)/(c) bound their witnesses only from below by
ordinals `< α`, and a witness may always be proper); by the forcing certificate it cannot
be replaced by row construction on the target side.  It is exactly the block-level form of
the flag `step_highGradeDominance_topFlagged` consumes pointwise. -/
def SourceTopProduction (Rs : KnightRealization A₀ M) : Prop :=
  ∀ {k : ℕ} (e : Fin k ↪ M) (s : S A₀.1 k), Rs.eval e = some s →
    ∃ (z : M) (hz : z ∉ Set.range e) (s' : S A₀.1 (k + 1)),
      Rs.eval (snoc e z hz) = some s' ∧
      ∃ Sig : Cell s'.scheme.scheme, s'.scheme.scheme.grade Sig = k + 1 ∧
        s'.label Sig = ⊤

variable {Rs : KnightRealization A₀ M}

/-- **Certified prolongability produces the `⊤`-flag** (#47, progress branch): if `Rs`
prolongs through actual models to a strictly higher limit stage `B`, then over every
labelled source tuple the source realizes a one-point extension carrying an `∞` cell of
full grade.  Same-carrier normalization + high-grade dominance at `γ = A₀` + the forcing
certificate `truncExt_eq_top_of_ge`. -/
theorem sourceTopProduction_of_prolongsToIn {B : LimitStage} (hlt : A₀ < B)
    (hp : Rs.ProlongsToIn IsModelClass hlt.le) : Rs.SourceTopProduction := by
  -- 1. Normalize to a literal fixed-carrier reduct: an actual model on `M` itself.
  obtain ⟨R', hR', hred⟩ := (prolongsToIn_isModelClass_iff_on Rs hlt.le).mp hp
  intro k e s hs
  -- Lift the source label to a target label.
  have hs' : (R'.reduct hlt.le).eval e = some s := by rw [hred]; exact hs
  obtain ⟨p, hpe, -⟩ := eval_reduct_eq_some hlt.le hs'
  -- 2. High-grade dominance at `γ = A₀ < B` over the lifted tuple.
  obtain ⟨y, hy, q, ⟨Sig, hgrade, hlab⟩, -, hq⟩ :=
    hR'.highGradeDominance e p hpe A₀.1 hlt
  -- 3. Reduce the witness: the proper target-high label truncates to `⊤`.
  refine ⟨y, hy, reduceType A₀.2 hlt.le q, ?_, Sig, hgrade, truncExt_eq_top_of_ge hlab.le⟩
  have : (R'.reduct hlt.le).eval (snoc e y hy) = some (reduceType A₀.2 hlt.le q) := by
    rw [Realization.reduct_eval, hq]; rfl
  rwa [hred] at this

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_006
