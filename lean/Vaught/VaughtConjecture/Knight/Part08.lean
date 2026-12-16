/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Tactic.DeriveFintype
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03
public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part05
public import VaughtConjecture.Knight.Part06
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.ModelTheory.ProjectedExtension

/-!
# `VaughtConjecture.Knight.Part08`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.SameStageCalibration
section _Consolidated_001

/-! # Same-stage calibration from an attained stable marker and top-grade growth

The reviewer's assignment (2026-09-18, item 3): at the model's own stage, guard activation
cannot come from an ordinary label strictly below the cap (the marker is labelled `⊤`).  It
comes from the **stable labelling**: an attained marker `a` with ordinary label `⊤` and stable
value `α + j`, `0 < j`, together with top-grade growth, which supplies a cover with a
top-labelled full-scope cell of grade `N > j` — the cap — chosen **after** `j` and every other
offset are known.  In every coface the model realizes over that cover:

* the stable labelling is lawful on the same rows (`stableLiftRespects`), so the guard on the
  stable capped labelling reflects to the controller's row;
* the stable value of the marker is retained (`stableValue_mapCell`, along the cover and along
  the coface), and the stable values of the top-labelled grade-`N` cap and controller are at
  least `α + N > α + j` (`stable_ge_of_top`: at least `α` and `N`-visible), so the capped
  stable marker is `α + j` (`stable_guard_active`);
* the ordinary labelling reads back: the controller is labelled `⊤` (`exists_top_controller`),
  so `guarded_readback_at` transports the row's correctness to the ordinary labels, proper
  requests read exactly (`read_proper`) and, with the block-floor bound, top requests read
  literally `⊤` (`read_top_of_cutoffBound`).

**Explicit hypotheses, not asserted branches.**  The attained marker and top-grade growth are
hypotheses here: they are what the positive tight grade-defect branch supplies, and this module
does not claim them for the band-defect, zero-threshold, or bounded-top-grade branches, nor
does it use a threshold-vacuous infinity anchor.  The safe rows are supplied by the probe.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan Transform

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M}

/-! ## A top cap of high grade from top-grade growth -/

/-- **The cover with a top cap**: top-grade growth over a realized tuple supplies a realized
cover with a full-scope cell labelled `⊤` of grade above any prescribed bound; the root is a
face of the cover. -/
theorem exists_top_cap (hM : R.IsModel) (hg : R.HasTopGradeGrowth) {n : ℕ} {t : Fin n ↪ M}
    {p : S α.1 n} (hp : R.eval t = some p) (K : ℕ) :
    ∃ (m : ℕ) (u : Fin m ↪ M) (g : Fin n ↪ Fin m) (q : S α.1 m) (_hu : R.eval u = some q)
      (_hgu : g.trans u = t) (_hpq : typeMap g q = some p) (N : ℕ) (cap : Cell q.scheme.scheme),
      K < N ∧ q.scheme.scheme.cell cap = (Finset.univ, N) ∧ q.label cap = ⊤ := by
  obtain ⟨m, u, g, q, hu, hgu, hK⟩ := (hM.hasTopGradeGrowth_iff.mp hg) K t
  have hpq : typeMap g q = some p := by
    have h := hM.consistent u q g hu
    rw [hgu, hp] at h
    exact h.symm
  have hne : q.topGrades.Nonempty := by
    by_contra hno
    rw [Set.not_nonempty_iff_eq_empty] at hno
    have h0 : q.topGrade = 0 := by
      unfold StageType.topGrade
      rw [hno, csSup_empty]
      rfl
    omega
  have hmem : q.topGrade ∈ q.topGrades := Nat.sSup_mem hne q.topGrades_bddAbove
  obtain ⟨cap, hsc, hgr, hlab⟩ := hmem
  exact ⟨m, u, g, q, hu, hgu, hpq, q.topGrade, cap, hK, Prod.ext hsc hgr, hlab⟩

/-! ## Stable values of top-labelled cells of grade `N` -/

/-- The stage is its own limit part. -/
theorem limitPart_stage : limitPart α.1 = α.1 :=
  limitPart_eq_self_of_isNonSuccessor (Or.inr α.2)

/-- A proper ordinal at least `α` (a limit) and `N`-visible is at least `α + N`. -/
theorem stage_add_le_of_selfVis {γ : Ordinal.{0}} (hγ : α.1 ≤ γ) {N : ℕ}
    (hN : SelfVis N (ofOrd γ)) : α.1 + N ≤ γ := by
  rw [selfVis_ofOrd_iff] at hN
  have h1 : α.1 ≤ limitPart γ := by
    have := limitPart_mono hγ
    rwa [limitPart_stage] at this
  calc α.1 + (N : Ordinal.{0}) ≤ limitPart γ + (N : Ordinal.{0}) := add_le_add_left h1 _
    _ ≤ limitPart γ + finitePart γ := add_le_add_right (Nat.cast_le.mpr hN) _
    _ = γ := limitPart_add_finitePart γ

/-- **Stable values of top-labelled cells**: at a cell of grade `N` labelled `⊤`, the stable
value is `⊤` or a proper ordinal at least `α + N` (at least `α`, and `N`-visible by lawfulness
of the stable labelling). -/
theorem stable_ge_of_top (hM : R.IsModel) {m : ℕ} {u : Fin m ↪ M} {q : S α.1 m}
    (hu : R.eval u = some q) {Θ : Cell q.scheme.scheme} (hΘ : q.label Θ = ⊤) :
    ofOrd (α.1 + q.scheme.scheme.grade Θ) ≤ R.stableValue u q Θ := by
  have hα := le_stableValue_of_top (R := R) hu hΘ
  have hvis : SelfVis (q.scheme.scheme.grade Θ) (R.stableValue u q Θ) :=
    ((stableLiftRespects hM hu).orderly Θ).symm
  rcases ExtOrd.cases (R.stableValue u q Θ) with hb | ht | ⟨γ, hγ⟩
  · rw [hb] at hα; exact absurd hα (not_ofOrd_le_bot _)
  · rw [ht]; exact le_top
  · rw [hγ] at hα hvis ⊢
    exact ofOrd_le_ofOrd.mpr (stage_add_le_of_selfVis (ofOrd_le_ofOrd.mp hα) hvis)

/-- `α + j < α + N` for `j < N`. -/
theorem stage_add_lt {j N : ℕ} (h : j < N) : ofOrd (α.1 + j) < ofOrd (α.1 + N) :=
  ofOrd_lt_ofOrd.mpr (add_lt_add_right (Nat.cast_lt.mpr h) _)

/-! ## The controller and the stable guard in a realized coface -/

variable (hM : R.IsModel) {m : ℕ} {u : Fin m ↪ M} {q₀ : S α.1 m} (hu : R.eval u = some q₀)
  {N : ℕ} {cap : Cell q₀.scheme.scheme} (hcap : q₀.scheme.scheme.cell cap = (Finset.univ, N))
  (hcapl : q₀.label cap = ⊤)
  {y : M} {hy : y ∉ Set.range u} {Q : S α.1 (m + 1)} (hQ : R.eval (snoc u y hy) = some Q)

include hM hu hQ in
/-- A realized one-point extension is a coface (exact consistency). -/
theorem isCoface_realized : IsCoface q₀ Q := isCoface_of_consistent hM.consistent hu hQ

include hcap hcapl in
/-- **The top controller**: in a coface, availability from the top-labelled cap of grade `N`
toward the full-scope grade-`N` index gives a controller labelled `⊤`. -/
theorem exists_top_controller (hcof : IsCoface q₀ Q) :
    ∃ Θ : Cell Q.scheme.scheme, Q.scheme.scheme.cell Θ = (Finset.univ, N) ∧ Q.label Θ = ⊤ := by
  have hN : 0 < N := by
    have := q₀.scheme.scheme.grade_pos cap
    rwa [show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap] at this
  have hNm : N ≤ m := by
    have h := q₀.scheme.scheme.grade_le_card_scope cap
    rw [show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap] at h
    exact h.trans ((Finset.card_le_card (Finset.subset_univ _)).trans (Finset.card_fin _).le)
  have hmem : ((Finset.univ : Finset (Fin (m + 1))), N) ∈
      Plan.gradedPlan Q.scheme.scheme.plan := by
    refine Plan.mem_gradedPlan.mpr ⟨Q.scheme.scheme.isPlan.domain_mem, hN, ?_⟩
    rw [Finset.card_fin]
    exact hNm.trans (Nat.le_succ _)
  obtain ⟨Xi₀, hXi₀⟩ := Q.scheme.complete _ hmem
  have hg : Q.scheme.scheme.grade (mapCell hcof cap) = Q.scheme.scheme.grade Xi₀ := by
    rw [grade_mapCell hcof cap, show q₀.scheme.scheme.grade cap = N from congrArg Prod.snd hcap]
    exact (congrArg Prod.snd hXi₀).symm
  have hs : Q.scheme.scheme.scope (mapCell hcof cap) ⊆ Q.scheme.scheme.scope Xi₀ := by
    rw [show Q.scheme.scheme.scope Xi₀ = Finset.univ from congrArg Prod.fst hXi₀]
    exact Finset.subset_univ _
  obtain ⟨Θ, hΘ, hle⟩ := Q.respects.availability _ Xi₀ hs hg
  refine ⟨Θ, hΘ.trans hXi₀, ?_⟩
  rw [label_mapCell hcof cap, hcapl] at hle
  exact top_le_iff.mp hle

include hcap in
/-- The cap has grade `N`. -/
theorem grade_cap : q₀.scheme.scheme.grade cap = N := congrArg Prod.snd hcap

/-- A cell of grade at most `N` lies below a cell at `(univ, N)`. -/
theorem below_of_grade_le {Θ d : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hd : Q.scheme.scheme.grade d ≤ N) :
    GradedLe (Q.scheme.scheme.cell d) (Q.scheme.scheme.cell Θ) := by
  rw [hΘ]
  exact ⟨Finset.subset_univ _, hd⟩

include hM hu hQ in
/-- **Stable naturality along the realized coface**: the stable value of an old cell is
retained. -/
theorem stableValue_coface (hcof : IsCoface q₀ Q) (d : Cell q₀.scheme.scheme) :
    R.stableValue (snoc u y hy) Q (mapCell hcof d) = R.stableValue u q₀ d :=
  stableValue_mapCell hM.consistent hM.covering hu hQ (castSuccEmb_trans_snoc u y hy) hcof d

include hM hu hcap hcapl hQ in
/-- **Stable guard activation**: at any top-labelled controller `Θ` at `(univ, N)` of a realized
coface, the stable capped labelling satisfies the guard with the marker's offset `j < N`, for a
marker `a₀` (of grade at most `N`) whose stable value is `α + j`. -/
theorem stable_guard_active (hcof : IsCoface q₀ Q) {a₀ : Cell q₀.scheme.scheme} {j : ℕ}
    (hj : j < N) (hsa : R.stableValue u q₀ a₀ = ofOrd (α.1 + j))
    (hga : q₀.scheme.scheme.grade a₀ ≤ N) {Θ : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hΘl : Q.label Θ = ⊤) :
    Guard (D := Q.scheme.scheme.below (Q.scheme.scheme.cell Θ)) j
      ⟨mapCell hcof a₀, below_of_grade_le hΘ (by rw [grade_mapCell hcof a₀]; exact hga)⟩
      ⟨mapCell hcof cap, below_of_grade_le hΘ (by rw [grade_mapCell hcof cap, grade_cap hcap])⟩
      (fun d => min (R.stableValue (snoc u y hy) Q d.1) (R.stableValue (snoc u y hy) Q Θ)) := by
  have hsa' : R.stableValue (snoc u y hy) Q (mapCell hcof a₀) = ofOrd (α.1 + j) := by
    rw [stableValue_coface hM hu hQ hcof, hsa]
  have hcap' : Q.label (mapCell hcof cap) = ⊤ := by rw [label_mapCell hcof cap, hcapl]
  have hgc : Q.scheme.scheme.grade (mapCell hcof cap) = N := by
    rw [grade_mapCell hcof cap]; exact congrArg Prod.snd hcap
  have hgΘ : Q.scheme.scheme.grade Θ = N := congrArg Prod.snd hΘ
  have h1 : ofOrd (α.1 + j) ≤ R.stableValue (snoc u y hy) Q (mapCell hcof cap) := by
    have := stable_ge_of_top hM hQ hcap'
    rw [hgc] at this
    exact (stage_add_lt hj).le.trans this
  have h2 : ofOrd (α.1 + j) ≤ R.stableValue (snoc u y hy) Q Θ := by
    have := stable_ge_of_top hM hQ hΘl
    rw [hgΘ] at this
    exact (stage_add_lt hj).le.trans this
  refine ⟨α.1 + j, ?_, finitePart_limitPart_add_nat' limitPart_stage _⟩
  change min (min (R.stableValue (snoc u y hy) Q (mapCell hcof a₀))
    (R.stableValue (snoc u y hy) Q Θ)) (min (R.stableValue (snoc u y hy) Q (mapCell hcof cap))
    (R.stableValue (snoc u y hy) Q Θ)) = ofOrd (α.1 + j)
  rw [hsa', min_eq_left h2, min_eq_left (le_min h1 h2)]

/-! ## Readback in the ordinary labelling -/

/-- **Literal top readback**: from the cutoff lower bound at a top-labelled cap, a request with
offset `0` whose representative (the marker) is labelled `⊤` reads `⊤`. -/
theorem read_top_of_cutoffBound {D' : Type*} {grade : D' → ℕ} {Rt : FiniteReferenceData D' grade}
    {f : D' → ExtOrd} (hc : Rt.CutoffBound f) (ht : f Rt.trigger ≠ ⊥) (hcap : f Rt.cap = ⊤)
    {r : FiniteRequest D'} (hr : r ∈ Rt.requests) (h0 : r.offset = 0)
    (hmark : f (Rt.rep r.block) = ⊤) : f r.cell = ⊤ := by
  have h := hc ht r hr
  rw [hcap, hmark, h0, extVisibilityReplace_top, min_self, min_eq_left le_top] at h
  exact top_le_iff.mp h

include hM hu hcap hcapl hQ in
/-- **Same-stage readback from a safe row**: at a top-labelled controller `Θ` of a realized
coface whose row is safe for finite-value correctness and the cutoff lower bound (with the
transported marker and cap), the stable guard reflects and the ordinary labelling satisfies
both predicates uncapped. -/
theorem same_stage_readback (hcof : IsCoface q₀ Q) {a₀ : Cell q₀.scheme.scheme} {j : ℕ}
    (hj : j < N) (hsa : R.stableValue u q₀ a₀ = ofOrd (α.1 + j))
    (hga : q₀.scheme.scheme.grade a₀ ≤ N) {Θ : Cell Q.scheme.scheme}
    (hΘ : Q.scheme.scheme.cell Θ = (Finset.univ, N)) (hΘl : Q.label Θ = ⊤)
    (R' Rt : FiniteReferenceData (Q.scheme.scheme.below (Q.scheme.scheme.cell Θ))
      fun d => Q.scheme.scheme.grade d.1)
    (hsafe : Safe (D := Q.scheme.scheme.below (Q.scheme.scheme.cell Θ))
      (fun f => R'.Correct f ∧ Rt.CutoffBound f) j
      ⟨mapCell hcof a₀, below_of_grade_le hΘ (by rw [grade_mapCell hcof a₀]; exact hga)⟩
      ⟨mapCell hcof cap, below_of_grade_le hΘ (by rw [grade_mapCell hcof cap, grade_cap hcap])⟩
      (Q.scheme.rows.E Θ)) :
    R'.Correct (fun d => Q.label d.1) ∧ Rt.CutoffBound (fun d => Q.label d.1) := by
  have hΦ : ∀ f f' : Q.scheme.scheme.below (Q.scheme.scheme.cell Θ) → ExtOrd,
      TransformsTo (fun d => Q.scheme.scheme.grade d.1) f f' →
      (R'.Correct f ∧ Rt.CutoffBound f) → (R'.Correct f' ∧ Rt.CutoffBound f') :=
    fun _ _ h ⟨h1, h2⟩ => ⟨h1.transport h, h2.transport h⟩
  have h := guarded_correct_capped hΦ Q.respects (stableLiftRespects hM hQ) hj
    (show Q.scheme.scheme.grade (mapCell hcof cap) = N by
      rw [grade_mapCell hcof cap]; exact congrArg Prod.snd hcap)
    (show Q.scheme.scheme.grade (mapCell hcof a₀) ≤ N by rw [grade_mapCell hcof a₀]; exact hga)
    hsafe (stable_guard_active hM hu hcap hcapl hQ hcof hj hsa hga hΘ hΘl)
  have e : (fun d : Q.scheme.scheme.below (Q.scheme.scheme.cell Θ) =>
      min (Q.label d.1) (Q.label Θ)) = fun d => Q.label d.1 := by
    funext d
    rw [hΘl, min_eq_left le_top]
  rwa [e] at h

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.StructuralChartComparison
section _Consolidated_002

/-! # Structural chart comparison without modelhood

Exactly parent-consistent, covering, finite-cut receiving realizations supply actual
chart receipts at each block. Lowering uses the structural reduct laws and the existing
capped receiving reduction, not a modelhood theorem or inverse donor lifting. The one-sided
step needs covering only on the source and receiving only on the target. Both sides supply
these hypotheses for BF comparison.

Tuples are arbitrary coordinate selections from injective actual containers. Repeated
coordinates and empty roots are retained. Fixed block-zero structures are part of the
receipt, and an initial common chart is explicit. `RankedMatchingFamily` supplies the only
ordinal induction; this module constructs receipts and finite extension steps only.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.StructuralChartComparison

open TypeTower FirstOrder Language KnightRealization
open VaughtConjecture.ModelTheory

universe w w'

/-- The fixed block-zero chart language, identified with the ω-stage by `blockStage_zero`. -/
noncomputable abbrev baseLang := stageLang (blockStage 0)

theorem lowerChart {α β : LimitStage} (h : β ≤ α) {M : Type w} {N : Type w'}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart (W.reduct h) (W'.reduct h) a b := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  refine ⟨k, ta, tb, σ, reduceType β.2 h p, ?_, ?_, ha, hb⟩
  · rw [Realization.reduct_eval, hta]; rfl
  · rw [Realization.reduct_eval, htb]; rfl

theorem reverseChart {α : LimitStage} {M : Type w} {N : Type w'}
    {W : KnightRealization α M} {W' : KnightRealization α N} {n : ℕ}
    {a : Fin n → M} {b : Fin n → N} (hc : HasCommonChart W W' a b) :
    HasCommonChart W' W b a := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := hc
  exact ⟨k, tb, ta, σ, p, htb, hta, hb, ha⟩

/-- One structural forth step. Source consistency and generic covering produce a lawful
donor over the literal root; target consistency and receiving transfer it with one strict
block drop. No receiving on the source or covering on the target is needed. -/
theorem extend_commonChart (α : Ordinal.{0}) {M : Type w} {N : Type w'}
    (W : KnightRealization (blockStage (α + 1)) M)
    (W' : KnightRealization (blockStage (α + 1)) N)
    (hc : W.IsExactParentConsistent) (hcover : W.IsCovering)
    (hc' : W'.IsExactParentConsistent) (hr' : FiniteCutReceiving W')
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (seed : HasCommonChart W W' a b) (x : M) :
    ∃ y : N, HasCommonChart (W.reduct (blockStage_le_succ α))
      (W'.reduct (blockStage_le_succ α)) (Fin.snoc a x) (Fin.snoc b y) := by
  obtain ⟨k, ta, tb, σ, p, hta, htb, ha, hb⟩ := seed
  by_cases hmem : x ∈ Set.range ta
  · obtain ⟨j, hj⟩ := hmem
    refine ⟨tb j, lowerChart (blockStage_le_succ α) ?_⟩
    refine ⟨k, ta, tb, Fin.snoc σ j, p, hta, htb, ?_, ?_⟩
    · rw [Fin.comp_snoc, ha, hj]
    · rw [Fin.comp_snoc, hb]
  · obtain ⟨l, s, f, hfs, hsome⟩ := hcover (snoc ta x hmem)
    obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
    let g : Fin k ↪ Fin l := Fin.castSuccEmb.trans f
    have hseg : g.trans s = ta := by
      change (Fin.castSuccEmb.trans f).trans s = ta
      rw [Function.Embedding.trans_assoc, hfs, castSuccEmb_trans_snoc]
    have hface : typeMap g P = some p := by
      have he := hc s P g hP
      rw [hseg, hta] at he
      exact he.symm
    obtain ⟨ub, Q, hroot, hub, hred⟩ :=
      receive_donor_uniform α hc' hr' P g tb p hface htb
    have hx : s (f (Fin.last k)) = x := by
      have he := congrArg (fun t : Fin (k + 1) ↪ M => t (Fin.last k)) hfs
      simpa only [Function.Embedding.trans_apply, snoc_apply_last] using he
    have hsource : (s : Fin l → M) ∘ (fun i => g (σ i)) = a := by
      funext i
      have hi := congrArg (fun t : Fin k ↪ M => t (σ i)) hseg
      exact hi.trans (congrFun ha i)
    have htarget : (ub : Fin l → N) ∘ (fun i => g (σ i)) = b := by
      funext i
      have hi := congrArg (fun t : Fin k ↪ N => t (σ i)) hroot
      exact hi.trans (congrFun hb i)
    refine ⟨ub (f (Fin.last k)), ?_⟩
    refine ⟨l, s, ub, Fin.snoc (fun i => g (σ i)) (f (Fin.last k)),
      reduceType (blockStage α).2 (blockStage_le_succ α) P, ?_, ?_, ?_, ?_⟩
    · rw [Realization.reduct_eval, hP]; rfl
    · rw [Realization.reduct_eval, hub, ← hred]; rfl
    · rw [Fin.comp_snoc, hsource, hx]
    · rw [Fin.comp_snoc, htarget]

/-- Structural expansions with fixed bases and an actual common chart. Consistency,
covering and receiving are supplied directly; the carrier universes are independent. -/
structure Receipt (M : Type w) (N : Type w')
    (baseM : baseLang.Structure M) (baseN : baseLang.Structure N)
    (α : Ordinal.{0}) (n : ℕ) (a : Fin n → M) (b : Fin n → N) where
  source : KnightRealization (blockStage α) M
  target : KnightRealization (blockStage α) N
  source_consistent : source.IsExactParentConsistent
  target_consistent : target.IsExactParentConsistent
  source_covering : source.IsCovering
  target_covering : target.IsCovering
  source_receiving : FiniteCutReceiving source
  target_receiving : FiniteCutReceiving target
  source_base : stageStructureOf (source.reduct (blockStage_zero_le α)) = baseM
  target_base : stageStructureOf (target.reduct (blockStage_zero_le α)) = baseN
  chart : HasCommonChart source target a b

namespace Receipt

variable {M : Type w} {N : Type w'}
variable {baseM : baseLang.Structure M} {baseN : baseLang.Structure N}

/-- Lower every structural input with its existing reduct law, keeping the bases and tuples.
The receiving law is capped repair, not exact lifting of arbitrary lower donors. -/
noncomputable def lower {α β : Ordinal.{0}} (h : β ≤ α)
    {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : Receipt M N baseM baseN β n a b where
  source := r.source.reduct (blockStage_mono h)
  target := r.target.reduct (blockStage_mono h)
  source_consistent := r.source_consistent.reduct _
  target_consistent := r.target_consistent.reduct _
  source_covering := r.source_covering.reduct _
  target_covering := r.target_covering.reduct _
  source_receiving := FiniteCutReceiving.reduct r.source_receiving _
  target_receiving := FiniteCutReceiving.reduct r.target_receiving _
  source_base := by rw [Realization.reduct_reduct]; exact r.source_base
  target_base := by rw [Realization.reduct_reduct]; exact r.target_base
  chart := lowerChart _ r.chart

/-- Read back the complete atomic base diagram at the actual tuples, including repetitions. -/
theorem atomic {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) :
    @SameAtomicType baseLang M baseM n N baseN a b := by
  have he := sameAtomicType_of_commonChart
    (r.source_consistent.reduct (blockStage_zero_le α))
    (r.target_consistent.reduct (blockStage_zero_le α))
    (lowerChart (blockStage_zero_le α) r.chart)
  rw [r.source_base, r.target_base] at he
  exact he

/-- Receive one requested source point and retain a structural receipt one block lower. -/
theorem forth {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN (α + 1) n a b) (x : M) :
    ∃ y : N, Nonempty (Receipt M N baseM baseN α (n + 1)
      (Fin.snoc a x) (Fin.snoc b y)) := by
  obtain ⟨y, he⟩ := extend_commonChart α r.source r.target
    r.source_consistent r.source_covering r.target_consistent r.target_receiving r.chart x
  let low := r.lower (show α ≤ α + 1 from le_self_add)
  exact ⟨y, ⟨{
    source := low.source
    target := low.target
    source_consistent := low.source_consistent
    target_consistent := low.target_consistent
    source_covering := low.source_covering
    target_covering := low.target_covering
    source_receiving := low.source_receiving
    target_receiving := low.target_receiving
    source_base := low.source_base
    target_base := low.target_base
    chart := he }⟩⟩

/-- Exchange sides for the back step. This does not assume the matching relation is symmetric. -/
def symm {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : Receipt N M baseN baseM α n b a where
  source := r.target
  target := r.source
  source_consistent := r.target_consistent
  target_consistent := r.source_consistent
  source_covering := r.target_covering
  target_covering := r.source_covering
  source_receiving := r.target_receiving
  target_receiving := r.source_receiving
  source_base := r.target_base
  target_base := r.source_base
  chart := reverseChart r.chart

end Receipt

/-- Structural receipts form the existing graded family. The library, not this adapter,
owns the ordinal induction; an actual seed is still required for every comparison. -/
noncomputable def rankedFamily {M : Type w} {N : Type w'} [baseM : baseLang.Structure M]
    [baseN : baseLang.Structure N] (height : Ordinal.{0}) :
    RankedMatchingFamily baseLang M N height where
  Receipt := Receipt M N baseM baseN
  atomic := Receipt.atomic
  lower := fun h _ r => ⟨r.lower h⟩
  forth := fun _ r x => r.forth x
  back := by
    intro α n a b _ r y
    obtain ⟨x, ⟨r'⟩⟩ := r.symm.forth y
    exact ⟨x, ⟨r'.symm⟩⟩

/-- An explicit structural expansion/chart receipt gives bounded BF of the fixed bases. -/
theorem bfEquiv_of_receipt {M : Type w} {N : Type w'}
    [baseM : baseLang.Structure M] [baseN : baseLang.Structure N]
    {α : Ordinal.{0}} {n : ℕ} {a : Fin n → M} {b : Fin n → N}
    (r : Receipt M N baseM baseN α n a b) : BFEquiv (L := baseLang) α n a b :=
  (rankedFamily α).bfEquiv le_rfl r

/-- Exactly parent-consistent, covering, receiving realizations with an initial common
chart compare through their block index. No modelhood, countability or nonempty instance
is assumed, and the carriers may live in different universes. -/
theorem bfEquiv_of_commonChart (α : Ordinal.{0}) {M : Type w} {N : Type w'}
    (W : KnightRealization (blockStage α) M) (W' : KnightRealization (blockStage α) N)
    (hc : W.IsExactParentConsistent) (hcover : W.IsCovering) (hr : FiniteCutReceiving W)
    (hc' : W'.IsExactParentConsistent) (hcover' : W'.IsCovering) (hr' : FiniteCutReceiving W')
    {n : ℕ} {a : Fin n → M} {b : Fin n → N} (seed : HasCommonChart W W' a b) :
    @BFEquiv baseLang M (stageStructureOf (W.reduct (blockStage_zero_le α)))
      N (stageStructureOf (W'.reduct (blockStage_zero_le α))) α n a b := by
  let : baseLang.Structure M := stageStructureOf (W.reduct (blockStage_zero_le α))
  let : baseLang.Structure N := stageStructureOf (W'.reduct (blockStage_zero_le α))
  exact bfEquiv_of_receipt {
    source := W
    target := W'
    source_consistent := hc
    target_consistent := hc'
    source_covering := hcover
    target_covering := hcover'
    source_receiving := hr
    target_receiving := hr'
    source_base := rfl
    target_base := rfl
    chart := seed }

end VaughtConjecture.Knight.StructuralChartComparison

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.WitnessAlgebra
section _Consolidated_003

/-! # Witness algebra before row construction

The five-clause witness, suppressor truncation and capping, the normalized
suppressor and identity, maximum, and exact controller-capped witnesses.
No scheme, installed carrier, catalogue, model, or example is imported.

Declarations retain their names, statements, and proofs (up to lint-only edits)
from `WitnessSplice`, `TwoContextCoupled`, `ControllerPrefixFamily`,
`CappedLocalityRecoding`, and `FreeDiagonal`. Capping keeps its visibility
and controller-grade hypotheses.
Nothing here asserts unrestricted transformation composition.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Witnesses -/

/-- The five clauses of Def. 2.3.9 for a suppressor/shifter pair. -/
structure Witness (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd) : Prop where
  anti : ∀ n m : ℕ, n < m → g m ≤ g n
  vis : ∀ n : ℕ, g n = extVisibilityReplace (g n) n n
  bot : σ ⊥ = ⊥
  mono : Monotone σ
  clause5 : ∀ (α : ExtOrd) (k : ℕ), σ α ≤ g k → ∀ i : ℕ, i ≤ k →
    σ (extVisibilityReplace α k i) = extVisibilityReplace (σ α) k i

theorem Witness.transformsTo {D : Type*} {grade : D → ℕ} {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd}
    (hw : Witness g σ) {f t : D → ExtOrd} (heq : ∀ d, t d = min (σ (f d)) (g (grade d))) :
    TransformsTo grade f t :=
  ⟨g, σ, hw.anti, hw.vis, hw.bot, hw.mono, hw.clause5, heq⟩

theorem TransformsTo.witness {D : Type*} {grade : D → ℕ} {f t : D → ExtOrd}
    (h : TransformsTo grade f t) :
    ∃ (g : ℕ → ExtOrd) (σ : ExtOrd → ExtOrd), Witness g σ ∧
      ∀ d, t d = min (σ (f d)) (g (grade d)) := by
  obtain ⟨g, σ, h1, h2, h3, h4, h5, h6⟩ := h
  exact ⟨g, σ, ⟨h1, h2, h3, h4, h5⟩, h6⟩

/-- A witness stays a witness for any antitone self-visible suppressor below the old one. -/
theorem Witness.of_le_g {g g' : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ)
    (hle : ∀ k, g' k ≤ g k) (anti : ∀ n m : ℕ, n < m → g' m ≤ g' n)
    (vis : ∀ n : ℕ, g' n = extVisibilityReplace (g' n) n n) : Witness g' σ :=
  ⟨anti, vis, hw.bot, hw.mono, fun α k hg i hi => hw.clause5 α k (hg.trans (hle k)) i hi⟩

/-- The suppressor truncated to `⊥` above `K`. -/
noncomputable def truncG (K : ℕ) (g : ℕ → ExtOrd) : ℕ → ExtOrd := fun k => if k ≤ K then g k else ⊥

theorem truncG_of_le {K : ℕ} {g : ℕ → ExtOrd} {k : ℕ} (h : k ≤ K) : truncG K g k = g k :=
  ite_eq_left h
theorem truncG_of_gt {K : ℕ} {g : ℕ → ExtOrd} {k : ℕ} (h : K < k) : truncG K g k = ⊥ :=
  ite_eq_right (not_le.mpr h)
theorem truncG_le (K : ℕ) (g : ℕ → ExtOrd) (k : ℕ) : truncG K g k ≤ g k := by
  unfold truncG; split_ifs
  · exact le_rfl
  · exact bot_le

theorem Witness.truncate {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) (K : ℕ) :
    Witness (truncG K g) σ :=
  hw.of_le_g (truncG_le K g)
    (fun n m hnm => by
      unfold truncG; split_ifs with hm hn hn
      · exact hw.anti n m hnm
      · omega
      · exact bot_le
      · exact le_rfl)
    (fun n => by
      unfold truncG; split_ifs
      · exact hw.vis n
      · exact (extVisibilityReplace_bot n n).symm)

/-- The suppressor capped by `c` up to `K`, `⊥` above. -/
noncomputable def capG (K : ℕ) (c : ExtOrd) (g : ℕ → ExtOrd) : ℕ → ExtOrd :=
  fun k => if k ≤ K then min (g k) c else ⊥

theorem capG_of_le {K : ℕ} {c : ExtOrd} {g : ℕ → ExtOrd} {k : ℕ} (h : k ≤ K) :
    capG K c g k = min (g k) c := ite_eq_left h

/-- **The Cap Lemma at the witness level.** -/
theorem Witness.cap {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hw : Witness g σ) (K : ℕ) {c : ExtOrd}
    (hc : extVisibilityReplace c K K = c) : Witness (capG K c g) σ :=
  hw.of_le_g
    (fun k => by
      unfold capG; split_ifs
      · exact min_le_left _ _
      · exact bot_le)
    (fun n m hnm => by
      unfold capG; split_ifs with hm hn hn
      · exact min_le_min_right _ (hw.anti n m hnm)
      · omega
      · exact bot_le
      · exact le_rfl)
    (fun n => by
      unfold capG; split_ifs with hn
      · rcases le_total (g n) c with h | h
        · rw [min_eq_left h]; exact hw.vis n
        · rw [min_eq_right h]; exact (extVisReplace_self_of_le hc hn).symm
      · exact (extVisibilityReplace_bot n n).symm)

/-- The suppressor `⊤` at grades `≤ K`, `⊥` above. -/
noncomputable def gTop (K : ℕ) : ℕ → ExtOrd := fun k => if k ≤ K then ⊤ else ⊥

theorem gTop_of_le {K k : ℕ} (h : k ≤ K) : gTop K k = ⊤ := ite_eq_left h
theorem gTop_of_gt {K k : ℕ} (h : K < k) : gTop K k = ⊥ := ite_eq_right (by omega)

theorem witness_id (K : ℕ) : Witness (gTop K) id where
  anti n m h := by
    unfold gTop
    split_ifs <;> first | exact le_rfl | exact bot_le | omega
  vis n := by
    unfold gTop
    split_ifs <;> rfl
  bot := rfl
  mono := monotone_id
  clause5 _ _ _ _ _ := rfl

/-- Pointwise maximum preserves witnesses with the same suppressor. Both guards
follow from the guard on the maximum; neither locality is discarded. -/
theorem Witness.max {g : ℕ → ExtOrd} {σ τ : ExtOrd → ExtOrd}
    (hσ : Witness g σ) (hτ : Witness g τ) : Witness g (fun a => max (σ a) (τ a)) where
  anti := hσ.anti
  vis := hσ.vis
  bot := by rw [hσ.bot, hτ.bot, max_self]
  mono := fun _ _ h => max_le_max (hσ.mono h) (hτ.mono h)
  clause5 := by
    intro a k hk i hi
    rw [hσ.clause5 a k ((le_max_left _ _).trans hk) i hi,
      hτ.clause5 a k ((le_max_right _ _).trans hk) i hi,
      extVisibilityReplace_max _ _ hi]

/-! ## The controller-capped witness -/

section Capped

/-- Replacing back: `(x ⊔⁺ₖ i) ⊔⁺ₖ (fp x) = x` when `x` moves and `i < k`. -/
theorem evr_evr_finitePart {α : Ordinal.{0}} {k i : ℕ} (hfp : finitePart α < k) (hi : i < k) :
    extVisibilityReplace (extVisibilityReplace (ofOrd α) k i) k (finitePart α) = ofOrd α := by
  rw [extVisibilityReplace_of_finitePart_lt hfp,
    extVisibilityReplace_of_finitePart_lt (by rw [finitePart_limitPart_add_nat]; exact hi),
    limitPart_limitPart_add_nat, limitPart_add_finitePart]

variable {D : Type*} (grade : D → ℕ) (E p : D → ExtOrd) (c : D)

/-- **The key step**: at a threshold `k ≤ K` with `cap ≤ g k`, if `σ x` exceeds the cap then
so does `σ` at every replacement of `x` — otherwise `σ`'s clause 5 at the replaced point would
pull `σ x` below the cap. -/
theorem cap_le_of_evr {g : ℕ → ExtOrd} {σ : ExtOrd → ExtOrd} (hσmono : Monotone σ)
    (hσevr : ∀ x k, σ x ≤ g k → ∀ i, i ≤ k →
      σ (extVisibilityReplace x k i) = extVisibilityReplace (σ x) k i)
    {cap : ExtOrd} {k : ℕ} (hvis : SelfVis k cap) (hcap : cap ≤ g k)
    {x : ExtOrd} (hx : cap < σ x) {i : ℕ} (hi : i ≤ k) :
    cap ≤ σ (extVisibilityReplace x k i) := by
  by_contra hlt
  have hlt := not_le.mp hlt
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [extVisibilityReplace_bot] at hlt; exact absurd hx (not_lt.mpr hlt.le)
  · rw [extVisibilityReplace_top] at hlt; exact absurd hx (not_lt.mpr hlt.le)
  · by_cases hfp : finitePart α < k
    · rcases lt_or_eq_of_le hi with hik | hik
      · -- the replaced point is active for `σ`; replace back to `x`
        have hact : σ (extVisibilityReplace (ofOrd α) k i) ≤ g k := hlt.le.trans hcap
        have h5 := hσevr _ k hact (finitePart α) hfp.le
        rw [evr_evr_finitePart hfp hik] at h5
        have : σ (ofOrd α) ≤ cap := by
          rw [h5]; exact extVisibilityReplace_le_of_le_selfVis hfp.le hvis hlt.le
        exact absurd hx (not_lt.mpr this)
      · -- `i = k`: the replacement is above `x`
        have hle : ofOrd α ≤ extVisibilityReplace (ofOrd α) k i := by
          rw [hik, extVisibilityReplace_of_finitePart_lt hfp, ofOrd_le_ofOrd]
          conv_lhs => rw [← limitPart_add_finitePart α]
          exact add_le_add le_rfl (by exact_mod_cast hfp.le)
        exact absurd hx (not_lt.mpr ((hσmono hle).trans hlt.le))
    · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp)] at hlt
      exact absurd hx (not_lt.mpr hlt.le)

/-- **The controller-capped witness.**  From an actual locality toward the controller `c` of
maximal grade `K` with a `K`-self-visible nonbottom cap `p c`: a transformation witness whose
shifter is bounded by the cap, **equals the displayed target at every source**, commutes with
every replacement at thresholds `≤ K` unconditionally, and propagates `⊥`. -/
theorem exists_cappedWitness (hmax : ∀ d, grade d ≤ grade c) (hvis : SelfVis (grade c) (p c))
    (hne : p c ≠ ⊥) (hloc : TransformsTo grade E (fun d => min (p d) (p c))) :
    ∃ (g' : ℕ → ExtOrd) (τ : ExtOrd → ExtOrd),
      (∀ n m, n < m → g' m ≤ g' n) ∧ (∀ n, SelfVis n (g' n)) ∧ τ ⊥ = ⊥ ∧ Monotone τ ∧
      (∀ x k, τ x ≤ g' k → ∀ i, i ≤ k →
        τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i) ∧
      (∀ d, min (p d) (p c) = min (τ (E d)) (g' (grade d))) ∧
      (∀ x, τ x ≤ p c) ∧ (∀ d, τ (E d) = min (p d) (p c)) ∧
      (∀ x k i, k ≤ grade c → i ≤ k →
        τ (extVisibilityReplace x k i) = extVisibilityReplace (τ x) k i) ∧
      (∀ x, τ x = ⊥ → ∀ k i, i ≤ k → τ (extVisibilityReplace x k i) = ⊥) := by
  obtain ⟨g, σ, hanti, hgvis, hbot, hmono, hevr, hrow⟩ := hloc
  have hcapg : p c ≤ g (grade c) := by
    have hc := hrow c
    simp only [min_self] at hc
    exact hc.le.trans (min_le_right _ _)
  have hgate : ∀ d, p c ≤ g (grade d) := fun d =>
    hcapg.trans (suppressor_le_of_grade_le hanti (hmax d))
  have hgk : ∀ k, k ≤ grade c → p c ≤ g k := fun k hk =>
    hcapg.trans (suppressor_le_of_grade_le hanti hk)
  -- clause 5 of the capped shifter against the capped suppressor
  have h5 : ∀ x k, min (σ x) (p c) ≤ (if k ≤ grade c then min (g k) (p c) else ⊥) → ∀ i, i ≤ k →
      min (σ (extVisibilityReplace x k i)) (p c) =
        extVisibilityReplace (min (σ x) (p c)) k i := by
    intro x k hact i hi
    split_ifs at hact with hk
    · have hcapk : SelfVis k (p c) := selfVis_mono hvis hk
      rcases le_or_gt (σ x) (p c) with hle | hlt
      · have hτ : min (σ x) (p c) = σ x := min_eq_left hle
        rw [hτ] at hact ⊢
        have hσact : σ x ≤ g k := hact.trans (min_le_left _ _)
        rw [hevr x k hσact i hi, min_eq_left (extVisibilityReplace_le_of_le_selfVis hi hcapk hle)]
      · have hτ : min (σ x) (p c) = p c := min_eq_right hlt.le
        rw [hτ]
        rw [min_eq_right (cap_le_of_evr hmono hevr hcapk (hgk k hk) hlt hi),
          evr_eq_self_of_selfVis hcapk]
    · have hτbot : min (σ x) (p c) = ⊥ := le_bot_iff.mp hact
      have hσbot : σ x = ⊥ := by
        rcases le_total (σ x) (p c) with h | h
        · rwa [min_eq_left h] at hτbot
        · rw [min_eq_right h] at hτbot; exact absurd hτbot hne
      have hσact : σ x ≤ g k := by rw [hσbot]; exact bot_le
      rw [hevr x k hσact i hi, hσbot, extVisibilityReplace_bot, min_eq_left bot_le,
        extVisibilityReplace_bot]
  refine ⟨fun k => if k ≤ grade c then min (g k) (p c) else ⊥, fun x => min (σ x) (p c),
    ?_, ?_, ?_, ?_, h5, ?_, fun _ => min_le_right _ _, ?_, ?_, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact min_le_min (hanti n m hnm) le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact selfVis_min (hgvis n).symm (selfVis_mono hvis h)
    · exact selfVis_bot n
  · change min (σ ⊥) (p c) = ⊥
    rw [hbot, min_eq_left bot_le]
  · exact fun _ _ h => min_le_min (hmono h) le_rfl
  · intro d
    have h := hrow d
    simp only at h
    dsimp only
    rw [ite_eq_left (hmax d), min_min_min_comm, min_self, ← h, min_assoc, min_self]
  · intro d
    have h := hrow d
    simp only at h
    change min (σ (E d)) (p c) = min (p d) (p c)
    calc min (σ (E d)) (p c) = min (min (σ (E d)) (g (grade d))) (p c) := by
          rw [min_assoc, min_eq_right (hgate d)]
      _ = min (min (p d) (p c)) (p c) := by rw [h]
      _ = min (p d) (p c) := by rw [min_assoc, min_self]
  · intro x k i hk hi
    apply h5 x k _ i hi
    rw [ite_eq_left hk]
    exact le_min ((min_le_right _ _).trans (hgk k hk)) (min_le_right _ _)
  · intro x hx k i hi
    change min (σ x) (p c) = ⊥ at hx
    change min (σ (extVisibilityReplace x k i)) (p c) = ⊥
    have := h5 x k (by rw [hx]; exact bot_le) i hi
    rw [hx, extVisibilityReplace_bot] at this
    exact this

end Capped

/-- Controller capping retains a global bound as well as exact readback. The common
top/bottom suppressor makes this witness usable with pointwise maximum. -/
theorem exists_bounded_exact_capped_witness {D : Type*} {grade : D → ℕ}
    {E p : D → ExtOrd} {c : D} (hmax : ∀ d, grade d ≤ grade c)
    (hvis : SelfVis (grade c) (p c))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (grade c)) τ ∧
      (∀ x, τ x ≤ p c) ∧ (∀ d, τ (E d) = min (p d) (p c)) := by
  by_cases hb : p c = ⊥
  · refine ⟨fun _ => ⊥, ?_, fun _ => bot_le, ?_⟩
    · exact ⟨(witness_id _).anti, (witness_id _).vis, rfl, monotone_const,
        by intros; exact (extVisibilityReplace_bot _ _).symm⟩
    · intro d
      simp only [hb, min_bot_right]
  · obtain ⟨_, τ, _, _, hbot, hmono, _, _, hbound, hsrc, hcomm, hprop⟩ :=
      exists_cappedWitness grade E p c hmax hvis hb hloc
    refine ⟨τ, ⟨(witness_id _).anti, (witness_id _).vis, hbot, hmono, ?_⟩,
      hbound, hsrc⟩
    intro x k hact i hi
    by_cases hk : k ≤ grade c
    · exact hcomm x k i hk hi
    · rw [gTop_of_gt (not_le.mp hk)] at hact
      have hzero := le_bot_iff.mp hact
      rw [hprop x hzero k i hi, hzero, extVisibilityReplace_bot]

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CappedLocalityRecoding
section _Consolidated_004

/-! # The coded ambient locality of a controller-capped row: the chain

    actual ambient locality  →  controller-capped witness  →  finite floor-completed certificate
      →  keyed encoded certificate  →  the owned coded lower row respects the ambient semantics

**The actual obligation.**  In the assembled scheme, consistency (Def. 2.5.12) demands, for an
owned coded witness row `enc ∘ p` and every proper cell `d` below it, the locality
`E ⇒ enc ∘ p ∧ enc (p c)` from the core's locality `E ⇒ p ∧ p c` toward the **controller** `c` of
maximal grade, which attains the common cap `p c` (`RespectsSemantics.locality`).

* `exists_cappedWitness` — the shifter capped at `p c` is a faithful witness, equal to the displayed
  target at every source, commuting with every replacement at thresholds `≤ grade c`
  unconditionally, and propagating `⊥` (the sibling's controller-capped shifter, in V-C's calculus;
  the key step `cap_le_of_evr` applies the ambient clause 5 at the replaced point).
* `coded_locality_of_capped_S` — the chain for a **fixed key set** `S` in which the capped targets
  are keyed: the floor completion of the capped witness on the bounded replacement closure of the
  sources (`inventory`) is a keyed certificate, which the counted encoding transports.
* `coded_locality_S` (with the bottom cap), `coded_locality` (`S` the primitive range of the row),
  and `coded_locality_valuesAt` — the instantiation on the owned witness's own value set
  `valuesAt gradeP F l` (`Knight/RecodingTriangle.lean`), keyedness derived from the construction,
  with the required target `min (enc_S (p d)) (enc_S (p c))` obtained from preservation of minima.
* Regression instances: a nonconstant mixed-grade locality (`transformsTo_M`, `coded_M`,
  `encT_controller_M`), and the same locality coded with a global key set containing a key absent
  from the controller's local target (`coded_M_global`, `encT_controller_global`): the block numbers
  differ, which is why one shared key set is required for assembly.

**Not here**: full-scope bountifulness, truncations, and the three-level scheme assembly.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Part 3 — the chain on an actual ambient locality

`coded_locality_of_capped` / `coded_locality`: an actual ambient locality `E ⇒ p ∧ p(c)` toward a
maximal-grade controller `c`, with `p` orderly on the lower set, gives the **coded** locality
`E ⇒ enc ∘ (p ∧ p(c))` at any coding grade `l ≥ grade c`, with the counted encoding over the
primitive range of the capped target row.  No normalization, keyed-table, orbit, or bridge
hypothesis remains: keyedness is derived from the primitive range and the bounded replacement
closure of the sources, the certificate is the floor completion of the capped witness, and the
cashout is the kernel's.  The bottom-cap case is handled separately (every target is `⊥`). -/

section Chain

variable {D : Type*} [Fintype D]

/-- The primitive range of a row: its ordinal values. -/
noncomputable def primRange (target : D → ExtOrd) : Finset Ordinal.{0} :=
  Finset.univ.biUnion fun d =>
    match target d with
    | some (some v) => {v}
    | _ => ∅

theorem mem_primRange_of_eq {target : D → ExtOrd} {d : D} {v : Ordinal.{0}}
    (h : target d = ofOrd v) : v ∈ primRange target := by
  unfold primRange
  apply Finset.mem_biUnion.mpr
  refine ⟨d, Finset.mem_univ d, ?_⟩
  rw [h]
  exact Finset.mem_singleton_self v

theorem keyed_target (l : ℕ) (target : D → ExtOrd) (d : D) :
    Keyed l (primRange target) (target d) := by
  rcases ExtOrd.cases (target d) with h | h | ⟨v, h⟩
  · rw [h]; exact keyed_bot _ _
  · rw [h]; exact keyed_top _ _
  · rw [h]; exact keyed_of_mem _ _ (mem_primRange_of_eq h)

/-- The bounded replacement closure of the sources at the controller grade. -/
noncomputable def inventory (K : ℕ) (E : D → ExtOrd) : Finset ExtOrd :=
  Finset.univ.image E ∪
    (Finset.univ.image E).biUnion fun x =>
      (Finset.range (K + 1)).image fun i => extVisibilityReplace x K i

theorem source_mem_inventory (K : ℕ) (E : D → ExtOrd) (d : D) : E d ∈ inventory K E :=
  Finset.mem_union_left _ (Finset.mem_image_of_mem E (Finset.mem_univ d))

theorem evr_source_mem_inventory (K : ℕ) (E : D → ExtOrd) (d : D) {i : ℕ} (hi : i ≤ K) :
    extVisibilityReplace (E d) K i ∈ inventory K E := by
  apply Finset.mem_union_right
  exact Finset.mem_biUnion.mpr ⟨E d, Finset.mem_image_of_mem E (Finset.mem_univ d),
    Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (by omega), rfl⟩⟩

theorem mem_inventory_iff {K : ℕ} {E : D → ExtOrd} {y : ExtOrd} :
    y ∈ inventory K E ↔ (∃ d, y = E d) ∨ ∃ d, ∃ i ≤ K, y = extVisibilityReplace (E d) K i := by
  constructor
  · intro h
    rcases Finset.mem_union.mp h with h | h
    · obtain ⟨d, -, rfl⟩ := Finset.mem_image.mp h
      exact Or.inl ⟨d, rfl⟩
    · obtain ⟨x, hx, hm⟩ := Finset.mem_biUnion.mp h
      obtain ⟨d, -, rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hm
      exact Or.inr ⟨d, i, by have := Finset.mem_range.mp hi; omega, rfl⟩
  · rintro (⟨d, rfl⟩ | ⟨d, i, hi, rfl⟩)
    · exact source_mem_inventory K E d
    · exact evr_source_mem_inventory K E d hi

/-- A replacement of a source at a threshold `≤ K` is a replacement at `K`, or the source. -/
theorem evr_eq_evr_K {x : ExtOrd} {K k i : ℕ} (hk : k ≤ K) (_hi : i ≤ k) :
    extVisibilityReplace x k i = extVisibilityReplace x K i ∨ extVisibilityReplace x k i = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · right; rfl
  · right; rfl
  · by_cases hfp : finitePart a < k
    · left
      rw [extVisibilityReplace_of_finitePart_lt hfp,
        extVisibilityReplace_of_finitePart_lt (by omega)]
    · right
      exact extVisibilityReplace_of_le_finitePart (not_lt.mp hfp) i

/-- **The inventory is closed under every replacement at thresholds `≤ K`.** -/
theorem inventory_closed (K : ℕ) (E : D → ExtOrd) :
    ∀ x ∈ inventory K E, ∀ k i : ℕ, k ≤ K → i ≤ k → extVisibilityReplace x k i ∈ inventory K E := by
  intro x hx k i hk hi
  rcases mem_inventory_iff.mp hx with ⟨d, rfl⟩ | ⟨d, j, hj, rfl⟩
  · rcases evr_eq_evr_K hk hi with h | h
    · rw [h]; exact evr_source_mem_inventory K E d (hi.trans hk)
    · rw [h]; exact source_mem_inventory K E d
  · rcases ExtOrd.cases (E d) with h0 | h0 | ⟨b, hb⟩
    · rw [h0, extVisibilityReplace_bot, extVisibilityReplace_bot]
      rw [← extVisibilityReplace_bot K j, ← h0]; exact evr_source_mem_inventory K E d hj
    · rw [h0, extVisibilityReplace_top, extVisibilityReplace_top]
      rw [← extVisibilityReplace_top K j, ← h0]; exact evr_source_mem_inventory K E d hj
    · rw [hb]
      by_cases hfb : finitePart b < K
      · rw [extVisibilityReplace_of_finitePart_lt hfb]
        by_cases hjk : j < k
        · rw [extVisibilityReplace_of_finitePart_lt
              (by rw [finitePart_limitPart_add_nat]; exact hjk),
            limitPart_limitPart_add_nat, ← extVisibilityReplace_of_finitePart_lt (k := K) hfb, ← hb]
          exact evr_source_mem_inventory K E d (hi.trans hk)
        · rw [extVisibilityReplace_of_le_finitePart (by rw [finitePart_limitPart_add_nat]; omega),
            ← extVisibilityReplace_of_finitePart_lt (k := K) hfb, ← hb]
          exact evr_source_mem_inventory K E d hj
      · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfb),
          extVisibilityReplace_of_le_finitePart (by omega), ← hb]
        exact source_mem_inventory K E d

variable (grade : D → ℕ) (E p : D → ExtOrd) (c : D)

/-- **The coded locality from an actual controller-capped ambient locality**, for a fixed key set
`S` in which the capped targets are keyed (nonbottom cap). -/
theorem coded_locality_of_capped_S (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d)) (hne : p c ≠ ⊥)
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l)
    (S : Finset Ordinal.{0}) (hS : ∀ d, Keyed l S (min (p d) (p c))) :
    TransformsTo grade E fun d => encT l S (min (p d) (p c)) := by
  classical
  obtain ⟨g', τ, -, -, hbot, hmono, -, -, hcap, hsrc, hcomm, hbotprop⟩ :=
    exists_cappedWitness grade E p c hmax (hordp c) hne hloc
  set target : D → ExtOrd := fun d => min (p d) (p c) with htarget
  set K := grade c with hK
  have hTail : ∀ k, K < k → finiteTargetSuppressor grade target k = ⊥ := fun k hk =>
    finiteTargetSuppressor_eq_bot_of_lt grade target hmax hk
  obtain ⟨hB, hM, hO, hBr⟩ :=
    floorCompletion K (inventory K E) τ (finiteTargetSuppressor grade target)
    (inventory_closed K E) hbot hmono hbotprop
    (fun x k i hk hi => hcomm x k i hk hi) hTail
  -- the uncoded certificate
  let C : FiniteBlockBridgeCertificate grade E target :=
    { tableDomain := stripDomain K (inventory K E)
      table := fun x => τ (roundUp (inventory K E) x)
      bottom := hB
      monotone := hM
      orbit := hO
      bridge := hBr
      source_mem := fun d => subset_stripDomain K _ (source_mem_inventory K E d)
      realizes := fun d => by
        show target d = min (τ (roundUp (inventory K E) (E d))) _
        rw [roundUp_of_mem (source_mem_inventory K E d), hsrc d,
          min_eq_left (target_le_finiteTargetSuppressor grade target d)] }
  -- keyedness of the table on its domain
  have hkeyed : ∀ y ∈ C.tableDomain, Keyed l S (C.table y) := by
    intro y hy
    show Keyed l S (τ (roundUp (inventory K E) y))
    have hmem := roundUp_mem K (inventory K E) (inventory_closed K E) hy
    rcases mem_inventory_iff.mp hmem with ⟨d, hd⟩ | ⟨d, i, hi, hd⟩
    · rw [hd, hsrc d]; exact hS d
    · rw [hd, hcomm _ K i le_rfl hi, hsrc d]
      exact keyed_evr l S hl (hS d) hi
  have hord : IsOrderly grade target := fun d =>
    (selfVis_min (hordp d) (selfVis_mono (hordp c) (hmax d))).symm
  exact transformsTo_encode C (fun d => (hmax d).trans hl) hS hkeyed
    (isOrderly_encode (fun d => (hmax d).trans hl) hord)

/-- **The coded locality for a fixed key set, including the bottom cap.** -/
theorem coded_locality_S (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l)
    (S : Finset Ordinal.{0}) (hS : ∀ d, Keyed l S (min (p d) (p c))) :
    TransformsTo grade E fun d => encT l S (min (p d) (p c)) := by
  by_cases hne : p c = ⊥
  · refine ⟨fun _ => ⊥, fun _ => ⊥, fun _ _ _ => le_rfl,
      fun n => (extVisibilityReplace_bot n n).symm,
      rfl, fun _ _ _ => le_rfl, fun _ _ _ _ _ => by rw [extVisibilityReplace_bot], fun d => ?_⟩
    change encT l S (min (p d) (p c)) = min ⊥ ⊥
    rw [hne, min_eq_right bot_le, encT_bot, min_self]
  · exact coded_locality_of_capped_S grade E p c hmax hordp hne hloc hl S hS

/-- With `S` the primitive range of the capped row. -/
theorem coded_locality_of_capped (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d)) (hne : p c ≠ ⊥)
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l) :
    TransformsTo grade E fun d =>
      encT l (primRange fun d => min (p d) (p c)) (min (p d) (p c)) :=
  coded_locality_of_capped_S grade E p c hmax hordp hne hloc hl _
    (keyed_target l fun d => min (p d) (p c))

/-- **The coded locality with the primitive range, including the bottom cap.** -/
theorem coded_locality (hmax : ∀ d, grade d ≤ grade c)
    (hordp : ∀ d, SelfVis (grade d) (p d))
    (hloc : TransformsTo grade E (fun d => min (p d) (p c))) {l : ℕ} (hl : grade c ≤ l) :
    TransformsTo grade E fun d =>
      encT l (primRange fun d => min (p d) (p c)) (min (p d) (p c)) :=
  coded_locality_S grade E p c hmax hordp hloc hl _ (keyed_target l fun d => min (p d) (p c))

/-- **The instantiation on the owned witness's value set.**  For a core row `F` over the proper
part `P` and its value set `valuesAt gradeP F l` at the coding grade `l`: the locality of `F`
toward the controller `c` (a cell of its own lower set `ι : D → P`, of maximal grade `≤ l`)
gives the coded locality of the owned witness row, with the target
`min (enc_S (F (ι d))) (enc_S (F (ι c)))`.  Keyedness is derived: every capped target is a value
of `F` at a cell of grade `≤ l`, or `⊥`. -/
theorem coded_locality_valuesAt {P : Type*} [Fintype P] [DecidableEq P] (gradeP : P → ℕ)
    (F : P → ExtOrd) (l : ℕ) (hne_top : ∀ x, F x ≠ ⊤) (ι : D → P) (hcl : gradeP (ι c) ≤ l)
    (hmax : ∀ d, gradeP (ι d) ≤ gradeP (ι c)) (hordp : ∀ d, SelfVis (gradeP (ι d)) (F (ι d)))
    (hloc : TransformsTo (fun d => gradeP (ι d)) E (fun d => min (F (ι d)) (F (ι c)))) :
    TransformsTo (fun d => gradeP (ι d)) E fun d =>
      min (encT l (valuesAt gradeP F l) (F (ι d))) (encT l (valuesAt gradeP F l) (F (ι c))) := by
  classical
  have hkeyedF : ∀ x, gradeP x ≤ l → Keyed l (valuesAt gradeP F l) (F x) := by
    intro x hx
    rcases ExtOrd.cases (F x) with h | h | ⟨v, h⟩
    · rw [h]; exact keyed_bot _ _
    · exact absurd h (hne_top x)
    · rw [h]
      exact keyed_of_mem _ _ ((mem_valuesAt gradeP).mpr ⟨x, hx, h⟩)
  have hkc : Keyed l (valuesAt gradeP F l) (F (ι c)) := hkeyedF (ι c) hcl
  have hkd : ∀ d, Keyed l (valuesAt gradeP F l) (F (ι d)) := fun d =>
    hkeyedF (ι d) ((hmax d).trans hcl)
  have h := coded_locality_S (fun d => gradeP (ι d)) E (fun d => F (ι d)) c hmax hordp hloc hcl
    (valuesAt gradeP F l) (fun d => keyed_min _ _ (hkd d) hkc)
  -- pull the minimum out of the encoding
  have heq : (fun d => encT l (valuesAt gradeP F l) (min (F (ι d)) (F (ι c)))) =
      fun d =>
        min (encT l (valuesAt gradeP F l) (F (ι d))) (encT l (valuesAt gradeP F l) (F (ι c))) :=
    funext fun d => encT_min_keyed _ _ (hkd d) hkc
  rw [← heq]
  exact h

end Chain

/-! ## Part 4 — a nonconstant mixed-grade instance

Two cells: `a` of grade 1 with source `ω·2 + 1` and value `ω + 1`; the controller `c` of grade 2
with source `ω·3 + 2` and value `ω·5 + 2`.  The ambient shifter is `⊥` below the source block of
`a`, `ω + min(fp, 2)` on that block, `ω·5 + min(fp, 2)` on the controller's block, and the constant
`ω·5 + 2` above; the suppressor is the cap through grade 2.  The locality is verified
(`transformsTo_M`), so `coded_locality` applies at coding grade 2 (`coded_M`).  There the
primitive range `{ω + 1, ω·5 + 2}` has keys `{ω, ω·5}`, and the encoding is **not** the identity:
the controller's value `ω·5 + 2` is coded `ω·2 + 2` (`encT_controller_M`). -/

section Instance

/-- `ω·t + j` with the casts the part lemmas expect. -/
noncomputable def wv (t j : ℕ) : Ordinal.{0} := Ordinal.omega0 * (t : Ordinal) + (j : Ordinal)

theorem fp_wv (t j : ℕ) : finitePart (wv t j) = j := finitePart_mul_add t j
theorem lp_wv (t j : ℕ) : limitPart (wv t j) = Ordinal.omega0 * (t : Ordinal) :=
  limitPart_mul_add t j

theorem omul_le_omul {t t' : ℕ} (h : t ≤ t') :
    Ordinal.omega0 * (t : Ordinal) ≤ Ordinal.omega0 * (t' : Ordinal) := by
  gcongr

theorem omul_lt_omul {t t' : ℕ} (h : t < t') :
    Ordinal.omega0 * (t : Ordinal) < Ordinal.omega0 * (t' : Ordinal) :=
  calc Ordinal.omega0 * (t : Ordinal) < Ordinal.omega0 * (t : Ordinal) + Ordinal.omega0 :=
        lt_add_of_pos_right _ Ordinal.omega0_pos
    _ = Ordinal.omega0 * ((t + 1 : ℕ) : Ordinal) := by rw [Nat.cast_succ, mul_add, mul_one]
    _ ≤ Ordinal.omega0 * (t' : Ordinal) := omul_le_omul h

theorem wv_le_wv_of_lt {t t' j j' : ℕ} (h : t < t') : wv t j ≤ wv t' j' :=
  calc wv t j ≤ Ordinal.omega0 * (t : Ordinal) + Ordinal.omega0 :=
        add_le_add le_rfl (Ordinal.natCast_lt_omega0 _).le
    _ = Ordinal.omega0 * ((t + 1 : ℕ) : Ordinal) := by rw [Nat.cast_succ, mul_add, mul_one]
    _ ≤ Ordinal.omega0 * (t' : Ordinal) := omul_le_omul h
    _ ≤ wv t' j' := le_self_add

theorem wv_le_wv_iff {t j j' : ℕ} : wv t j ≤ wv t j' ↔ j ≤ j' := by
  unfold wv; rw [add_le_add_iff_left, Nat.cast_le]

/-- A limit part below `ω·T` is `ω·t` for a natural `t < T`. -/
theorem limitPart_eq_omul_of_lt {x : Ordinal.{0}} {T : ℕ}
    (h : limitPart x < Ordinal.omega0 * (T : Ordinal)) :
    ∃ t : ℕ, t < T ∧ limitPart x = Ordinal.omega0 * (t : Ordinal) := by
  rw [limitPart_eq_mul_blockIdx] at h ⊢
  have hlt : blockIdx x < (T : Ordinal) := by
    by_contra hc
    have hc := not_lt.mp hc
    exact absurd h (not_lt.mpr (by gcongr))
  obtain ⟨t, ht⟩ := Ordinal.lt_omega0.mp (hlt.trans (Ordinal.natCast_lt_omega0 T))
  refine ⟨t, ?_, by rw [ht]⟩
  rw [ht] at hlt
  exact_mod_cast hlt

/-- The two cells. -/
inductive M2 | a | c
  deriving DecidableEq

instance : Fintype M2 := ⟨{.a, .c}, by intro x; cases x <;> simp⟩

def gradeM : M2 → ℕ | .a => 1 | .c => 2
noncomputable def EM : M2 → ExtOrd | .a => ofOrd (wv 2 1) | .c => ofOrd (wv 3 2)
noncomputable def pM : M2 → ExtOrd | .a => ofOrd (wv 1 1) | .c => ofOrd (wv 5 2)

/-- The ambient shifter, by source block. -/
noncomputable def σM : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => ⊤
  | some (some x) =>
      if limitPart x < Ordinal.omega0 * ((2 : ℕ) : Ordinal) then ⊥
      else if limitPart x < Ordinal.omega0 * ((3 : ℕ) : Ordinal) then
        ofOrd (wv 1 (min (finitePart x) 2))
      else if limitPart x < Ordinal.omega0 * ((4 : ℕ) : Ordinal) then
        ofOrd (wv 5 (min (finitePart x) 2))
      else ofOrd (wv 5 2)

noncomputable def gM : ℕ → ExtOrd := fun k => if k ≤ 2 then ofOrd (wv 5 2) else ⊥

theorem σM_ofOrd (x : Ordinal.{0}) : σM (ofOrd x) =
    if limitPart x < Ordinal.omega0 * ((2 : ℕ) : Ordinal) then ⊥
      else if limitPart x < Ordinal.omega0 * ((3 : ℕ) : Ordinal) then
        ofOrd (wv 1 (min (finitePart x) 2))
      else if limitPart x < Ordinal.omega0 * ((4 : ℕ) : Ordinal) then
        ofOrd (wv 5 (min (finitePart x) 2))
      else ofOrd (wv 5 2) := rfl

/-- The shifter on a block `ω·t`, by region. -/
theorem σM_wv (t j : ℕ) : σM (ofOrd (wv t j)) =
    if t < 2 then ⊥ else if t < 3 then ofOrd (wv 1 (min j 2))
      else if t < 4 then ofOrd (wv 5 (min j 2)) else ofOrd (wv 5 2) := by
  rw [σM_ofOrd, lp_wv, fp_wv]
  by_cases h2 : t < 2
  · rw [ite_eq_left (omul_lt_omul h2), ite_eq_left h2]
  · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h2]
    by_cases h3 : t < 3
    · rw [ite_eq_left (omul_lt_omul h3), ite_eq_left h3]
    · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h3]
      by_cases h4 : t < 4
      · rw [ite_eq_left (omul_lt_omul h4), ite_eq_left h4]
      · rw [ite_eq_right (not_lt.mpr (omul_le_omul (by omega))), ite_eq_right h4]

/-- Every ordinal label's shifter value is determined by its block region and finite part. -/
theorem σM_eq_region (x : Ordinal.{0}) :
    σM (ofOrd x) = σM (ofOrd (limitPart x + finitePart x)) := by rw [limitPart_add_finitePart]

theorem σM_le_cap (x : ExtOrd) (hx : x ≠ ⊤) : σM x ≤ ofOrd (wv 5 2) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · exact absurd rfl hx
  · rw [σM_ofOrd]
    split_ifs
    · exact bot_le
    · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
    · exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (min_le_right _ _))
    · exact le_rfl

theorem σM_mono : Monotone σM := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · rw [top_le_iff.mp hxy]
  · rcases ExtOrd.cases y with rfl | rfl | ⟨b, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot a)
    · exact le_top
    · have hab := ofOrd_le_ofOrd.mp hxy
      have hlp := limitPart_mono hab
      rw [σM_ofOrd, σM_ofOrd]
      -- regions of `a` then of `b`
      by_cases ha2 : limitPart a < Ordinal.omega0 * ((2 : ℕ) : Ordinal)
      · rw [ite_eq_left ha2]; exact bot_le
      · rw [ite_eq_right ha2]
        have hb2 : ¬ limitPart b < Ordinal.omega0 * ((2 : ℕ) : Ordinal) :=
          fun h => ha2 (hlp.trans_lt h)
        rw [ite_eq_right hb2]
        by_cases ha3 : limitPart a < Ordinal.omega0 * ((3 : ℕ) : Ordinal)
        · rw [ite_eq_left ha3]
          by_cases hb3 : limitPart b < Ordinal.omega0 * ((3 : ℕ) : Ordinal)
          · rw [ite_eq_left hb3]
            -- both on the block `ω·2`
            obtain ⟨t, ht3, hta⟩ := limitPart_eq_omul_of_lt ha3
            obtain ⟨t', ht3', htb⟩ := limitPart_eq_omul_of_lt hb3
            have ht2 : 2 ≤ t := by
              by_contra hc
              exact ha2 (by rw [hta]; exact omul_lt_omul (not_le.mp hc))
            have ht2' : 2 ≤ t' := by
              by_contra hc
              exact hb2 (by rw [htb]; exact omul_lt_omul (not_le.mp hc))
            have heq : limitPart a = limitPart b := by
              rw [hta, htb]; congr 2; omega
            have hfp := finitePart_le_of_le_of_limitPart_eq hab heq
            exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (by omega))
          · rw [ite_eq_right hb3]
            split_ifs
            · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
            · exact ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega))
        · rw [ite_eq_right ha3]
          have hb3 : ¬ limitPart b < Ordinal.omega0 * ((3 : ℕ) : Ordinal) :=
            fun h => ha3 (hlp.trans_lt h)
          rw [ite_eq_right hb3]
          by_cases ha4 : limitPart a < Ordinal.omega0 * ((4 : ℕ) : Ordinal)
          · rw [ite_eq_left ha4]
            by_cases hb4 : limitPart b < Ordinal.omega0 * ((4 : ℕ) : Ordinal)
            · rw [ite_eq_left hb4]
              obtain ⟨t, ht4, hta⟩ := limitPart_eq_omul_of_lt ha4
              obtain ⟨t', ht4', htb⟩ := limitPart_eq_omul_of_lt hb4
              have ht3 : 3 ≤ t := by
                by_contra hc
                exact ha3 (by rw [hta]; exact omul_lt_omul (not_le.mp hc))
              have ht3' : 3 ≤ t' := by
                by_contra hc
                exact hb3 (by rw [htb]; exact omul_lt_omul (not_le.mp hc))
              have heq : limitPart a = limitPart b := by
                rw [hta, htb]; congr 2; omega
              have hfp := finitePart_le_of_le_of_limitPart_eq hab heq
              exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (by omega))
            · rw [ite_eq_right hb4]
              exact ofOrd_le_ofOrd.mpr (wv_le_wv_iff.mpr (min_le_right _ _))
          · rw [ite_eq_right ha4]
            have hb4 : ¬ limitPart b < Ordinal.omega0 * ((4 : ℕ) : Ordinal) :=
              fun h => ha4 (hlp.trans_lt h)
            rw [ite_eq_right hb4]

/-- The bounded commutation of the instance shifter: unconditional at thresholds `≤ 2`. -/
theorem σM_comm (a : Ordinal.{0}) {k i : ℕ} (hk : k ≤ 2) (hi : i ≤ k) :
    σM (extVisibilityReplace (ofOrd a) k i) = extVisibilityReplace (σM (ofOrd a)) k i := by
  by_cases hfp : finitePart a < k
  · rw [extVisibilityReplace_of_finitePart_lt hfp, σM_ofOrd, σM_ofOrd, limitPart_limitPart_add_nat,
      finitePart_limitPart_add_nat]
    have hi2 : min i 2 = i := min_eq_left (by omega)
    have ha2 : min (finitePart a) 2 = finitePart a := min_eq_left (by omega)
    split_ifs
    · rfl
    · rw [hi2, ha2, extVisibilityReplace_of_finitePart_lt (by rw [fp_wv]; exact hfp), lp_wv]; rfl
    · rw [hi2, ha2, extVisibilityReplace_of_finitePart_lt (by rw [fp_wv]; exact hfp), lp_wv]; rfl
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
  · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp), σM_ofOrd]
    split_ifs
    · rfl
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]
    · rw [extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega)]

/-- **The instance's ambient locality.** -/
theorem transformsTo_M : TransformsTo gradeM EM (fun d => min (pM d) (pM .c)) := by
  refine ⟨gM, σM, ?_, ?_, rfl, σM_mono, ?_, ?_⟩
  · intro n m hnm
    unfold gM
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    unfold gM
    split_ifs with h
    · exact (extVisibilityReplace_of_le_finitePart (by rw [fp_wv]; omega) n).symm
    · rfl
  · intro x k hact i hi
    rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
    · rfl
    · exfalso
      unfold gM at hact
      split_ifs at hact
      · exact absurd (top_le_iff.mp hact) (ofOrd_ne_top _)
      · exact absurd (top_le_iff.mp hact) (by simp)
    · by_cases hk : k ≤ 2
      · exact σM_comm a hk hi
      · -- above grade 2 only `⊥` is active: the label is in the bottom region
        unfold gM at hact
        rw [ite_eq_right hk] at hact
        have hbot : σM (ofOrd a) = ⊥ := le_bot_iff.mp hact
        have hreg : limitPart a < Ordinal.omega0 * ((2 : ℕ) : Ordinal) := by
          by_contra hc
          rw [σM_ofOrd, ite_eq_right hc] at hbot
          split_ifs at hbot <;> exact absurd hbot (ofOrd_ne_bot _)
        rw [hbot, extVisibilityReplace_bot]
        by_cases hfp : finitePart a < k
        · rw [extVisibilityReplace_of_finitePart_lt hfp, σM_ofOrd,
            ite_eq_left (by rw [limitPart_limitPart_add_nat]; exact hreg)]
        · rw [extVisibilityReplace_of_le_finitePart (not_lt.mp hfp), hbot]
  · intro d
    cases d
    · change min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)) = min (σM (ofOrd (wv 2 1))) (gM 1)
      rw [σM_wv, ite_eq_right (by omega), ite_eq_left (by omega),
        min_eq_left (show (1 : ℕ) ≤ 2 by omega)]
      unfold gM
      rw [ite_eq_left (by omega)]
    · change min (ofOrd (wv 5 2)) (ofOrd (wv 5 2)) = min (σM (ofOrd (wv 3 2))) (gM 2)
      rw [σM_wv, ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
      simp only [min_self]
      unfold gM
      rw [ite_eq_left le_rfl, min_self]

/-- **The coded locality of the instance**, at coding grade 2. -/
theorem coded_M : TransformsTo gradeM EM fun d =>
    encT 2 (primRange fun d => min (pM d) (pM .c)) (min (pM d) (pM .c)) :=
  coded_locality gradeM EM pM .c (fun d => by cases d <;> decide)
    (fun d => by
      cases d
      · show extVisibilityReplace (ofOrd (wv 1 1)) 1 1 = ofOrd (wv 1 1)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 1
      · show extVisibilityReplace (ofOrd (wv 5 2)) 2 2 = ofOrd (wv 5 2)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 2)
    transformsTo_M le_rfl

/-- The primitive range of the instance's target row. -/
theorem primRange_M : primRange (fun d => min (pM d) (pM .c)) = {wv 1 1, wv 5 2} := by
  unfold primRange
  rw [show (Finset.univ : Finset M2) = {M2.a, M2.c} from rfl, Finset.biUnion_insert,
    Finset.singleton_biUnion]
  dsimp only
  have ha : min (pM .a) (pM .c) = ofOrd (wv 1 1) := by
    show min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)) = _
    exact min_eq_left (ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega)))
  have hc : min (pM .c) (pM .c) = ofOrd (wv 5 2) := min_self _
  rw [ha, hc]
  rfl

theorem omul_ne {t t' : ℕ} (h : t ≠ t') :
    Ordinal.omega0 * (t : Ordinal) ≠ Ordinal.omega0 * (t' : Ordinal) := by
  rcases Nat.lt_or_gt_of_ne h with hlt | hlt
  · exact (omul_lt_omul hlt).ne
  · exact (omul_lt_omul hlt).ne'

/-- **The encoding is not the identity on the instance**: the controller's value `ω·5 + 2` is
coded `ω·2 + 2` (two keys, `ω` and `ω·5`, lie at or below its key). -/
theorem encT_controller_M :
    encT 2 (primRange fun d => min (pM d) (pM .c)) (ofOrd (wv 5 2)) = ofOrd (wv 2 2) := by
  classical
  rw [primRange_M, encT_ofOrd]
  unfold encOrdK blockOf blockOfKey keys
  rw [Finset.image_insert, Finset.image_singleton]
  have hk1 : keyOrd 2 (wv 1 1) = Ordinal.omega0 * ((1 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk5 : keyOrd 2 (wv 5 2) = Ordinal.omega0 * ((5 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]), lp_wv]
  rw [hk1, hk5, Finset.filter_insert, Finset.filter_singleton,
    ite_eq_left (omul_le_omul (by omega)), ite_eq_left le_rfl,
    Finset.card_insert_of_notMem (by rw [Finset.mem_singleton]; exact omul_ne (by omega)),
    Finset.card_singleton, fp_wv, min_self]
  rfl

/-- A **global** key set containing a key (`ω·3`) absent from the controller's local target. -/
noncomputable def Sg : Finset Ordinal.{0} := {wv 1 1, wv 3 1, wv 5 2}

theorem keyed_Sg (d : M2) : Keyed 2 Sg (min (pM d) (pM .c)) := by
  cases d
  · show Keyed 2 Sg (min (ofOrd (wv 1 1)) (ofOrd (wv 5 2)))
    rw [min_eq_left (ofOrd_le_ofOrd.mpr (wv_le_wv_of_lt (by omega)))]
    exact keyed_of_mem _ _ (by unfold Sg; simp)
  · show Keyed 2 Sg (min (ofOrd (wv 5 2)) (ofOrd (wv 5 2)))
    rw [min_self]
    exact keyed_of_mem _ _ (by unfold Sg; simp)

/-- **The coded locality of the instance with the global key set.** -/
theorem coded_M_global : TransformsTo gradeM EM fun d => encT 2 Sg (min (pM d) (pM .c)) :=
  coded_locality_S gradeM EM pM .c (fun d => by cases d <;> decide)
    (fun d => by
      cases d
      · show extVisibilityReplace (ofOrd (wv 1 1)) 1 1 = ofOrd (wv 1 1)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 1
      · show extVisibilityReplace (ofOrd (wv 5 2)) 2 2 = ofOrd (wv 5 2)
        exact extVisibilityReplace_of_le_finitePart (by rw [fp_wv]) 2)
    transformsTo_M le_rfl Sg keyed_Sg

/-- **The block numbers differ with the global key set**: the controller's value is coded
`ω·3 + 2` there (three keys at or below `ω·5`), against `ω·2 + 2` locally. -/
theorem encT_controller_global : encT 2 Sg (ofOrd (wv 5 2)) = ofOrd (wv 3 2) := by
  classical
  rw [encT_ofOrd]
  unfold encOrdK blockOf blockOfKey keys Sg
  rw [Finset.image_insert, Finset.image_insert, Finset.image_singleton]
  have hk1 : keyOrd 2 (wv 1 1) = Ordinal.omega0 * ((1 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk3 : keyOrd 2 (wv 3 1) = Ordinal.omega0 * ((3 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]; omega), lp_wv]
  have hk5 : keyOrd 2 (wv 5 2) = Ordinal.omega0 * ((5 : ℕ) : Ordinal) := by
    unfold keyOrd; rw [ite_eq_left (by rw [fp_wv]), lp_wv]
  rw [hk1, hk3, hk5, Finset.filter_insert, Finset.filter_insert, Finset.filter_singleton,
    ite_eq_left (omul_le_omul (by omega)), ite_eq_left (omul_le_omul (by omega)),
    ite_eq_left le_rfl,
    Finset.card_insert_of_notMem (by
      rw [Finset.mem_insert, Finset.mem_singleton]
      exact not_or.mpr ⟨omul_ne (by omega), omul_ne (by omega)⟩),
    Finset.card_insert_of_notMem (by rw [Finset.mem_singleton]; exact omul_ne (by omega)),
    Finset.card_singleton, fp_wv, min_self]
  rfl

end Instance

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CappedCore
section _Consolidated_005

/-! # The provenance-preserving truncation: retain the witnesses, cap the evaluations

**The representation**, adopted after the level-two no-go for the recomputed truncation
(`docs/STATUS.md`, "Truncation representation"):
a truncated level-three cell **retains the base core's owned witnesses and their charts** and
**caps their decoded evaluations**: `ρ_ℓ^η(s) = min (ρ_ℓ(s), η)`.  The object is a base core
together with a cap (`CappedCore3`); its rows are the capped rows of the base.

**Acceptance tests, compiled.**

* `TransformsTo.capped` — the generic fact behind everything: capping the target of a faithful
  transformation at a `K`-self-visible constant (all grades `≤ K`) is again a faithful
  transformation, clause 5 included (shifter `min (σ ·) η`, suppressor `min (g k) η` through `K`).
  No controller is needed: the guard itself supplies `η ≤ g k` where the ambient output exceeds
  the cap.
* attainment of the new cap at the retained witness (`rho2_wit2C`), and every capped evaluation
  bounded by the cap;
* the cross-level localities `3 → 1` and `3 → 2` for the capped rows (`cross31C`, `cross32C`) by
  capping the base localities;
* the mixed square for the capped decoder (`mixed_squareC`);
* same-level agreement of the capped rows at the capped meet (`rowC_agree`) and the same-level
  locality with the identity shifter (`same3C`);
* repeated truncation reduces to the minimum cap (`recap`, `recap_row`, `recap_recap`), so retained
  provenance generates no history; and the **represented meet**: the capped meet of a cell with
  its own truncation is the cap (`meetC_recap`).

Level one: the capped evaluation `min (ρ₁ t H) η` coincides with the recomputed truncation's
value (`Core3.rho1_trunc`, scratch), so the two representations agree exactly where the recomputed
one is valid.  Sharp coding of the retained witness rows and of the capped rows, and locality on
the domain enlarged by the capped cells themselves, are in `Knight/CappedCoreCoding.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Capping a transformation -/

/-- **Capping the target of a faithful transformation** at a `K`-self-visible constant, all grades
at most `K`. -/
theorem TransformsTo.capped {D : Type*} {grade : D → ℕ} {E T : D → ExtOrd} {K : ℕ}
    (hmax : ∀ d, grade d ≤ K) {η : ExtOrd} (hvis : SelfVis K η) (h : TransformsTo grade E T) :
    TransformsTo grade E fun d => min (T d) η := by
  by_cases hne : η = ⊥
  · subst hne
    refine ⟨fun _ => ⊥, fun _ => ⊥, fun _ _ _ => le_rfl,
      fun n => (extVisibilityReplace_bot n n).symm, rfl, fun _ _ _ => le_rfl,
      fun _ _ _ _ _ => by rw [extVisibilityReplace_bot], fun d => ?_⟩
    change min (T d) ⊥ = min ⊥ ⊥
    rw [min_eq_right bot_le, min_self]
  obtain ⟨g, σ, hanti, hgvis, hbot, hmono, hevr, hrow⟩ := h
  have h5 : ∀ x k, min (σ x) η ≤ (if k ≤ K then min (g k) η else ⊥) → ∀ i, i ≤ k →
      min (σ (extVisibilityReplace x k i)) η = extVisibilityReplace (min (σ x) η) k i := by
    intro x k hact i hi
    split_ifs at hact with hk
    · have hcapk : SelfVis k η := selfVis_mono hvis hk
      rcases le_or_gt (σ x) η with hle | hlt
      · have hτ : min (σ x) η = σ x := min_eq_left hle
        rw [hτ] at hact ⊢
        have hσact : σ x ≤ g k := hact.trans (min_le_left _ _)
        rw [hevr x k hσact i hi, min_eq_left (extVisibilityReplace_le_of_le_selfVis hi hcapk hle)]
      · have hτ : min (σ x) η = η := min_eq_right hlt.le
        rw [hτ] at hact ⊢
        have hηg : η ≤ g k := hact.trans (min_le_left _ _)
        rw [min_eq_right (cap_le_of_evr hmono hevr hcapk hηg hlt hi), evr_eq_self_of_selfVis hcapk]
    · have hτbot : min (σ x) η = ⊥ := le_bot_iff.mp hact
      have hσbot : σ x = ⊥ := by
        rcases le_total (σ x) η with h | h
        · rwa [min_eq_left h] at hτbot
        · rw [min_eq_right h] at hτbot; exact absurd hτbot hne
      have hσact : σ x ≤ g k := by rw [hσbot]; exact bot_le
      rw [hevr x k hσact i hi, hσbot, extVisibilityReplace_bot, min_eq_left bot_le,
        extVisibilityReplace_bot]
  refine ⟨fun k => if k ≤ K then min (g k) η else ⊥, fun x => min (σ x) η, ?_, ?_, ?_, ?_, h5, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact min_le_min (hanti n m hnm) le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_min (hgvis n).symm (selfVis_mono hvis h)).symm
    · exact (selfVis_bot n).symm
  · change min (σ ⊥) η = ⊥
    rw [hbot, min_eq_left bot_le]
  · exact fun _ _ h => min_le_min (hmono h) le_rfl
  · intro d
    have h := hrow d
    dsimp only
    rw [ite_eq_left (hmax d), h, min_min_min_comm, min_self]

/-! ## The capped core -/

variable {P : Type*} [Fintype P] [DecidableEq P] {gradeP : P → ℕ} {T : ℕ}

/-- A level-three cell with retained provenance: a base core and a cap. -/
structure CappedCore3 (gradeP : P → ℕ) (T : ℕ) where
  base : Core3 (gradeP := gradeP) (T := T)
  η : ExtOrd
  η_mem : η ∈ codedAlphabet 3 T
  η_vis : SelfVis 3 η
  η_le : η ≤ base.γ

namespace CappedCore3

variable (st : Setting gradeP T) (a b : CappedCore3 gradeP T)

/-- The capped proper row. -/
noncomputable def F (c : P) : ExtOrd := min (a.base.F c) a.η
/-- The capped level-one directed value. -/
noncomputable def rho1 (H : Row1 gradeP T) : ExtOrd := min (a.base.rho1 st H) a.η
/-- The capped level-two directed value. -/
noncomputable def rho2 (s : Core2 (gradeP := gradeP) (T := T)) : ExtOrd :=
  min (a.base.rho2 st s) a.η
/-- The capped grade-two decoder. -/
noncomputable def dec2 (x : ExtOrd) : ExtOrd := min (a.base.dec2 x) a.η

omit [DecidableEq P] in
/-- **Attainment**: the new cap is attained at the retained level-two witness. -/
theorem rho2_wit2C : a.rho2 st (a.base.wit2 st) = a.η := by
  unfold rho2; rw [Core3.rho2_wit2]; exact min_eq_right a.η_le

omit [DecidableEq P] in
theorem rho2_le_η (s : Core2 (gradeP := gradeP) (T := T)) : a.rho2 st s ≤ a.η := min_le_right _ _
omit [DecidableEq P] in
theorem rho1_le_η (H : Row1 gradeP T) : a.rho1 st H ≤ a.η := min_le_right _ _
omit [Fintype P] [DecidableEq P] in
theorem F_le_η (c : P) : a.F c ≤ a.η := min_le_right _ _

/-- The capped rows. -/
noncomputable def rowOn1 : Low1 gradeP T → ExtOrd := fun d => min (a.base.rowOn1 st d) a.η
noncomputable def rowOn2 : Low2 gradeP T → ExtOrd := fun d => min (a.base.rowOn2 st d) a.η

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 1`** for the capped cell. -/
theorem cross31C (H : Row1 gradeP T) :
    TransformsTo Low1.grade H.row (fun d => min (a.rowOn1 st d) (a.rho1 st H)) := by
  have hmax : ∀ d : Low1 gradeP T, Low1.grade d ≤ 1 := fun d => by
    rcases d with d | d
    · exact d.2
    · exact le_rfl
  have h := TransformsTo.capped hmax (a.η_vis.mono (by omega)) (a.base.cross31 st H)
  have heq : (fun d => min (min (a.base.rowOn1 st d) (a.base.rho1 st H)) a.η) =
      fun d => min (a.rowOn1 st d) (a.rho1 st H) := by
    funext d
    change min (min (a.base.rowOn1 st d) (a.base.rho1 st H)) a.η =
      min (min (a.base.rowOn1 st d) a.η) (min (a.base.rho1 st H) a.η)
    rw [min_min_min_comm, min_self]
  rw [heq] at h
  exact h

omit [DecidableEq P] in
/-- **Cross-level locality `3 → 2`** for the capped cell. -/
theorem cross32C (s : Core2 (gradeP := gradeP) (T := T)) :
    TransformsTo Low2.grade (s.row st) (fun d => min (a.rowOn2 st d) (a.rho2 st s)) := by
  have hmax : ∀ d : Low2 gradeP T, Low2.grade d ≤ 2 := fun d => by
    rcases d with d | d | d
    · exact d.2
    · exact Nat.le_succ 1
    · exact le_rfl
  have h := TransformsTo.capped hmax (a.η_vis.mono (by omega)) (a.base.cross32 st s)
  have heq : (fun d => min (min (a.base.rowOn2 st d) (a.base.rho2 st s)) a.η) =
      fun d => min (a.rowOn2 st d) (a.rho2 st s) := by
    funext d
    change min (min (a.base.rowOn2 st d) (a.base.rho2 st s)) a.η =
      min (min (a.base.rowOn2 st d) a.η) (min (a.base.rho2 st s) a.η)
    rw [min_min_min_comm, min_self]
  rw [heq] at h
  exact h

omit [DecidableEq P] in
/-- **The mixed square** for the capped decoder. -/
theorem mixed_squareC (s : Core2 (gradeP := gradeP) (T := T)) (H : Row1 gradeP T) :
    min (a.dec2 (s.rho st H)) (a.rho2 st s) = min (a.rho1 st H) (a.rho2 st s) := by
  unfold dec2 rho2 rho1
  rw [min_min_min_comm, min_self, Core3.mixed_square, ← min_min_min_comm, min_self]

/-! ## Same-level agreement, the capped meet, and repeated truncation -/

/-- The capped level-three meet. -/
noncomputable def meetC : ExtOrd := min (meet₃ st a.base b.base) (min a.η b.η)

/-- The complete capped lower row. -/
noncomputable def row : Low3 gradeP T → ExtOrd := fun d =>
  match d with
  | Sum.inl c => a.F c.1
  | Sum.inr (Sum.inl H) => a.rho1 st H
  | Sum.inr (Sum.inr (Sum.inl s)) => a.rho2 st s
  | Sum.inr (Sum.inr (Sum.inr t')) => min (meet₃ st a.base t') a.η

omit [DecidableEq P] in
theorem meetC_comm : a.meetC st b = b.meetC st a := by
  unfold meetC; rw [meet₃_comm, min_comm a.η]

omit [DecidableEq P] in
theorem meetC_le_left : a.meetC st b ≤ a.η := (min_le_right _ _).trans (min_le_left _ _)
omit [DecidableEq P] in
theorem meetC_le_right : a.meetC st b ≤ b.η := (min_le_right _ _).trans (min_le_right _ _)
omit [DecidableEq P] in
theorem meetC_le_meet : a.meetC st b ≤ meet₃ st a.base b.base := min_le_left _ _

omit [DecidableEq P] in
theorem meetC_selfVis : SelfVis 3 (a.meetC st b) :=
  selfVis_min (meet₃_selfVis st _ _) (selfVis_min a.η_vis b.η_vis)

omit [DecidableEq P] in
/-- **Same-level agreement of the capped rows at the capped meet**: every entry of the complete
lower row agrees below `meetC`. -/
theorem rowC_agree (d : Low3 gradeP T) :
    min (b.row st d) (b.meetC st a) = min (a.row st d) (b.meetC st a) := by
  have hm : b.meetC st a ≤ meet₃ st b.base a.base := b.meetC_le_meet st a
  have hagree := meet₃_agree st b.base a.base
  rcases d with c | H | s | c'
  · -- proper cells
    change min (min (b.base.F c.1) b.η) (b.meetC st a) = min (min (a.base.F c.1) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    by_cases hc : gradeP c.1 ≤ 3
    · have := hagree.1 c.1 hc
      rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
    · rw [b.base.F_bot c.1 (by omega), a.base.F_bot c.1 (by omega)]
  · change min (min (b.base.rho1 st H) b.η) (b.meetC st a) =
      min (min (a.base.rho1 st H) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    have := hagree.2.1 H
    rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
  · change min (min (b.base.rho2 st s) b.η) (b.meetC st a) =
      min (min (a.base.rho2 st s) a.η) (b.meetC st a)
    rw [min_assoc, min_eq_right (b.meetC_le_left st a), min_assoc,
      min_eq_right (b.meetC_le_right st a)]
    have := hagree.2.2 s
    rw [← min_eq_right hm, ← min_assoc, this, min_assoc]
  · -- level-three cells: the ultrametric identity on the base meets, then the caps
    change min (min (meet₃ st b.base c') b.η) (b.meetC st a) =
      min (min (meet₃ st a.base c') a.η) (b.meetC st a)
    have h1 := min_meet₃_le st b.base a.base c'
    have h2 := min_meet₃_le st a.base b.base c'
    rw [meet₃_comm st a.base b.base] at h2
    have hMb : b.meetC st a ≤ b.η := b.meetC_le_left st a
    have hMa : b.meetC st a ≤ a.η := b.meetC_le_right st a
    have hMm : b.meetC st a ≤ meet₃ st b.base a.base := b.meetC_le_meet st a
    apply le_antisymm
    · refine le_min (le_min ?_ ((min_le_right _ _).trans hMa)) (min_le_right _ _)
      calc min (min (meet₃ st b.base c') b.η) (b.meetC st a)
          ≤ min (meet₃ st b.base a.base) (meet₃ st b.base c') :=
            le_min ((min_le_right _ _).trans hMm) ((min_le_left _ _).trans (min_le_left _ _))
        _ ≤ meet₃ st a.base c' := h1
    · refine le_min (le_min ?_ ((min_le_right _ _).trans hMb)) (min_le_right _ _)
      calc min (min (meet₃ st a.base c') a.η) (b.meetC st a)
          ≤ min (meet₃ st b.base a.base) (meet₃ st a.base c') :=
            le_min ((min_le_right _ _).trans hMm) ((min_le_left _ _).trans (min_le_left _ _))
        _ ≤ meet₃ st b.base c' := h2

omit [Fintype P] [DecidableEq P] in
theorem Low3.grade_le_three (d : Low3 gradeP T) : Low3.grade d ≤ 3 := by
  rcases d with d | (d | (d | d))
  · exact d.2
  · exact by simp [Low3.grade]
  · exact by simp [Low3.grade]
  · exact le_rfl

omit [DecidableEq P] in
/-- **Same-level locality of the capped cells**, with the identity shifter and the capped meet as
suppressor through grade three. -/
theorem same3C : TransformsTo Low3.grade (a.row st) (fun d => min (b.row st d) (b.meetC st a)) := by
  refine ⟨fun k => if k ≤ 3 then b.meetC st a else ⊥, id, ?_, ?_, rfl, fun _ _ h => h,
    fun _ _ _ _ _ => rfl, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_mono (b.meetC_selfVis st a) h).symm
    · rfl
  · intro d
    dsimp only
    rw [ite_eq_left (Low3.grade_le_three d)]
    exact rowC_agree st a b d

/-! ### Repeated truncation and the represented meet -/

/-- Truncating a capped cell again: the same base, the minimum cap. -/
noncomputable def recap (η' : ExtOrd) (hη' : η' ∈ codedAlphabet 3 T) (hvis' : SelfVis 3 η') :
    CappedCore3 gradeP T where
  base := a.base
  η := min a.η η'
  η_mem := (codedAlphabet_isAlph 3 T).min_mem _ a.η_mem _ hη'
  η_vis := selfVis_min a.η_vis hvis'
  η_le := (min_le_left _ _).trans a.η_le

omit [Fintype P] [DecidableEq P] in
theorem recap_F (η') (hη' hvis') (c : P) : (a.recap η' hη' hvis').F c = min (a.F c) η' := by
  unfold F recap; dsimp only; rw [min_assoc]
omit [DecidableEq P] in
theorem recap_rho1 (η') (hη' hvis') (H : Row1 gradeP T) :
    (a.recap η' hη' hvis').rho1 st H = min (a.rho1 st H) η' := by
  unfold rho1 recap; dsimp only; rw [min_assoc]
omit [DecidableEq P] in
theorem recap_rho2 (η') (hη' hvis') (s : Core2 (gradeP := gradeP) (T := T)) :
    (a.recap η' hη' hvis').rho2 st s = min (a.rho2 st s) η' := by
  unfold rho2 recap; dsimp only; rw [min_assoc]

omit [Fintype P] [DecidableEq P] in
/-- **Repeated truncation reduces to the minimum cap** (provenance generates no history): the base
is retained and the caps combine by `min`. -/
theorem recap_recap_base (η' η'' : ExtOrd) (hη' hvis' hη'' hvis'') :
    ((a.recap η' hη' hvis').recap η'' hη'' hvis'').base = a.base := rfl
omit [Fintype P] [DecidableEq P] in
theorem recap_recap_η (η' η'' : ExtOrd) (hη' hvis' hη'' hvis'') :
    ((a.recap η' hη' hvis').recap η'' hη'' hvis'').η = min a.η (min η' η'') := by
  change min (min a.η η') η'' = _; rw [min_assoc]

omit [DecidableEq P] in
/-- The level-three meet of a core with itself is its cap. -/
theorem meet₃_self' (t : Core3 (gradeP := gradeP) (T := T)) : meet₃ st t t = t.γ := by
  apply le_antisymm
  · exact (meet₃_le st t t).trans (min_le_left _ _)
  · apply le_meet₃ st
    rw [mem_agreeSet₃ st]
    exact ⟨t.γ_mem, le_min le_rfl le_rfl, t.γ_vis, fun _ _ => rfl, fun _ => rfl, fun _ => rfl⟩

omit [DecidableEq P] in
/-- **The represented meet**: the capped meet of a cell with its own truncation is the truncation's
cap. -/
theorem meetC_recap (η') (hη' hvis') : a.meetC st (a.recap η' hη' hvis') = min a.η η' := by
  unfold meetC recap; dsimp only
  rw [meet₃_self', min_eq_right ((min_le_left _ _).trans a.η_le), ← min_assoc, min_self]

end CappedCore3

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CappedCoreCoding
section _Consolidated_006

/-! # Sharp coding and locality of the capped cores on the enlarged domain

Checks on the provenance-preserving capped cores (`Knight/CappedCore.lean`): the retained
grade-two witness row is sharply coded at its own grade (`retained_witness_row_coded`), the
capped grade-three rows are sharply coded at grade three (`capped_old_row_mem`,
`expandedRow_coded`), the domain enlarged by the capped cells themselves carries the same-level
locality (`expanded_same3`, on `ExpandedLow3`), repeated capping preserves the whole expanded row
(`expandedRow_recap`), a represented meet cell exists with the literal capped-row identity
(`represented_meet_rows`), and the bounded-alphabet core families are finite (`finite_core3`,
`finite_cappedCore3`).  Contributed as a review scout (2026-09-05) and graduated unchanged.
It does not construct a `SemScheme`; that is `Knight/FiniteAssembly.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

namespace VaughtConjecture.Knight.CappedCore3
open Transform Value ExtOrd
variable {P : Type*} [Fintype P] [DecidableEq P] {gradeP : P → ℕ} {T : ℕ}
variable (st : Setting gradeP T)

omit [Fintype P] [DecidableEq P] in
/-- Bounded alphabets really give finite core families; proof fields add no choices. -/
theorem finite_core3 [Finite P] : Finite (Core3 (gradeP := gradeP) (T := T)) := by
  let key (a : Core3 (gradeP := gradeP) (T := T)) :
      (P → ↥(codedAlphabet 3 T)) × ↥(codedAlphabet 3 T) :=
    (fun c => ⟨a.F c, by
      by_cases hc : gradeP c ≤ 3
      · exact a.F_mem c hc
      · rw [a.F_bot c (by omega)]
        exact bot_mem_codedAlphabet 3 T⟩, ⟨a.γ, a.γ_mem⟩)
  apply Finite.of_injective key
  intro a b hab
  have hF : a.F = b.F := by
    funext c
    exact congrArg (fun p => (p.1 c).val) hab
  have hγ : a.γ = b.γ := congrArg (fun p => p.2.val) hab
  cases a
  cases b
  dsimp only at hF hγ
  cases hF
  cases hγ
  rfl

omit [Fintype P] [DecidableEq P] in
/-- Provenance-retaining caps do not introduce an infinite history space. -/
theorem finite_cappedCore3 [Finite P] : Finite (CappedCore3 gradeP T) := by
  have : Finite (Core3 (gradeP := gradeP) (T := T)) := finite_core3
  let key (a : CappedCore3 gradeP T) :
      Core3 (gradeP := gradeP) (T := T) × ↥(codedAlphabet 3 T) :=
    (a.base, ⟨a.η, a.η_mem⟩)
  apply Finite.of_injective key
  intro a b hab
  have hbase : a.base = b.base := congrArg Prod.fst hab
  have hη : a.η = b.η := congrArg (fun p => p.2.val) hab
  cases a
  cases b
  dsimp only at hbase hη
  cases hbase
  cases hη
  rfl

omit [DecidableEq P] in
theorem core2_row_mem (s : Core2 (gradeP := gradeP) (T := T)) (d : Low2 gradeP T) :
    s.row st d ∈ codedAlphabet 2 T := by
  rcases d with c | H | t
  · exact s.F_mem c.1 c.2
  · exact s.rho_mem st H
  · exact meet₂_mem_V st s t

omit [DecidableEq P] in
/-- Retaining the original lower witness preserves its OWN owner's sharp code bound.
Its key set need not equal the truncated upper row's primitive range. -/
theorem retained_witness_row_coded (a : CappedCore3 gradeP T) (d : Low2 gradeP T) :
    IsCodedLabel 2 ((a.base.wit2 st).row st d) :=
  (codedAlphabet_isAlph 2 T).coded _ (core2_row_mem st (a.base.wit2 st) d)

omit [DecidableEq P] in
theorem capped_old_row_mem (a : CappedCore3 gradeP T) (d : Low3 gradeP T) :
    a.row st d ∈ codedAlphabet 3 T := by
  rcases d with c | H | s | t
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.F_mem c.1 c.2) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.rho1_mem st H) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (a.base.rho2_mem st s) _ a.η_mem
  · exact (codedAlphabet_isAlph 3 T).min_mem _ (meet₃_mem_V st a.base t) _ a.η_mem

abbrev ExpandedLow3 :=
  {c : P // gradeP c ≤ 3} ⊕ Row1 gradeP T ⊕
    Core2 (gradeP := gradeP) (T := T) ⊕ CappedCore3 gradeP T

def project : ExpandedLow3 (gradeP := gradeP) (T := T) → Low3 gradeP T
  | .inl c => .inl c
  | .inr (.inl H) => .inr (.inl H)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl s))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr a.base))

noncomputable def entryCap : ExpandedLow3 (gradeP := gradeP) (T := T) → ExtOrd
  | .inl _ => ⊤
  | .inr (.inl _) => ⊤
  | .inr (.inr (.inl _)) => ⊤
  | .inr (.inr (.inr a)) => a.η

noncomputable def expandedRow (a : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) : ExtOrd :=
  min (a.row st (project d)) (entryCap d)

omit [DecidableEq P] in
/-- The genuinely new entries are precisely the capped meets. -/
theorem expandedRow_at_capped (a b : CappedCore3 gradeP T) :
    expandedRow st a (.inr (.inr (.inr b))) = a.meetC st b := by
  change min (min (meet₃ st a.base b.base) a.η) b.η = _
  exact min_assoc _ _ _

omit [DecidableEq P] in
theorem expandedRow_coded (a : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    IsCodedLabel 3 (expandedRow st a d) := by
  apply (codedAlphabet_isAlph 3 T).coded
  rcases d with c | H | s | b
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inl c)
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inr (.inl H))
  · simpa only [expandedRow, entryCap, project, min_eq_left le_top] using
      capped_old_row_mem st a (.inr (.inr (.inl s)))
  · exact (codedAlphabet_isAlph 3 T).min_mem _
      (capped_old_row_mem st a (project (.inr (.inr (.inr b))))) _ b.η_mem

omit [DecidableEq P] in
theorem expandedRow_agree (a b : CappedCore3 gradeP T)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    min (expandedRow st b d) (b.meetC st a) =
      min (expandedRow st a d) (b.meetC st a) := by
  have h := rowC_agree st a b (project d)
  calc min (expandedRow st b d) (b.meetC st a)
      = min (min (b.row st (project d)) (b.meetC st a)) (entryCap d) := by
        unfold expandedRow; ac_rfl
    _ = min (min (a.row st (project d)) (b.meetC st a)) (entryCap d) :=
      congrArg (fun v => min v (entryCap d)) h
    _ = min (expandedRow st a d) (b.meetC st a) := by
        unfold expandedRow; ac_rfl

omit [DecidableEq P] in
/-- Repeated capping preserves the complete expanded row, including new/new entries. -/
theorem expandedRow_recap (a : CappedCore3 gradeP T) (η : ExtOrd)
    (hη : η ∈ codedAlphabet 3 T) (hv : SelfVis 3 η)
    (d : ExpandedLow3 (gradeP := gradeP) (T := T)) :
    expandedRow st (a.recap η hη hv) d = min (expandedRow st a d) η := by
  have hrow : (a.recap η hη hv).row st (project d) = min (a.row st (project d)) η := by
    rcases d with c | H | s | b <;>
      simp only [project, row, F, rho1, rho2, recap] <;> exact (min_assoc _ _ _).symm
  unfold expandedRow
  rw [hrow]
  ac_rfl

omit [DecidableEq P] in
/-- A represented meet cell with the literal capped-row identity on the expanded domain. -/
theorem represented_meet_rows (a b : CappedCore3 gradeP T) :
    ∃ m : CappedCore3 gradeP T, m.η = a.meetC st b ∧
      ∀ d : ExpandedLow3 (gradeP := gradeP) (T := T),
        expandedRow st m d = min (expandedRow st a d) (a.meetC st b) ∧
        expandedRow st m d = min (expandedRow st b d) (a.meetC st b) := by
  have hm : a.meetC st b ∈ codedAlphabet 3 T :=
    (codedAlphabet_isAlph 3 T).min_mem _ (meet₃_mem_V st a.base b.base) _
      ((codedAlphabet_isAlph 3 T).min_mem _ a.η_mem _ b.η_mem)
  let m := a.recap (a.meetC st b) hm (a.meetC_selfVis st b)
  refine ⟨m, min_eq_right (a.meetC_le_left st b), fun d => ?_⟩
  have he := expandedRow_recap st a (a.meetC st b) hm (a.meetC_selfVis st b) d
  exact ⟨he, he.trans (expandedRow_agree st b a d)⟩

omit [DecidableEq P] in
/-- Same-level locality now includes ALL of the newly capped cells as arguments. -/
theorem expanded_same3 (a b : CappedCore3 gradeP T) :
    TransformsTo (fun d => Low3.grade (project d)) (expandedRow st a)
      (fun d => min (expandedRow st b d) (b.meetC st a)) := by
  refine ⟨fun k => if k ≤ 3 then b.meetC st a else ⊥, id, ?_, ?_, rfl,
    fun _ _ h => h, fun _ _ _ _ _ => rfl, ?_⟩
  · intro n m hnm
    dsimp only
    split_ifs with h1 h2 h2
    · exact le_rfl
    · omega
    · exact bot_le
    · exact le_rfl
  · intro n
    dsimp only
    split_ifs with h
    · exact (selfVis_mono (b.meetC_selfVis st a) h).symm
    · rfl
  · intro d
    dsimp only
    rw [ite_eq_left (Low3.grade_le_three (project d))]
    exact expandedRow_agree st a b d

end VaughtConjecture.Knight.CappedCore3

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CodedWitness
section _Consolidated_007

/-! # Base labellings, their counted recoding, and the decoder

The full-scope families of the one-reference tower are built from **base labellings**: labellings
of the base cells of grade `≤ k` that respect the base semantics (`RespectsBase`: orderly, local at
every base controller, available among the base cells).  Restriction to a lower grade preserves
respect (`RespectsBase.restrict`).

A level-two member owns, at level one, the **counted recoding** of its grade-`≤ 1` part
(`Knight/CountedRecoding.lean`, `Knight/CountedEncoding.lean`): the coded labelling
`encT 1 S ∘ F` respects the base semantics again (`RespectsBase.encode`) — locality by the
capped-locality recoding theorem `coded_locality_S` with the encoding's monotonicity on keyed
values, orderliness by `code_selfVis`, availability by `encT_le_keyed` — and takes coded values
with blocks bounded by the number of base cells (`encT_mem_alph`).  The decoder `shift 1 S γ` is a
`Decoder 1 c` for every cap (`shiftDecoder`): it fixes `⊥`, is monotone, its `⊥` outputs are stable
under visibility replacement, and it commutes with replacement at threshold `≤ 1`
(`shift_evr_of_le`).  Its outputs at self-visible inputs are self-visible at grade one
(`shift_selfVis_one`) and, for a value set coded at grade two, coded at grade two
(`shift_isCoded_two`).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## Base labellings -/

/-- The base cells of grade at most `k`. -/
abbrev BaseCells (D₀ : CellScheme A) (k : ℕ) : Type := {d : Cell D₀ // D₀.grade d ≤ k}

/-- A labelling of the base cells of grade `≤ k` **respects the base semantics**: orderly, local at
every base controller of grade `≤ k`, available among the base cells. -/
structure RespectsBase (sem₀ : Semantics D₀) (k : ℕ) (F : BaseCells D₀ k → ExtOrd) : Prop where
  /-- Each label is self-visible at its cell's grade. -/
  orderly : ∀ d, SelfVis (D₀.grade d.1) (F d)
  /-- Locality at every base controller. -/
  locality : ∀ y : BaseCells D₀ k,
    TransformsTo (fun d : D₀.below (D₀.cell y.1) => D₀.grade d.1) (sem₀.E y.1)
      (fun d => min (F ⟨d.1, (d.2.2 : D₀.grade d.1 ≤ D₀.grade y.1).trans y.2⟩) (F y))
  /-- Availability among the base cells. -/
  availability : ∀ Sig Xi₀ : BaseCells D₀ k, D₀.scope Sig.1 ⊆ D₀.scope Xi₀.1 →
    D₀.grade Sig.1 = D₀.grade Xi₀.1 →
    ∃ Xi : BaseCells D₀ k, D₀.cell Xi.1 = D₀.cell Xi₀.1 ∧ F Sig ≤ F Xi

variable {sem₀ : Semantics D₀}

/-- Restriction of a base labelling to a lower grade. -/
def BaseCells.restrict {j k : ℕ} (hjk : j ≤ k) (F : BaseCells D₀ k → ExtOrd) :
    BaseCells D₀ j → ExtOrd :=
  fun d => F ⟨d.1, d.2.trans hjk⟩

/-- Restriction preserves respect. -/
theorem RespectsBase.restrict {k : ℕ} {F : BaseCells D₀ k → ExtOrd} (h : RespectsBase sem₀ k F)
    {j : ℕ} (hjk : j ≤ k) : RespectsBase sem₀ j (BaseCells.restrict hjk F) where
  orderly d := h.orderly ⟨d.1, d.2.trans hjk⟩
  locality y := h.locality ⟨y.1, y.2.trans hjk⟩
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability ⟨Sig.1, Sig.2.trans hjk⟩ ⟨Xi₀.1, Xi₀.2.trans hjk⟩ hs hg
    refine ⟨⟨Xi.1, ?_⟩, hXi, hle⟩
    unfold CellScheme.grade
    rw [hXi]
    exact Xi₀.2

/-- The constantly-`⊥` labelling respects the base semantics. -/
theorem respectsBase_bot (sem₀ : Semantics D₀) (k : ℕ) :
    RespectsBase sem₀ k (fun _ : BaseCells D₀ k => ⊥) where
  orderly d := (extVisibilityReplace_bot (D₀.grade d.1) (D₀.grade d.1)).symm
  locality y :=
    ⟨fun _ => ⊤, fun _ => ⊥, fun _ _ _ => le_refl ⊤, fun _ => rfl, rfl, monotone_const,
      fun _ _ _ _ _ => (extVisibilityReplace_bot _ _).symm, fun _ => by simp⟩
  availability Sig Xi₀ _ _ := ⟨Xi₀, rfl, le_rfl⟩

/-! ## The counted recoding of a base labelling -/

section Encode

variable {l : ℕ} {F : BaseCells D₀ l → ExtOrd}

/-- The value set of a base labelling: its ordinal values. -/
noncomputable def baseRange (F : BaseCells D₀ l → ExtOrd) : Finset Ordinal.{0} := primRange F

theorem keyed_baseRange (F : BaseCells D₀ l → ExtOrd) (d : BaseCells D₀ l) :
    Keyed l (baseRange F) (F d) :=
  keyed_target l F d

/-- **The counted recoding respects the base semantics.** -/
theorem RespectsBase.encode (h : RespectsBase sem₀ l F) :
    RespectsBase sem₀ l (fun d => encT l (baseRange F) (F d)) where
  orderly d := by
    rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
    · rw [hb, encT_bot]; exact selfVis_bot _
    · rw [ht, encT_top]; exact extVisibilityReplace_top _ _
    · rw [hv, encT_ofOrd, encOrdK_eq_code]
      have ho := h.orderly d
      rw [hv, selfVis_ofOrd_iff] at ho
      exact code_selfVis _ _ ho d.2
  locality y := by
    let _ : Fintype (D₀.below (D₀.cell y.1)) := Fintype.ofFinite _
    have key := coded_locality_S (fun d : D₀.below (D₀.cell y.1) => D₀.grade d.1) (sem₀.E y.1)
      (fun d => F ⟨d.1, (d.2.2 : D₀.grade d.1 ≤ D₀.grade y.1).trans y.2⟩)
      ⟨y.1, GradedLe.refl _⟩ (fun d => d.2.2) (fun d => h.orderly _) (h.locality y) y.2
      (baseRange F) (fun d => keyed_min _ _ (keyed_baseRange F _) (keyed_baseRange F _))
    convert key using 1
    funext d
    exact (encT_min_keyed _ _ (keyed_baseRange F _) (keyed_baseRange F _)).symm
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hXi, hle⟩ := h.availability Sig Xi₀ hs hg
    exact ⟨Xi, hXi, encT_le_keyed _ _ (keyed_baseRange F _) (keyed_baseRange F _) hle⟩

/-- The number of keys is at most the number of base cells. -/
theorem card_keys_baseRange_le (F : BaseCells D₀ l → ExtOrd) :
    (keys l (baseRange F)).card ≤ Fintype.card (BaseCells D₀ l) := by
  classical
  calc (keys l (baseRange F)).card ≤ (baseRange F).card := Finset.card_image_le
    _ ≤ (Finset.univ : Finset (BaseCells D₀ l)).card := by
        unfold baseRange primRange
        calc (Finset.univ.biUnion fun d : BaseCells D₀ l =>
              match F d with | some (some v) => ({v} : Finset Ordinal.{0}) | _ => ∅).card
            ≤ ∑ d : BaseCells D₀ l,
                (match F d with | some (some v) => ({v} : Finset Ordinal.{0}) | _ => ∅).card :=
              Finset.card_biUnion_le
          _ ≤ ∑ _d : BaseCells D₀ l, 1 := by
              refine Finset.sum_le_sum fun d _ => ?_
              rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
              · rw [hb]; exact zero_le_one
              · rw [ht]; exact zero_le_one
              · rw [hv]; exact le_rfl
          _ = (Finset.univ : Finset (BaseCells D₀ l)).card := by simp
    _ = Fintype.card (BaseCells D₀ l) := Finset.card_univ

/-- The coded values lie in the alphabet at grade `l` once the block bound exceeds the number of
base cells by two. -/
theorem encT_mem_alph {I : ℕ} (hI : Fintype.card (BaseCells D₀ l) + 2 ≤ I)
    (F : BaseCells D₀ l → ExtOrd) (d : BaseCells D₀ l) (hne : F d ≠ ⊤) :
    encT l (baseRange F) (F d) ∈ alph l I := by
  rcases ExtOrd.cases (F d) with hb | ht | ⟨v, hv⟩
  · rw [hb, encT_bot]; exact bot_mem_alph _ _
  · exact absurd ht hne
  · rw [hv, encT_ofOrd, encOrdK_eq_code]
    refine mem_alph_iff.mpr (Or.inr ⟨blockOf l (baseRange F) v, min (finitePart v) l, ?_, ?_, rfl⟩)
    · have h1 := blockOfKey_le l (baseRange F) (keyOrd l v)
      have h2 := card_keys_baseRange_le F
      unfold blockOf
      omega
    · omega

/-- The cap code lies in the alphabet. -/
theorem capCode_mem_alph {I : ℕ} (hI : Fintype.card (BaseCells D₀ l) + 2 ≤ I)
    (F : BaseCells D₀ l → ExtOrd) : ofOrd (capCode l (baseRange F)) ∈ alph l I := by
  refine mem_alph_iff.mpr (Or.inr ⟨(keys l (baseRange F)).card + 1, l, ?_, by omega, rfl⟩)
  have := card_keys_baseRange_le F
  omega

end Encode

/-! ## The decoder -/

section Decode

variable (S : Finset Ordinal.{0}) {γ : ExtOrd}

/-- **The counted decoder is a decoder** at grade one under every cap. -/
noncomputable def shiftDecoder (hγ : SelfVis 1 γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) (c : ExtOrd) :
    Decoder 1 c where
  toFun := shift 1 S γ
  bot := shift_bot 1 S γ
  mono := shift_mono 1 S γ hγ hS
  bot_evr a k i h := shift_evr_of_bot 1 S γ a k i h
  comm a _ hk _ _ hi := shift_evr_of_le 1 S γ hγ hk a hi

/-- A key with nonzero finite part has finite part above the grade. -/
theorem one_lt_finitePart_of_mem_keys {κ : Ordinal.{0}} (hκ : κ ∈ keys 1 S)
    (h0 : finitePart κ ≠ 0) : 1 < finitePart κ := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  rcases finitePart_keyOrd 1 v with h | h
  · exact absurd h h0
  · exact h

/-- A key with zero finite part is its own limit part. -/
theorem limitPart_eq_of_finitePart_eq_zero {κ : Ordinal.{0}} (h0 : finitePart κ = 0) :
    limitPart κ = κ := by
  have := limitPart_add_finitePart κ
  rw [h0, Nat.cast_zero, add_zero] at this
  exact this

/-- **Decoder outputs are self-visible at grade one** when the input is. -/
theorem shift_selfVis_one (hγ : SelfVis 1 γ) {x : ExtOrd} (hx : SelfVis 1 x) :
    SelfVis 1 (shift 1 S γ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact selfVis_bot _
  · rw [shift_top]; exact hγ
  · rw [shift_ofOrd]
    split_ifs with h
    · exact hγ
    · rcases hκ : keyAt 1 S (blockIdx α) with _ | κ
      · exact selfVis_bot _
      · have hmem := keyAt_mem 1 S hκ
        rw [selfVis_ofOrd_iff]
        unfold decodeIn
        split_ifs with h0
        · rw [selfVis_ofOrd_iff] at hx
          have hlp := limitPart_eq_of_finitePart_eq_zero h0
          rw [← hlp, finitePart_limitPart_add_nat]
          omega
        · exact (one_lt_finitePart_of_mem_keys S hmem h0).le

/-- **Decoder outputs are coded at grade two** when the cap is and every value is. -/
theorem shift_isCoded_two (hγ : IsCodedLabel 2 γ) (hS : ∀ v ∈ S, IsCodedLabel 2 (ofOrd v))
    (x : ExtOrd) : IsCodedLabel 2 (shift 1 S γ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact Or.inl rfl
  · rw [shift_top]; exact hγ
  · rw [shift_ofOrd]
    split_ifs with h
    · exact hγ
    · rcases hκ : keyAt 1 S (blockIdx α) with _ | κ
      · exact Or.inl rfl
      · have hmem := keyAt_mem 1 S hκ
        obtain ⟨v, hv, hκv⟩ := Finset.mem_image.mp hmem
        rcases hS v hv with hb | ⟨i, j, hj, hij⟩
        · exact absurd hb (ofOrd_ne_bot v)
        · have hvij : v = Ordinal.omega0 * i + j := ofOrd_inj.mp hij
          dsimp only
          unfold decodeIn
          split_ifs with h0
          · refine Or.inr ⟨i, min (finitePart α) 1, by omega, ?_⟩
            have hlp := limitPart_eq_of_finitePart_eq_zero h0
            rw [← hκv, hvij, limitPart_keyOrd, limitPart_mul_add] at hlp
            rw [← hκv, hvij, ← hlp]
          · refine Or.inr ⟨i, j, hj, ?_⟩
            unfold keyOrd at hκv
            split_ifs at hκv with hle
            · exfalso
              apply h0
              rw [← hκv, finitePart_limitPart]
            · rw [← hκv, hvij]

end Decode

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.ContextSourceRowRespect
section _Consolidated_008

/-! # The candidate controller row respects the inherited rows

The first unsupported obligation of `Knight/ContextSourceRow.lean` — that the candidate
controller row `sourceRow` be a transformation target of every inherited row of the context —
is discharged here, **without transitivity of `⇒`**, by the keyed capped recoding of
`Knight/CappedLocalityRecoding.lean` and the Cap Lemma: the recoding is
`codeLabel x = min (encT x) capCode` (`codeLabel_eq_cap`), every context label is keyed
(`keyed_label`), so the coded ambient locality `coded_locality_S` transports each inherited
row's locality to the recoded labels and the Cap Lemma caps it at the cap code
(`inherited_locality`).  With orderliness and inherited availability
(`codeLabel_le`: the recoding is monotone on keyed labels) this is respect of the base rows
through grade `N` (`inherited_respectsBase`, `RespectsBase`).  The threshold `N` is arbitrary.

**Provenance.**  Ported verbatim, with attribution, from the reviewer's checked standalone
diagnostic `context-source-row-review.lean` (2026-09-14) on PR #460 at `feb6b4b`; standard
axioms only.  No new carrier, no mixed rows and no bountifulness is asserted.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.ContextSourceRow

open AmalgamationPlan Transform Value ExtOrd

universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ}
  {t : Fin n ↪ M} {r : BlockRequest} (C : ReferenceContext R t [r])

theorem codeLabel_eq_cap (x : ExtOrd) :
    codeLabel C x =
      min (encT C.N (vals C) x)
        (ofOrd (capCode C.N (vals C))) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (min_eq_left bot_le).symm
  · exact (min_eq_right le_top).symm
  · exact (min_eq_left (ofOrd_le_ofOrd.mpr
      (code_le_capCode C.N (vals C) v))).symm

theorem keyed_label (d : Cell C.p₀.scheme.scheme) :
    Keyed C.N (vals C) (C.p₀.label d) := by
  rcases ExtOrd.cases (C.p₀.label d) with hb | ht | ⟨v, hv⟩
  · rw [hb]; exact keyed_bot _ _
  · rw [ht]; exact keyed_top _ _
  · rw [hv]
    exact keyed_of_mem _ _ (mem_vals_of_label C hv)

theorem inherited_locality
    (c : {d : Cell C.p₀.scheme.scheme // C.p₀.scheme.scheme.grade d ≤ C.N}) :
    TransformsTo
      (fun d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1) =>
        C.p₀.scheme.scheme.grade d.1)
      (C.p₀.scheme.rows.E c.1)
      (fun d => min
        (sourceRow C (Sum.inl ⟨d.1, d.2.2.trans c.2⟩))
        (sourceRow C (Sum.inl c))) := by
  classical
  let _ : Fintype (C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1)) :=
    Fintype.ofFinite _
  have hc := coded_locality_S
    (fun d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1) =>
      C.p₀.scheme.scheme.grade d.1)
    (C.p₀.scheme.rows.E c.1) (fun d => C.p₀.label d.1)
    ⟨c.1, GradedLe.refl _⟩
    (fun d => d.2.2) (fun d => (C.p₀.respects.orderly d.1).symm)
    (C.p₀.respects.locality c.1) c.2 (vals C)
    (fun d => keyed_min _ _ (keyed_label C d.1) (keyed_label C c.1))
  have ht := hc.cap (fun d => d.2.2.trans c.2)
    (capCode_selfVis C.N (vals C))
  convert ht using 1
  funext d
  dsimp only [sourceRow, actual]
  rw [codeLabel_eq_cap, codeLabel_eq_cap,
    encT_min_keyed _ _ (keyed_label C d.1) (keyed_label C c.1),
    min_min_min_comm, min_self]

theorem codeLabel_le {x y : ExtOrd}
    (hx : Keyed C.N (vals C) x)
    (hy : Keyed C.N (vals C) y) (hxy : x ≤ y) :
    codeLabel C x ≤ codeLabel C y := by
  rw [codeLabel_eq_cap, codeLabel_eq_cap]
  exact min_le_min (encT_le_keyed _ _ hx hy hxy) le_rfl

theorem inherited_respectsBase :
    RespectsBase C.p₀.scheme.rows C.N
      (fun d => sourceRow C (Sum.inl d)) where
  orderly d := by
    change SelfVis (C.p₀.scheme.scheme.grade d.1)
      (codeLabel C (C.p₀.label d.1))
    rcases hl : C.p₀.label d.1 with _ | _ | v
    · exact selfVis_bot _
    · exact (capCode_selfVis _ _).mono d.2
    · exact code_selfVis _ _
        (grade_le_finitePart_of_label C.p₀ d.1 hl) d.2
  locality c := inherited_locality C c
  availability d e hs hg := by
    obtain ⟨f, hf, hle⟩ := C.p₀.respects.availability d.1 e.1 hs hg
    have hfn : C.p₀.scheme.scheme.grade f ≤ C.N := by
      unfold CellScheme.grade
      rw [hf]
      exact e.2
    exact ⟨⟨f, hfn⟩, hf, codeLabel_le C (keyed_label C d.1) (keyed_label C f) hle⟩

end VaughtConjecture.Knight.ContextSourceRow

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CrossGradeRecoding
section _Consolidated_009

/-! # The cross-grade recoding transformation

The reviewer's assignment (2026-09-15): the faithful transformation between two new rows that
recode the same labels at two grades — retaining actual occurrences, controller caps and
literal top; a triangle identity for codes is not by itself that transformation.

**The statement.**  On any family of cells of grade `≤ l'` labelled in `S ∪ {⊥, ⊤}`, the
counted encoding at `l'` transforms (Def. 2.3.9, faithful, unguarded clause 5) to the counted
encoding at any `l ≥ l'`, capped at any `ρ` self-visible at `l'` (`crossGrade_transformsTo`);
in the literal-top form used by the actual rows, where `⊤` is coded as the cap code, the
capped encodings transform likewise (`crossGrade_transformsTo_capped`).  **The witness** is
explicit: the shifter decodes at `l'` and re-encodes at `l` (`encT l S ∘ shift l' S ⊤`, capped
at the cap code in the literal-top form), the suppressor is `ρ` through grade `l'` and `⊥`
above.  No transitivity of `⇒` is used: every clause is verified on the composite directly —
the decoder's outputs are keyed at every higher level (`keyed_shift`), so the encoding is
monotone on them; clause 5 at thresholds `≤ l'` is the decoder's and the encoder's commutation
with replacement, and above `l'` the suppressor is `⊥` and the decoder propagates `⊥`; the
composite recovers the higher encoding on the value set (`encT_shift_encT`).

**On the actual context** (`ContextSourceRow.crossGrade_actual`): the candidate rows over the
receiver's reference context at two grades `l' ≤ l` — the actual labels and the requested
value recoded at each grade (`codeLabelAt`, which at grade `N` is the candidate controller row,
`codeLabelAt_N`) — satisfy the locality a lower new cell owes a higher one, with the higher row's
own value at the lower cell as the cap.  This discharges obligation (2) of the mixed-cell
isolation in `Knight/ContextSourceRow.lean`'s successor record for rows that recode the actual
labels; the own values of new cells (1) and bountifulness at the mixed pairs (3) are untouched.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section CrossGrade

variable (l l' : ℕ) (S : Finset Ordinal.{0})

/-- **The decoder's outputs are keyed at every higher level**: a decoded value is `⊥`, `⊤`
(the cap), a block key plus an offset `≤ l'`, or a large key — all keyed at `l ≥ l'`. -/
theorem keyed_shift (hll' : l' ≤ l) (x : ExtOrd) : Keyed l S (shift l' S ⊤ x) := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]
    exact keyed_bot l S
  · rw [shift_top]
    exact keyed_top l S
  · rw [shift_ofOrd]
    split_ifs with h
    · exact keyed_top l S
    · rcases hk : keyAt l' S (blockIdx α) with _ | κ
      · exact keyed_bot l S
      · obtain ⟨v, hv, hvκ⟩ := Finset.mem_image.mp (keyAt_mem l' S hk)
        change Keyed l S (ofOrd (decodeIn l' κ (finitePart α)))
        unfold decodeIn
        split_ifs with h0
        · have hfp : finitePart v ≤ l' := by
            by_contra hfp
            rw [← hvκ] at h0
            unfold keyOrd at h0
            rw [ite_eq_right hfp] at h0
            exact hfp (h0 ▸ Nat.zero_le _)
          have hκlp : κ = limitPart v := by
            rw [← hvκ]
            unfold keyOrd
            rw [ite_eq_left hfp]
          subst hκlp
          refine Or.inr (Or.inr ⟨_, rfl, ?_⟩)
          have hkey : keyOrd l (limitPart v + ((min (finitePart α) l' : ℕ) : Ordinal)) =
              limitPart v := by
            unfold keyOrd
            rw [finitePart_limitPart_add_nat, ite_eq_left ((min_le_right _ _).trans hll'),
              limitPart_limitPart_add_nat]
          rw [hkey]
          refine Finset.mem_image.mpr ⟨v, hv, ?_⟩
          unfold keyOrd
          rw [ite_eq_left (hfp.trans hll')]
        · have hκv : κ = v := by
            rw [← hvκ]
            unfold keyOrd
            split_ifs with hfp
            · exfalso
              apply h0
              rw [← hvκ]
              unfold keyOrd
              rw [ite_eq_left hfp]
              exact finitePart_limitPart v
            · rfl
          subst hκv
          exact Or.inr (Or.inr ⟨_, rfl, keyOrd_mem_keys l S hv⟩)

/-- Decoding at `l'` and re-encoding at `l` recovers the encoding at `l` on `S`-valued labels. -/
theorem encT_shift_encT {x : ExtOrd} (hx : x = ⊥ ∨ x = ⊤ ∨ ∃ v ∈ S, x = ofOrd v) :
    encT l S (shift l' S ⊤ (encT l' S x)) = encT l S x := by
  rcases hx with rfl | rfl | ⟨v, hv, rfl⟩
  · rfl
  · rfl
  · rw [encT_ofOrd l' S, encOrdK_eq_code, shift_code l' S ⊤ hv]

/-- **The cross-grade recoding transformation**: on cells of grade `≤ l'` labelled in
`S ∪ {⊥, ⊤}`, the encoding at `l'` transforms to the encoding at `l ≥ l'` capped at any `ρ`
self-visible at `l'`.  Witness: decode at `l'`, re-encode at `l`; suppressor `ρ` through `l'`. -/
theorem crossGrade_transformsTo {D : Type*} (grade : D → ℕ) (hll' : l' ≤ l)
    (hgr : ∀ d, grade d ≤ l') (p : D → ExtOrd)
    (hp : ∀ d, p d = ⊥ ∨ p d = ⊤ ∨ ∃ v ∈ S, p d = ofOrd v) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo grade (fun d => encT l' S (p d)) (fun d => min (encT l S (p d)) ρ) := by
  refine ⟨fun k => if k ≤ l' then ρ else ⊥, fun x => encT l S (shift l' S ⊤ x),
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro k
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · change encT l S (shift l' S ⊤ ⊥) = ⊥
    rw [shift_bot]
    rfl
  · intro x y hxy
    exact encT_le_keyed l S (keyed_shift l l' S hll' x) (keyed_shift l l' S hll' y)
      (shift_mono l' S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top) hxy)
  · intro x k hle i hi
    dsimp only at hle ⊢
    by_cases hk : k ≤ l'
    · rw [shift_evr_of_le l' S ⊤ (extVisibilityReplace_top _ _) hk x hi,
        encT_evr_of_le l S (hk.trans hll') _ hi]
    · rw [ite_eq_right hk] at hle
      have hbot : encT l S (shift l' S ⊤ x) = ⊥ := le_bot_iff.mp hle
      have hbot' := (encT_eq_bot_iff l S _).mp hbot
      rw [shift_evr_of_bot l' S ⊤ x k i hbot', hbot, encT_bot, extVisibilityReplace_bot]
  · intro d
    dsimp only
    rw [ite_eq_left (hgr d), encT_shift_encT l l' S (hp d)]

/-- **The literal-top form**: with `⊤` coded as the cap code at each grade, the capped encoding
at `l'` transforms to the capped encoding at `l ≥ l'`, capped at `ρ`.  Witness: decode at
`l'`, re-encode at `l`, cap at the cap code of `l`. -/
theorem crossGrade_transformsTo_capped {D : Type*} (grade : D → ℕ) (hll' : l' ≤ l)
    (hgr : ∀ d, grade d ≤ l') (p : D → ExtOrd)
    (hp : ∀ d, p d = ⊥ ∨ p d = ⊤ ∨ ∃ v ∈ S, p d = ofOrd v) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo grade (fun d => min (encT l' S (p d)) (ofOrd (capCode l' S)))
      (fun d => min (min (encT l S (p d)) (ofOrd (capCode l S))) ρ) := by
  have hcapvis : ∀ k, k ≤ l' → SelfVis k (ofOrd (capCode l S)) :=
    fun k hk => (capCode_selfVis l S).mono (hk.trans hll')
  have hmono : Monotone (fun x => encT l S (shift l' S ⊤ x)) := fun x y hxy =>
    encT_le_keyed l S (keyed_shift l l' S hll' x) (keyed_shift l l' S hll' y)
      (shift_mono l' S ⊤ (extVisibilityReplace_top _ _) (fun _ _ => le_top) hxy)
  refine ⟨fun k => if k ≤ l' then ρ else ⊥,
    fun x => min (encT l S (shift l' S ⊤ x)) (ofOrd (capCode l S)), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro k
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · change min (encT l S (shift l' S ⊤ ⊥)) _ = ⊥
    rw [shift_bot, encT_bot]
    exact min_eq_left bot_le
  · exact hmono.min monotone_const
  · intro x k hle i hi
    dsimp only at hle ⊢
    by_cases hk : k ≤ l'
    · rw [shift_evr_of_le l' S ⊤ (extVisibilityReplace_top _ _) hk x hi,
        encT_evr_of_le l S (hk.trans hll') _ hi,
        (extVisibilityReplace_mono k i hi).map_min,
        evr_eq_self_of_selfVis (hcapvis k hk) i]
    · rw [ite_eq_right hk] at hle
      have hbot : min (encT l S (shift l' S ⊤ x)) (ofOrd (capCode l S)) = ⊥ := le_bot_iff.mp hle
      rcases min_eq_bot.mp hbot with hb | hb
      · have hbot' := (encT_eq_bot_iff l S _).mp hb
        rw [shift_evr_of_bot l' S ⊤ x k i hbot', hbot, encT_bot, extVisibilityReplace_bot]
        exact min_eq_left bot_le
      · exact absurd hb (ofOrd_ne_bot _)
  · intro d
    dsimp only
    rw [ite_eq_left (hgr d)]
    rcases hp d with h | h | ⟨v, hv, h⟩ <;> rw [h]
    · simp only [encT_bot, shift_bot, min_eq_left bot_le]
    · simp only [encT_top, min_eq_right le_top, shift_capCode]
    · rw [encT_ofOrd l' S, encOrdK_eq_code,
        min_eq_left (ofOrd_le_ofOrd.mpr (code_le_capCode l' S v)), shift_code l' S ⊤ hv]

end CrossGrade

/-! ## On the actual context -/

namespace ContextSourceRow

universe w

variable {α : LimitStage} {M : Type w} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {r : BlockRequest} (C : ReferenceContext R t [r])

/-- The recoding of a label at grade `l` over the context's values, `⊤` as the cap code. -/
noncomputable def codeLabelAt (l : ℕ) (x : ExtOrd) : ExtOrd :=
  min (encT l (vals C) x) (ofOrd (capCode l (vals C)))

/-- At the threshold `N` this is the candidate controller row's recoding. -/
theorem codeLabelAt_N (x : ExtOrd) : codeLabelAt C C.N x = codeLabel C x :=
  (codeLabel_eq_cap C x).symm

/-- The actual labels lie in the context's values, `⊥` or `⊤`. -/
theorem actual_mem (c : cellType C) :
    actual C c = ⊥ ∨ actual C c = ⊤ ∨ ∃ v ∈ vals C, actual C c = ofOrd v := by
  rcases c with d | u
  · change C.p₀.label d.1 = ⊥ ∨ C.p₀.label d.1 = ⊤ ∨ ∃ v ∈ vals C, C.p₀.label d.1 = ofOrd v
    rcases ExtOrd.cases (C.p₀.label d.1) with h | h | ⟨v, h⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr ⟨v, mem_vals_of_label C h, h⟩)
  · exact Or.inr (Or.inr ⟨r.value, value_mem_vals C, rfl⟩)

/-- **Cross-grade locality between two candidate rows over the actual context**: on the cells
of grade `≤ l'`, the recoding at `l'` of the actual labels transforms to the recoding at
`l ≥ l'`, capped at any `ρ` self-visible at `l'` — in particular at the higher row's own value
at the lower cell. -/
theorem crossGrade_actual {l l' : ℕ} (hll' : l' ≤ l) {ρ : ExtOrd} (hρ : SelfVis l' ρ) :
    TransformsTo (fun c : {c : cellType C // grade C c ≤ l'} => grade C c.1)
      (fun c => codeLabelAt C l' (actual C c.1))
      (fun c => min (codeLabelAt C l (actual C c.1)) ρ) :=
  crossGrade_transformsTo_capped l l' (vals C) _ hll'
    (fun c : {c : cellType C // grade C c ≤ l'} => c.2)
    (fun c : {c : cellType C // grade C c ≤ l'} => actual C c.1)
    (fun c : {c : cellType C // grade C c ≤ l'} => actual_mem C c.1) hρ

end ContextSourceRow

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.FullScopeBountiful
section _Consolidated_010

/-! # Bountifulness between full-scope pairs holds for every semantics

For a cell scheme on `A` and any semantics on it, the instances of Knight's bountifulness
(Def. 2.5.14, `Semantics.IsBountiful`) at pairs `⟨A,i⟩ ≤ ⟨A,j⟩` of **full scope** hold
unconditionally (`bountiful_full_scope`): the extension is `p` on the cells of grade `≤ i` and
`q ∧ γ` on the rest.  Locality at a cell of grade `> i` is the capped locality of `q`
(`TransformsTo.capped`), which agrees with `p` below the cap by the agreement hypothesis;
availability never crosses the grade boundary, since a witness has the grade of its request.

Consequently the content of bountifulness lies entirely in the pairs `⟨C,i⟩ ≺ ⟨B,j⟩` with
`C ⊊ B`; for a scheme assembled over a proper part this is the relabelling obligation of
`Knight/FiniteAssembly.lean`, and its reduction to grade one
(`Family.relabel_iff_gradeOne`) is by this theorem.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- `TransformsTo` is invariant under propositional equality of its three functions. -/
theorem transformsTo_congr {D : Type*} {g g' : D → ℕ} {p p' q q' : D → ExtOrd} (hg : g = g')
    (hp : p = p') (hq : q = q') (h : TransformsTo g p q) : TransformsTo g' p' q' := by
  subst hg hp hq; exact h

section FullScope

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

theorem dite_of_pos {c : Prop} [Decidable c] {α : Sort*} {a : c → α} {b : ¬c → α} (h : c) :
    dite c a b = a h := by simp [h]
theorem dite_of_neg {c : Prop} [Decidable c] {α : Sort*} {a : c → α} {b : ¬c → α} (h : ¬c) :
    dite c a b = b h := by simp [h]

/-- Same-scope grade extension for any semantics and any scope. Only the
grade tail is capped; the prescribed lower-grade part stays literal. -/
theorem bountiful_same_scope (sem : Semantics D) {B : Finset ι} {i j : ℕ}
    (h : GradedLe (B, i) (B, j))
    (p : D.below (B, i) → ExtOrd) (q : D.below (B, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem (B, i) p) (hq : RespectsSemanticsBelow sem (B, j) q)
    (hγ : SelfVis j γ)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ r : D.below (B, j) → ExtOrd, RespectsSemanticsBelow sem (B, j) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono h d) = p d := by
  let u : D.below (B, j) → ExtOrd := fun d => min (q d) γ
  have hu : RespectsSemanticsBelow sem (B, j) u := hq.cap hγ
  have hcap : ∀ d, min (p d) γ =
      min (u (GradeTailRestoration.lowerIncl (BJ := (B, j)) h.2 d)) γ := by
    intro d
    change min (p d) γ = min (min (q (CellScheme.below.mono h d)) γ) γ
    rw [min_assoc, min_self]
    exact (hag d).symm
  refine ⟨GradeTailRestoration.splice u p,
    GradeTailRestoration.splice_respects h.2 hu hp (fun _ _ => min_le_right _ _) hcap,
    ?_, fun d => GradeTailRestoration.splice_low u p (CellScheme.below.mono h d) d.2.2⟩
  intro d
  exact (GradeTailRestoration.splice_cap h.2 hcap d).trans (by
    dsimp only [u]
    rw [min_assoc, min_self])

/-- **Bountifulness between full-scope pairs holds for every semantics**: for `(A,i) ≤ (A,j)` the
extension is `p` on the cells of grade `≤ i` and `q ∧ γ` on the rest.  Locality at a cell of grade
`> i` is the capped locality of `q` (`TransformsTo.capped`), which agrees with `p` below the cap;
availability never crosses the grade boundary (a witness has the grade of its request). -/
theorem bountiful_full_scope (sem : Semantics D) {i j : ℕ} (h : GradedLe (A, i) (A, j))
    (p : D.below (A, i) → ExtOrd) (q : D.below (A, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem (A, i) p) (hq : RespectsSemanticsBelow sem (A, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D.below (A, i), min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D.below (A, j) → ExtOrd, RespectsSemanticsBelow sem (A, j) q' ∧
      (∀ d : D.below (A, j), min (q' d) γ = min (q d) γ) ∧
      (∀ d : D.below (A, i), q' (CellScheme.below.mono h d) = p d) :=
  bountiful_same_scope sem h p q γ hp hq hγ hagree

end FullScope

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.FiniteAssembly
section _Consolidated_011

/-! # The fixed finite assembly over a constant proper part

A genuine finite scheme assembled from the provenance-preserving capped cores
(`Knight/CappedCore.lean`), with an explicit valid proper part and full-scope cells at every grade
its scope requires.

**The scheme.**  Scope `Fin 3`, plan `{∅, {0}, {1}, {2}, {0,1}, {1,2}, univ}` (a support plan:
step with pivots `0, 2`, `Prop3.isPlan`).  Required grades: `({x},1)`, `(B,1)`, `(B,2)` for the two
pairs `B`, and `(univ,1)`, `(univ,2)`, `(univ,3)` — exactly the three levels of the fragment.

* **Proper part** (seven cells, `Prop3`): the three singletons and the pair cells at grades
  `1, 2`.  Its rows are the **constant proper part**: every grade-one proper row is the constant
  `v ≠ ⊥` (self-visible at one), every grade-two proper row is `⊥`.  This is consistent, and it is
  compatible with every full-scope row whose proper values are constant on the grade-one cells and
  `⊥` on the grade-two cells: locality at a grade-one proper cell is a constant-to-constant
  transform (`transformsTo_const_const`, by `constNonbot`), at a grade-two proper cell the target
  is forced to `⊥` (`TransformsTo.to_bot`).
* **Full-scope cells** (`Family`): finite families `S₁ ⊆ Row1`, `S₂ ⊆ Core2`, `S₃ ⊆ CappedCore3`,
  nonempty, closed under the owned witnesses (`Core2.wit`, `witness1`, `Core3.wit2`) — the
  availability witnesses — with constant proper values.  Rows are the fragment rows (`Row1.row`,
  `Core2.row`, `CappedCore3.expandedRow`).  Cells are enumerated from the finite type
  `Prop3 ⊕ (S₁ ⊕ (S₂ ⊕ S₃))` (`CellScheme.ofFintype`).

**Proved for every family**: owner-grade coding (`Family.rows_isCoded`), completeness
(`Family.scheme_isComplete`), consistency (`Family.rows_isConsistent`: ambient locality by the
fragment localities reindexed along the lower sets, availability by the owned witnesses, on the
enlarged cell set including the capped cells).

**Bountifulness** splits by the scopes of the pair `⟨C,i⟩ ≺ ⟨B,j⟩`:

* `C = A = B`: `bountiful_full_scope` (every semantics);
* `B ≠ A`: `Family.bountiful_proper` — respecting labellings of a proper lower set are the constant
  labellings (`respects_proper_const`, `respects_constLabel`);
* `C ≠ A = B`: **the remaining obligation** `Family.ProperToFull`, sharpened to the relabelling
  lemma `Family.Relabel` (`properToFull_of_relabel`) and reduced to its grade-one case
  (`relabel_iff_gradeOne`).  The conditional domain is `Family.toSemScheme`.

The unconditional concrete instance is `Knight/FiniteAssemblyInstance.lean`; bountifulness for a
general `Family` remains open.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Constant-to-constant transforms at grade one -/

/-- A nonbottom constant row on cells of grade `≤ 1` transforms to any constant row whose value is
self-visible at one. -/
theorem transformsTo_const_const {D : Type*} {grade : D → ℕ} (hK : ∀ d, grade d ≤ 1)
    {v w : ExtOrd} (hv : v ≠ ⊥) (hw : SelfVis 1 w) :
    TransformsTo grade (fun _ => v) (fun _ => w) := by
  by_cases hw0 : w = ⊥
  · subst hw0; exact TransformsTo.to_bot _
  have h := (isStepShifter_constNonbot (K := 1) hw0 hw).transformsTo hK (fun _ : D => v)
  have e : (fun _ : D => constNonbot w v) = fun _ => w := by
    funext _; simp [constNonbot, hv]
  rwa [e] at h

/-! ## The concrete proper part: seven cells over `Fin 3` -/

/-- The proper cells: singletons `s0 s1 s2` (grade one), pair cells `p01a p12a` (grade one) and
`p01b p12b` (grade two). -/
inductive Prop3 : Type
  | s0 | s1 | s2 | p01a | p01b | p12a | p12b
  deriving DecidableEq

namespace Prop3

instance : Fintype Prop3 :=
  ⟨{s0, s1, s2, p01a, p01b, p12a, p12b}, fun x => by cases x <;> decide⟩

def scope : Prop3 → Finset (Fin 3)
  | s0 => {0} | s1 => {1} | s2 => {2}
  | p01a => {0, 1} | p01b => {0, 1} | p12a => {1, 2} | p12b => {1, 2}

def gradeP : Prop3 → ℕ
  | p01b => 2 | p12b => 2 | _ => 1

theorem gradeP_pos (c : Prop3) : 1 ≤ gradeP c := by cases c <;> decide
theorem gradeP_le_two (c : Prop3) : gradeP c ≤ 2 := by cases c <;> decide
theorem scope_ne_univ (c : Prop3) : scope c ≠ Finset.univ := by cases c <;> decide
theorem card_eq : Fintype.card Prop3 = 7 := rfl

/-- The singleton cell of a point. -/
def single : Fin 3 → Prop3
  | 0 => s0 | 1 => s1 | 2 => s2

theorem scope_single (x : Fin 3) : (single x).scope = {x} := by revert x; decide
theorem gradeP_single (x : Fin 3) : (single x).gradeP = 1 := by revert x; decide

/-- Every grade-one cell lies inside one of the two pair cells. -/
theorem grade_one_in_pair : ∀ c : Prop3, gradeP c = 1 →
    scope c ⊆ scope p01a ∨ scope c ⊆ scope p12a := by decide

theorem eq_of_grade_two {c c' : Prop3} (hc : c.gradeP = 2) (hc' : c'.gradeP = 2)
    (hs : c'.scope ⊆ c.scope) : c' = c := by
  revert c c'; decide

/-- The plan: the empty face, the singletons, the pairs `{0,1}` and `{1,2}`, and the domain. -/
def plan : Finset (Finset (Fin 3)) := {∅, {0}, {1}, {2}, {0, 1}, {1, 2}, Finset.univ}

theorem isPlan : AmalgamationPlan.Plan.IsPlan (Finset.univ : Finset (Fin 3)) plan := by
  have hQ : AmalgamationPlan.Plan.IsPlan ({1, 2} : Finset (Fin 3)) {∅, {1}, {2}, {1, 2}} := by
    refine AmalgamationPlan.Plan.IsPlan.step (a := 1) (b := 2) (Q := {∅, {2}}) (R := {∅, {1}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({1, 2} : Finset (Fin 3)).erase 1 = {2} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 2
    · rw [show ({1, 2} : Finset (Fin 3)).erase 2 = {1} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 1
  have hR : AmalgamationPlan.Plan.IsPlan ({0, 1} : Finset (Fin 3)) {∅, {0}, {1}, {0, 1}} := by
    refine AmalgamationPlan.Plan.IsPlan.step (a := 0) (b := 1) (Q := {∅, {1}}) (R := {∅, {0}})
      (by decide) (by decide) (by decide) ?_ ?_ (by decide) (by decide) (by decide)
    · rw [show ({0, 1} : Finset (Fin 3)).erase 0 = {1} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 1
    · rw [show ({0, 1} : Finset (Fin 3)).erase 1 = {0} by decide]
      exact AmalgamationPlan.Plan.IsPlan.singleton 0
  refine AmalgamationPlan.Plan.IsPlan.step (a := 0) (b := 2) (Q := {∅, {1}, {2}, {1, 2}})
    (R := {∅, {0}, {1}, {0, 1}}) (by decide) (by decide) (by decide) ?_ ?_ (by decide)
    (by decide) (by decide)
  · rw [show (Finset.univ : Finset (Fin 3)).erase 0 = {1, 2} by decide]; exact hQ
  · rw [show (Finset.univ : Finset (Fin 3)).erase 2 = {0, 1} by decide]; exact hR

theorem cell_mem (c : Prop3) : (scope c, gradeP c) ∈ AmalgamationPlan.Plan.gradedPlan plan := by
  rw [AmalgamationPlan.Plan.mem_gradedPlan]
  cases c <;> exact ⟨by decide, by decide, by decide⟩

/-- Inside a proper face, two grade-one cells coincide or are both inside the grade-one pair
cell of that face. -/
theorem grade_one_connected : ∀ B ∈ plan, B ≠ Finset.univ → ∀ c c' : Prop3,
    gradeP c = 1 → gradeP c' = 1 → scope c ⊆ B → scope c' ⊆ B →
    c = c' ∨ ∃ c₁, gradeP c₁ = 1 ∧ scope c₁ ⊆ B ∧ scope c ⊆ scope c₁ ∧ scope c' ⊆ scope c₁ := by
  decide

/-- The fragment's setting for the proper part, at any alphabet bound `T ≥ 8`. -/
theorem setting {T : ℕ} (hT : 8 ≤ T) : Setting gradeP T :=
  ⟨gradeP_pos, by rw [card_eq]; omega⟩

end Prop3

/-! ## A cell scheme from a finite type of cells -/

/-- A cell scheme whose cells are enumerated from a finite type `X` by `Fintype.equivFin`. -/
noncomputable def CellScheme.ofFintype {ι : Type*} [DecidableEq ι] {A : Finset ι} (X : Type*)
    [Fintype X] (plan : Finset (Finset ι)) (hplan : AmalgamationPlan.Plan.IsPlan A plan)
    (cellX : X → Finset ι × ℕ) (hmem : ∀ x, cellX x ∈ AmalgamationPlan.Plan.gradedPlan plan) :
    CellScheme A where
  plan := plan
  isPlan := hplan
  card := Fintype.card X
  cell i := cellX ((Fintype.equivFin X).symm i)
  cell_mem _ := hmem _

/-! ## The families and the cells -/

section Assembly

variable {T : ℕ} (st : Setting Prop3.gradeP T)

open Prop3 in
/-- **A constant-proper-part family**: the proper constant `v`, and finite families of level-one,
level-two and level-three (capped) cells, nonempty, with constant grade-one proper values and
`⊥` grade-two proper values, closed under the owned availability witnesses. -/
structure Family where
  v : ExtOrd
  v_ne : v ≠ ⊥
  v_vis : SelfVis 1 v
  v_coded : IsCodedLabel 1 v
  S₁ : Finset (Row1 Prop3.gradeP T)
  S₂ : Finset (Core2 (gradeP := Prop3.gradeP) (T := T))
  S₃ : Finset (CappedCore3 Prop3.gradeP T)
  ne₁ : S₁.Nonempty
  ne₂ : S₂.Nonempty
  ne₃ : S₃.Nonempty
  const₁ : ∀ H ∈ S₁, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → H.G c = H.G c'
  const₂ : ∀ s ∈ S₂, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → s.F c = s.F c'
  bot₂ : ∀ s ∈ S₂, ∀ c, gradeP c = 2 → s.F c = ⊥
  const₃ : ∀ a ∈ S₃, ∀ c c', gradeP c ≤ 1 → gradeP c' ≤ 1 → a.base.F c = a.base.F c'
  bot₃ : ∀ a ∈ S₃, ∀ c, gradeP c = 2 → a.base.F c = ⊥
  wit₂ : ∀ s ∈ S₂, s.wit st ∈ S₁
  wit₃₁ : ∀ a ∈ S₃, witness1 st.hT a.base.F (a.base.orderly st) ∈ S₁
  wit₃₂ : ∀ a ∈ S₃, a.base.wit2 st ∈ S₂

namespace Family

variable {st} (F : Family st)

/-- The cells: the proper cells and the three families. -/
abbrev X : Type 1 := Prop3 ⊕ (↥F.S₁ ⊕ (↥F.S₂ ⊕ ↥F.S₃))

/-- The graded index of a cell. -/
def cellX : F.X → Finset (Fin 3) × ℕ
  | .inl c => (c.scope, c.gradeP)
  | .inr (.inl _) => (Finset.univ, 1)
  | .inr (.inr (.inl _)) => (Finset.univ, 2)
  | .inr (.inr (.inr _)) => (Finset.univ, 3)

theorem cellX_mem (x : F.X) : F.cellX x ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan := by
  rcases x with c | H | s | a
  · exact Prop3.cell_mem c
  · change (Finset.univ, 1) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
  · change (Finset.univ, 2) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩
  · change (Finset.univ, 3) ∈ _
    exact AmalgamationPlan.Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩

/-- Default cells (for the junk branches of the lower-set embeddings). -/
noncomputable def H₀ : Row1 Prop3.gradeP T := F.ne₁.choose
noncomputable def s₀ : Core2 (gradeP := Prop3.gradeP) (T := T) := F.ne₂.choose
noncomputable def a₀ : CappedCore3 Prop3.gradeP T := F.ne₃.choose

/-- The lower-set embeddings into the fragment's lower sets (junk off the lower sets). -/
noncomputable def toLow1 : F.X → Low1 Prop3.gradeP T
  | .inl c => if h : c.gradeP ≤ 1 then .inl ⟨c, h⟩ else .inr F.H₀
  | .inr (.inl H) => .inr H.1
  | .inr (.inr _) => .inr F.H₀

noncomputable def toLow2 : F.X → Low2 Prop3.gradeP T
  | .inl c => .inl ⟨c, c.gradeP_le_two⟩
  | .inr (.inl H) => .inr (.inl H.1)
  | .inr (.inr (.inl s)) => .inr (.inr s.1)
  | .inr (.inr (.inr _)) => .inr (.inr F.s₀)

noncomputable def toLow3 : F.X → CappedCore3.ExpandedLow3 (gradeP := Prop3.gradeP) (T := T)
  | .inl c => .inl ⟨c, c.gradeP_le_two.trans (by omega)⟩
  | .inr (.inl H) => .inr (.inl H.1)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl s.1))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr a.1))

/-- **The rows**, as total functions on pairs of cells (only the values at cells of the lower set
are read).  Proper rows: the constant `v` at grade one, `⊥` at grade two.  Full-scope rows: the
fragment rows. -/
noncomputable def rowX : F.X → F.X → ExtOrd
  | .inl c, _ => if c.gradeP ≤ 1 then F.v else ⊥
  | .inr (.inl H), y => H.1.row (F.toLow1 y)
  | .inr (.inr (.inl s)), y => s.1.row st (F.toLow2 y)
  | .inr (.inr (.inr a)), y => CappedCore3.expandedRow st a.1 (F.toLow3 y)

/-- The scheme. -/
noncomputable def scheme : CellScheme (ι := Fin 3) Finset.univ :=
  CellScheme.ofFintype F.X Prop3.plan Prop3.isPlan F.cellX F.cellX_mem

/-- The enumeration of the cells. -/
noncomputable def e : F.X ≃ Fin F.scheme.card := Fintype.equivFin F.X

theorem cell_e (x : F.X) : F.scheme.cell (F.e x) = F.cellX x := by
  change F.cellX ((Fintype.equivFin F.X).symm ((Fintype.equivFin F.X) x)) = _
  rw [Equiv.symm_apply_apply]

theorem cell_eq (i : Cell F.scheme) : F.scheme.cell i = F.cellX (F.e.symm i) := rfl

theorem grade_eq (i : Cell F.scheme) : F.scheme.grade i = (F.cellX (F.e.symm i)).2 := rfl
theorem scope_eq (i : Cell F.scheme) : F.scheme.scope i = (F.cellX (F.e.symm i)).1 := rfl

/-! ### Reading the rows -/

theorem toLow1_inl (c : Prop3) (h : c.gradeP ≤ 1) : F.toLow1 (.inl c) = .inl ⟨c, h⟩ := by
  simp [toLow1, h]

theorem rowX_H_inl (H : ↥F.S₁) (c : Prop3) (h : c.gradeP ≤ 1) :
    F.rowX (.inr (.inl H)) (.inl c) = H.1.G c := by
  change H.1.row (F.toLow1 (.inl c)) = _
  rw [toLow1_inl F c h]; rfl

theorem rowX_H_H (H H' : ↥F.S₁) : F.rowX (.inr (.inl H)) (.inr (.inl H')) = meet₁ H.1 H'.1 := rfl

theorem rowX_s_inl (s : ↥F.S₂) (c : Prop3) : F.rowX (.inr (.inr (.inl s))) (.inl c) = s.1.F c := rfl
theorem rowX_s_H (s : ↥F.S₂) (H : ↥F.S₁) :
    F.rowX (.inr (.inr (.inl s))) (.inr (.inl H)) = s.1.rho st H.1 := rfl
theorem rowX_s_s (s s' : ↥F.S₂) :
    F.rowX (.inr (.inr (.inl s))) (.inr (.inr (.inl s'))) = meet₂ st s.1 s'.1 := rfl

theorem expandedRow_inl (a : CappedCore3 Prop3.gradeP T) (c : {c : Prop3 // c.gradeP ≤ 3}) :
    CappedCore3.expandedRow st a (.inl c) = a.F c.1 := min_top_right _
theorem expandedRow_H (a : CappedCore3 Prop3.gradeP T) (H : Row1 Prop3.gradeP T) :
    CappedCore3.expandedRow st a (.inr (.inl H)) = a.rho1 st H := min_top_right _
theorem expandedRow_s (a : CappedCore3 Prop3.gradeP T)
    (s : Core2 (gradeP := Prop3.gradeP) (T := T)) :
    CappedCore3.expandedRow st a (.inr (.inr (.inl s))) = a.rho2 st s := min_top_right _

theorem rowX_a_inl (a : ↥F.S₃) (c : Prop3) :
    F.rowX (.inr (.inr (.inr a))) (.inl c) = a.1.F c := expandedRow_inl a.1 _
theorem rowX_a_H (a : ↥F.S₃) (H : ↥F.S₁) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inl H)) = a.1.rho1 st H.1 := expandedRow_H a.1 _
theorem rowX_a_s (a : ↥F.S₃) (s : ↥F.S₂) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inr (.inl s))) = a.1.rho2 st s.1 := expandedRow_s a.1 _
theorem rowX_a_a (a b : ↥F.S₃) :
    F.rowX (.inr (.inr (.inr a))) (.inr (.inr (.inr b))) = a.1.meetC st b.1 :=
  CappedCore3.expandedRow_at_capped st a.1 b.1

/-! ### The graded order on the cells -/

theorem gradedLe_inl_full {c : Prop3} {k : ℕ} :
    GradedLe (F.cellX (.inl c)) (Finset.univ, k) ↔ c.gradeP ≤ k :=
  ⟨fun h => h.2, fun h => ⟨Finset.subset_univ _, h⟩⟩

theorem not_gradedLe_full_inl {k : ℕ} {c : Prop3}
    (h : GradedLe (Finset.univ, k) (F.cellX (.inl c))) :
    False :=
  c.scope_ne_univ (Finset.univ_subset_iff.mp h.1)

/-- The cells below a proper cell are proper. -/
theorem below_inl {c : Prop3} {y : F.X} (h : GradedLe (F.cellX y) (F.cellX (.inl c))) :
    ∃ c' : Prop3, y = .inl c' ∧ c'.scope ⊆ c.scope ∧ c'.gradeP ≤ c.gradeP := by
  rcases y with c' | H | s | a
  · exact ⟨c', rfl, h.1, h.2⟩
  all_goals exact absurd h F.not_gradedLe_full_inl

/-! ### Self-visibility and coding of the rows -/

theorem isCodedLabel_mono {k k' : ℕ} {x : ExtOrd} (h : IsCodedLabel k x) (hk : k ≤ k') :
    IsCodedLabel k' x := by
  rcases h with rfl | ⟨i, j, hj, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, j, by omega, rfl⟩

/-- Every row value is self-visible at the grade of its cell (orderliness). -/
theorem rowX_selfVis (x y : F.X) (h : GradedLe (F.cellX y) (F.cellX x)) :
    SelfVis (F.cellX y).2 (F.rowX x y) := by
  rcases x with c | H | s | a
  · obtain ⟨c', rfl, -, hg⟩ := F.below_inl h
    change SelfVis c'.gradeP (if c.gradeP ≤ 1 then F.v else ⊥)
    split_ifs with hc
    · exact F.v_vis.mono (hg.trans hc)
    · exact selfVis_bot _
  · rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := (F.gradedLe_inl_full).mp h
      rw [rowX_H_inl F H c' hc]; exact H.1.G_orderly c' hc
    · rw [rowX_H_H]; exact meet₁_selfVis _ _
    · exact absurd h.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_s_inl]; exact s.1.F_orderly c' ((F.gradedLe_inl_full).mp h)
    · rw [rowX_s_H]; exact s.1.rho_selfVis st H'.1
    · rw [rowX_s_s]; exact meet₂_selfVis st _ _
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_a_inl]
      exact selfVis_min (a.1.base.F_orderly c' (c'.gradeP_le_two.trans (by omega)))
        (a.1.η_vis.mono ((F.gradedLe_inl_full).mp h))
    · rw [rowX_a_H]; change SelfVis 1 _
      exact selfVis_min (a.1.base.rho1_selfVis st H'.1) (a.1.η_vis.mono (by omega))
    · rw [rowX_a_s]; change SelfVis 2 _
      exact selfVis_min (a.1.base.rho2_selfVis st s'.1) (a.1.η_vis.mono (by omega))
    · rw [rowX_a_a]; exact CappedCore3.meetC_selfVis st _ _

/-- Every row value is coded at the grade of the row's owner (sharp coding). -/
theorem rowX_coded (x y : F.X) (h : GradedLe (F.cellX y) (F.cellX x)) :
    IsCodedLabel (F.cellX x).2 (F.rowX x y) := by
  rcases x with c | H | s | a
  · change IsCodedLabel c.gradeP (if c.gradeP ≤ 1 then F.v else ⊥)
    split_ifs with hc
    · exact isCodedLabel_mono F.v_coded c.gradeP_pos
    · exact Or.inl rfl
  · rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := (F.gradedLe_inl_full).mp h
      rw [rowX_H_inl F H c' hc]
      exact (codedAlphabet_isAlph 1 T).coded _ (H.1.G_mem c' hc)
    · rw [rowX_H_H]; exact (codedAlphabet_isAlph 1 T).coded _ (meet₁_mem_V _ _)
    · exact absurd h.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · rcases y with c' | H' | s' | a'
    · rw [rowX_s_inl]
      exact (codedAlphabet_isAlph 2 T).coded _ (s.1.F_mem c' ((F.gradedLe_inl_full).mp h))
    · rw [rowX_s_H]; exact (codedAlphabet_isAlph 2 T).coded _ (s.1.rho_mem st H'.1)
    · rw [rowX_s_s]; exact (codedAlphabet_isAlph 2 T).coded _ (meet₂_mem_V st _ _)
    · exact absurd h.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
  · exact CappedCore3.expandedRow_coded st a.1 _

/-! ### The semantics -/

/-- The rows of the scheme, read through the enumeration. -/
noncomputable def rows : Semantics F.scheme where
  E Sig d := F.rowX (F.e.symm Sig) (F.e.symm d.1)
  orderly Sig d := (F.rowX_selfVis (F.e.symm Sig) (F.e.symm d.1) d.2).symm

theorem rows_E (Sig : Cell F.scheme) (d : F.scheme.below (F.scheme.cell Sig)) :
    F.rows.E Sig d = F.rowX (F.e.symm Sig) (F.e.symm d.1) := rfl

/-- **Owner-grade coding.** -/
theorem rows_isCoded : F.rows.IsCoded := fun Sig d =>
  F.rowX_coded (F.e.symm Sig) (F.e.symm d.1) d.2

/-- **Completeness**: every graded pair of the plan is the index of a cell. -/
theorem scheme_isComplete : F.scheme.IsComplete := by
  rintro ⟨B, j⟩ hBJ
  obtain ⟨hB, hj0, hjB⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hBJ
  dsimp only at hj0 hjB
  have hcases : ∀ B ∈ Prop3.plan, B = ∅ ∨ B = {0} ∨ B = {1} ∨ B = {2} ∨ B = {0, 1} ∨
      B = {1, 2} ∨ B = Finset.univ := by decide
  rcases hcases B hB with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rw [Finset.card_empty] at hjB; omega
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s0), by rw [cell_e]; rfl⟩
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s1), by rw [cell_e]; rfl⟩
  · rw [Finset.card_singleton] at hjB
    obtain rfl : j = 1 := by omega
    exact ⟨F.e (.inl .s2), by rw [cell_e]; rfl⟩
  · rw [show ({0, 1} : Finset (Fin 3)).card = 2 by decide] at hjB
    obtain rfl | rfl : j = 1 ∨ j = 2 := by omega
    · exact ⟨F.e (.inl .p01a), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inl .p01b), by rw [cell_e]; rfl⟩
  · rw [show ({1, 2} : Finset (Fin 3)).card = 2 by decide] at hjB
    obtain rfl | rfl : j = 1 ∨ j = 2 := by omega
    · exact ⟨F.e (.inl .p12a), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inl .p12b), by rw [cell_e]; rfl⟩
  · rw [Finset.card_univ, Fintype.card_fin] at hjB
    obtain rfl | rfl | rfl : j = 1 ∨ j = 2 ∨ j = 3 := by omega
    · exact ⟨F.e (.inr (.inl ⟨F.H₀, F.ne₁.choose_spec⟩)), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inr (.inr (.inl ⟨F.s₀, F.ne₂.choose_spec⟩))), by rw [cell_e]; rfl⟩
    · exact ⟨F.e (.inr (.inr (.inr ⟨F.a₀, F.ne₃.choose_spec⟩))), by rw [cell_e]; rfl⟩

/-! ### Consistency: the constant proper values and the locality core -/

/-- Every row is constant on the grade-one proper cells. -/
theorem rowX_proper_const (x : F.X) {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    F.rowX x (.inl c) = F.rowX x (.inl c') := by
  rcases x with c₀ | H | s | a
  · rfl
  · rw [rowX_H_inl F H c hc, rowX_H_inl F H c' hc']; exact F.const₁ H.1 H.2 c c' hc hc'
  · rw [rowX_s_inl, rowX_s_inl]; exact F.const₂ s.1 s.2 c c' hc hc'
  · rw [rowX_a_inl, rowX_a_inl]
    change min _ _ = min _ _
    rw [F.const₃ a.1 a.2 c c' hc hc']

/-- Every row is `⊥` at a grade-two proper cell of its lower set. -/
theorem rowX_proper_bot (x : F.X) {c : Prop3} (hc : c.gradeP = 2)
    (hx : GradedLe (F.cellX (.inl c)) (F.cellX x)) : F.rowX x (.inl c) = ⊥ := by
  rcases x with c₀ | H | s | a
  · have h2 : c.gradeP ≤ c₀.gradeP := hx.2
    change (if c₀.gradeP ≤ 1 then F.v else ⊥) = ⊥
    rw [ite_eq_right (by omega)]
  · exfalso
    have h2 : c.gradeP ≤ 1 := hx.2
    omega
  · rw [rowX_s_inl]; exact F.bot₂ s.1 s.2 c hc
  · rw [rowX_a_inl]
    change min _ _ = ⊥
    rw [F.bot₃ a.1 a.2 c hc, min_eq_left bot_le]

/-- **The locality core**: for `y` below `x`, the row of `y` transforms to the row of `x` capped at
its value at `y`, along any indexing `ψ` of the lower set of `y`. -/
theorem locality_core (x y : F.X) (hxy : GradedLe (F.cellX y) (F.cellX x)) {D : Type*}
    (ψ : D → F.X) (hψ : ∀ d, GradedLe (F.cellX (ψ d)) (F.cellX y)) :
    TransformsTo (fun d => (F.cellX (ψ d)).2) (fun d => F.rowX y (ψ d))
      (fun d => min (F.rowX x (ψ d)) (F.rowX x y)) := by
  rcases y with c | H | s | a
  · -- a proper cell: constant-to-constant, or forced to `⊥`
    by_cases hc : c.gradeP ≤ 1
    · have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 1 := fun d => by
        obtain ⟨c', hd, -, hg⟩ := F.below_inl (hψ d)
        rw [hd]; exact hg.trans hc
      have hvis : SelfVis 1 (F.rowX x (.inl c)) :=
        (F.rowX_selfVis x (.inl c) hxy).mono c.gradeP_pos
      refine transformsTo_congr rfl ?_ ?_ (transformsTo_const_const hgr F.v_ne hvis)
      · funext d
        obtain ⟨c', hd, -, -⟩ := F.below_inl (hψ d)
        rw [hd]
        change F.v = if c.gradeP ≤ 1 then F.v else ⊥
        rw [ite_eq_left hc]
      · funext d
        obtain ⟨c', hd, -, hg⟩ := F.below_inl (hψ d)
        rw [hd, F.rowX_proper_const x (hg.trans hc) hc, min_self]
    · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
      have hbot : F.rowX x (.inl c) = ⊥ := F.rowX_proper_bot x hc2 hxy
      refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [hbot, min_eq_right bot_le]
  · -- a level-one cell
    have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 1 := fun d => (hψ d).2
    have hg : (Low1.grade ∘ fun d => F.toLow1 (ψ d)) = fun d => (F.cellX (ψ d)).2 := by
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change Low1.grade (F.toLow1 (.inl c')) = c'.gradeP
        rw [toLow1_inl F c' h]; rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
    rcases x with c₀ | H' | s' | a'
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact transformsTo_congr hg rfl rfl ((Row1.same1 H.1 H'.1).reindex fun d => F.toLow1 (ψ d))
    · refine transformsTo_congr hg rfl ?_
        ((Core2.cross21 st s'.1 H.1).reindex fun d => F.toLow1 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change min (s'.1.rowOn1 st (F.toLow1 (.inl c'))) _ = min (s'.1.F c') _
        rw [toLow1_inl F c' h]; rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.cross31C st a'.1 H.1).reindex fun d => F.toLow1 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rw [hd] at h
        change min (a'.1.rowOn1 st (F.toLow1 (.inl c'))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inl ⟨c', _⟩)) _
        rw [toLow1_inl F c' h, expandedRow_inl, rowX_a_H]; rfl
      · change min (a'.1.rowOn1 st (.inr H''.1)) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inl H''.1))) _
        rw [expandedRow_H, rowX_a_H]; rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((2 : ℕ) ≤ 1))
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 1))
  · -- a level-two cell
    have hgr : ∀ d, (F.cellX (ψ d)).2 ≤ 2 := fun d => (hψ d).2
    have hg : (Low2.grade ∘ fun d => F.toLow2 (ψ d)) = fun d => (F.cellX (ψ d)).2 := by
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · rfl
      · rfl
      · rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 2))
    rcases x with c₀ | H' | s' | a'
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact absurd hxy.2 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exact transformsTo_congr hg rfl rfl
        ((Core2.same2 st s.1 s'.1).reindex fun d => F.toLow2 (ψ d))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.cross32C st a'.1 s.1).reindex fun d => F.toLow2 (ψ d))
      funext d
      have h := hgr d
      dsimp only [Function.comp_apply]
      rcases hd : ψ d with c' | H'' | s'' | a''
      · change min (a'.1.rowOn2 st (.inl ⟨c', _⟩)) _ =
          min (CappedCore3.expandedRow st a'.1 (.inl ⟨c', _⟩)) _
        rw [expandedRow_inl, rowX_a_s]; rfl
      · change min (a'.1.rowOn2 st (.inr (.inl H''.1))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inl H''.1))) _
        rw [expandedRow_H, rowX_a_s]; rfl
      · change min (a'.1.rowOn2 st (.inr (.inr s''.1))) _ =
          min (CappedCore3.expandedRow st a'.1 (.inr (.inr (.inl s''.1)))) _
        rw [expandedRow_s, rowX_a_s]; rfl
      · rw [hd] at h; exact absurd h (by decide : ¬ ((3 : ℕ) ≤ 2))
  · -- a level-three (capped) cell
    have hg : ((fun d => Low3.grade (CappedCore3.project d)) ∘ fun d => F.toLow3 (ψ d)) =
        fun d => (F.cellX (ψ d)).2 := by
      funext d
      dsimp only [Function.comp_apply]
      rcases ψ d with c' | H'' | s'' | a'' <;> rfl
    rcases x with c₀ | H' | s' | b
    · exact absurd hxy F.not_gradedLe_full_inl
    · exact absurd hxy.2 (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exact absurd hxy.2 (by decide : ¬ ((3 : ℕ) ≤ 2))
    · refine transformsTo_congr hg rfl ?_
        ((CappedCore3.expanded_same3 st a.1 b.1).reindex fun d => F.toLow3 (ψ d))
      funext d
      dsimp only [Function.comp_apply]
      rw [rowX_a_a]
      rfl

/-- **The availability core**: for `y, z` below `x` with the scope of `y` inside that of `z` and
equal grades, a cell `w` of the index of `z` below `x` dominates `y` in the row of `x`. -/
theorem availability_core (x y z : F.X) (hy : GradedLe (F.cellX y) (F.cellX x))
    (hz : GradedLe (F.cellX z) (F.cellX x)) (hs : (F.cellX y).1 ⊆ (F.cellX z).1)
    (hg : (F.cellX y).2 = (F.cellX z).2) :
    ∃ w : F.X, GradedLe (F.cellX w) (F.cellX x) ∧ F.cellX w = F.cellX z ∧
      F.rowX x y ≤ F.rowX x w := by
  rcases z with c | H | s | a
  · -- a proper target: `y` is proper of the same grade; the rows agree there
    rcases y with c' | H' | s' | a'
    · refine ⟨.inl c, hz, rfl, le_of_eq ?_⟩
      have hg' : c'.gradeP = c.gradeP := hg
      by_cases hc : c.gradeP ≤ 1
      · exact F.rowX_proper_const x (by rw [hg']; exact hc) hc
      · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
        have hs' : c'.scope ⊆ c.scope := hs
        rw [Prop3.eq_of_grade_two hc2 (hg'.trans hc2) hs']
    all_goals exact absurd (Finset.univ_subset_iff.mp hs) c.scope_ne_univ
  · -- a level-one target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP ≤ 1 := hg.le
      rcases x with c₀ | H'' | s'' | a''
      · exact absurd hz F.not_gradedLe_full_inl
      · refine ⟨.inr (.inl H''), ⟨Finset.subset_univ _, le_rfl⟩, rfl, ?_⟩
        rw [rowX_H_inl F H'' c' hc, rowX_H_H, meet₁_self]
        exact H''.1.G_le c'
      · refine ⟨.inr (.inl ⟨s''.1.wit st, F.wit₂ s''.1 s''.2⟩),
          ⟨Finset.subset_univ _, (by decide : (1 : ℕ) ≤ 2)⟩, rfl, ?_⟩
        rw [rowX_s_inl, rowX_s_H, Core2.rho_wit]
        exact s''.1.F_le c'
      · refine ⟨.inr (.inl ⟨witness1 st.hT a''.1.base.F (a''.1.base.orderly st),
          F.wit₃₁ a''.1 a''.2⟩), ⟨Finset.subset_univ _, (by decide : (1 : ℕ) ≤ 3)⟩, rfl, ?_⟩
        rw [rowX_a_inl, rowX_a_H]
        change min _ _ ≤ min _ _
        rw [Core3.rho1_wit1]
        exact min_le_min (a''.1.base.F_le c') le_rfl
    · exact ⟨.inr (.inl H'), hy, rfl, le_rfl⟩
    · exact absurd hg (by decide : (2 : ℕ) ≠ 1)
    · exact absurd hg (by decide : (3 : ℕ) ≠ 1)
  · -- a level-two target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP = 2 := hg
      refine ⟨.inr (.inr (.inl s)), hz, rfl, ?_⟩
      rw [F.rowX_proper_bot x hc hy]
      exact bot_le
    · exact absurd hg (by decide : (1 : ℕ) ≠ 2)
    · exact ⟨.inr (.inr (.inl s')), hy, rfl, le_rfl⟩
    · exact absurd hg (by decide : (3 : ℕ) ≠ 2)
  · -- a level-three target
    rcases y with c' | H' | s' | a'
    · have hc : c'.gradeP = 3 := hg
      exact absurd hc (by have := c'.gradeP_le_two; omega)
    · exact absurd hg (by decide : (1 : ℕ) ≠ 3)
    · exact absurd hg (by decide : (2 : ℕ) ≠ 3)
    · exact ⟨.inr (.inr (.inr a')), hy, rfl, le_rfl⟩

theorem below_gradedLe {y : F.X} (d : F.scheme.below (F.scheme.cell (F.e y))) :
    GradedLe (F.cellX (F.e.symm d.1)) (F.cellX y) := by
  obtain ⟨i, hi⟩ := d
  rw [cell_e] at hi
  exact hi

/-- **Consistency** (Def. 2.5.12): every row respects the restricted semantics. -/
theorem rows_isConsistent : F.rows.IsConsistent := by
  intro Sig
  obtain ⟨x, rfl⟩ := F.e.surjective Sig
  have hx : F.e.symm (F.e x) = x := F.e.symm_apply_apply x
  refine ⟨F.rows.orderly (F.e x), ?_, ?_⟩
  · rintro ⟨i, hi⟩
    obtain ⟨y, rfl⟩ := F.e.surjective i
    have hy : F.e.symm (F.e y) = y := F.e.symm_apply_apply y
    have hxy : GradedLe (F.cellX y) (F.cellX x) := by rwa [cell_e, cell_e] at hi
    have key := F.locality_core x y hxy (fun d : F.scheme.below (F.scheme.cell (F.e y)) =>
      F.e.symm d.1) F.below_gradedLe
    refine transformsTo_congr rfl ?_ ?_ key
    · funext d
      change F.rowX y (F.e.symm d.1) = F.rowX (F.e.symm (F.e y)) (F.e.symm d.1)
      rw [hy]
    · funext d
      change min (F.rowX x (F.e.symm d.1)) (F.rowX x y) =
        min (F.rowX (F.e.symm (F.e x)) (F.e.symm d.1))
          (F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e y)))
      rw [hx, hy]
  · rintro ⟨i, hi⟩ ⟨i', hi'⟩ hs hg
    obtain ⟨y, rfl⟩ := F.e.surjective i
    obtain ⟨z, rfl⟩ := F.e.surjective i'
    have hy : F.e.symm (F.e y) = y := F.e.symm_apply_apply y
    have hz : F.e.symm (F.e z) = z := F.e.symm_apply_apply z
    have hy' : GradedLe (F.cellX y) (F.cellX x) := by rwa [cell_e, cell_e] at hi
    have hz' : GradedLe (F.cellX z) (F.cellX x) := by rwa [cell_e, cell_e] at hi'
    have hs' : (F.cellX y).1 ⊆ (F.cellX z).1 := by rwa [scope_eq, scope_eq, hy, hz] at hs
    have hg' : (F.cellX y).2 = (F.cellX z).2 := by rwa [grade_eq, grade_eq, hy, hz] at hg
    obtain ⟨w, hw₁, hw₂, hw₃⟩ := F.availability_core x y z hy' hz' hs' hg'
    refine ⟨⟨F.e w, by rw [cell_e, cell_e]; exact hw₁⟩, by rw [cell_e, cell_e]; exact hw₂, ?_⟩
    change F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e y)) ≤
      F.rowX (F.e.symm (F.e x)) (F.e.symm (F.e w))
    rw [hx, hy, F.e.symm_apply_apply w]
    exact hw₃

end Family

end Assembly

/-! ## Bountifulness for the assembled scheme -/

section Bountiful

variable {T : ℕ} {st : Setting Prop3.gradeP T} (F : Family st)

namespace Family

/-- The cell of the scheme carried by `x`, in a lower set. -/
noncomputable def cellOf {BJ : Finset (Fin 3) × ℕ} (x : F.X) (h : GradedLe (F.cellX x) BJ) :
    F.scheme.below BJ := ⟨F.e x, by rw [cell_e]; exact h⟩

theorem cellOf_val {BJ : Finset (Fin 3) × ℕ} (x : F.X) (h : GradedLe (F.cellX x) BJ) :
    (F.cellOf x h).1 = F.e x := rfl

/-- Graded indices determine proper cells. -/
theorem eq_inl_of_cellX_eq {w : F.X} {c : Prop3} (h : F.cellX w = F.cellX (.inl c)) :
    w = .inl c := by
  rcases w with c' | H | s | a
  · have : (c'.scope, c'.gradeP) = (c.scope, c.gradeP) := h
    have hinj : ∀ c c' : Prop3, (c'.scope, c'.gradeP) = (c.scope, c.gradeP) → c' = c := by decide
    rw [hinj c c' this]
  all_goals
    exact absurd (congrArg Prod.fst h) (fun e => c.scope_ne_univ e.symm)

/-- Every cell of a lower set is `cellOf` its underlying `X`-cell. -/
theorem eq_cellOf {BJ : Finset (Fin 3) × ℕ} (d : F.scheme.below BJ) :
    d = F.cellOf (F.e.symm d.1) (by rw [← cell_eq]; exact d.2) := by
  apply Subtype.ext
  rw [cellOf_val, Equiv.apply_symm_apply]

/-- A respecting labelling of a lower set containing a grade-one pair cell takes the same value at
the pair cell and at any grade-one proper cell inside its scope: locality at the pair cell (a
nonbottom constant source) forces the target to be constant, and availability lifts the smaller
cell to the pair cell (the unique cell of its graded index). -/
theorem respects_pair_const {BJ : Finset (Fin 3) × ℕ} {r : F.scheme.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows BJ r) {c₁ x : Prop3} (hc₁ : c₁.gradeP = 1)
    (hx : x.gradeP = 1) (hxs : x.scope ⊆ c₁.scope) (h₁ : GradedLe (F.cellX (.inl c₁)) BJ) :
    r (F.cellOf (.inl x) ⟨hxs.trans h₁.1,
        by rw [show (F.cellX (.inl x)).2 = 1 from hx]; exact hc₁ ▸ h₁.2⟩) =
      r (F.cellOf (.inl c₁) h₁) := by
  set hx' : GradedLe (F.cellX (.inl x)) BJ :=
    ⟨hxs.trans h₁.1, by rw [show (F.cellX (.inl x)).2 = 1 from hx]; exact hc₁ ▸ h₁.2⟩
  have hxc : GradedLe (F.cellX (.inl x)) (F.cellX (.inl c₁)) :=
    ⟨hxs, by change x.gradeP ≤ c₁.gradeP; rw [hx, hc₁]⟩
  apply le_antisymm
  · -- availability lifts `x` to the (unique) cell of index `c₁`
    obtain ⟨Xi, hcell, hle⟩ := hr.availability (F.cellOf (.inl x) hx') (F.cellOf (.inl c₁) h₁)
      (by rw [scope_eq, scope_eq, cellOf_val, cellOf_val, Equiv.symm_apply_apply,
        Equiv.symm_apply_apply]; exact hxs)
      (by rw [grade_eq, grade_eq, cellOf_val, cellOf_val, Equiv.symm_apply_apply,
        Equiv.symm_apply_apply]; change x.gradeP = c₁.gradeP; rw [hx, hc₁])
    have hXi : Xi = F.cellOf (.inl c₁) h₁ := by
      have h1 : F.cellX (F.e.symm Xi.1) = F.cellX (.inl c₁) := by
        have := hcell
        rw [cellOf_val, cell_e] at this
        exact this
      rw [F.eq_cellOf Xi]
      apply Subtype.ext
      rw [cellOf_val, cellOf_val, F.eq_inl_of_cellX_eq h1]
    rw [hXi] at hle
    exact hle
  · -- locality at `c₁`: constant source, hence constant target
    obtain ⟨g, σ, -, -, -, -, -, hrow⟩ := hr.locality (F.cellOf (.inl c₁) h₁)
    have e₁ : min (r (F.cellOf (.inl x) hx')) (r (F.cellOf (.inl c₁) h₁)) =
        min (σ (F.rowX (F.e.symm (F.e (.inl c₁))) (F.e.symm (F.e (.inl x)))))
          (g (F.scheme.grade (F.e (.inl x)))) :=
      hrow ⟨F.e (.inl x), by
        change GradedLe (F.scheme.cell (F.e (.inl x))) (F.scheme.cell (F.e (.inl c₁)))
        rw [cell_e, cell_e]; exact hxc⟩
    have e₂ : min (r (F.cellOf (.inl c₁) h₁)) (r (F.cellOf (.inl c₁) h₁)) =
        min (σ (F.rowX (F.e.symm (F.e (.inl c₁))) (F.e.symm (F.e (.inl c₁)))))
          (g (F.scheme.grade (F.e (.inl c₁)))) :=
      hrow ⟨F.e (.inl c₁), by
        change GradedLe (F.scheme.cell (F.e (.inl c₁))) (F.scheme.cell (F.e (.inl c₁)))
        exact GradedLe.refl _⟩
    rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply] at e₁
    rw [Equiv.symm_apply_apply] at e₂
    have hsrc : F.rowX (.inl c₁) (.inl x) = F.rowX (.inl c₁) (.inl c₁) := rfl
    have hgr : F.scheme.grade (F.e (.inl x)) = F.scheme.grade (F.e (.inl c₁)) := by
      rw [grade_eq, grade_eq, Equiv.symm_apply_apply, Equiv.symm_apply_apply]
      change x.gradeP = c₁.gradeP
      rw [hx, hc₁]
    rw [hsrc, hgr, ← e₂, min_self] at e₁
    exact min_eq_right_iff.mp e₁

/-- A respecting labelling is `⊥` at every grade-two proper cell of its lower set (the mute row). -/
theorem respects_bot_grade_two {BJ : Finset (Fin 3) × ℕ} {r : F.scheme.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows BJ r) {c : Prop3} (hc : c.gradeP = 2)
    (h : GradedLe (F.cellX (.inl c)) BJ) : r (F.cellOf (.inl c) h) = ⊥ := by
  obtain ⟨g, σ, -, -, hbot, -, -, hrow⟩ := hr.locality (F.cellOf (.inl c) h)
  have e : min (r (F.cellOf (.inl c) h)) (r (F.cellOf (.inl c) h)) =
      min (σ (F.rowX (F.e.symm (F.e (.inl c))) (F.e.symm (F.e (.inl c)))))
        (g (F.scheme.grade (F.e (.inl c)))) :=
    hrow ⟨F.e (.inl c), by
      change GradedLe (F.scheme.cell (F.e (.inl c))) (F.scheme.cell (F.e (.inl c)))
      exact GradedLe.refl _⟩
  rw [Equiv.symm_apply_apply, min_self] at e
  have hsrc : F.rowX (.inl c) (.inl c) = ⊥ := by
    change (if c.gradeP ≤ 1 then F.v else ⊥) = ⊥
    rw [ite_eq_right (by omega)]
  rw [hsrc, hbot, min_eq_left bot_le] at e
  exact e

/-- **The remaining obligation**: the instances of bountifulness from a proper-scope pair to a
full-scope pair.  For the constant proper part every respecting labelling of a proper lower set
is a constant `u'` on its grade-one cells; the obligation is a **relabelling of the full-scope
cells**: given `q` respecting `E⟨A,j⟩` (constant `u` on the grade-one proper cells) and `u'`
with `u' ∧ γ = u ∧ γ`, produce `q'` respecting `E⟨A,j⟩` with proper value `u'` and
`q' ∧ γ = q ∧ γ`.  When `u < γ` this is `q' = q` (then `u' = u`); the content is the case
`γ ≤ u, u'`, where the full-scope labels above `γ` must be re-fitted to the new proper value. -/
def ProperToFull : Prop :=
  ∀ (CI : Finset (Fin 3) × ℕ) (j : ℕ), CI ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan →
    CI.1 ≠ Finset.univ → (Finset.univ, j) ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan →
    (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : F.scheme.below CI → ExtOrd) (q : F.scheme.below (Finset.univ, j) → ExtOrd)
      (γ : ExtOrd), RespectsSemanticsBelow F.rows CI p →
      RespectsSemanticsBelow F.rows (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : F.scheme.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : F.scheme.below (Finset.univ, j) → ExtOrd,
        RespectsSemanticsBelow F.rows (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : F.scheme.below CI, q' (CellScheme.below.mono h d) = p d)

/-- Every cell of a proper lower set is a proper cell. -/
theorem exists_inl_of_proper {B : Finset (Fin 3)} (hB : B ≠ Finset.univ) {j : ℕ}
    (d : F.scheme.below (B, j)) : ∃ c : Prop3, F.e.symm d.1 = .inl c := by
  have h : GradedLe (F.cellX (F.e.symm d.1)) (B, j) := by rw [← cell_eq]; exact d.2
  rcases hx : F.e.symm d.1 with c | H | s' | a
  · exact ⟨c, rfl⟩
  all_goals
    rw [hx] at h
    exact absurd (Finset.univ_subset_iff.mp h.1) hB

/-- **Respecting labellings of a proper lower set are constant on its grade-one cells.** -/
theorem respects_proper_const {B : Finset (Fin 3)} (hBp : B ∈ Prop3.plan) (hB : B ≠ Finset.univ)
    {j : ℕ} {r : F.scheme.below (B, j) → ExtOrd} (hr : RespectsSemanticsBelow F.rows (B, j) r)
    {c c' : Prop3} (hc : c.gradeP = 1) (hc' : c'.gradeP = 1)
    (h : GradedLe (F.cellX (.inl c)) (B, j)) (h' : GradedLe (F.cellX (.inl c')) (B, j)) :
    r (F.cellOf (.inl c) h) = r (F.cellOf (.inl c') h') := by
  rcases Prop3.grade_one_connected B hBp hB c c' hc hc' h.1 h'.1 with
    rfl | ⟨c₁, hc₁, hs₁, hcs, hcs'⟩
  · rfl
  · have h₁ : GradedLe (F.cellX (.inl c₁)) (B, j) :=
      ⟨hs₁, by change c₁.gradeP ≤ j; rw [hc₁]; exact hc ▸ h.2⟩
    rw [F.respects_pair_const hr hc₁ hc hcs h₁, F.respects_pair_const hr hc₁ hc' hcs' h₁]

/-- **Respecting labellings of a full-scope lower set are constant on the grade-one proper
cells** (the two pair cells connect the three singletons). -/
theorem respects_full_const {j : ℕ} {r : F.scheme.below (Finset.univ, j) → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows (Finset.univ, j) r) (hj : 1 ≤ j)
    {c c' : Prop3} (hc : c.gradeP = 1) (hc' : c'.gradeP = 1) :
    r (F.cellOf (.inl c) ⟨Finset.subset_univ _, by change c.gradeP ≤ j; omega⟩) =
      r (F.cellOf (.inl c') ⟨Finset.subset_univ _, by change c'.gradeP ≤ j; omega⟩) := by
  have h01 : GradedLe (F.cellX (.inl .p01a)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj⟩
  have h12 : GradedLe (F.cellX (.inl .p12a)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj⟩
  -- every grade-one cell agrees with `s1`
  have key : ∀ c : Prop3, (hc : c.gradeP = 1) →
      r (F.cellOf (.inl c) ⟨Finset.subset_univ _, by change c.gradeP ≤ j; omega⟩) =
        r (F.cellOf (.inl .s1) ⟨Finset.subset_univ _, hj⟩) := by
    intro c hc
    rcases Prop3.grade_one_in_pair c hc with hs | hs
    · exact (F.respects_pair_const hr rfl hc hs h01).trans
        (F.respects_pair_const hr rfl rfl (by decide) h01).symm
    · exact (F.respects_pair_const hr rfl hc hs h12).trans
        (F.respects_pair_const hr rfl rfl (by decide) h12).symm
  rw [key c hc, key c' hc']

/-- The constant labelling of a lower set: `u` at the grade-one cells, `⊥` at the others. -/
noncomputable def constLabel (BJ : Finset (Fin 3) × ℕ) (u : ExtOrd) : F.scheme.below BJ → ExtOrd :=
  fun d => if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥

/-- **Constant labellings respect the constant proper part** on every proper lower set. -/
theorem respects_constLabel {B : Finset (Fin 3)} (hB : B ≠ Finset.univ) (j : ℕ) {u : ExtOrd}
    (hu : SelfVis 1 u) : RespectsSemanticsBelow F.rows (B, j) (F.constLabel (B, j) u) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (F.cellX (F.e.symm d.1)).2 (F.constLabel (B, j) u d) := by
      change SelfVis (F.cellX (F.e.symm d.1)).2 (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
      split_ifs with hd
      · exact hu.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hB Sig
    have hSig : ∀ d : F.scheme.below (F.scheme.cell Sig.1),
        (F.cellX (F.e.symm d.1)).2 ≤ c.gradeP := fun d => by
      have h2 : (F.cellX (F.e.symm d.1)).2 ≤ (F.cellX (F.e.symm Sig.1)).2 := d.2.2
      rw [hc] at h2
      exact h2
    by_cases hc1 : c.gradeP ≤ 1
    · have hgr : ∀ d : F.scheme.below (F.scheme.cell Sig.1), F.scheme.grade d.1 ≤ 1 :=
        fun d => (hSig d).trans hc1
      refine transformsTo_congr rfl ?_ ?_ (transformsTo_const_const hgr F.v_ne hu)
      · funext d
        change F.v = F.rowX (F.e.symm Sig.1) (F.e.symm d.1)
        rw [hc]
        change F.v = if c.gradeP ≤ 1 then F.v else ⊥
        rw [ite_eq_left hc1]
      · funext d
        change u = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
          (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥)
        rw [ite_eq_left ((hSig d).trans hc1), hc]
        change u = min u (if c.gradeP ≤ 1 then u else ⊥)
        rw [ite_eq_left hc1, min_self]
    · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      change ⊥ = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
        (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥)
      rw [hc]
      change ⊥ = min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u else ⊥)
        (if c.gradeP ≤ 1 then u else ⊥)
      rw [ite_eq_right hc1, min_eq_right bot_le]
  · intro Sig Xi₀ hs hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (F.cellX (F.e.symm Sig.1)).2 ≤ 1 then u else ⊥) =
      if (F.cellX (F.e.symm Xi₀.1)).2 ≤ 1 then u else ⊥
    have : (F.cellX (F.e.symm Sig.1)).2 = (F.cellX (F.e.symm Xi₀.1)).2 := hg
    rw [this]

/-- **Bountifulness between proper-scope pairs**: the extension is the constant labelling at the
grade-one value of `p`. -/
theorem bountiful_proper {CI BJ : Finset (Fin 3) × ℕ}
    (hCI : CI ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan)
    (hBJ : BJ ∈ AmalgamationPlan.Plan.gradedPlan Prop3.plan) (h : GradedLe CI BJ)
    (hB : BJ.1 ≠ Finset.univ)
    (p : F.scheme.below CI → ExtOrd) (q : F.scheme.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow F.rows CI p) (hq : RespectsSemanticsBelow F.rows BJ q)
    (hagree : ∀ d : F.scheme.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : F.scheme.below BJ → ExtOrd, RespectsSemanticsBelow F.rows BJ q' ∧
      (∀ d : F.scheme.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : F.scheme.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨B, j⟩ := BJ
  obtain ⟨C, i⟩ := CI
  have hBp : B ∈ Prop3.plan := (AmalgamationPlan.Plan.mem_gradedPlan.mp hBJ).1
  obtain ⟨hCp, hi0, hiC⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hCI
  dsimp only at hi0 hiC hB
  have hC : C ≠ Finset.univ := fun e => hB (Finset.univ_subset_iff.mp (e ▸ h.1))
  -- a point of the smaller face, and its singleton cell
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (lt_of_lt_of_le hi0 hiC)
  have hxC : GradedLe (F.cellX (.inl (Prop3.single x))) (C, i) := by
    refine ⟨?_, ?_⟩
    · change (Prop3.single x).scope ⊆ C
      rw [Prop3.scope_single]; exact Finset.singleton_subset_iff.mpr hx
    · change (Prop3.single x).gradeP ≤ i
      rw [Prop3.gradeP_single]; exact hi0
  set u' := p (F.cellOf (.inl (Prop3.single x)) hxC) with hu'
  have hu'vis : SelfVis 1 u' := by
    have h1 : SelfVis (F.scheme.grade (F.e (.inl (Prop3.single x)))) u' :=
      (hp.orderly (F.cellOf (.inl (Prop3.single x)) hxC)).symm
    rw [grade_eq, Equiv.symm_apply_apply] at h1
    have h2 : (F.cellX (.inl (Prop3.single x))).2 = 1 := Prop3.gradeP_single x
    rw [h2] at h1
    exact h1
  -- the values of `p` and `q` on their lower sets
  have hp_val : ∀ d : F.scheme.below (C, i), p d = F.constLabel (C, i) u' d := by
    intro d
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hC d
    have hd : GradedLe (F.cellX (.inl c)) (C, i) := by rw [← hc, ← cell_eq]; exact d.2
    have hd_eq : d = F.cellOf (.inl c) hd := by
      apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
    change p d = if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥
    rw [hc, hd_eq]
    change p (F.cellOf (.inl c) hd) = if c.gradeP ≤ 1 then u' else ⊥
    split_ifs with hc1
    · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
      rw [hu']
      exact F.respects_proper_const hCp hC hp hc1' (Prop3.gradeP_single x) hd hxC
    · exact F.respects_bot_grade_two hp (by have := c.gradeP_le_two; omega) hd
  have hq_val : ∀ d : F.scheme.below (B, j), q d =
      F.constLabel (B, j)
        (q (CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC))) d := by
    intro d
    obtain ⟨c, hc⟩ := F.exists_inl_of_proper hB d
    have hd : GradedLe (F.cellX (.inl c)) (B, j) := by rw [← hc, ← cell_eq]; exact d.2
    have hd_eq : d = F.cellOf (.inl c) hd := by
      apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
    change q d = if (F.cellX (F.e.symm d.1)).2 ≤ 1 then _ else ⊥
    rw [hc, hd_eq]
    change q (F.cellOf (.inl c) hd) = if c.gradeP ≤ 1 then _ else ⊥
    have hxB : GradedLe (F.cellX (.inl (Prop3.single x))) (B, j) := hxC.trans h
    have e' : CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC) =
        F.cellOf (.inl (Prop3.single x)) hxB := rfl
    rw [e']
    split_ifs with hc1
    · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
      exact F.respects_proper_const hBp hB hq hc1' (Prop3.gradeP_single x) hd hxB
    · exact F.respects_bot_grade_two hq (by have := c.gradeP_le_two; omega) hd
  refine ⟨F.constLabel (B, j) u', F.respects_constLabel hB j hu'vis, ?_, ?_⟩
  · intro d
    rw [hq_val d]
    change min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ =
      min (if (F.cellX (F.e.symm d.1)).2 ≤ 1 then _ else ⊥) γ
    split_ifs
    · have := hagree (F.cellOf (.inl (Prop3.single x)) hxC)
      rw [this]
    · rfl
  · intro d
    rw [hp_val d]
    rfl

/-- **Bountifulness from the remaining obligation**: full-scope pairs by `bountiful_full_scope`,
proper-scope pairs by `bountiful_proper`, and proper-to-full by the hypothesis. -/
theorem isBountiful_of_properToFull (H : F.ProperToFull) : F.rows.IsBountiful := by
  intro CI BJ hCI hBJ h hne p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope F.rows h p q γ hp hq hγ hagree
    · obtain ⟨B, j⟩ := BJ
      dsimp only at hB
      subst hB
      exact H CI j hCI hC hBJ h p q γ hp hq hγ hagree
  · exact F.bountiful_proper hCI hBJ h hB p q γ hp hq hagree

/-- **The assembled domain with its associated semantics**, conditional on the remaining
proper-to-full bountifulness obligation. -/
noncomputable def toSemScheme (H : F.ProperToFull) : SemScheme 3 where
  scheme := F.scheme
  rows := F.rows
  rows_coded := F.rows_isCoded
  consistent := F.rows_isConsistent
  bountiful := F.isBountiful_of_properToFull H
  complete := F.scheme_isComplete

/-- **The remaining obligation, sharpened — the relabelling lemma.**  For a full-scope lower set
`D⟨A,j⟩`, a respecting labelling `q`, a cap `γ` self-visible at `j`, and a new grade-one proper
value `u'` (self-visible at one) agreeing with the old one below `γ`: a respecting `q'` agreeing
with `q` below `γ` and taking the value `u'` at the singleton cell `s0` (hence, by
`respects_full_const`, at every grade-one proper cell).  Only the case `γ ≤ u, u'` has content. -/
def Relabel : Prop :=
  ∀ (j : ℕ) (hj : 1 ≤ j), j ≤ 3 →
    ∀ (q : F.scheme.below (Finset.univ, j) → ExtOrd),
      RespectsSemanticsBelow F.rows (Finset.univ, j) q →
      ∀ (γ u' : ExtOrd), extVisibilityReplace γ j j = γ → SelfVis 1 u' →
        min u' γ = min (q (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, hj⟩)) γ →
        ∃ q' : F.scheme.below (Finset.univ, j) → ExtOrd,
          RespectsSemanticsBelow F.rows (Finset.univ, j) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, hj⟩) = u'

/-- **The reduction**: the relabelling lemma gives every proper-to-full instance of bountifulness
(the constant proper part forces `p` to be its grade-one constant and `⊥` at grade two). -/
theorem properToFull_of_relabel (H : F.Relabel) : F.ProperToFull := by
  intro CI j hCI hC hj h p q γ hp hq hγ hagree
  obtain ⟨C, i⟩ := CI
  obtain ⟨hCp, hi0, hiC⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hCI
  obtain ⟨-, hj0, hj3⟩ := AmalgamationPlan.Plan.mem_gradedPlan.mp hj
  dsimp only at hCp hi0 hiC hC hj0 hj3
  rw [Finset.card_univ, Fintype.card_fin] at hj3
  have hj1 : 1 ≤ j := hj0
  -- the singleton cell of a point of `C`
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (lt_of_lt_of_le hi0 hiC)
  have hxC : GradedLe (F.cellX (.inl (Prop3.single x))) (C, i) := by
    refine ⟨?_, ?_⟩
    · change (Prop3.single x).scope ⊆ C
      rw [Prop3.scope_single]; exact Finset.singleton_subset_iff.mpr hx
    · change (Prop3.single x).gradeP ≤ i
      rw [Prop3.gradeP_single]; exact hi0
  set u' := p (F.cellOf (.inl (Prop3.single x)) hxC) with hu'
  have hu'vis : SelfVis 1 u' := by
    have h1 : SelfVis (F.scheme.grade (F.e (.inl (Prop3.single x)))) u' :=
      (hp.orderly (F.cellOf (.inl (Prop3.single x)) hxC)).symm
    rw [grade_eq, Equiv.symm_apply_apply] at h1
    have h2 : (F.cellX (.inl (Prop3.single x))).2 = 1 := Prop3.gradeP_single x
    rw [h2] at h1
    exact h1
  have hs0 : GradedLe (F.cellX (.inl .s0)) (Finset.univ, j) := ⟨Finset.subset_univ _, hj1⟩
  -- agreement transported to `s0` through the constancy of `q`
  have hag : min u' γ = min (q (F.cellOf (.inl .s0) hs0)) γ := by
    have e := hagree (F.cellOf (.inl (Prop3.single x)) hxC)
    have e' : CellScheme.below.mono h (F.cellOf (.inl (Prop3.single x)) hxC) =
        F.cellOf (.inl (Prop3.single x)) (hxC.trans h) := rfl
    rw [e', F.respects_full_const hq hj1 (c' := Prop3.s0) (Prop3.gradeP_single x) rfl] at e
    exact e.symm
  obtain ⟨q', hq', hq'γ, hq's0⟩ := H j hj1 hj3 q hq γ u' hγ hu'vis hag
  refine ⟨q', hq', hq'γ, ?_⟩
  intro d
  obtain ⟨c, hc⟩ := F.exists_inl_of_proper hC d
  have hd : GradedLe (F.cellX (.inl c)) (C, i) := by rw [← hc, ← cell_eq]; exact d.2
  have hd_eq : d = F.cellOf (.inl c) hd := by
    apply Subtype.ext; rw [cellOf_val, ← hc, Equiv.apply_symm_apply]
  rw [hd_eq]
  have e' : CellScheme.below.mono h (F.cellOf (.inl c) hd) = F.cellOf (.inl c) (hd.trans h) := rfl
  rw [e']
  by_cases hc1 : c.gradeP ≤ 1
  · have hc1' : c.gradeP = 1 := by have := c.gradeP_pos; omega
    rw [F.respects_full_const hq' hj1 (c' := Prop3.s0) hc1' rfl, hq's0, hu']
    exact F.respects_proper_const hCp hC hp (Prop3.gradeP_single x) hc1' hxC hd
  · have hc2 : c.gradeP = 2 := by have := c.gradeP_le_two; omega
    rw [F.respects_bot_grade_two hq' hc2 (hd.trans h), F.respects_bot_grade_two hp hc2 hd]

/-- **The grade-one reduction of the relabelling obligation** (contributed as a review scout,
2026-09-05): `Relabel` is equivalent to its case `j = 1`.  Restrict the labelling to `⟨A,1⟩`
(`RespectsSemanticsBelow.mono`), relabel there, and extend back to `⟨A,j⟩` by
`bountiful_full_scope`, so the higher-grade labels become `q ∧ γ` and their locality witnesses
are the capped originals — no higher-grade shifter is synthesized. -/
theorem relabel_iff_gradeOne :
    F.Relabel ↔
      ∀ (q : F.scheme.below (Finset.univ, 1) → ExtOrd),
        RespectsSemanticsBelow F.rows (Finset.univ, 1) q →
        ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
          min u' γ = min (q (F.cellOf (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩)) γ →
          ∃ q' : F.scheme.below (Finset.univ, 1) → ExtOrd,
            RespectsSemanticsBelow F.rows (Finset.univ, 1) q' ∧
            (∀ d, min (q' d) γ = min (q d) γ) ∧
            q' (F.cellOf (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  constructor
  · intro H
    exact H 1 le_rfl (by omega)
  · intro H j hj _ q hq γ u' hγ hu' he
    let h : GradedLe ((Finset.univ : Finset (Fin 3)), 1) (Finset.univ, j) :=
      ⟨Finset.Subset.refl _, hj⟩
    let q₁ := fun d => q (CellScheme.below.mono h d)
    have hq₁ := hq.mono h
    obtain ⟨p, hp, he₁, hu₁⟩ := H q₁ hq₁ γ u'
      ((show SelfVis j γ from hγ).mono hj) hu' he
    obtain ⟨q', hq', he', hrestrict⟩ := bountiful_full_scope F.rows h p q γ hp hq hγ
      (fun d => (he₁ d).symm)
    refine ⟨q', hq', he', ?_⟩
    exact (hrestrict (F.cellOf (.inl .s0)
      ⟨Finset.subset_univ _, le_rfl⟩)).trans hu₁

end Family

end Bountiful

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.FiniteAssemblyInstance
section _Consolidated_012

/-! # The concrete assembled domain: one unconditional three-level `SemScheme`

The regression instance of `Knight/FiniteAssembly.lean`: the family `family₀` at alphabet bound
`8` — proper constant `v₀ = ω+1`; base core `t₀` (`v₀` at grade one, `⊥` at grade two, cap
`γ₀ = ω+4`); capped cells `a₁ = (t₀, ω+3)`, `a₂ = (t₀, ω+4)`; the owned witnesses `t₀.wit2`,
`witness1 t₀`, `(t₀.wit2).wit`.  Eleven cells; not mute (`family₀_not_mute`); two distinct
level-three rows (`family₀_distinct_rows`).

**Bountifulness is discharged**, through the grade-one reduction:

1. the two level-one witnesses coincide (`Core3.wit2_wit`, `H₁c_eq`), so the grade-one lower set
   has one full-scope cell and five proper cells;
2. a respecting labelling of it is a proper value `u` and a full-scope value `w` with `u ≤ w`;
3. if `u < γ`, capped agreement forces `u' = u` and the labelling is kept;
4. otherwise `γ ≤ u ≤ w` and `γ ≤ u'`, and the constant labelling `u'` respects: every grade-one
   semantic entry is nonbottom (witness values are codes, the diagonal is the cap code), so the
   constant-nonbottom shifter carries each row to the constant target
   (`family₀_respects_constLabel_one`, `family₀_gradeOne_relabel`).

Hence `family₀_relabel`, `family₀_properToFull`, `family₀_bountiful`, and
`semScheme₀ : SemScheme 3` — coded, complete, consistent, bountiful — with no hypothesis.
Nothing is claimed for a general `Family`.  Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-- A nonbottom row on cells of grade `≤ 1` transforms to any constant row whose value is
self-visible at one (the constant-nonbottom shifter; the trivial witness if the value is `⊥`). -/
theorem transformsTo_const_of_ne_bot {D : Type*} {grade : D → ℕ} (hK : ∀ d, grade d ≤ 1)
    {p : D → ExtOrd} (hp : ∀ d, p d ≠ ⊥) {w : ExtOrd} (hw : SelfVis 1 w) :
    TransformsTo grade p (fun _ => w) := by
  by_cases hw0 : w = ⊥
  · subst hw0; exact TransformsTo.to_bot _
  have h := (isStepShifter_constNonbot (K := 1) hw0 hw).transformsTo hK p
  have e : (fun d => constNonbot w (p d)) = fun _ => w := by
    funext d; simp [constNonbot, hp d]
  rwa [e] at h

section Concrete

/-- The alphabet bound. -/
abbrev T₀ : ℕ := 8

theorem st₀ : Setting Prop3.gradeP T₀ := Prop3.setting le_rfl

/-! Classical equality on the fragment's cells, local to this module (the families are `Finset`
literals). -/

noncomputable abbrev decEqRow1 : DecidableEq (Row1 Prop3.gradeP T₀) := Classical.decEq _
noncomputable abbrev decEqCore2 : DecidableEq (Core2 (gradeP := Prop3.gradeP) (T := T₀)) :=
  Classical.decEq _
noncomputable abbrev decEqCappedCore3 : DecidableEq (CappedCore3 Prop3.gradeP T₀) :=
  Classical.decEq _
attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- The proper constant `v₀ = ω + 1`, the level-three cap `γ₀ = ω + 4`, the intermediate cap
`η₁ = ω + 3`. -/
noncomputable def v₀ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ))
noncomputable def γ₀ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (4 : ℕ))
noncomputable def η₁ : ExtOrd := ofOrd (Ordinal.omega0 * (1 : ℕ) + (3 : ℕ))

theorem v₀_vis : SelfVis 1 v₀ := by
  unfold v₀; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem γ₀_vis : SelfVis 3 γ₀ := by
  unfold γ₀; rw [selfVis_ofOrd_iff, finitePart_mul_add]; omega
theorem η₁_vis : SelfVis 3 η₁ := by
  unfold η₁; rw [selfVis_ofOrd_iff, finitePart_mul_add]
theorem v₀_mem : v₀ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem γ₀_mem : γ₀ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem η₁_mem : η₁ ∈ codedAlphabet 3 T₀ := mem_codedAlphabet_of (by decide) (by decide)
theorem v₀_le_γ₀ : v₀ ≤ γ₀ := by
  unfold v₀ γ₀; rw [ofOrd_le_ofOrd]
  exact add_le_add_right
    (Nat.cast_le.mpr (by decide : (1 : ℕ) ≤ 4) : ((1 : ℕ) : Ordinal) ≤ (4 : ℕ)) _
theorem η₁_le_γ₀ : η₁ ≤ γ₀ := by
  unfold η₁ γ₀; rw [ofOrd_le_ofOrd]
  exact add_le_add_right
    (Nat.cast_le.mpr (by decide : (3 : ℕ) ≤ 4) : ((3 : ℕ) : Ordinal) ≤ (4 : ℕ)) _
theorem η₁_ne_γ₀ : η₁ ≠ γ₀ := by
  unfold η₁ γ₀
  intro h
  have h' := ofOrd_inj.mp h
  have h'' : ((3 : ℕ) : Ordinal) = (4 : ℕ) := add_left_cancel h'
  exact absurd (Nat.cast_injective h'') (by decide)

/-- **The base core**: `v₀` at the grade-one proper cells, `⊥` at the grade-two cells, cap `γ₀`. -/
noncomputable def t₀ : Core3 (gradeP := Prop3.gradeP) (T := T₀) where
  F c := if c.gradeP ≤ 1 then v₀ else ⊥
  γ := γ₀
  F_mem c _ := by
    split_ifs
    · exact v₀_mem
    · exact bot_mem_codedAlphabet 3 T₀
  F_bot c hc := absurd hc (by have := c.gradeP_le_two; omega)
  γ_mem := γ₀_mem
  γ_vis := γ₀_vis
  F_le c := by
    split_ifs
    · exact v₀_le_γ₀
    · exact bot_le
  F_orderly c _ := by
    split_ifs with h
    · exact v₀_vis.mono h
    · exact selfVis_bot _

theorem t₀_F_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) : t₀.F c = t₀.F c' := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = if c'.gradeP ≤ 1 then v₀ else ⊥
  rw [ite_eq_left hc, ite_eq_left hc']
theorem t₀_F_bot {c : Prop3} (hc : c.gradeP = 2) : t₀.F c = ⊥ := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = ⊥
  rw [ite_eq_right (by omega)]

/-- The two capped cells over `t₀`: caps `η₁` and `γ₀`. -/
noncomputable def a₁ : CappedCore3 Prop3.gradeP T₀ := ⟨t₀, η₁, η₁_mem, η₁_vis, η₁_le_γ₀⟩
noncomputable def a₂ : CappedCore3 Prop3.gradeP T₀ := ⟨t₀, γ₀, γ₀_mem, γ₀_vis, le_rfl⟩
/-- The owned level-two witness of `t₀`. -/
noncomputable def s₀c : Core2 (gradeP := Prop3.gradeP) (T := T₀) := t₀.wit2 st₀
/-- The owned level-one witnesses of `t₀` and of `s₀c`. -/
noncomputable def H₀c : Row1 Prop3.gradeP T₀ := witness1 st₀.hT t₀.F (t₀.orderly st₀)
noncomputable def H₁c : Row1 Prop3.gradeP T₀ := s₀c.wit st₀

/-- A witness row of a row constant on the cells of grade `≤ l` is constant there. -/
theorem witnessRow_const {P : Type*} {gradeP : P → ℕ}
    {F : P → ExtOrd} {l : ℕ} {S : Finset Ordinal.{0}} {c c' : P} (hF : F c = F c')
    (hc : gradeP c ≤ l) (hc' : gradeP c' ≤ l) :
    witnessRow gradeP F l S c = witnessRow gradeP F l S c' := by
  unfold witnessRow
  rw [ite_eq_left hc, ite_eq_left hc', hF]

theorem s₀c_F_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    s₀c.F c = s₀c.F c' :=
  witnessRow_const (t₀_F_const hc hc') (by omega) (by omega)
theorem s₀c_F_bot {c : Prop3} (hc : c.gradeP = 2) : s₀c.F c = ⊥ :=
  witnessRow_bot Prop3.gradeP (by omega) (t₀_F_bot hc)
theorem H₀c_G_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    H₀c.G c = H₀c.G c' :=
  witnessRow_const (t₀_F_const hc hc') hc hc'
theorem H₁c_G_const {c c' : Prop3} (hc : c.gradeP ≤ 1) (hc' : c'.gradeP ≤ 1) :
    H₁c.G c = H₁c.G c' :=
  witnessRow_const (s₀c_F_const hc hc') hc hc'

/-- **The concrete family**: two capped level-three cells over one base, its level-two witness,
and the two level-one witnesses. -/
noncomputable def family₀ : Family st₀ where
  v := v₀
  v_ne := ofOrd_ne_bot _
  v_vis := v₀_vis
  v_coded := Or.inr ⟨1, 1, by omega, rfl⟩
  S₁ := {H₀c, H₁c}
  S₂ := {s₀c}
  S₃ := {a₁, a₂}
  ne₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩
  ne₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
  ne₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
  const₁ H hH c c' hc hc' := by
    rcases Finset.mem_insert.mp hH with rfl | hH
    · exact H₀c_G_const hc hc'
    · rw [Finset.mem_singleton.mp hH]; exact H₁c_G_const hc hc'
  const₂ s hs c c' hc hc' := by
    rw [Finset.mem_singleton.mp hs]; exact s₀c_F_const hc hc'
  bot₂ s hs c hc := by
    rw [Finset.mem_singleton.mp hs]; exact s₀c_F_bot hc
  const₃ a ha c c' hc hc' := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_const hc hc'
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_const hc hc'
  bot₃ a ha c hc := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact t₀_F_bot hc
    · rw [Finset.mem_singleton.mp ha]; exact t₀_F_bot hc
  wit₂ s hs := by
    rw [Finset.mem_singleton.mp hs]
    exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  wit₃₁ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_insert_self _ _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_insert_self _ _
  wit₃₂ a ha := by
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact Finset.mem_singleton_self _
    · rw [Finset.mem_singleton.mp ha]; exact Finset.mem_singleton_self _

/-- **The concrete scheme is coded, complete and consistent.** -/
theorem family₀_coded : family₀.rows.IsCoded := family₀.rows_isCoded
theorem family₀_complete : family₀.scheme.IsComplete := family₀.scheme_isComplete
theorem family₀_consistent : family₀.rows.IsConsistent := family₀.rows_isConsistent

/-- **Nontriviality**: the proper part is not mute, and the two level-three cells have distinct
rows (their diagonal values are the two caps). -/
theorem family₀_not_mute : family₀.rowX (.inl .s0) (.inl .s0) ≠ ⊥ := by
  change (if Prop3.s0.gradeP ≤ 1 then v₀ else ⊥) ≠ ⊥
  rw [ite_eq_left (by decide)]
  exact ofOrd_ne_bot _

theorem family₀_distinct_rows :
    family₀.rowX (.inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩)))
        (.inr (.inr (.inr ⟨a₁, Finset.mem_insert_self _ _⟩))) ≠
      family₀.rowX (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩)))
        (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩))) := by
  rw [Family.rowX_a_a, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min η₁ η₁) ≠ min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀)
  rw [CappedCore3.meet₃_self', min_self, min_self]
  change min γ₀ η₁ ≠ min γ₀ γ₀
  rw [min_self, min_eq_right η₁_le_γ₀]
  exact η₁_ne_γ₀

/-- **Step 1**: the two level-one witnesses coincide. -/
theorem H₁c_eq : H₁c = H₀c := Core3.wit2_wit st₀ t₀

theorem mem_S₁_eq {H : Row1 Prop3.gradeP T₀} (h : H ∈ family₀.S₁) : H = H₀c := by
  have h' : H ∈ ({H₀c, H₁c} : Finset (Row1 Prop3.gradeP T₀)) := h
  rcases Finset.mem_insert.mp h' with rfl | h''
  · rfl
  · rw [Finset.mem_singleton.mp h'']; exact H₁c_eq

/-- The full-scope grade-one cells of `family₀` are all the same cell. -/
theorem S₁cell_eq (H H' : ↥family₀.S₁) : H = H' :=
  Subtype.ext ((mem_S₁_eq H.2).trans (mem_S₁_eq H'.2).symm)

theorem t₀_F_eq {c : Prop3} (hc : c.gradeP ≤ 1) :
    t₀.F c = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  change (if c.gradeP ≤ 1 then v₀ else ⊥) = _
  rw [ite_eq_left hc]; rfl

/-- The grade-one witness values are codes, hence nonbottom. -/
theorem H₀c_G_ne_bot {c : Prop3} (hc : c.gradeP ≤ 1) : H₀c.G c ≠ ⊥ := by
  change witnessRow Prop3.gradeP t₀.F 1 _ c ≠ ⊥
  rw [witnessRow_ofOrd Prop3.gradeP hc (t₀_F_eq hc)]
  exact ofOrd_ne_bot _

/-- The diagonal of the witness row is the cap code, nonbottom. -/
theorem H₀c_δ_ne_bot : H₀c.δ ≠ ⊥ := ofOrd_ne_bot _

/-- A cell of graded index `(univ, 1)` is a level-one cell. -/
theorem exists_S₁_of_cellX {w : family₀.X} (h : family₀.cellX w = (Finset.univ, 1)) :
    ∃ H : ↥family₀.S₁, w = .inr (.inl H) := by
  rcases w with c | H | s | a
  · exact absurd (congrArg Prod.fst h) (Prop3.scope_ne_univ c)
  · exact ⟨H, rfl⟩
  · exact absurd (congrArg Prod.snd h) (by decide : (2 : ℕ) ≠ 1)
  · exact absurd (congrArg Prod.snd h) (by decide : (3 : ℕ) ≠ 1)

/-- **Step 4**: the constant labelling respects the semantics on the grade-one lower set. -/
theorem family₀_respects_constLabel_one {u' : ExtOrd} (hu' : SelfVis 1 u') :
    RespectsSemanticsBelow family₀.rows (Finset.univ, 1)
      (family₀.constLabel (Finset.univ, 1) u') := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have : SelfVis (family₀.cellX (family₀.e.symm d.1)).2
        (family₀.constLabel (Finset.univ, 1) u' d) := by
      change SelfVis _ (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥)
      split_ifs with hd
      · exact hu'.mono hd
      · exact selfVis_bot _
    exact this.symm
  · intro Sig
    have hSig1 : (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 := Sig.2.2
    have hgr : ∀ d : family₀.scheme.below (family₀.scheme.cell Sig.1),
        family₀.scheme.grade d.1 ≤ 1 := fun d => (d.2.2 : _ ≤ _).trans hSig1
    have htarget : (fun d : family₀.scheme.below (family₀.scheme.cell Sig.1) =>
        min (family₀.constLabel (Finset.univ, 1) u' (CellScheme.below.incl Sig d))
          (family₀.constLabel (Finset.univ, 1) u' Sig)) = fun _ => u' := by
      funext d
      change min (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥)
        (if (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) = u'
      have hd1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := hgr d
      rw [ite_eq_left hd1, ite_eq_left hSig1, min_self]
    refine transformsTo_congr rfl rfl htarget.symm ?_
    rcases hx : family₀.e.symm Sig.1 with c | H | s | a
    · -- a proper cell: the constant source `v`
      have hc1 : c.gradeP ≤ 1 := by rw [hx] at hSig1; exact hSig1
      have hsrc : family₀.rows.E Sig.1 = fun _ => family₀.v := by
        funext d
        change family₀.rowX (family₀.e.symm Sig.1) _ = _
        rw [hx]
        change (if c.gradeP ≤ 1 then family₀.v else ⊥) = _
        rw [ite_eq_left hc1]
      exact transformsTo_congr rfl hsrc.symm rfl (transformsTo_const_const hgr family₀.v_ne hu')
    · -- the level-one cell: every source entry is nonbottom
      apply transformsTo_const_of_ne_bot hgr _ hu'
      intro d
      change family₀.rowX (family₀.e.symm Sig.1) (family₀.e.symm d.1) ≠ ⊥
      rw [hx]
      have hH : H.1 = H₀c := mem_S₁_eq H.2
      rcases hd : family₀.e.symm d.1 with c' | H' | s' | a'
      · have hc' : c'.gradeP ≤ 1 := by have := hgr d; rw [Family.grade_eq, hd] at this; exact this
        rw [Family.rowX_H_inl family₀ H c' hc', hH]
        exact H₀c_G_ne_bot hc'
      · rw [Family.rowX_H_H, hH, mem_S₁_eq H'.2, meet₁_self]
        exact H₀c_δ_ne_bot
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have := hgr d
        rw [Family.grade_eq, hd] at this
        exact absurd this (by decide : ¬ ((3 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((2 : ℕ) ≤ 1))
    · exfalso; rw [hx] at hSig1; exact absurd hSig1 (by decide : ¬ ((3 : ℕ) ≤ 1))
  · intro Sig Xi₀ _ hg
    refine ⟨Xi₀, rfl, le_of_eq ?_⟩
    change (if (family₀.cellX (family₀.e.symm Sig.1)).2 ≤ 1 then u' else ⊥) =
      if (family₀.cellX (family₀.e.symm Xi₀.1)).2 ≤ 1 then u' else ⊥
    have : (family₀.cellX (family₀.e.symm Sig.1)).2 = (family₀.cellX (family₀.e.symm Xi₀.1)).2 :=
      hg
    rw [this]

/-- **Steps 2–4**: the grade-one relabelling for `family₀`, in the form of the reviewer's
reduction. -/
theorem family₀_gradeOne_relabel :
    ∀ (q : family₀.scheme.below (Finset.univ, 1) → ExtOrd),
      RespectsSemanticsBelow family₀.rows (Finset.univ, 1) q →
      ∀ (γ u' : ExtOrd), SelfVis 1 γ → SelfVis 1 u' →
        min u' γ = min (q (family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
          ⟨Finset.subset_univ _, le_rfl⟩)) γ →
        ∃ q' : family₀.scheme.below (Finset.univ, 1) → ExtOrd,
          RespectsSemanticsBelow family₀.rows (Finset.univ, 1) q' ∧
          (∀ d, min (q' d) γ = min (q d) γ) ∧
          q' (family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0)
            ⟨Finset.subset_univ _, le_rfl⟩) = u' := by
  intro q hq γ u' _ hu' hag
  set s0c := family₀.cellOf (BJ := (Finset.univ, 1)) (.inl .s0) ⟨Finset.subset_univ _, le_rfl⟩
    with hs0c
  by_cases hu : q s0c < γ
  · -- step 3: below the cap, the new value is the old one
    have heq : u' = q s0c := by
      rw [min_eq_left hu.le] at hag
      rcases lt_or_ge u' γ with h | h
      · rwa [min_eq_left h.le] at hag
      · rw [min_eq_right h] at hag
        exact absurd hag (ne_of_gt hu)
    exact ⟨q, hq, fun _ => rfl, heq.symm⟩
  · have hγu : γ ≤ q s0c := not_lt.mp hu
    have hγu' : γ ≤ u' := by
      rw [min_eq_right hγu] at hag
      by_contra h
      rw [min_eq_left (not_le.mp h).le] at hag
      exact (ne_of_lt (not_le.mp h)) hag
    -- step 2: every value of `q` is at least `γ`
    have hq_ge : ∀ d, γ ≤ q d := by
      intro d
      rcases hd : family₀.e.symm d.1 with c | H | s | a
      · have hc : c.gradeP = 1 := by
          have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
          rw [hd] at h1
          have h1' : c.gradeP ≤ 1 := h1
          have := c.gradeP_pos
          omega
        have hd_eq : d = family₀.cellOf (.inl c)
            ⟨Finset.subset_univ _, by change c.gradeP ≤ 1; omega⟩ := by
          apply Subtype.ext
          change d.1 = family₀.e (.inl c)
          rw [← hd, Equiv.apply_symm_apply]
        rw [hd_eq, family₀.respects_full_const hq le_rfl (c' := Prop3.s0) hc rfl]
        exact hγu
      · -- availability lifts `s0` to the (unique) level-one cell
        obtain ⟨Xi, hcell, hle⟩ := hq.availability s0c d
          (by
            change (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).1 ⊆
              (family₀.cellX (family₀.e.symm d.1)).1
            rw [Equiv.symm_apply_apply, hd]
            exact Finset.subset_univ _)
          (by
            change (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).2 =
              (family₀.cellX (family₀.e.symm d.1)).2
            rw [Equiv.symm_apply_apply, hd]
            rfl)
        have hXi : Xi = d := by
          have h1 : family₀.cellX (family₀.e.symm Xi.1) = (Finset.univ, 1) := by
            have := hcell
            rw [Family.cell_eq, Family.cell_eq, hd] at this
            exact this
          obtain ⟨H', hH'⟩ := exists_S₁_of_cellX h1
          apply Subtype.ext
          rw [← Equiv.apply_symm_apply family₀.e Xi.1, ← Equiv.apply_symm_apply family₀.e d.1,
            hH', hd, S₁cell_eq H' H]
        rw [hXi] at hle
        exact hγu.trans hle
      · exfalso
        have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((2 : ℕ) ≤ 1))
      · exfalso
        have h1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
        rw [hd] at h1
        exact absurd h1 (by decide : ¬ ((3 : ℕ) ≤ 1))
    -- step 4: the constant labelling `u'`
    refine ⟨family₀.constLabel (Finset.univ, 1) u', family₀_respects_constLabel_one hu', ?_, ?_⟩
    · intro d
      change min (if (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 then u' else ⊥) γ = min (q d) γ
      have hd1 : (family₀.cellX (family₀.e.symm d.1)).2 ≤ 1 := d.2.2
      rw [ite_eq_left hd1, min_eq_right hγu', min_eq_right (hq_ge d)]
    · change (if (family₀.cellX (family₀.e.symm (family₀.e (.inl .s0)))).2 ≤ 1 then u' else ⊥) = u'
      rw [Equiv.symm_apply_apply]
      exact ite_eq_left (by decide)

/-- **Step 5**: through the compiled reduction and the scout's own reductions. -/
theorem family₀_relabel : family₀.Relabel :=
  (family₀.relabel_iff_gradeOne).mpr family₀_gradeOne_relabel

theorem family₀_properToFull : family₀.ProperToFull :=
  family₀.properToFull_of_relabel family₀_relabel

theorem family₀_bountiful : family₀.rows.IsBountiful :=
  family₀.isBountiful_of_properToFull family₀_properToFull

/-- **The concrete domain with its associated semantics, unconditionally**: coded, complete,
consistent and bountiful — one non-mute, sharply coded three-level domain. -/
noncomputable def semScheme₀ : SemScheme 3 := family₀.toSemScheme family₀_properToFull

theorem semScheme₀_scheme : semScheme₀.scheme = family₀.scheme := rfl
theorem semScheme₀_rows : semScheme₀.rows = family₀.rows := rfl

end Concrete

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.AssembledReferenceContext
section _Consolidated_013

/-! # The assembled scheme as an old reference context

A nonvacuous reference-data regression (2026-09-05): use the grade-three row of the capped cell
with cap `ω + 4` as a
respecting labelling of the whole scheme, and verify a finite reference context on it — an old
reference at `ω + 1` (the singleton cell), threshold `N = 3`, cutoff `ω`, cap and trigger the
capped cell itself — so that the cutoff readback (`FiniteReferenceData.CutoffBound.readback_top`)
applies to an **actual respecting labelling with the trigger active**, not vacuously.

Verified here:

* `rowA₂_respects`: the row respects the restricted semantics (consistency of the assembly);
* the reference labels: the representative reads `ω + 1`, the cap and trigger read `ω + 4`
  (`rowA₂_s0`, `rowA₂_cap`), the requested cells read `ω + 4`, `ω + 4`, `ω + 3`
  (`rowA₂_H₀`, `rowA₂_s₀`, `rowA₂_a₁`);
* `refData_cutoffBound`: the cutoff lower bound holds at every request (three requests: the
  level-one witness, the level-two witness, the other capped cell; block `ω`, offset `0`);
* `refData_readback`: hence `truncExt ω (f Θ) = ⊤` at every requested cell — exact readback
  below the cutoff `ω`, a lower bound above it;
* `rowA₂_stage_bound`: every label of the row is below the stage `ω·2`, so the row is a
  stage-`ω·2` labelling in the sense of the tower.

The fresh point, the fresh request and the comparison domain are `Knight/FourPointDuplication.lean`.
Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

section Reference

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-- The remaining members of the concrete families. -/
theorem mem_S₂_eq {s : Core2 (gradeP := Prop3.gradeP) (T := T₀)} (h : s ∈ family₀.S₂) : s = s₀c :=
  Finset.mem_singleton.mp h

theorem mem_S₃_cases {a : CappedCore3 Prop3.gradeP T₀} (h : a ∈ family₀.S₃) : a = a₁ ∨ a = a₂ := by
  have h' : a ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := h
  rcases Finset.mem_insert.mp h' with rfl | h''
  · exact Or.inl rfl
  · exact Or.inr (Finset.mem_singleton.mp h'')

/-- The capped cell with cap `ω + 4`, as a member of the family. -/
noncomputable def a₂c : ↥family₀.S₃ := ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
noncomputable def a₁c : ↥family₀.S₃ := ⟨a₁, Finset.mem_insert_self _ _⟩
noncomputable def s₀cc : ↥family₀.S₂ := ⟨s₀c, Finset.mem_singleton_self _⟩
noncomputable def H₀cc : ↥family₀.S₁ := ⟨H₀c, Finset.mem_insert_self _ _⟩

/-- The controlling cell of the reference context. -/
noncomputable def top : Cell family₀.scheme := family₀.e (.inr (.inr (.inr a₂c)))

/-- Its lower set: the whole scheme. -/
abbrev Dref : Type := family₀.scheme.below (family₀.scheme.cell top)

theorem cell_top : family₀.scheme.cell top = (Finset.univ, 3) := Family.cell_e _ _

/-- A cell of the lower set from an `X`-cell. -/
noncomputable def cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) : Dref :=
  ⟨family₀.e x, by rw [Family.cell_e, cell_top]; exact h⟩

/-- **The labelling**: the row of the capped cell with cap `ω + 4`. -/
noncomputable def rowA₂ : Dref → ExtOrd := family₀.rows.E top

/-- The row respects the restricted semantics (consistency of the assembly). -/
theorem rowA₂_respects : RespectsSemanticsBelow family₀.rows (family₀.scheme.cell top) rowA₂ :=
  family₀.rows_isConsistent top

theorem rowA₂_cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) :
    rowA₂ (cellB x h) = family₀.rowX (.inr (.inr (.inr a₂c))) x := by
  change family₀.rowX (family₀.e.symm (family₀.e _)) (family₀.e.symm (family₀.e x)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply]

/-! ### The reference labels -/

theorem hs0 : GradedLe (family₀.cellX (.inl .s0)) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem hH₀ : GradedLe (family₀.cellX (.inr (.inl H₀cc))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem hs₀ : GradedLe (family₀.cellX (.inr (.inr (.inl s₀cc)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, by decide⟩
theorem ha₁ : GradedLe (family₀.cellX (.inr (.inr (.inr a₁c)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, le_rfl⟩
theorem ha₂ : GradedLe (family₀.cellX (.inr (.inr (.inr a₂c)))) (Finset.univ, 3) :=
  ⟨Finset.subset_univ _, le_rfl⟩

/-- The representative: the singleton cell reads `ω + 1`. -/
theorem rowA₂_s0 : rowA₂ (cellB (.inl .s0) hs0) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := by
  rw [rowA₂_cellB, Family.rowX_a_inl]
  change min (t₀.F .s0) γ₀ = _
  rw [t₀_F_eq (by decide)]
  exact min_eq_left v₀_le_γ₀

/-- The cap and trigger: the capped cell reads its cap `ω + 4`. -/
theorem rowA₂_cap : rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) = γ₀
  rw [CappedCore3.meet₃_self']
  change min γ₀ (min γ₀ γ₀) = γ₀
  rw [min_self, min_self]

/-- The level-one witness reads `ω + 4`. -/
theorem rowA₂_H₀ : rowA₂ (cellB (.inr (.inl H₀cc)) hH₀) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_H]
  change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) γ₀ = γ₀
  rw [Core3.rho1_wit1]
  change min γ₀ γ₀ = γ₀
  rw [min_self]

/-- The level-two witness reads `ω + 4`. -/
theorem rowA₂_s₀ : rowA₂ (cellB (.inr (.inr (.inl s₀cc))) hs₀) = γ₀ := by
  rw [rowA₂_cellB, Family.rowX_a_s]
  change min (t₀.rho2 st₀ (t₀.wit2 st₀)) γ₀ = γ₀
  rw [Core3.rho2_wit2]
  change min γ₀ γ₀ = γ₀
  rw [min_self]

/-- The other capped cell reads `ω + 3`. -/
theorem rowA₂_a₁ : rowA₂ (cellB (.inr (.inr (.inr a₁c))) ha₁) = η₁ := by
  rw [rowA₂_cellB, Family.rowX_a_a]
  change min (meet₃ st₀ t₀ t₀) (min γ₀ η₁) = η₁
  rw [CappedCore3.meet₃_self']
  change min γ₀ (min γ₀ η₁) = η₁
  rw [min_eq_right η₁_le_γ₀, min_eq_right η₁_le_γ₀]

/-! ### The reference data -/

theorem grade_cellB (x : family₀.X) (h : GradedLe (family₀.cellX x) (Finset.univ, 3)) :
    family₀.scheme.grade (cellB x h).1 = (family₀.cellX x).2 := by
  change (family₀.cellX (family₀.e.symm (family₀.e x))).2 = _
  rw [Equiv.symm_apply_apply]

/-- **The reference context**: threshold `3`, cap and trigger the capped cell, representative the
singleton cell (for every block), three requests at block `ω`, offset `0`. -/
noncomputable def refData : FiniteReferenceData Dref (fun d => family₀.scheme.grade d.1) where
  N := 3
  cap := cellB (.inr (.inr (.inr a₂c))) ha₂
  cap_grade := grade_cellB _ _
  trigger := cellB (.inr (.inr (.inr a₂c))) ha₂
  rep _ := cellB (.inl .s0) hs0
  requests := [⟨cellB (.inr (.inl H₀cc)) hH₀, Ordinal.omega0 * (1 : ℕ), 0⟩,
    ⟨cellB (.inr (.inr (.inl s₀cc))) hs₀, Ordinal.omega0 * (1 : ℕ), 0⟩,
    ⟨cellB (.inr (.inr (.inr a₁c))) ha₁, Ordinal.omega0 * (1 : ℕ), 0⟩]
  req_grade_le r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> rw [grade_cellB] <;> decide
  rep_grade_le r _ := by rw [grade_cellB]; decide
  offset_lt r hr := by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> decide

/-- The trigger is active. -/
theorem refData_trigger : rowA₂ refData.trigger ≠ ⊥ := by
  change rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂) ≠ ⊥
  rw [rowA₂_cap]; exact ofOrd_ne_bot _

theorem limitPart_omega_add_one :
    limitPart (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) = Ordinal.omega0 * (1 : ℕ) := by
  conv_lhs => rw [← limitPart_mul_nat 1]
  rw [limitPart_limitPart_add_nat, limitPart_mul_nat]

/-- **The cutoff lower bound** at every request: the normalized reference `ω` is at most every
requested label (`ω + 4`, `ω + 4`, `ω + 3`) under the cap `ω + 4`. -/
theorem refData_cutoffBound : refData.CutoffBound rowA₂ := by
  intro _ r hr
  have hrep : rowA₂ (refData.rep r.block) = ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ)) := rowA₂_s0
  have hcap : rowA₂ refData.cap = γ₀ := rowA₂_cap
  have hω : ofOrd (Ordinal.omega0 * (1 : ℕ)) ≤ γ₀ := by
    unfold γ₀; rw [ofOrd_le_ofOrd]; exact le_self_add
  simp only [refData, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl <;>
  · rw [hrep, hcap]
    change min (extVisibilityReplace (ofOrd (Ordinal.omega0 * (1 : ℕ) + (1 : ℕ))) 3 0) γ₀ ≤
      min (rowA₂ _) γ₀
    rw [extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_mul_add]; decide),
      ordinalReplace, limitPart_omega_add_one, Nat.cast_zero, add_zero, min_eq_left hω]
    first
      | rw [rowA₂_H₀, min_self]; exact hω
      | rw [rowA₂_s₀, min_self]; exact hω
      | rw [rowA₂_a₁, min_eq_left η₁_le_γ₀]
        unfold η₁; rw [ofOrd_le_ofOrd]; exact le_self_add

/-- **The readback** at every request: the requested label truncated at the cutoff `ω` is `⊤`. -/
theorem refData_readback (r : FiniteRequest Dref) (hr : r ∈ refData.requests) :
    truncExt (Ordinal.omega0 * (1 : ℕ)) (rowA₂ r.cell) = ⊤ := by
  refine refData_cutoffBound.readback_top refData_trigger hr ?_ (limitPart_mul_nat _) (j := 1)
    (by decide) rowA₂_s0 ?_
  · simp only [refData, List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl <;> rfl
  · change ofOrd (Ordinal.omega0 * (1 : ℕ)) ≤ rowA₂ (cellB (.inr (.inr (.inr a₂c))) ha₂)
    rw [rowA₂_cap]
    unfold γ₀; rw [ofOrd_le_ofOrd]; exact le_self_add

/-! ### The stage bound -/

/-- The stage `ω + ω = ω·2`. -/
noncomputable abbrev stage : Ordinal.{0} := Ordinal.omega0 * (1 : ℕ) + Ordinal.omega0

/-- Every label of the row is below the stage `ω·2`. -/
theorem rowA₂_stage_bound (d : Dref) : rowA₂ d < ofOrd stage := by
  have hv : v₀ < ofOrd stage := by
    unfold v₀; rw [ofOrd_lt_ofOrd]
    exact add_lt_add_right (Ordinal.natCast_lt_omega0 1) _
  have hγ : γ₀ < ofOrd stage := by
    unfold γ₀; rw [ofOrd_lt_ofOrd]
    exact add_lt_add_right (Ordinal.natCast_lt_omega0 4) _
  have hη : η₁ < ofOrd stage := lt_of_le_of_lt η₁_le_γ₀ hγ
  have hbot : (⊥ : ExtOrd) < ofOrd stage := bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
  obtain ⟨i, hi⟩ := d
  have hd : GradedLe (family₀.cellX (family₀.e.symm i)) (Finset.univ, 3) := by
    rw [cell_top] at hi; exact hi
  have hd_eq : (⟨i, hi⟩ : Dref) = cellB (family₀.e.symm i) hd := by
    apply Subtype.ext
    change i = family₀.e (family₀.e.symm i)
    rw [Equiv.apply_symm_apply]
  rw [hd_eq, rowA₂_cellB]
  rcases family₀.e.symm i with c | H | s | b
  · rw [Family.rowX_a_inl]
    change min (t₀.F c) γ₀ < _
    by_cases hc : c.gradeP ≤ 1
    · rw [t₀_F_eq hc]
      change min v₀ γ₀ < _
      rw [min_eq_left v₀_le_γ₀]; exact hv
    · rw [t₀_F_bot (by have := c.gradeP_le_two; omega), min_eq_left bot_le]; exact hbot
  · rw [Family.rowX_a_H, mem_S₁_eq H.2]
    change min (t₀.rho1 st₀ (witness1 st₀.hT t₀.F (t₀.orderly st₀))) γ₀ < _
    rw [Core3.rho1_wit1]
    change min γ₀ γ₀ < _
    rw [min_self]; exact hγ
  · rw [Family.rowX_a_s, mem_S₂_eq s.2]
    change min (t₀.rho2 st₀ (t₀.wit2 st₀)) γ₀ < _
    rw [Core3.rho2_wit2]
    change min γ₀ γ₀ < _
    rw [min_self]; exact hγ
  · rw [Family.rowX_a_a]
    rcases mem_S₃_cases b.2 with hb | hb
    · rw [hb]
      change min (meet₃ st₀ t₀ t₀) (min γ₀ η₁) < _
      rw [CappedCore3.meet₃_self']
      change min γ₀ (min γ₀ η₁) < _
      rw [min_eq_right η₁_le_γ₀, min_eq_right η₁_le_γ₀]; exact hη
    · rw [hb]
      change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) < _
      rw [CappedCore3.meet₃_self']
      change min γ₀ (min γ₀ γ₀) < _
      rw [min_self, min_self]; exact hγ

end Reference

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.FullScopeZeroExtension
section _Consolidated_014

/-!
# Extending a full-scope lower labelling by bottom

This explicit extension preserves respect for every semantics: lower-grade controllers see
the original labelling, and every higher controller has bottom target. Availability stays
within a grade. No consistency, completeness, or bountifulness assumption is required.
This is a grade extension, not an extension across a proper scope.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {K : ℕ}

namespace CellScheme

/-- A lower labelling at full scope, with bottom at every higher-grade cell. -/
noncomputable def zeroAbove (q : D.below (A, K) → ExtOrd) (d : Cell D) : ExtOrd :=
  if hd : D.grade d ≤ K then
    q ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩ else ⊥

theorem zeroAbove_low (q : D.below (A, K) → ExtOrd) (d : D.below (A, K)) :
    zeroAbove q d.1 = q d := by
  have hd : D.grade d.1 ≤ K := d.2.2
  rw [zeroAbove, dite_of_pos hd]
  rfl

theorem zeroAbove_high (q : D.below (A, K) → ExtOrd) {d : Cell D} (hd : ¬ D.grade d ≤ K) :
    zeroAbove q d = ⊥ := by rw [zeroAbove, dite_of_neg hd]

end CellScheme

/-- Extending a respecting full-scope lower labelling by bottom preserves respect. -/
theorem RespectsSemanticsBelow.zeroAbove {sem : Semantics D} {q : D.below (A, K) → ExtOrd}
    (hq : RespectsSemanticsBelow sem (A, K) q) :
    RespectsSemantics sem (CellScheme.zeroAbove q) := by
  have mem (d : Cell D) (hd : D.grade d ≤ K) : GradedLe (D.cell d) (A, K) :=
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩
  refine ⟨?_, ?_, ?_⟩
  · intro d
    by_cases hd : D.grade d ≤ K
    · rw [CellScheme.zeroAbove_low q ⟨d, mem d hd⟩]
      exact hq.orderly ⟨d, mem d hd⟩
    · rw [CellScheme.zeroAbove_high q hd]
      exact (extVisibilityReplace_bot _ _).symm
  · intro Sig
    by_cases hSig : D.grade Sig ≤ K
    · refine transformsTo_congr rfl rfl ?_ (hq.locality ⟨Sig, mem Sig hSig⟩)
      funext d
      rw [CellScheme.zeroAbove_low q ⟨Sig, mem Sig hSig⟩,
        CellScheme.zeroAbove_low q ⟨d.1, mem d.1 (d.2.2.trans hSig)⟩]
      rfl
    · refine transformsTo_congr rfl rfl ?_ (TransformsTo.to_bot _)
      funext d
      rw [CellScheme.zeroAbove_high q hSig, min_eq_right bot_le]
  · intro Sig Xi₀ hs hg
    by_cases hSig : D.grade Sig ≤ K
    · have hXi₀ : D.grade Xi₀ ≤ K := hg ▸ hSig
      obtain ⟨Xi, hc, hle⟩ :=
        hq.availability ⟨Sig, mem Sig hSig⟩ ⟨Xi₀, mem Xi₀ hXi₀⟩ hs hg
      refine ⟨Xi.1, hc, ?_⟩
      rw [CellScheme.zeroAbove_low q ⟨Sig, mem Sig hSig⟩, CellScheme.zeroAbove_low q Xi]
      exact hle
    · exact ⟨Xi₀, rfl, by rw [CellScheme.zeroAbove_high q hSig]; exact bot_le⟩

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GradeTailCap
section _Consolidated_015

/-! # Explicit grade-tail capping

This exposes the unchanged-prefix special case of the construction in
`bountiful_full_scope`. Grades at most `i` stay literal; only larger grades
are capped. In particular the cap need not fix the lower-grade values.
No source row is changed and no extension-existence hypothesis is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

/-- Keep the lower-grade prefix, capping only the grade tail. -/
noncomputable def gradeTailCap (i : ℕ) (η : ExtOrd)
    (q : D.below BJ → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if D.grade d.1 ≤ i then q d else min (q d) η

/-- Explicit respect preservation, including the original availability witnesses. -/
theorem RespectsSemanticsBelow.gradeTailCap {sem : Semantics D}
    {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q)
    (i : ℕ) {η : ExtOrd} (hη : SelfVis BJ.2 η) :
    RespectsSemanticsBelow sem BJ (gradeTailCap i η q) := by
  classical
  by_cases hi : i ≤ BJ.2
  · let u : D.below BJ → ExtOrd := fun d => min (q d) η
    let v : D.below (BJ.1, i) → ExtOrd :=
      fun d => q (GradeTailRestoration.lowerIncl hi d)
    have hv : RespectsSemanticsBelow sem (BJ.1, i) v :=
      hq.mono (show GradedLe (BJ.1, i) BJ from ⟨Finset.Subset.refl _, hi⟩)
    have hcap : ∀ d, min (v d) η = min (u (GradeTailRestoration.lowerIncl hi d)) η := by
      intro d
      dsimp only [v, u]
      rw [min_assoc, min_self]
    have he : Knight.gradeTailCap i η q = GradeTailRestoration.splice u v := by
      funext d
      dsimp only [Knight.gradeTailCap, GradeTailRestoration.splice]
      split_ifs <;> rfl
    rw [he]
    exact GradeTailRestoration.splice_respects hi (hq.cap hη) hv
      (fun _ _ => min_le_right _ _) hcap
  · have he : Knight.gradeTailCap i η q = q := by
      funext d
      exact ite_eq_left (d.2.2.trans (not_le.mp hi).le)
    rw [he]
    exact hq

theorem gradeTailCap_eq {q : D.below BJ → ExtOrd} {i : ℕ} {η : ExtOrd}
    {d : D.below BJ} (hd : D.grade d.1 ≤ i) : gradeTailCap i η q d = q d :=
  ite_eq_left hd

theorem gradeTailCap_capped (q : D.below BJ → ExtOrd) (i : ℕ) (η : ExtOrd)
    (d : D.below BJ) : min (gradeTailCap i η q d) η = min (q d) η := by
  unfold gradeTailCap
  split_ifs <;> simp only [min_assoc, min_self]

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.GradeTwoTower
section _Consolidated_016

/-! # The two-level full-scope tower over a parameterized base

The **first constructed one-reference mixed family**: over an arbitrary base scheme `D₀` on `A`
whose cells all have proper scope (the union of a context and a request), with a consistent coded
base semantics `sem₀`, the tower adds

* at `(A, 1)` the **level-one members**: base labellings of the cells of grade `≤ 1` with values in
  the coded alphabet at grade one, respecting the base semantics, under a self-visible cap;
* at `(A, 2)` the **level-two members**: the same at grade two;
* at `(A, k)`, `k ≥ 3`, mute cells.

**The rows are actual functions of the members.**  A level-one row reads a base cell at the
member's own label and a sibling at their **level cap** (`levelCap`, the rounded agreement cap).
A level-two row reads a base cell at its label, a sibling at the level cap of their **full
decoded vectors** (`fullVec`), and a level-one cell through its **owned witness** — the counted
recoding of its grade-`≤ 1` part (`Member.witness`) — decoded by `shift` (`Member.dec`): the
factorization equation (13) of `Knight/RowFactorization.lean` holds by construction
(`factor_base`, `factor_new`).

**Proved from those rows** (no legality or factorization record is assumed), in this module and
its two sequels:
* orderliness of every row (`rowOf_orderly`, here);
* **incoming localities** of every new row at every lower controller — at base controllers from
  the member's respect, at level-one controllers from a level-two row by `Factorization.locality`
  with the same-grade meet agreement (14) supplied by the level-one cap identities, at siblings by
  the capped ultrametric identity `min_levelCap_eq` (`Knight/GradeTwoConsistency.lean`);
* **availability** toward both full-scope indices, by the member itself and by its owned witness,
  hence **consistency** of every new row and of the whole semantics (`towerSem_consistent`),
  **codedness** (`towerSem_isCoded`) and **completeness** (`tower_complete`)
  (`Knight/GradeTwoAvailability.lean`);
* the **intended section** and the **cutoff forcing at the display's controller**
  (`Knight/GradeTwoCutoff.lean`).

The level-two family carries a **thinning parameter** `P` (the field `Member.sel`): every result
holds for every family predicate, and `Knight/GradeTwoForcing.lean` thins to the cutoff-correct
members to force the readback through the availability witness actually used.

**Not proved**: bountifulness of the tower (the designated-display lifting obstruction of
`Knight/GradeTwoForcing.lean` is conditional on activating the display; the literal clause is
tested in `Knight/GradeTwoBountifulTest.lean`).  Coverage: bases mute above grade
two (or with `|A| = 2`), two full-scope levels; the third level needs the coherent iteration of
the counted recoding (16).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D₀ : CellScheme A}

/-! ## Members -/

/-- A **level-`k` member**: a base labelling of the cells of grade `≤ k` with values in the coded
alphabet at grade `k`, respecting the base semantics, dominated by a self-visible alphabet cap. -/
structure Member (sem₀ : Semantics D₀) (I k : ℕ) (P : (BaseCells D₀ k → ExtOrd) → Prop) where
  /-- The base labelling. -/
  F : BaseCells D₀ k → ExtOrd
  /-- The cap. -/
  γ : ExtOrd
  /-- The labels lie in the alphabet. -/
  F_mem : ∀ d, F d ∈ alph k I
  /-- The cap lies in the alphabet. -/
  γ_mem : γ ∈ alph k I
  /-- The cap is self-visible at `k`. -/
  γ_vis : SelfVis k γ
  /-- The labels are under the cap. -/
  le_cap : ∀ d, F d ≤ γ
  /-- The labelling respects the base semantics. -/
  respects : RespectsBase sem₀ k F
  /-- The labelling is selected by the family predicate `P` (the thinning parameter). -/
  sel : P F

namespace Member

variable {sem₀ : Semantics D₀} {I k : ℕ} {P : (BaseCells D₀ k → ExtOrd) → Prop}

theorem ext {m m' : Member sem₀ I k P} (hF : m.F = m'.F) (hγ : m.γ = m'.γ) : m = m' := by
  obtain ⟨F, γ, _, _, _, _, _, _⟩ := m
  obtain ⟨F', γ', _, _, _, _, _, _⟩ := m'
  dsimp only at hF hγ
  subst hF hγ
  rfl

/-- The member as a pair of alphabet-valued data. -/
def toData (m : Member sem₀ I k P) : (BaseCells D₀ k → {x // x ∈ alph k I}) × {x // x ∈ alph k I} :=
  (fun d => ⟨m.F d, m.F_mem d⟩, ⟨m.γ, m.γ_mem⟩)

theorem toData_injective :
    Function.Injective (toData (sem₀ := sem₀) (I := I) (k := k) (P := P)) := by
  intro m m' h
  refine Member.ext (funext fun d => ?_) ?_
  · exact congrArg Subtype.val (congrFun (congrArg Prod.fst h) d)
  · exact congrArg Subtype.val (congrArg Prod.snd h)

noncomputable instance : Fintype (Member sem₀ I k P) :=
  Fintype.ofInjective _ toData_injective

end Member

/-- The **level-one members**: unthinned (`P` trivial). -/
abbrev Member₁ (sem₀ : Semantics D₀) (I : ℕ) : Type 1 := Member sem₀ I 1 (fun _ => True)

namespace Member

variable {sem₀ : Semantics D₀} {I k : ℕ} {P : (BaseCells D₀ k → ExtOrd) → Prop}

/-- The **bottom member**. -/
def bot (sem₀ : Semantics D₀) (I k : ℕ) : Member sem₀ I k (fun _ => True) where
  F _ := ⊥
  γ := ⊥
  F_mem _ := bot_mem_alph _ _
  γ_mem := bot_mem_alph _ _
  γ_vis := selfVis_bot _
  le_cap _ := le_rfl
  respects := respectsBase_bot sem₀ k
  sel := trivial

theorem F_ne_top (m : Member sem₀ I k P) (d : BaseCells D₀ k) : m.F d ≠ ⊤ :=
  ne_top_of_mem_alph (m.F_mem d)

theorem F_isCoded (m : Member sem₀ I k P) (d : BaseCells D₀ k) : IsCodedLabel k (m.F d) :=
  isCodedLabel_of_mem_alph (m.F_mem d)

end Member

namespace Member

variable {sem₀ : Semantics D₀} {I : ℕ} {P : (BaseCells D₀ 2 → ExtOrd) → Prop}

/-! ### The owned witness and the decoder of a level-two member -/

/-- The grade-`≤ 1` part of a level-two member. -/
def low (m : Member sem₀ I 2 P) : BaseCells D₀ 1 → ExtOrd := BaseCells.restrict (by omega) m.F

theorem low_apply (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    m.low d = m.F ⟨d.1, d.2.trans (by omega)⟩ := rfl

theorem low_le_cap (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : m.low d ≤ m.γ := by
  rw [low_apply]; exact m.le_cap _

theorem low_ne_top (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : m.low d ≠ ⊤ := by
  rw [low_apply]; exact m.F_ne_top _

theorem low_isCoded (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) : IsCodedLabel 2 (m.low d) := by
  rw [low_apply]; exact m.F_isCoded _

theorem card_baseCells_le (k : ℕ) : Fintype.card (BaseCells D₀ k) ≤ Fintype.card (Cell D₀) :=
  Fintype.card_subtype_le _

/-- **The owned witness** at level one: the counted recoding of the grade-`≤ 1` part, capped at the
cap code. -/
noncomputable def witness (hI : Fintype.card (Cell D₀) + 2 ≤ I) (m : Member sem₀ I 2 P) :
    Member₁ sem₀ I where
  F d := encT 1 (baseRange m.low) (m.low d)
  γ := ofOrd (capCode 1 (baseRange m.low))
  F_mem d := encT_mem_alph ((Nat.add_le_add_right (card_baseCells_le 1) 2).trans hI) m.low d
    (m.low_ne_top _)
  γ_mem := capCode_mem_alph ((Nat.add_le_add_right (card_baseCells_le 1) 2).trans hI) m.low
  γ_vis := capCode_selfVis _ _
  le_cap d := by
    rcases ExtOrd.cases (m.low d) with hb | ht | ⟨v, hv⟩
    · rw [hb, encT_bot]; exact bot_le
    · exact absurd ht (m.low_ne_top _)
    · rw [hv, encT_ofOrd, encOrdK_eq_code]
      exact ofOrd_le_ofOrd.mpr (code_le_capCode _ _ _)
  respects := (m.respects.restrict (by omega)).encode
  sel := trivial

variable (hI : Fintype.card (Cell D₀) + 2 ≤ I)

theorem witness_F (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    (m.witness hI).F d = encT 1 (baseRange m.low) (m.low d) := rfl

theorem witness_γ (m : Member sem₀ I 2 P) :
    (m.witness hI).γ = ofOrd (capCode 1 (baseRange m.low)) := rfl

theorem exists_of_mem_baseRange {l : ℕ} {F : BaseCells D₀ l → ExtOrd} {v : Ordinal.{0}}
    (hv : v ∈ baseRange F) : ∃ d, F d = ofOrd v := by
  unfold baseRange primRange at hv
  obtain ⟨d, -, hd⟩ := Finset.mem_biUnion.mp hv
  refine ⟨d, ?_⟩
  rcases ExtOrd.cases (F d) with hb | ht | ⟨w, hw⟩
  · rw [hb] at hd; exact absurd hd (Finset.notMem_empty _)
  · rw [ht] at hd; exact absurd hd (Finset.notMem_empty _)
  · rw [hw] at hd
    rw [hw, Finset.mem_singleton.mp hd]

theorem γ_vis_one (m : Member sem₀ I 2 P) : SelfVis 1 m.γ := selfVis_mono m.γ_vis (by omega)

theorem baseRange_le_cap (m : Member sem₀ I 2 P) : ∀ v ∈ baseRange m.low, ofOrd v ≤ m.γ := by
  intro v hv
  obtain ⟨d, hd⟩ := exists_of_mem_baseRange hv
  rw [← hd]
  exact m.low_le_cap d

/-- **The decoder** of a level-two member. -/
noncomputable def dec (m : Member sem₀ I 2 P) : ExtOrd → ExtOrd :=
  shift 1 (baseRange m.low) m.γ

/-- The decoder decodes the witness's labels to the member's labels. -/
theorem dec_witness (m : Member sem₀ I 2 P) (d : BaseCells D₀ 1) :
    m.dec ((m.witness hI).F d) = m.low d := by
  rw [witness_F]
  unfold dec
  rcases ExtOrd.cases (m.low d) with hb | ht | ⟨v, hv⟩
  · rw [hb, encT_bot, shift_bot]
  · exact absurd ht (m.low_ne_top _)
  · rw [hv, encT_ofOrd, encOrdK_eq_code]
    exact shift_code _ _ _ (mem_primRange_of_eq hv)

/-- The decoder sends the witness's cap to the member's cap. -/
theorem dec_witness_cap (m : Member sem₀ I 2 P) : m.dec (m.witness hI).γ = m.γ := by
  rw [witness_γ]
  exact shift_capCode _ _ _

theorem dec_le_cap (m : Member sem₀ I 2 P) {x : ExtOrd} (hx : x ≠ ⊤) : m.dec x ≤ m.γ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · unfold dec; rw [shift_bot]; exact bot_le
  · exact absurd rfl hx
  · exact shift_ofOrd_le_γ _ _ _ m.γ_vis_one m.baseRange_le_cap α

theorem dec_selfVis (m : Member sem₀ I 2 P) {x : ExtOrd} (hx : SelfVis 1 x) : SelfVis 1 (m.dec x) :=
  shift_selfVis_one _ m.γ_vis_one hx

theorem dec_isCoded (m : Member sem₀ I 2 P) (x : ExtOrd) : IsCodedLabel 2 (m.dec x) :=
  shift_isCoded_two _ (isCodedLabel_of_mem_alph m.γ_mem) (fun v hv => by
    obtain ⟨d, hd⟩ := exists_of_mem_baseRange hv
    rw [← hd]
    exact m.low_isCoded _) x

/-- The decoder as a `Decoder` under any cap. -/
noncomputable def decoder (m : Member sem₀ I 2 P) (c : ExtOrd) : Decoder 1 c :=
  shiftDecoder (baseRange m.low) m.γ_vis_one m.baseRange_le_cap c

theorem decoder_toFun (m : Member sem₀ I 2 P) (c : ExtOrd) : (m.decoder c).toFun = m.dec := rfl

end Member

/-! ## The family and the scheme -/

section Tower

variable (sem₀ : Semantics D₀) (I M : ℕ) (P : (BaseCells D₀ 2 → ExtOrd) → Prop)

/-- The **family**: the level-one members, the level-two members, and `M` mute cells at levels
`3, …, M + 2`. -/
abbrev Fam : Type 1 := Member₁ sem₀ I ⊕ (Member sem₀ I 2 P ⊕ Fin M)

/-- The level of a family member. -/
def lv : Fam sem₀ I M P → ℕ := Sum.elim (fun _ => 1) (Sum.elim (fun _ => 2) fun i => i.1 + 3)

/-- The number of new cells. -/
noncomputable def famCard : ℕ := Fintype.card (Fam sem₀ I M P)

/-- The member indexed by a new cell. -/
noncomputable def memOf (j : Fin (famCard sem₀ I M P)) : Fam sem₀ I M P :=
  (Fintype.equivFin (Fam sem₀ I M P)).symm j

/-- The index of a member. -/
noncomputable def idx (t : Fam sem₀ I M P) : Fin (famCard sem₀ I M P) :=
  Fintype.equivFin (Fam sem₀ I M P) t

@[simp] theorem memOf_idx (t : Fam sem₀ I M P) : memOf sem₀ I M P (idx sem₀ I M P t) = t :=
  Equiv.symm_apply_apply _ _

@[simp] theorem idx_memOf (j : Fin (famCard sem₀ I M P)) :
    idx sem₀ I M P (memOf sem₀ I M P j) = j :=
  Equiv.apply_symm_apply _ _

/-- The level of a new cell. -/
noncomputable def level (j : Fin (famCard sem₀ I M P)) : ℕ := lv sem₀ I M P (memOf sem₀ I M P j)

theorem level_idx (t : Fam sem₀ I M P) : level sem₀ I M P (idx sem₀ I M P t) = lv sem₀ I M P t := by
  unfold level; rw [memOf_idx]

theorem one_le_lv (t : Fam sem₀ I M P) : 1 ≤ lv sem₀ I M P t := by
  rcases t with _ | _ | _ <;> simp [lv]

theorem lv_le (t : Fam sem₀ I M P) : lv sem₀ I M P t ≤ M + 2 := by
  rcases t with _ | _ | i
  · simp [lv]
  · simp [lv]
  · simp only [lv, Sum.elim_inr]; omega

variable (hAk : ∀ k, 1 ≤ k → k ≤ M + 2 → (A, k) ∈ Plan.gradedPlan D₀.plan)

include hAk in
theorem hlevel (j : Fin (famCard sem₀ I M P)) : (A, level sem₀ I M P j) ∈ Plan.gradedPlan D₀.plan :=
  hAk _ (one_le_lv _ _ _ _ _) (lv_le _ _ _ _ _)

/-- **The tower scheme.** -/
noncomputable abbrev tower : CellScheme A := addFull D₀ (level sem₀ I M P) (hlevel sem₀ I M P hAk)

/-! ## The rows -/

variable (hI : Fintype.card (Cell D₀) + 2 ≤ I)

/-- The **full decoded vector** of a level-two member: its labels on the base cells of grade `≤ 2`
and its decoded readings of the level-one members. -/
noncomputable def fullVec (m : Member sem₀ I 2 P) : BaseCells D₀ 2 ⊕ Member₁ sem₀ I → ExtOrd :=
  Sum.elim m.F fun m' =>
    m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ)

/-- The reading of a level-two member at a level-one member: its decoded level cap with the owned
witness. -/
noncomputable def readOne (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) : ExtOrd :=
  m.dec (levelCap 1 I (m.witness hI).F (m.witness hI).γ m'.F m'.γ)

theorem fullVec_inl (m : Member sem₀ I 2 P) (b : BaseCells D₀ 2) :
    fullVec sem₀ I P hI m (Sum.inl b) = m.F b := rfl

theorem fullVec_inr (m : Member sem₀ I 2 P) (m' : Member₁ sem₀ I) :
    fullVec sem₀ I P hI m (Sum.inr m') = readOne sem₀ I P hI m m' := rfl

/-- **The rows of the family**, on the lower set of each new cell, with the level as an explicit
parameter (so that a row can be computed once the member of a cell is identified). -/
noncomputable def rowOf : (t : Fam sem₀ I M P) → (k : ℕ) → lv sem₀ I M P t = k →
    addFull.LowerOf (D₀ := D₀) (level sem₀ I M P) k → ExtOrd
  | Sum.inl m, _, hk, Sum.inl b => m.F ⟨b.1, b.2.trans_eq hk.symm⟩
  | Sum.inl m, _, _, Sum.inr j' =>
      match memOf sem₀ I M P j'.1 with
      | Sum.inl m' => levelCap 1 I m.F m.γ m'.F m'.γ
      | Sum.inr _ => ⊥
  | Sum.inr (Sum.inl m), _, hk, Sum.inl b => m.F ⟨b.1, b.2.trans_eq hk.symm⟩
  | Sum.inr (Sum.inl m), _, _, Sum.inr j' =>
      match memOf sem₀ I M P j'.1 with
      | Sum.inl m' => readOne sem₀ I P hI m m'
      | Sum.inr (Sum.inl m') =>
          levelCap 2 I (fullVec sem₀ I P hI m) m.γ (fullVec sem₀ I P hI m') m'.γ
      | Sum.inr (Sum.inr _) => ⊥
  | Sum.inr (Sum.inr _), _, _, _ => ⊥

/-- The row of a new cell. -/
noncomputable def newRow (j : Fin (famCard sem₀ I M P)) :
    addFull.LowerOf (D₀ := D₀) (level sem₀ I M P) (level sem₀ I M P j) → ExtOrd :=
  rowOf sem₀ I M P hI (memOf sem₀ I M P j) (level sem₀ I M P j) rfl

/-- The row of a new cell, once its member is identified. -/
theorem newRow_eq {j : Fin (famCard sem₀ I M P)} {t : Fam sem₀ I M P}
    (hm : memOf sem₀ I M P j = t) :
    newRow sem₀ I M P hI j = rowOf sem₀ I M P hI t (level sem₀ I M P j) (by rw [← hm]; rfl) := by
  subst hm; rfl

theorem level_eq_of_memOf_inl {j : Fin (famCard sem₀ I M P)} {m : Member₁ sem₀ I}
    (h : memOf sem₀ I M P j = Sum.inl m) : level sem₀ I M P j = 1 := by
  unfold level; rw [h]; rfl

theorem level_eq_of_memOf_inr_inl {j : Fin (famCard sem₀ I M P)} {m : Member sem₀ I 2 P}
    (h : memOf sem₀ I M P j = Sum.inr (Sum.inl m)) : level sem₀ I M P j = 2 := by
  unfold level; rw [h]; rfl

theorem level_eq_of_memOf_inr_inr {j : Fin (famCard sem₀ I M P)} {i : Fin M}
    (h : memOf sem₀ I M P j = Sum.inr (Sum.inr i)) : level sem₀ I M P j = i.1 + 3 := by
  unfold level; rw [h]; rfl

/-- Every row is orderly. -/
theorem rowOf_orderly (t : Fam sem₀ I M P) (k : ℕ) (hk : lv sem₀ I M P t = k) :
    IsOrderly (addFull.lowerGrade (D₀ := D₀) (level sem₀ I M P) k)
      (rowOf sem₀ I M P hI t k hk) := by
  rintro (b | j')
  · rcases t with m | m | i
    · exact (m.respects.orderly _).symm
    · exact (m.respects.orderly _).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · rcases t with m | m | i
    · change rowOf sem₀ I M P hI (Sum.inl m) k hk (Sum.inr j') =
        extVisibilityReplace (rowOf sem₀ I M P hI (Sum.inl m) k hk (Sum.inr j'))
          (level sem₀ I M P j'.1) (level sem₀ I M P j'.1)
      rcases hm : memOf sem₀ I M P j'.1 with m' | m'
      · rw [level_eq_of_memOf_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (levelCap_selfVis _ _ _ _ _ _).symm
      · simp only [rowOf, hm]
        exact (extVisibilityReplace_bot _ _).symm
    · change rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk (Sum.inr j') =
        extVisibilityReplace (rowOf sem₀ I M P hI (Sum.inr (Sum.inl m)) k hk (Sum.inr j'))
          (level sem₀ I M P j'.1) (level sem₀ I M P j'.1)
      rcases hm : memOf sem₀ I M P j'.1 with m' | m' | i'
      · rw [level_eq_of_memOf_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (m.dec_selfVis (levelCap_selfVis _ _ _ _ _ _)).symm
      · rw [level_eq_of_memOf_inr_inl sem₀ I M P hm]
        simp only [rowOf, hm]
        exact (levelCap_selfVis _ _ _ _ _ _).symm
      · simp only [rowOf, hm]
        exact (extVisibilityReplace_bot _ _).symm
    · exact (extVisibilityReplace_bot _ _).symm

theorem newRow_orderly (j : Fin (famCard sem₀ I M P)) :
    IsOrderly (addFull.lowerGrade (D₀ := D₀) (level sem₀ I M P) (level sem₀ I M P j))
      (newRow sem₀ I M P hI j) :=
  rowOf_orderly sem₀ I M P hI (memOf sem₀ I M P j) _ rfl

variable (hproper : ∀ i : Cell D₀, D₀.scope i ≠ A)

/-- **The tower semantics.** -/
noncomputable abbrev towerSem : Semantics (tower sem₀ I M P hAk) :=
  addFull.addFullSem (hlevel sem₀ I M P hAk) hproper sem₀ (newRow sem₀ I M P hI)
    (newRow_orderly sem₀ I M P hI)

end Tower

end VaughtConjecture.Knight

end

end _Consolidated_016
