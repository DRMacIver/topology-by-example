/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part07
public import VaughtConjecture.Knight.Part08
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part18

/-!
# `VaughtConjecture.Knight.Part19`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.ReceivingContext
section _Consolidated_001

/-! # The receiving template from an actual receiving context

The reviewer's notes7 (`mixed_proper_top_charts.md` §6, 2026-09-19), at the level of the
finite schemes: from the actual private labelling `u₀` reading a full-scope grade-`N` cap
`C` at `⊤`, the cap's row, one old reference per block of the candidate's proper values
(labelled in that block with offset below `N`), a top marker `a`, and a lawful candidate `P`
extending the root literally, the theorem `exists_relativeData_of_context` **produces** the
relative data: the cleaned donor, the source strips, the block code, the encoded candidate,
and the literal root restoration.  The remaining model-side input is one clause:

* **the one-row criterion** (`htoproot`): a top-labelled root cell's source dominates the
  marker's offset-`R` replacement.  `ProvisionalCap.transport` supplies the intermediate
  inequality `R_{N,N}(E_C Σ) ≤ E_C d` for a provisionally capped `d` and some top source `Σ`;
  it does not construct the joint context in which the marker is a *least* top source and
  every top root cell is provisionally capped.  A least-top-source marker is a sufficient
  route, not necessarily the weakest requirement.  Stable-top fixedness or effective-anchor
  data do not discharge `htoproot` until that context-selection theorem is proved.

**Proper-root alignment is derived, not assumed.**  Every proper candidate label has offset
below `N` (`hblocks`), so a proper root cell's source sits on an *affine* strip of the reading
witness, and two distinct strips cannot both map affinely onto one block
(`strip_unique_of_read`): the root cell's source is its block's reference strip at its own
offset.  The earlier hypothesis `halign` is now a lemma inside the proof.  The grade-one
merging regression (`TemplateRegression.no_scalar_root`) has a value whose offset equals the
grade, outside this offset bound; it shows the bound is necessary, not that alignment fails
under it.

The reading witness `τ` of the cap's row (`exists_exact_capped_shifter`) yields the source
facts used: a source read to a proper value with offset below `N` has the same offset
(`read_finitePart`), readings in different blocks come from different strips, in order
(`strip_lt_of_read`), readings in the same block come from the same strip
(`strip_unique_of_read`), and every such strip plus `N` lies below the offset-`R` replacement
of a source read to `⊤` (`strip_add_le_of_read_top`).

Not here: obtaining the context itself (references by uniformity, provisional bounds for the
root's top cells and one private stably-top occurrence, `N = topGrade`) from the model
clauses; that is the model-side supply, stated in `docs/STATUS.md`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## The ordinal under a proper value -/

theorem ofOrd_ordOf {x : ExtOrd} (hb : x ≠ ⊥) (ht : x ≠ ⊤) : ofOrd (ordOf x) = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact absurd rfl hb
  · exact absurd rfl ht
  · rw [ordOf_ofOrd]

/-! ## Reading-witness facts -/

section Reading

variable {N : ℕ} {τ : ExtOrd → ExtOrd} (hτ : BoundedMap N τ)

include hτ in
/-- A source read to a proper value with offset below `N` has offset below `N`, the same. -/
theorem read_finitePart {s t : Ordinal.{0}} (h : τ (ofOrd s) = ofOrd t)
    (ht : finitePart t < N) : finitePart s < N ∧ finitePart s = finitePart t := by
  have key : ∀ i ≤ N, τ (extVisibilityReplace (ofOrd s) N i) = ofOrd (limitPart t + i) := by
    intro i hi
    rw [hτ.comm _ N i le_rfl hi, h, extVisibilityReplace_of_finitePart_lt ht]
  have hlt : finitePart s < N := by
    by_contra hge
    have hge' := not_lt.mp hge
    have h1 := key (finitePart t) ht.le
    have h2 := key (finitePart t + 1) ht
    rw [extVisibilityReplace_of_le_finitePart hge'] at h1 h2
    rw [h1, ofOrd_inj] at h2
    have h3 := add_left_cancel h2
    exact absurd (Nat.cast_injective h3) (Nat.succ_ne_self _).symm
  refine ⟨hlt, ?_⟩
  have h1 := key (finitePart s) hlt.le
  rw [extVisibilityReplace_of_finitePart_lt hlt, limitPart_add_finitePart, h, ofOrd_inj] at h1
  have := congrArg finitePart h1
  rw [finitePart_limitPart_add_nat] at this
  exact this.symm

include hτ in
/-- Two proper readings with offsets below `N` in different blocks come from different
strips, in the same order. -/
theorem strip_lt_of_read {s s' t t' : Ordinal.{0}} (h : τ (ofOrd s) = ofOrd t)
    (h' : τ (ofOrd s') = ofOrd t') (ht : finitePart t < N) (ht' : finitePart t' < N)
    (hlt : limitPart t < limitPart t') : limitPart s < limitPart s' := by
  have hss' : s < s' := by
    by_contra hle
    have := hτ.mono (ofOrd_le_ofOrd.mpr (not_lt.mp hle))
    rw [h, h', ofOrd_le_ofOrd] at this
    exact absurd (limitPart_mono this) (not_le.mpr hlt)
  have hlp : limitPart s ≤ limitPart s' := limitPart_mono hss'.le
  rcases hlp.lt_or_eq with hlt' | heq
  · exact hlt'
  exfalso
  have hfs := (read_finitePart hτ h ht).1
  have hfs' := (read_finitePart hτ h' ht').1
  have k1 := hτ.comm (ofOrd s) N 0 le_rfl (Nat.zero_le _)
  have k2 := hτ.comm (ofOrd s') N 0 le_rfl (Nat.zero_le _)
  rw [extVisibilityReplace_of_finitePart_lt hfs, h, extVisibilityReplace_of_finitePart_lt ht,
    Nat.cast_zero, add_zero, add_zero] at k1
  rw [extVisibilityReplace_of_finitePart_lt hfs', h', extVisibilityReplace_of_finitePart_lt ht',
    Nat.cast_zero, add_zero, add_zero] at k2
  rw [heq] at k1
  rw [k1, ofOrd_inj] at k2
  exact hlt.ne k2

include hτ in
/-- **Strip uniqueness**: two proper readings with offsets below `N` in the *same* block come
from the same strip.  Both sources sit on affine strips through offset `N`; if the strips
differed, the lower strip's `N`-endpoint would map at or below the upper strip's floor. -/
theorem strip_unique_of_read {s s' t t' : Ordinal.{0}} (h : τ (ofOrd s) = ofOrd t)
    (h' : τ (ofOrd s') = ofOrd t') (ht : finitePart t < N) (ht' : finitePart t' < N)
    (heq : limitPart t = limitPart t') : limitPart s = limitPart s' := by
  have key : ∀ (s t : Ordinal.{0}), τ (ofOrd s) = ofOrd t → finitePart t < N →
      ∀ i ≤ N, τ (ofOrd (limitPart s + i)) = ofOrd (limitPart t + i) := by
    intro s t h ht i hi
    have hfs := (read_finitePart hτ h ht).1
    have k := hτ.comm (ofOrd s) N i le_rfl hi
    rwa [extVisibilityReplace_of_finitePart_lt hfs, h,
      extVisibilityReplace_of_finitePart_lt ht] at k
  have hNpos : (0 : ℕ) < N := lt_of_le_of_lt (Nat.zero_le _) ht
  -- one direction: a strictly lower strip is impossible
  have one : ∀ (s s' t t' : Ordinal.{0}), τ (ofOrd s) = ofOrd t → τ (ofOrd s') = ofOrd t' →
      finitePart t < N → finitePart t' < N → limitPart t = limitPart t' →
      ¬ limitPart s < limitPart s' := by
    intro s s' t t' h h' ht ht' heq hlt
    have h1 := key s t h ht N le_rfl
    have h2 := key s' t' h' ht' 0 (Nat.zero_le _)
    rw [Nat.cast_zero, add_zero, add_zero] at h2
    have hle : limitPart s + (N : Ordinal.{0}) < limitPart s' :=
      add_nat_lt_of_lt_limit (limitPart_idem s) (limitPart_idem s') hlt N
    have hm := hτ.mono (ofOrd_le_ofOrd.mpr hle.le)
    rw [h1, h2, ofOrd_le_ofOrd, ← heq] at hm
    have : (N : Ordinal.{0}) ≤ 0 := le_of_add_le_add_left (by rwa [add_zero])
    exact absurd (Nat.cast_le.mp this) (not_le.mpr hNpos)
  rcases lt_trichotomy (limitPart s) (limitPart s') with hlt | heq' | hgt
  · exact absurd hlt (one s s' t t' h h' ht ht' heq)
  · exact heq'
  · exact absurd hgt (one s' s t' t h' h ht' ht heq.symm)

include hτ in
/-- Below a source read to `⊤`: its offset-`R` replacement is a proper `R`-visible value, and
every strip of a proper reading with offset below `N`, plus `N`, lies at most there. -/
theorem strip_add_le_of_read_top {sa : Ordinal.{0}} (ha : τ (ofOrd sa) = ⊤) (R : ℕ)
    (hR : R < N) :
    ∃ h : Ordinal.{0}, extVisibilityReplace (ofOrd sa) N R = ofOrd h ∧ R ≤ finitePart h ∧
      ∀ s t : Ordinal.{0}, τ (ofOrd s) = ofOrd t → finitePart t < N →
        limitPart s + N ≤ h := by
  by_cases hfa : finitePart sa < N
  · refine ⟨limitPart sa + R, extVisibilityReplace_of_finitePart_lt hfa R, ?_, ?_⟩
    · rw [finitePart_limitPart_add_nat]
    · intro s t h ht
      have hfs := (read_finitePart hτ h ht).1
      have hss : s < sa := by
        by_contra hle
        have := hτ.mono (ofOrd_le_ofOrd.mpr (not_lt.mp hle))
        rw [h, ha] at this
        exact absurd this (not_top_le_ofOrd t)
      have hlp : limitPart s ≤ limitPart sa := limitPart_mono hss.le
      rcases hlp.lt_or_eq with hlt | heq
      · exact (limitPart_add_nat_le_of_lt hlt N).trans le_self_add
      · exfalso
        have k1 := hτ.comm (ofOrd s) N 0 le_rfl (Nat.zero_le _)
        have k2 := hτ.comm (ofOrd sa) N 0 le_rfl (Nat.zero_le _)
        rw [extVisibilityReplace_of_finitePart_lt hfs, h,
          extVisibilityReplace_of_finitePart_lt ht] at k1
        rw [extVisibilityReplace_of_finitePart_lt hfa, ha, extVisibilityReplace_top] at k2
        rw [heq] at k1
        rw [k1] at k2
        exact ofOrd_ne_top _ k2
  · have hfa' := not_lt.mp hfa
    refine ⟨sa, extVisibilityReplace_of_le_finitePart hfa' R, hR.le.trans hfa', ?_⟩
    intro s t h ht
    have hss : s < sa := by
      by_contra hle
      have := hτ.mono (ofOrd_le_ofOrd.mpr (not_lt.mp hle))
      rw [h, ha] at this
      exact absurd this (not_top_le_ofOrd t)
    calc limitPart s + (N : Ordinal.{0}) ≤ limitPart sa + (N : Ordinal.{0}) :=
          add_le_add_left (limitPart_mono hss.le) _
      _ ≤ limitPart sa + (finitePart sa : Ordinal.{0}) :=
          add_le_add_right (Nat.cast_le.mpr hfa') _
      _ = sa := limitPart_add_finitePart sa

end Reading

/-! ## The template from an actual receiving context -/

section Context

variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ] {A : Finset ιA} {Q : Finset ιQ}
  {DA : CellScheme A} {semA : Semantics DA} {DQ : CellScheme Q} {semQ : Semantics DQ}

/-- The actual construction retains the input occurrence geometry and the
whole actual private bottom-pattern class. -/
theorem exists_relativeData_of_context_with_root (req : Requests DA DQ)
    (grade_C : DA.grade req.C = req.N)
    (hrow : RespectsSemanticsBelow semA (DA.cell req.C) (semA.E req.C))
    {u₀ : Cell DA → ExtOrd} (hu₀ : RespectsSemantics semA u₀) (hC : u₀ req.C = ⊤)
    (ha_top : u₀ req.a.1 = ⊤) (ha_ne_top : semA.E req.C req.a ≠ ⊤)
    (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
    (ref : Ordinal.{0} → DA.below (DA.cell req.C))
    (href : ∀ μ ∈ S, ∃ j < req.N, u₀ (ref μ).1 = ofOrd (μ + j))
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P) {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_le_R : top.2 ≤ req.R)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful)
    (cover : ∀ d, d ∈ req.Z ∨ d ∈ req.F ∨ d ∈ req.T ∨ ∃ r : DQ.below root, r.1 = d)
    (hlit : ∀ r : DQ.below root, P r.1 = u₀ (κ r).1)
    (hblocks : ∀ d p, P d = ofOrd p → limitPart p ∈ S ∧ finitePart p < req.N)
    (hZ : ∀ z ∈ req.Z, P z = ⊥) (hT : ∀ y ∈ req.T, P y = ⊤)
    (hF : ∀ f ∈ req.F, ∃ p, P f = ofOrd p ∧ req.ρ f = ref (limitPart p) ∧
      req.off f = finitePart p)
    (htoproot : ∀ r : DQ.below root, u₀ (κ r).1 = ⊤ →
      extVisibilityReplace (semA.E req.C req.a) req.N req.R ≤ semA.E req.C (κ r)) :
    ∃ X : RelativeData DA semA DQ semQ, X.req = req ∧ X.root = root ∧ X.top = top ∧
      HEq X.κ κ ∧ HEq X.ZA {d : DA.below (DA.cell req.C) | u₀ d.1 = ⊥} ∧
      (∀ d, X.e d = if u₀ d.1 = ⊥ then ⊥ else semA.E X.req.C d) ∧
      (∀ f ∈ X.req.F,
        X.V f = extVisibilityReplace (semA.E X.req.C (X.req.ρ f)) X.req.N (X.req.off f)) ∧
      (∀ y ∈ X.req.T, extVisibilityReplace (semA.E X.req.C X.req.a) X.req.N X.req.R ≤ X.V y) ∧
      ∀ z ∈ X.req.Z, X.V z = ⊥ := by
  classical
  -- the reading witness of the cap's row
  have hvis : SelfVis (DA.grade req.C) (u₀ req.C) := (hu₀.orderly req.C).symm
  obtain ⟨τ, hbot, hmono, hread, hcomm, -⟩ := exists_exact_capped_shifter
    (D := DA.below (DA.cell req.C)) (grade := fun d => DA.grade d.1) (p := fun d => u₀ d.1)
    (c := req.capCell) (fun d => d.2.2) hvis (hu₀.locality req.C)
  have hτ : BoundedMap req.N τ :=
    ⟨hbot, hmono, fun x k i hk hi =>
      hcomm x k i (by change k ≤ DA.grade req.C; rw [grade_C]; exact hk) hi⟩
  have hread' : ∀ d : DA.below (DA.cell req.C), τ (semA.E req.C d) = u₀ d.1 := by
    intro d
    rw [hread d]
    change min (u₀ d.1) (u₀ req.C) = u₀ d.1
    rw [hC, min_top_right]
  have hτtop : τ ⊤ = ⊤ := by
    have h1 := hread' req.capCell
    change τ (semA.E req.C req.capCell) = u₀ req.C at h1
    rw [hC] at h1
    have h2 : τ (semA.E req.C req.capCell) ≤ τ ⊤ := hmono le_top
    rw [h1] at h2
    exact top_le_iff.mp h2
  -- the donor
  set e : DA.below (DA.cell req.C) → ExtOrd :=
    fun d => if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d with hedef
  have he : RespectsSemanticsBelow semA (DA.cell req.C) e :=
    cleaned_respects_of_bottom_agreement hrow (hu₀.toBelow _)
      (fun d => d.2.2.trans_eq grade_C) hτ (fun d => by rw [hread' d])
  have he_eq : ∀ d, u₀ d.1 ≠ ⊥ → e d = semA.E req.C d := fun d h => by
    change (if u₀ d.1 = ⊥ then ⊥ else semA.E req.C d) = _
    rw [ite_eq_right h]
  -- the marker's source
  have ha_ne_bot : semA.E req.C req.a ≠ ⊥ := fun h0 => by
    have := hread' req.a
    rw [h0, hbot, ha_top] at this
    exact bot_ne_top this
  obtain ⟨sa, hsa⟩ : ∃ sa, semA.E req.C req.a = ofOrd sa := by
    rcases ExtOrd.cases (semA.E req.C req.a) with h | h | ⟨sa, h⟩
    · exact absurd h ha_ne_bot
    · exact absurd h ha_ne_top
    · exact ⟨sa, h⟩
  have hτa : τ (ofOrd sa) = ⊤ := by rw [← hsa, hread', ha_top]
  obtain ⟨h, hh, hRh, hstrip⟩ := strip_add_le_of_read_top hτ hτa req.R req.R_lt_N
  -- the references' sources
  have hsrc : ∀ μ ∈ S, ∃ s, semA.E req.C (ref μ) = ofOrd s ∧
      τ (ofOrd s) = u₀ (ref μ).1 := by
    intro μ hμ
    obtain ⟨j, -, hj⟩ := href μ hμ
    rcases ExtOrd.cases (semA.E req.C (ref μ)) with h0 | h0 | ⟨s, h0⟩
    · exfalso
      have := hread' (ref μ)
      rw [h0, hbot, hj] at this
      exact ofOrd_ne_bot _ this.symm
    · exfalso
      have := hread' (ref μ)
      rw [h0, hτtop, hj] at this
      exact ofOrd_ne_top _ this.symm
    · exact ⟨s, h0, by rw [← h0]; exact hread' _⟩
  set strip : Ordinal.{0} → Ordinal.{0} := fun μ => limitPart (ordOf (semA.E req.C (ref μ)))
    with hstripdef
  have hsrc' : ∀ μ ∈ S, ∃ j < req.N, τ (ofOrd (ordOf (semA.E req.C (ref μ)))) = ofOrd (μ + j) ∧
      strip μ = limitPart (ordOf (semA.E req.C (ref μ))) := by
    intro μ hμ
    obtain ⟨s, hs, hτs⟩ := hsrc μ hμ
    obtain ⟨j, hjN, hj⟩ := href μ hμ
    refine ⟨j, hjN, ?_, rfl⟩
    rw [hs, ordOf_ofOrd, hτs, hj]
  have hfpμ : ∀ μ ∈ S, ∀ j : ℕ, finitePart (μ + (j : Ordinal.{0})) = j := fun μ hμ j =>
    finitePart_add_nat_of_limit (hS μ hμ) j
  have hlpμ : ∀ μ ∈ S, ∀ j : ℕ, limitPart (μ + (j : Ordinal.{0})) = μ := fun μ hμ j =>
    limitPart_add_nat_of_limit (hS μ hμ) j
  -- the block code
  have hlim : ∀ μ ∈ S, limitPart (strip μ) = strip μ := fun μ _ => limitPart_idem _
  have hle : ∀ μ ∈ S, strip μ + req.N ≤ h := by
    intro μ hμ
    obtain ⟨j, hjN, hτs, -⟩ := hsrc' μ hμ
    exact hstrip _ _ hτs (by rw [hfpμ μ hμ]; exact hjN)
  have hstrict : ∀ μ ∈ S, ∀ μ' ∈ S, μ < μ' → strip μ < strip μ' := by
    intro μ hμ μ' hμ' hlt
    obtain ⟨j, hjN, hτs, -⟩ := hsrc' μ hμ
    obtain ⟨j', hjN', hτs', -⟩ := hsrc' μ' hμ'
    exact strip_lt_of_read hτ hτs hτs' (by rw [hfpμ μ hμ]; exact hjN)
      (by rw [hfpμ μ' hμ']; exact hjN') (by rw [hlpμ μ hμ, hlpμ μ' hμ']; exact hlt)
  set B : BlockCode := BlockCode.ofFinset req.N req.R req.R_lt_N S strip h hlim hle hstrict hRh
    with hBdef
  have hB_N : B.N = req.N := rfl
  have hB_R : B.R = req.R := rfl
  have hBtop : B.code ⊤ = ofOrd h := rfl
  have hBlisted : ∀ μ ∈ S, B.Λ μ = some (strip μ) := fun μ hμ =>
    BlockCode.ofFinset_Λ_listed req.N req.R req.R_lt_N S strip h hlim hle hstrict hRh hμ
  have hcode : ∀ p, limitPart p ∈ S → finitePart p ≤ req.N →
      B.code (ofOrd p) = ofOrd (strip (limitPart p) + finitePart p) := fun p hp hfp =>
    B.code_listed hp (hBlisted _ hp) hfp
  -- the source facts of a listed block
  have hsrcfp : ∀ μ ∈ S, finitePart (ordOf (semA.E req.C (ref μ))) < req.N := by
    intro μ hμ
    obtain ⟨j, hjN, hτs, -⟩ := hsrc' μ hμ
    exact (read_finitePart hτ hτs (by rw [hfpμ μ hμ]; exact hjN)).1
  have hevr : ∀ μ ∈ S, ∀ i, extVisibilityReplace (semA.E req.C (ref μ)) req.N i =
      ofOrd (strip μ + i) := by
    intro μ hμ i
    obtain ⟨s, hs, -⟩ := hsrc μ hμ
    have hfs : finitePart s < req.N := by
      have := hsrcfp μ hμ
      rwa [hs, ordOf_ofOrd] at this
    rw [hs, extVisibilityReplace_of_finitePart_lt hfs]
    change ofOrd (limitPart s + i) = ofOrd (limitPart (ordOf (semA.E req.C (ref μ))) + i)
    rw [hs, ordOf_ofOrd]
  -- the encoding hypotheses
  have hh' : extVisibilityReplace (e req.a) req.N req.R = ofOrd h := by
    rw [he_eq _ (by rw [ha_top]; exact top_ne_bot), hsa]; exact hh
  have hvish : SelfVis req.R (extVisibilityReplace (e req.a) req.N req.R) := by
    rw [hh']; exact extVisibilityReplace_of_le_finitePart hRh _
  have hbotP : ∀ d, B.code (P d) = ⊥ → P d = ⊥ := by
    intro d hd
    rcases ExtOrd.cases (P d) with h0 | h0 | ⟨p, h0⟩
    · exact h0
    · rw [h0, hBtop] at hd; exact absurd hd (ofOrd_ne_bot _)
    · obtain ⟨hp, hfp⟩ := hblocks d p h0
      rw [h0, hcode p hp hfp.le] at hd
      exact absurd hd (ofOrd_ne_bot _)
  -- proper-root alignment, derived from strip uniqueness
  have halign : ∀ (r : DQ.below root) p, P r.1 = ofOrd p →
      semA.E req.C (κ r) = ofOrd (strip (limitPart p) + finitePart p) := by
    intro r p hP0
    obtain ⟨hp, hfp⟩ := hblocks _ p hP0
    have hu : u₀ (κ r).1 = ofOrd p := by rw [← hlit r]; exact hP0
    obtain ⟨s, hs⟩ : ∃ s, semA.E req.C (κ r) = ofOrd s := by
      rcases ExtOrd.cases (semA.E req.C (κ r)) with h0 | h0 | ⟨s, h0⟩
      · exfalso
        have := hread' (κ r)
        rw [h0, hbot, hu] at this
        exact ofOrd_ne_bot _ this.symm
      · exfalso
        have := hread' (κ r)
        rw [h0, hτtop, hu] at this
        exact ofOrd_ne_top _ this.symm
      · exact ⟨s, h0⟩
    have hτs : τ (ofOrd s) = ofOrd p := by rw [← hs, hread', hu]
    obtain ⟨j, hjN, hτref, hstripμ⟩ := hsrc' _ hp
    have hlp : limitPart s = strip (limitPart p) := by
      rw [hstripμ]
      exact strip_unique_of_read hτ hτs hτref hfp (by rw [hfpμ _ hp]; exact hjN)
        (by rw [hlpμ _ hp])
    have hfp' : finitePart s = finitePart p := (read_finitePart hτ hτs hfp).2
    rw [hs, ← hlp, ← hfp', limitPart_add_finitePart]
  have hroot_cap : ∀ r : DQ.below root,
      min (B.code (P r.1)) (ofOrd h) = min (e (κ r)) (ofOrd h) := by
    intro r
    rcases ExtOrd.cases (u₀ (κ r).1) with h0 | h0 | ⟨p, h0⟩
    · rw [hlit r, h0, B.code_bot]
      change min ⊥ (ofOrd h) = min (if u₀ (κ r).1 = ⊥ then ⊥ else semA.E req.C (κ r)) (ofOrd h)
      rw [ite_eq_left h0]
    · rw [hlit r, h0, hBtop, min_self, he_eq _ (by rw [h0]; exact top_ne_bot)]
      have := htoproot r h0
      rw [hsa, hh] at this
      exact (min_eq_right this).symm
    · have hP0 : P r.1 = ofOrd p := by rw [hlit r, h0]
      obtain ⟨hp, hfp⟩ := hblocks _ p hP0
      rw [hP0, hcode p hp hfp.le, he_eq _ (by rw [h0]; exact ofOrd_ne_bot _), halign r p hP0]
  have hF' : ∀ f ∈ req.F, B.code (P f) =
      extVisibilityReplace (e (req.ρ f)) req.N (req.off f) := by
    intro f hf
    obtain ⟨p, hPf, hρ, hoff⟩ := hF f hf
    obtain ⟨hp, hfp⟩ := hblocks f p hPf
    obtain ⟨j, -, hj⟩ := href _ hp
    rw [hPf, hcode p hp hfp.le, hρ, hoff, he_eq _ (by rw [hj]; exact ofOrd_ne_bot _), hevr _ hp]
  have hFlt : ∀ f ∈ req.F, extVisibilityReplace (e (req.ρ f)) req.N (req.off f) <
      extVisibilityReplace (e req.a) req.N req.R := by
    intro f hf
    obtain ⟨p, hPf, hρ, hoff⟩ := hF f hf
    obtain ⟨hp, hfp⟩ := hblocks f p hPf
    obtain ⟨j, -, hj⟩ := href _ hp
    rw [hρ, hoff, he_eq _ (by rw [hj]; exact ofOrd_ne_bot _), hevr _ hp, hh', ofOrd_lt_ofOrd]
    calc strip (limitPart p) + (finitePart p : Ordinal.{0})
        < strip (limitPart p) + (req.N : Ordinal.{0}) :=
          (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hfp)
      _ ≤ h := hle _ hp
  have hT' : ∀ y ∈ req.T, B.code (P y) = extVisibilityReplace (e req.a) req.N req.R := by
    intro y hy
    rw [hT y hy, hBtop, hh']
  have ha_ne : e req.a ≠ ⊥ := by
    rw [he_eq _ (by rw [ha_top]; exact top_ne_bot), hsa]; exact ofOrd_ne_bot _
  -- the template
  obtain ⟨V, hVr, hVroot, hVcorr, hframe, hVF, hVT, hVZ⟩ := template_of_encoding_capped req e he
    ha_ne hP root_mem top_mem root_le root_ne below_top top_le_R κ hroot bountiful
    (B.boundedMap_code) hbotP hvish (by rw [hh']; exact hroot_cap) hZ hF' hFlt hT'
  have ha_ne' : u₀ req.a.1 ≠ ⊥ := by rw [ha_top]; exact top_ne_bot
  have hρ_ne : ∀ f ∈ req.F, u₀ (req.ρ f).1 ≠ ⊥ := by
    intro f hf
    obtain ⟨p, hPf, hρ, -⟩ := hF f hf
    obtain ⟨hp, -⟩ := hblocks f p hPf
    obtain ⟨j, -, hj⟩ := href _ hp
    rw [hρ, hj]; exact ofOrd_ne_bot _
  have hoff_lt : ∀ f ∈ req.F, req.off f ≤ req.N := by
    intro f hf
    obtain ⟨p, hPf, -, hoff⟩ := hF f hf
    rw [hoff]; exact (hblocks f p hPf).2.le
  refine ⟨mkRelativeData req grade_C hrow hu₀ hC ha_ne' hρ_ne hoff_lt root_mem top_mem root_le
    root_ne below_top (top_le_R.trans req.R_lt_N.le) κ hroot bountiful cover V hVr hVroot hVcorr
    hframe, rfl, rfl, rfl, HEq.rfl, HEq.rfl, fun _ => rfl, ?_, ?_, hVZ⟩
  · intro f hf
    have h1 := hVF f hf
    obtain ⟨p, hPf, hρ, -⟩ := hF f hf
    obtain ⟨hp, -⟩ := hblocks f p hPf
    obtain ⟨j, -, hj⟩ := href _ hp
    rw [he_eq _ (by rw [hρ, hj]; exact ofOrd_ne_bot _)] at h1
    exact h1
  · intro y hy
    have h1 := hVT y hy
    rw [he_eq _ ha_ne'] at h1
    exact h1

/-- **The relative data from an actual receiving context.**  Inputs: the requests with a
full-scope grade-`N` cap `C` read at `⊤` by the actual lawful labelling `u₀`, the cap's
lawful row, a top marker `a` with proper source, a finite set `S` of blocks with one old
reference per block labelled in that block below offset `N`, and a lawful candidate `P`
extending the root literally whose proper values all lie in listed blocks with offsets below
`N`, with requested bottoms, tops, and exact requests referring to their block's reference.
The one model-side clause is the one-row criterion `htoproot`; proper-root alignment is
derived (`strip_unique_of_read`).  Output: relative data with the cleaned donor, whose template
reads every exact
request at its reference strip, every high request at least at the marker's replacement,
and every requested bottom at bottom. -/
theorem exists_relativeData_of_context (req : Requests DA DQ)
    (grade_C : DA.grade req.C = req.N)
    (hrow : RespectsSemanticsBelow semA (DA.cell req.C) (semA.E req.C))
    {u₀ : Cell DA → ExtOrd} (hu₀ : RespectsSemantics semA u₀) (hC : u₀ req.C = ⊤)
    (ha_top : u₀ req.a.1 = ⊤) (ha_ne_top : semA.E req.C req.a ≠ ⊤)
    (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
    (ref : Ordinal.{0} → DA.below (DA.cell req.C))
    (href : ∀ μ ∈ S, ∃ j < req.N, u₀ (ref μ).1 = ofOrd (μ + j))
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P) {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_le_R : top.2 ≤ req.R)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful)
    (cover : ∀ d, d ∈ req.Z ∨ d ∈ req.F ∨ d ∈ req.T ∨ ∃ r : DQ.below root, r.1 = d)
    (hlit : ∀ r : DQ.below root, P r.1 = u₀ (κ r).1)
    (hblocks : ∀ d p, P d = ofOrd p → limitPart p ∈ S ∧ finitePart p < req.N)
    (hZ : ∀ z ∈ req.Z, P z = ⊥) (hT : ∀ y ∈ req.T, P y = ⊤)
    (hF : ∀ f ∈ req.F, ∃ p, P f = ofOrd p ∧ req.ρ f = ref (limitPart p) ∧
      req.off f = finitePart p)
    (htoproot : ∀ r : DQ.below root, u₀ (κ r).1 = ⊤ →
      extVisibilityReplace (semA.E req.C req.a) req.N req.R ≤ semA.E req.C (κ r)) :
    ∃ X : RelativeData DA semA DQ semQ, X.req = req ∧
      (∀ d, X.e d = if u₀ d.1 = ⊥ then ⊥ else semA.E X.req.C d) ∧
      (∀ f ∈ X.req.F,
        X.V f = extVisibilityReplace (semA.E X.req.C (X.req.ρ f)) X.req.N (X.req.off f)) ∧
      (∀ y ∈ X.req.T, extVisibilityReplace (semA.E X.req.C X.req.a) X.req.N X.req.R ≤ X.V y) ∧
      ∀ z ∈ X.req.Z, X.V z = ⊥ := by
  obtain ⟨X, hreq, _, _, _, _, he, hF', hT', hZ'⟩ :=
    exists_relativeData_of_context_with_root req grade_C hrow hu₀ hC ha_top ha_ne_top S hS
      ref href hP root_mem top_mem root_le root_ne below_top top_le_R κ hroot bountiful cover
      hlit hblocks hZ hT hF htoproot
  exact ⟨X, hreq, he, hF', hT', hZ'⟩

end Context

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthFiniteCapEncoding
section _Consolidated_002

/-! # Short block encoding below a proper stable marker

The physical chart commutes through `N`; the encoder has width `L < N`
and need only commute through the donor grade `r < L`. The encoder is
constructed from reference readings, including the new stable block.
No source encoding or source-strip separation is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthFiniteCapEncoding
open Value ExtOrd SharpWitnessComposition
noncomputable section
variable {N L r i : ℕ} {τ : ExtOrd → ExtOrd} (hτ : BoundedMap N τ)
  {α sa : Ordinal.{0}} (hα : limitPart α = α)
  (ha : τ (ofOrd sa) = ofOrd (α + i)) (hi : i < N)
  (hLN : L < N) (hrL : r < L)
  (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
  (hle : ∀ μ ∈ S, μ ≤ α) (src : Ordinal.{0} → Ordinal.{0})
  (off : Ordinal.{0} → ℕ) (hoff : ∀ μ ∈ S, off μ < N)
  (hread : ∀ μ ∈ S, τ (ofOrd (src μ)) = ofOrd (μ + off μ))

include hτ hα ha hi hLN in
theorem marker_read :
    τ (ofOrd (limitPart sa + L)) = ofOrd (α + L) := by
  have hf : finitePart (α + i) < N := by rw [finitePart_add_nat_of_limit hα]; exact hi
  have hs := (read_finitePart hτ ha hf).1
  have he := hτ.comm (ofOrd sa) N L le_rfl hLN.le
  rwa [extVisibilityReplace_of_finitePart_lt hs, ha,
    extVisibilityReplace_of_finitePart_lt hf, limitPart_add_nat_of_limit hα] at he

include hτ hα ha hi hS hle hoff hread in
theorem strip_le (μ : Ordinal.{0}) (hμ : μ ∈ S) :
    limitPart (src μ) ≤ limitPart sa := by
  have hf : finitePart (μ + off μ) < N := by
    rw [finitePart_add_nat_of_limit (hS μ hμ)]; exact hoff μ hμ
  have hfa : finitePart (α + i) < N := by rw [finitePart_add_nat_of_limit hα]; exact hi
  rcases (hle μ hμ).lt_or_eq with hm | hm
  · exact (strip_lt_of_read hτ (hread μ hμ) ha hf hfa (by
      rw [limitPart_add_nat_of_limit (hS μ hμ), limitPart_add_nat_of_limit hα]; exact hm)).le
  · exact (strip_unique_of_read hτ (hread μ hμ) ha hf hfa (by
      rw [limitPart_add_nat_of_limit (hS μ hμ), limitPart_add_nat_of_limit hα, hm])).le

include hτ hS hoff hread in
theorem strip_strict (μ : Ordinal.{0}) (hμ : μ ∈ S) (ν : Ordinal.{0})
    (hν : ν ∈ S) (hμν : μ < ν) : limitPart (src μ) < limitPart (src ν) := by
  apply strip_lt_of_read hτ (hread μ hμ) (hread ν hν)
  · rw [finitePart_add_nat_of_limit (hS μ hμ)]; exact hoff μ hμ
  · rw [finitePart_add_nat_of_limit (hS ν hν)]; exact hoff ν hν
  · rw [limitPart_add_nat_of_limit (hS μ hμ), limitPart_add_nat_of_limit (hS ν hν)]
    exact hμν

/-- The shorter encoder is an existing `BlockCode`, with a genuinely smaller
width than the physical grade. The source-strip bounds are derived from the
actual chart's reference and marker readings. -/
def code : BlockCode :=
  BlockCode.ofFinset L r hrL S (fun μ => limitPart (src μ)) (limitPart sa + L)
    (fun μ _ => limitPart_idem (src μ))
    (fun μ hμ => add_le_add_left (strip_le hτ hα ha hi S hS hle src off hoff hread μ hμ) _)
    (strip_strict hτ S hS src off hoff hread)
    (by rw [finitePart_limitPart_add_nat]; exact hrL.le)

theorem code_top : (code hτ hα ha hi hrL S hS hle src off hoff hread).code ⊤ =
    ofOrd (limitPart sa + L) := rfl

theorem code_listed {p : Ordinal.{0}} (hp : limitPart p ∈ S) (hfp : finitePart p ≤ L) :
    (code hτ hα ha hi hrL S hS hle src off hoff hread).code (ofOrd p) =
      ofOrd (limitPart (src (limitPart p)) + finitePart p) := by
  apply BlockCode.code_listed _ hp
    (BlockCode.ofFinset_Λ_listed L r hrL S _ _ _ _ _ _ hp) hfp

include hLN in
/-- Exact source alignment is derived from the chart, not added as an
encoding premise. This is used at every proper shared-root occurrence. -/
theorem code_of_read {p b : Ordinal.{0}} (hp : limitPart p ∈ S)
    (hfp : finitePart p < L) (hb : τ (ofOrd b) = ofOrd p) :
    (code hτ hα ha hi hrL S hS hle src off hoff hread).code (ofOrd p) = ofOrd b := by
  have href := hread (limitPart p) hp
  have ho : finitePart (limitPart p + off (limitPart p)) < N := by
    rw [finitePart_limitPart_add_nat]; exact hoff _ hp
  have hsame := strip_unique_of_read hτ hb href (hfp.trans hLN) ho (by
    rw [limitPart_add_nat_of_limit (limitPart_idem p)])
  have hf := (read_finitePart hτ hb (hfp.trans hLN)).2
  rw [code_listed hτ hα ha hi hrL S hS hle src off hoff hread hp hfp.le,
    ← hsame, ← hf, limitPart_add_finitePart]

end
end VaughtConjecture.Knight.GrowthFiniteCapEncoding

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthFiniteCapTemplate
section _Consolidated_003

/-! # A constructed donor template below a finite marker reading

The native source and chart come from the actual private row. The shorter
encoding, its root alignment, lawful encoded donor and literal restoration
are constructed here. The donor's own bountifulness is the only lifting
input. In particular, the encoding grade is not the marker offset.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthFiniteCapTemplate
open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition
noncomputable section
variable {ιA ιQ : Type*} [DecidableEq ιA] [DecidableEq ιQ]
  {A : Finset ιA} {Q : Finset ιQ} {DA : CellScheme A} {DQ : CellScheme Q}
  {semA : Semantics DA} {semQ : Semantics DQ}

/-- Construct a lawful donor template from the finite-cap chart and its
actual block-reference readings. Neither an encoding nor root source
alignment nor a replacement donor is an input. -/
theorem exists_template (req : Requests DA DQ)
    (e : DA.below (DA.cell req.C) → ExtOrd)
    (he : RespectsSemanticsBelow semA (DA.cell req.C) e)
    (heproper : ∀ d, e d ≠ ⊤)
    (w : Cell DA → ExtOrd) (hebot : ∀ d, e d = ⊥ ↔ w d.1 = ⊥)
    {τ : ExtOrd → ExtOrd} (hτ : BoundedMap req.N τ)
    (hchart : ∀ d, τ (e d) = min (w d.1) (w req.C))
    {α : Ordinal.{0}} (hα : limitPart α = α) {i : ℕ} (hi : i < req.N)
    (ha : w req.a.1 = ofOrd (α + i))
    (hai : ofOrd (α + i) < w req.C)
    (hcut : ofOrd (α + req.R) < w req.C)
    (S : Finset Ordinal.{0}) (hS : ∀ μ ∈ S, limitPart μ = μ)
    (hle : ∀ μ ∈ S, μ ≤ α)
    (ref : Ordinal.{0} → DA.below (DA.cell req.C))
    (off : Ordinal.{0} → ℕ) (hoff : ∀ μ ∈ S, off μ < req.N)
    (href : ∀ μ ∈ S, τ (e (ref μ)) = ofOrd (μ + off μ))
    {P : Cell DQ → ExtOrd} (hP : RespectsSemantics semQ P)
    (hblocks : ∀ d p, P d = ofOrd p → limitPart p ∈ S ∧ finitePart p < req.R)
    (hproper : ∀ d, P d ≠ ⊤ → P d < ofOrd (α + req.R))
    {root top : Finset ιQ × ℕ}
    (root_mem : root ∈ Plan.gradedPlan DQ.plan) (top_mem : top ∈ Plan.gradedPlan DQ.plan)
    (root_le : GradedLe root top) (root_ne : root ≠ top)
    (below_top : ∀ d, GradedLe (DQ.cell d) top) (top_lt_R : top.2 < req.R)
    (κ : DQ.below root → DA.below (DA.cell req.C))
    (hroot : ∀ s : DA.below (DA.cell req.C) → ExtOrd,
      RespectsSemanticsBelow semA (DA.cell req.C) s →
        RespectsSemanticsBelow semQ root (fun d => s (κ d)))
    (bountiful : semQ.IsBountiful) (hlit : ∀ d, P d.1 = w (κ d).1)
    (hZ : ∀ z ∈ req.Z, P z = ⊥) (hT : ∀ y ∈ req.T, P y = ⊤)
    (hF : ∀ f ∈ req.F, ∃ p, P f = ofOrd p ∧ req.ρ f = ref (limitPart p) ∧
      req.off f = finitePart p) :
    ∃ V : Cell DQ → ExtOrd, RespectsSemantics semQ V ∧ (∀ d, V d.1 = e (κ d)) ∧
      req.Correct e V ∧ (req.T.Nonempty → ∀ f ∈ req.F, req.tOf e f ≤ req.dOf e) ∧
      (∀ f ∈ req.F, V f = extVisibilityReplace (e (req.ρ f)) req.N (req.off f)) ∧
      (∀ y ∈ req.T, extVisibilityReplace (e req.a) req.N req.R ≤ V y) ∧
      ∀ z ∈ req.Z, V z = ⊥ := by
  classical
  have hma : τ (e req.a) = ofOrd (α + i) := by
    rw [hchart, ha, min_eq_left hai.le]
  have hanb : e req.a ≠ ⊥ := by
    intro hb
    rw [hb, hτ.bot] at hma
    exact ofOrd_ne_bot _ hma.symm
  let sa := ordOf (e req.a)
  have hsa : e req.a = ofOrd sa := (ofOrd_ordOf hanb (heproper _)).symm
  have hmar : τ (ofOrd sa) = ofOrd (α + i) := hsa ▸ hma
  let src := fun μ => ordOf (e (ref μ))
  have hsrc (μ) (hμ : μ ∈ S) : e (ref μ) = ofOrd (src μ) := by
    apply (ofOrd_ordOf ?_ (heproper _)).symm
    intro hb
    have hr := href μ hμ
    rw [hb, hτ.bot] at hr
    exact ofOrd_ne_bot _ hr.symm
  have hread (μ) (hμ : μ ∈ S) : τ (ofOrd (src μ)) = ofOrd (μ + off μ) := by
    rw [← hsrc μ hμ, href μ hμ]
  let B := GrowthFiniteCapEncoding.code hτ hα hmar hi top_lt_R S hS hle src off hoff hread
  let height := ofOrd (limitPart sa + req.R)
  have hBtop : B.code ⊤ = height := rfl
  have hcode {p : Ordinal.{0}} (hp : limitPart p ∈ S) (hfp : finitePart p ≤ req.R) :
      B.code (ofOrd p) = ofOrd (limitPart (src (limitPart p)) + finitePart p) :=
    GrowthFiniteCapEncoding.code_listed hτ hα hmar hi top_lt_R S hS hle src off hoff hread hp hfp
  have hfs : finitePart sa < req.N := (read_finitePart hτ hmar (by
    rw [finitePart_add_nat_of_limit hα]; exact hi)).1
  have hheight : extVisibilityReplace (e req.a) req.N req.R = height := by
    rw [hsa, extVisibilityReplace_of_finitePart_lt hfs]
  have hheight_read : τ height = ofOrd (α + req.R) :=
    GrowthFiniteCapEncoding.marker_read hτ hα hmar hi req.R_lt_N
  have hbotP (d) : B.code (P d) = ⊥ → P d = ⊥ := by
    intro hb
    rcases ExtOrd.cases (P d) with hb' | ht | ⟨p, hp⟩
    · exact hb'
    · rw [ht, hBtop] at hb; exact (ofOrd_ne_bot _ hb).elim
    · obtain ⟨hs, ho⟩ := hblocks d p hp
      rw [hp, hcode hs ho.le] at hb
      exact (ofOrd_ne_bot _ hb).elim
  have hrootcap (d : DQ.below root) : min (B.code (P d.1)) height = min (e (κ d)) height := by
    rcases ExtOrd.cases (P d.1) with hb | ht | ⟨p, hp⟩
    · rw [hb, B.code_bot, (hebot _).mpr ((hlit d).symm.trans hb)]
    · rw [ht, hBtop, min_self]
      have hr := hchart (κ d)
      rw [← hlit, ht, min_top_left] at hr
      have hh : height ≤ e (κ d) := by
        by_contra hn
        have hm := hτ.mono (not_le.mp hn).le
        rw [hr, hheight_read] at hm
        exact (not_le_of_gt hcut) hm
      exact (min_eq_right hh).symm
    · obtain ⟨hs, ho⟩ := hblocks d.1 p hp
      have hb : e (κ d) ≠ ⊥ := by
        intro hz
        exact ofOrd_ne_bot p ((hp.symm.trans (hlit d)).trans ((hebot _).mp hz))
      have heq : e (κ d) = ofOrd (ordOf (e (κ d))) := (ofOrd_ordOf hb (heproper _)).symm
      have hr : τ (ofOrd (ordOf (e (κ d)))) = ofOrd p := by
        rw [← heq, hchart, ← hlit,
          min_eq_left ((hproper d.1 (hp ▸ ofOrd_ne_top p)).trans hcut).le, hp]
      have hal := GrowthFiniteCapEncoding.code_of_read hτ hα hmar hi req.R_lt_N
        top_lt_R S hS hle src off hoff hread hs ho hr
      rw [hp, hal, ← heq]
  have hFenc (d) (hd : d ∈ req.F) :
      B.code (P d) = extVisibilityReplace (e (req.ρ d)) req.N (req.off d) := by
    obtain ⟨p, hp, hρ, ho⟩ := hF d hd
    obtain ⟨hs, hfp⟩ := hblocks d p hp
    have hfr := (read_finitePart hτ (hread _ hs) (by
      rw [finitePart_limitPart_add_nat]; exact hoff _ hs)).1
    rw [hp, hcode hs hfp.le, hρ, ho, hsrc _ hs, extVisibilityReplace_of_finitePart_lt hfr]
  have hFlt (d) (hd : d ∈ req.F) :
      extVisibilityReplace (e (req.ρ d)) req.N (req.off d) < height := by
    obtain ⟨p, hp, _, _⟩ := hF d hd
    obtain ⟨hs, hfp⟩ := hblocks d p hp
    rw [← hFenc d hd, hp, hcode hs hfp.le]
    exact ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hfp) |>.trans_le
      (add_le_add_left (GrowthFiniteCapEncoding.strip_le hτ hα hmar hi S hS hle src off
        hoff hread _ hs) _))
  have hvis : SelfVis top.2 (extVisibilityReplace (e req.a) req.N req.R) := by
    rw [hheight]
    exact extVisibilityReplace_of_le_finitePart
      (by rw [finitePart_limitPart_add_nat]; exact top_lt_R.le) _
  exact template_of_encoding_at_grade req e he hanb hP root_mem top_mem root_le root_ne
    below_top κ hroot bountiful B.boundedMap_code hbotP hvis
    (by simpa only [hheight] using hrootcap) hZ hFenc
    (by simpa only [hheight] using hFlt)
    (fun y hy => (congrArg B.code (hT y hy)).trans (hBtop.trans hheight.symm))

end
end VaughtConjecture.Knight.GrowthFiniteCapTemplate

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ReceivingContextReceipts
section _Consolidated_004

/-! # Literal root and private-class receipts for the receiving template

Compatibility import for `exists_relativeData_of_context_with_root`. The constructor now
lives in `ReceivingContext` and retains the literal root, top, root map and private bottom
class from the outset. Its original weaker interface is a projection of the same theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.RelativeTailFloor
section _Consolidated_005

/-! # The relative tail floor: keep the proper prefix, floor only the tail

The reviewer's notes6 (`simplification_and_completion.md` §5, 2026-09-19).
`tailFloor δ w x = x` if `x ≤ δ`, `max x w` otherwise.  The positive floor of
`Knight/PositiveFloor.lean` is the case `δ = ⊥`.  The note's side condition `δ ≤ w` is never
needed: the floor is monotone, bottom-reflecting and commutes with replacement without it.

* **Replacement cannot cross a visible cutoff** (`le_iff_evr_le`): for `δ` `k`-visible and
  `i ≤ k`, `x ≤ δ ↔ R_{k,i} x ≤ δ`.  Hence the floor commutes with replacement through the
  visibility grade of `δ` and `w` (`tailFloor_evr`) and is a bottom-reflecting normalized
  grade-`K` witness (`witness_tailFloor`); it transports lawfulness on unchanged long rows
  (`tailFloor_respects`).
* **The exact cap identity** (`tailFloor_min`): `min (F_{δ,w} x) γ = F_{δ∧γ, w∧γ} (min x γ)`,
  a lattice identity valid for every cap `γ`; in particular every comparison cap `γ ≤ δ` is
  untouched (`tailFloor_min_of_le`).  That the capped parameters `δ ∧ γ`, `w ∧ γ` themselves
  give a grade-`K` witness is a separate claim needing their own visibility
  (`witness_tailFloor_min`); the identity does not supply it.
* **The localized-height version** (`tailFloor_respects_whole`): on an arbitrary scheme whose
  rows above `K` need not be mute, if the *selected* section reads every owner of grade above
  `K` at most `δ`, then the floored section is lawful on the whole unchanged scheme: owners of
  grade at most `K` use the witness, higher owners see a literally unchanged capped locality
  target.  This is a condition on the section, not on the scheme's rows, and no mute-diagonal
  assumption replaces it.  The note asks for `δ` visible through the target height; formally
  `K`-visibility of both `δ` and `w` suffices, because a higher owner `o` with `p o ≤ δ` reads
  `min (F x) (p o) = min x (p o)` for every `x` by `tailFloor_min_of_le`, with no replacement
  involved.

What it does not do: restore reference equations, activate a guard, or produce a
reference-frame theorem — those are the remaining construction obligations.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-! ## Replacement cannot cross a visible cutoff -/

/-- For `δ` `k`-visible, a value and its replacement at grade `k` lie on the same side of `δ`. -/
theorem le_iff_evr_le {δ x : ExtOrd} {k i : ℕ} (hδ : SelfVis k δ) (hi : i ≤ k) :
    x ≤ δ ↔ extVisibilityReplace x k i ≤ δ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]
  · rw [extVisibilityReplace_top]
  · by_cases hfp : k ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart hfp]
    · have hfp' := not_le.mp hfp
      rw [extVisibilityReplace_of_finitePart_lt hfp']
      rcases ExtOrd.cases δ with rfl | rfl | ⟨g, rfl⟩
      · simp only [le_bot_iff]
        exact ⟨fun h => absurd h (ofOrd_ne_bot _), fun h => absurd h (ofOrd_ne_bot _)⟩
      · simp only [le_top]
      · rw [selfVis_ofOrd_iff] at hδ
        rw [ofOrd_le_ofOrd, ofOrd_le_ofOrd]
        constructor
        · intro h
          have hl : limitPart a ≤ limitPart g := limitPart_mono h
          rcases hl.lt_or_eq with hlt | heq
          · exact (limitPart_add_nat_le_of_lt hlt i).trans (limitPart_le g)
          · rw [heq]
            calc limitPart g + (i : Ordinal.{0}) ≤ limitPart g + (finitePart g : Ordinal.{0}) :=
                  add_le_add_right (Nat.cast_le.mpr (hi.trans hδ)) _
              _ = g := limitPart_add_finitePart g
        · intro h
          have hl : limitPart a ≤ limitPart g := by
            have := limitPart_mono h
            rwa [limitPart_limitPart_add_nat] at this
          rcases hl.lt_or_eq with hlt | heq
          · have h1 := limitPart_add_nat_le_of_lt hlt (finitePart a)
            rw [limitPart_add_finitePart] at h1
            exact h1.trans (limitPart_le g)
          · calc a = limitPart a + (finitePart a : Ordinal.{0}) := (limitPart_add_finitePart a).symm
              _ ≤ limitPart g + (finitePart g : Ordinal.{0}) := by
                  rw [heq]; exact add_le_add_right (Nat.cast_le.mpr (hfp'.le.trans hδ)) _
              _ = g := limitPart_add_finitePart g

/-! ## The floor -/

/-- The relative tail floor: the identity up to `δ`, `max · w` above it. -/
noncomputable def tailFloor (δ w x : ExtOrd) : ExtOrd := if x ≤ δ then x else max x w

theorem tailFloor_of_le {δ w x : ExtOrd} (h : x ≤ δ) : tailFloor δ w x = x := ite_eq_left h

theorem tailFloor_of_gt {δ w x : ExtOrd} (h : δ < x) : tailFloor δ w x = max x w :=
  ite_eq_right (not_le.mpr h)

theorem tailFloor_bot (δ w : ExtOrd) : tailFloor δ w ⊥ = ⊥ := tailFloor_of_le bot_le

theorem positiveFloor_eq_tailFloor (w x : ExtOrd) : positiveFloor w x = tailFloor ⊥ w x := by
  by_cases hx : x = ⊥
  · rw [hx, positiveFloor_bot, tailFloor_bot]
  · rw [positiveFloor_of_ne hx, tailFloor_of_gt (bot_lt_iff_ne_bot.mpr hx)]

theorem self_le_tailFloor (δ w x : ExtOrd) : x ≤ tailFloor δ w x := by
  by_cases h : x ≤ δ
  · rw [tailFloor_of_le h]
  · rw [tailFloor_of_gt (not_le.mp h)]; exact le_max_left _ _

theorem tailFloor_eq_bot_iff {δ w x : ExtOrd} : tailFloor δ w x = ⊥ ↔ x = ⊥ :=
  ⟨fun h => le_bot_iff.mp ((self_le_tailFloor δ w x).trans h.le),
    fun h => by rw [h, tailFloor_bot]⟩

theorem tailFloor_mono (δ w : ExtOrd) : Monotone (tailFloor δ w) := by
  intro x y hxy
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx]
    exact hxy.trans (self_le_tailFloor δ w y)
  · have hy : ¬ y ≤ δ := fun h => hx (hxy.trans h)
    rw [tailFloor_of_gt (not_le.mp hx), tailFloor_of_gt (not_le.mp hy)]
    exact max_le_max hxy le_rfl

/-- **Replacement commutes with the floor** through the visibility grade of `δ` and `w`. -/
theorem tailFloor_evr {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) {k i : ℕ}
    (hk : k ≤ K) (hi : i ≤ k) (x : ExtOrd) :
    tailFloor δ w (extVisibilityReplace x k i) = extVisibilityReplace (tailFloor δ w x) k i := by
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx, tailFloor_of_le ((le_iff_evr_le (hδ.mono hk) hi).mp hx)]
  · have hx' := not_le.mp hx
    have hx'' : ¬ extVisibilityReplace x k i ≤ δ := fun h =>
      hx ((le_iff_evr_le (hδ.mono hk) hi).mpr h)
    rw [tailFloor_of_gt hx', tailFloor_of_gt (not_le.mp hx''), (evr_monotone k i hi).map_max,
      evr_eq_self_of_selfVis (hw.mono hk) i]

/-- **The floor is a normalized grade-`K` witness.** -/
theorem witness_tailFloor {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    Witness (gTop K) (tailFloor δ w) where
  anti := (witness_id K).anti
  vis := (witness_id K).vis
  bot := tailFloor_bot δ w
  mono := tailFloor_mono δ w
  clause5 α k hle i hi := by
    by_cases hk : k ≤ K
    · exact tailFloor_evr hδ hw hk hi α
    · have h0 : tailFloor δ w α = ⊥ := by
        rw [gTop, ite_eq_right hk] at hle
        exact le_bot_iff.mp hle
      have hα : α = ⊥ := tailFloor_eq_bot_iff.mp h0
      rw [hα, extVisibilityReplace_bot, tailFloor_bot, extVisibilityReplace_bot]

theorem boundedMap_tailFloor {δ w : ExtOrd} {K : ℕ} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    BoundedMap K (tailFloor δ w) :=
  boundedMap_of_witness (witness_tailFloor hδ hw)

/-! ## The exact cap identity -/

/-- `min (F_{δ,w} x) γ = F_{δ ∧ γ, w ∧ γ} (min x γ)`. -/
theorem tailFloor_min (δ w x γ : ExtOrd) :
    min (tailFloor δ w x) γ = tailFloor (min δ γ) (min w γ) (min x γ) := by
  by_cases hx : x ≤ δ
  · rw [tailFloor_of_le hx, tailFloor_of_le (min_le_min_right γ hx)]
  · have hx' := not_le.mp hx
    rw [tailFloor_of_gt hx']
    by_cases hγ : γ ≤ δ
    · have h1 : min x γ = γ := min_eq_right (hγ.trans hx'.le)
      have h2 : min δ γ = γ := min_eq_right hγ
      rw [h1, h2, tailFloor_of_le le_rfl]
      exact min_eq_right (hγ.trans (hx'.le.trans (le_max_left _ _)))
    · have hγ' := not_le.mp hγ
      have h2 : min δ γ = δ := min_eq_left hγ'.le
      have hlt : δ < min x γ := lt_min hx' hγ'
      rw [h2, tailFloor_of_gt hlt]
      have hm : Monotone fun y : ExtOrd => min y γ := fun _ _ h => min_le_min_right γ h
      exact hm.map_max

/-- A comparison cap at most `δ` is untouched by the floor. -/
theorem tailFloor_min_of_le {δ w x γ : ExtOrd} (h : γ ≤ δ) :
    min (tailFloor δ w x) γ = min x γ := by
  rw [tailFloor_min, min_eq_right h]
  exact tailFloor_of_le (min_le_right x γ)

/-- The capped floor is itself a grade-`K` witness **when the capped parameters are visible**;
this is the separate visibility requirement, not a consequence of `tailFloor_min`. -/
theorem witness_tailFloor_min {δ w γ : ExtOrd} {K : ℕ} (hδ : SelfVis K (min δ γ))
    (hw : SelfVis K (min w γ)) : Witness (gTop K) (tailFloor (min δ γ) (min w γ)) :=
  witness_tailFloor hδ hw

/-! ## Transport on unchanged rows -/

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

/-- The floor transports lawfulness through grade `K` on unchanged rows (long rows included). -/
theorem tailFloor_respects {BJ : Finset ι × ℕ} {r : D.below BJ → ExtOrd}
    (hr : RespectsSemanticsBelow sem BJ r) {K : ℕ} (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K)
    {δ w : ExtOrd} (hδ : SelfVis K δ) (hw : SelfVis K w) :
    RespectsSemanticsBelow sem BJ (fun d => tailFloor δ w (r d)) :=
  map_respects_of_bottom_reflecting hr hK (boundedMap_tailFloor hδ hw)
    (fun _ h => tailFloor_eq_bot_iff.mp h)

/-- **The localized-height version**: on a scheme whose rows above `K` need not be mute, a
lawful section reading every owner of grade above `K` at most `δ` stays lawful after the
floor; the higher owners see a literally unchanged locality target. -/
theorem tailFloor_respects_whole {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) {K : ℕ}
    {δ w : ExtOrd} (hδ : SelfVis K δ) (hw : SelfVis K w)
    (hhigh : ∀ o, K < D.grade o → p o ≤ δ) :
    RespectsSemantics sem (fun d => tailFloor δ w (p d)) where
  orderly d := by
    change tailFloor δ w (p d) =
      extVisibilityReplace (tailFloor δ w (p d)) (D.grade d) (D.grade d)
    by_cases hg : D.grade d ≤ K
    · rw [← tailFloor_evr hδ hw hg le_rfl, ← hp.orderly d]
    · rw [tailFloor_of_le (hhigh d (not_le.mp hg))]
      exact hp.orderly d
  locality o := by
    by_cases hg : D.grade o ≤ K
    · exact (tailFloor_respects (hp.toBelow (D.cell o)) (fun d => d.2.2.trans hg) hδ hw).locality
        ⟨o, GradedLe.refl _⟩
    · have hpo : p o ≤ δ := hhigh o (not_le.mp hg)
      have e : (fun d : D.below (D.cell o) => min (tailFloor δ w (p d.1)) (tailFloor δ w (p o))) =
          fun d => min (p d.1) (p o) := by
        funext d
        rw [tailFloor_of_le hpo]
        exact tailFloor_min_of_le hpo
      rw [e]
      exact hp.locality o
  availability Sig Xi₀ hs hg := by
    obtain ⟨Xi, hc, hle⟩ := hp.availability Sig Xi₀ hs hg
    exact ⟨Xi, hc, tailFloor_mono δ w hle⟩

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.TopSupport
section _Consolidated_006

/-! # The finite top-support criterion

The reviewer's notes20 §2 / plan34 §2 (2026-09-19): after the proper labels of a lawful
section `P` are fixed, the remaining ambiguity about which `⊤`-labelled cells stay top has a
finite description.

For `H` a set of top cells of `P` and a proper `β` above every proper label of `P` and visible
at the maximum grade, the **uniform lowering** `lower P H β` keeps every non-top label, keeps
`⊤` on `H`, and replaces `⊤` by `β` off `H`.  It is lawful exactly when

* **top availability** (`TopAvailable`): a surviving top has a surviving top owner at every
  larger same-grade index, and
* **source separation** (`SourceSeparated`): beneath every surviving top owner `c` of grade
  `k`, the rounded source `R_k(E_c(d))` of every lowered top `d` lies strictly below the source
  `E_c(a)` of every surviving top `a` (the diagonal `a = c` included).

**Necessity** (`admissible_of_respects`) holds for an arbitrary lawful `Q` fixing the non-top
labels of `P`, with `H` the actual top set of `Q`: at a surviving top owner the normalized
witness sends surviving top sources to `⊤`, lowered sources to their non-top labels, and
rounded lowered sources to rounded non-top labels, so monotonicity forbids
`E_c(a) ≤ R_k(E_c(d))`.  **Sufficiency** (`respects_lower`) is proved per owner: a proper or
bottom owner sees a literally unchanged locality target; a lowered owner sees the old target
capped at `β`; a surviving owner gets a **retuned witness** — the old normalized witness capped
at `β` below the visible cut `t_c = max R_k(E_c(d))` over the lowered tops beneath `c`, and
unchanged above it.  The retuned map is a bounded map at grade `k` with the bottom fibre of the
old witness (`β` is positive), so the source-block interpolation criterion
(`interpolate_iff_source_blocks`) supplies a faithful witness; long rows and several owners at
one index need nothing extra, and an empty cut collapses the retuned map to the old witness.
It is *not* a scalar post-composition of the old witness, since two sources with the same image
`⊤` can be split by the cut.

The criterion uses neither bountifulness, amalgamation, nor any completion constructor.  The
receiving corollaries (conditional on finite-cut receiving) are in `TopSupportReceiving`.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.TopSupport

open Transform Value ExtOrd SharpWitnessComposition

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-! ## The top set, the uniform lowering, and the two conditions -/

/-- The top-labelled cells of a labelling (of any cell type: whole schemes or lower sets). -/
def topSet {X : Type*} (P : X → ExtOrd) : Set X := {d | P d = ⊤}

theorem mem_topSet {X : Type*} {P : X → ExtOrd} {d : X} : d ∈ topSet P ↔ P d = ⊤ := Iff.rfl

open Classical in
/-- The **uniform lowering**: non-top labels are kept, `⊤` is kept on `H` and replaced by `β`
off `H`. -/
noncomputable def lower (P : Cell D → ExtOrd) (H : Set (Cell D)) (β : ExtOrd) (d : Cell D) :
    ExtOrd :=
  if P d = ⊤ then (if d ∈ H then ⊤ else β) else P d

theorem lower_of_ne_top {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d ≠ ⊤) : lower P H β d = P d := by
  unfold lower; rw [ite_eq_right h]

theorem lower_of_mem {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d = ⊤) (hd : d ∈ H) : lower P H β d = ⊤ := by
  unfold lower; rw [ite_eq_left h, ite_eq_left hd]

theorem lower_of_not_mem {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd} {d : Cell D}
    (h : P d = ⊤) (hd : d ∉ H) : lower P H β d = β := by
  unfold lower; rw [ite_eq_left h, ite_eq_right hd]

/-- The top set of the lowering is `H`, for `H` a set of top cells and `β` proper. -/
theorem topSet_lower {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd}
    (hH : H ⊆ topSet P) (hβ : β ≠ ⊤) : topSet (lower P H β) = H := by
  ext d
  constructor
  · intro hd
    by_cases hP : P d = ⊤
    · by_contra hdH
      exact hβ ((lower_of_not_mem hP hdH).symm.trans hd)
    · exact absurd ((lower_of_ne_top hP).symm.trans hd) hP
  · intro hd
    exact lower_of_mem (hH hd) hd

/-- **Top availability**: a cell of `H` has a cell of `H` at every larger same-grade index. -/
def TopAvailable (D : CellScheme A) (H : Set (Cell D)) : Prop :=
  ∀ d ∈ H, ∀ Xi₀ : Cell D, D.scope d ⊆ D.scope Xi₀ → D.grade d = D.grade Xi₀ →
    ∃ Xi : Cell D, D.cell Xi = D.cell Xi₀ ∧ Xi ∈ H

/-- **Source separation**: beneath every surviving top owner `c` of grade `k`, the rounded
source of every lowered top lies strictly below the source of every surviving top. -/
def SourceSeparated (sem : Semantics D) (P : Cell D → ExtOrd) (H : Set (Cell D)) : Prop :=
  ∀ c ∈ H, ∀ a : D.below (D.cell c), a.1 ∈ H →
    ∀ d : D.below (D.cell c), P d.1 = ⊤ → d.1 ∉ H →
      extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c) < sem.E c a

/-- An **admissible** top support: a set of top cells satisfying both conditions. -/
structure Admissible (sem : Semantics D) (P : Cell D → ExtOrd) (H : Set (Cell D)) : Prop where
  subset : H ⊆ topSet P
  available : TopAvailable D H
  separated : SourceSeparated sem P H

/-! ## Necessity, for an arbitrary lawful alternative -/

/-- A replacement of a non-top label is not top. -/
theorem evr_ne_top {x : ExtOrd} (h : x ≠ ⊤) (k i : ℕ) : extVisibilityReplace x k i ≠ ⊤ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact bot_ne_top
  · exact absurd rfl h
  · rw [extVisibilityReplace_ofOrd]; exact ofOrd_ne_top _

theorem selfVis_top_ext (k : ℕ) : SelfVis k ⊤ := extVisibilityReplace_top k k

theorem selfVis_max_of {K : ℕ} {a b : ExtOrd} (ha : SelfVis K a) (hb : SelfVis K b) :
    SelfVis K (max a b) := by
  change extVisibilityReplace (max a b) K K = max a b
  rw [extVisibilityReplace_max a b le_rfl]
  change extVisibilityReplace a K K = a at ha
  change extVisibilityReplace b K K = b at hb
  rw [ha, hb]

/-- A rounding at grade `K` is `K`-visible. -/
theorem selfVis_evr_self (K : ℕ) (t : ExtOrd) : SelfVis K (extVisibilityReplace t K K) := by
  rcases ExtOrd.cases t with rfl | rfl | ⟨a, rfl⟩
  · rw [extVisibilityReplace_bot]; exact selfVis_bot K
  · rw [extVisibilityReplace_top]; exact selfVis_top_ext K
  · rw [extVisibilityReplace_ofOrd, selfVis_ofOrd_iff, finitePart_visibilityReplace]
    split_ifs with h <;> omega

/-- A value is at most its own rounding. -/
theorem le_evr_self (x : ExtOrd) (k : ℕ) : x ≤ extVisibilityReplace x k k := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact bot_le
  · exact le_top
  · by_cases h : k ≤ finitePart a
    · rw [extVisibilityReplace_of_le_finitePart h]
    · rw [extVisibilityReplace_of_finitePart_lt (not_le.mp h), ofOrd_le_ofOrd]
      calc a = limitPart a + (finitePart a : Ordinal) := (limitPart_add_finitePart a).symm
        _ ≤ limitPart a + (k : Ordinal) := by
          gcongr; exact_mod_cast (not_le.mp h).le

variable {sem : Semantics D}

/-- The top set of a lawful labelling is top-available. -/
theorem topAvailable_of_respects {Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q) :
    TopAvailable D (topSet Q) := by
  intro d hd Xi₀ hs hg
  obtain ⟨Xi, hc, hle⟩ := hQ.availability d Xi₀ hs hg
  refine ⟨Xi, hc, ?_⟩
  rw [mem_topSet] at hd ⊢
  rw [hd] at hle
  exact top_le_iff.mp hle

/-- **Necessity of source separation**: the top set of any lawful `Q` is source-separated
relative to any `P` (the argument reads only the tops of `Q`). -/
theorem sourceSeparated_of_respects (P : Cell D → ExtOrd) {Q : Cell D → ExtOrd}
    (hQ : RespectsSemantics sem Q) : SourceSeparated sem P (topSet Q) := by
  intro c hc a ha d hdP hdQ
  rw [mem_topSet] at hc ha hdQ
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : D.below (D.cell c) => D.grade d.1) (E := sem.E c)
    (p := fun d => Q d.1) (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2)
    (by rw [hc]; exact selfVis_top_ext _) (hQ.locality c)
  by_contra hle
  have hle' := not_lt.mp hle
  have h1 : τ (sem.E c a) = ⊤ := by rw [hread a, ha, hc]; rfl
  have h2 : τ (extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c)) =
      extVisibilityReplace (τ (sem.E c d)) (D.grade c) (D.grade c) :=
    hτ.clause5 _ _ (by rw [gTop_of_le le_rfl]; exact le_top) _ le_rfl
  have h3 : τ (sem.E c d) ≠ ⊤ := by rw [hread d, hc, min_top_right]; exact hdQ
  have h4 := hτ.mono hle'
  rw [h1, h2] at h4
  exact evr_ne_top h3 _ _ (top_le_iff.mp h4)

/-- **Nonuniform necessity**: the actual top set of any lawful `Q` fixing the non-top labels of
`P` is an admissible top support of `P`. -/
theorem admissible_of_respects {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    (hoff : ∀ d, P d ≠ ⊤ → Q d = P d) : Admissible sem P (topSet Q) where
  subset d hd := by
    rw [mem_topSet] at hd ⊢
    by_contra h
    exact h ((hoff d h).symm.trans hd)
  available := topAvailable_of_respects hQ
  separated := sourceSeparated_of_respects P hQ

/-- Necessity for the uniform lowering. -/
theorem admissible_of_respects_lower {P : Cell D → ExtOrd} {H : Set (Cell D)} {β : ExtOrd}
    (hH : H ⊆ topSet P) (hβ : β ≠ ⊤) (h : RespectsSemantics sem (lower P H β)) :
    Admissible sem P H :=
  topSet_lower hH hβ ▸ admissible_of_respects h (fun _ hd => lower_of_ne_top hd)

/-! ## Sufficiency: the retuned witness at a surviving top owner -/

/-- The **retuned map**: the old witness capped at `β` at and below the cut `t`, unchanged
above it. -/
noncomputable def retune (σ : ExtOrd → ExtOrd) (t β x : ExtOrd) : ExtOrd :=
  if x ≤ t then min (σ x) β else σ x

theorem retune_of_le {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (h : x ≤ t) :
    retune σ t β x = min (σ x) β := ite_eq_left h

theorem retune_of_gt {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (h : ¬ x ≤ t) :
    retune σ t β x = σ x := ite_eq_right h

/-- The retuned map has the bottom fibre of the old witness. -/
theorem retune_eq_bot_iff {σ : ExtOrd → ExtOrd} {t β x : ExtOrd} (hβ : β ≠ ⊥) :
    retune σ t β x = ⊥ ↔ σ x = ⊥ := by
  by_cases h : x ≤ t
  · rw [retune_of_le h, min_eq_bot, or_iff_left hβ]
  · rw [retune_of_gt h]

/-- **The retuned map is a bounded map** at grade `K`, for a `K`-visible cut and cap. -/
theorem boundedMap_retune {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ) {t β : ExtOrd}
    (ht : SelfVis K t) (hβ : SelfVis K β) : BoundedMap K (retune σ t β) where
  bot := by rw [retune_of_le bot_le, hσ.bot, min_eq_left bot_le]
  mono := by
    intro x y hxy
    by_cases hy : y ≤ t
    · rw [retune_of_le (hxy.trans hy), retune_of_le hy]
      exact min_le_min_right β (hσ.mono hxy)
    · rw [retune_of_gt hy]
      by_cases hx : x ≤ t
      · rw [retune_of_le hx]; exact (min_le_left _ _).trans (hσ.mono hxy)
      · rw [retune_of_gt hx]; exact hσ.mono hxy
  comm := by
    intro x k i hk hi
    have hcomm := hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi
    by_cases hx : x ≤ t
    · rw [retune_of_le hx, retune_of_le ((le_iff_evr_le (ht.mono hk) hi).mp hx), hcomm,
        evr_min_of_selfVis hβ hk hi]
    · have hx' : ¬ extVisibilityReplace x k i ≤ t := fun h =>
        hx ((le_iff_evr_le (ht.mono hk) hi).mpr h)
      rw [retune_of_gt hx, retune_of_gt hx', hcomm]

/-- The retuned map interpolates to a faithful witness on any finite source set (the bottom
fibre is unchanged, so the source-block criterion is inherited from the old witness). -/
theorem exists_witness_retune {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ)
    {t β : ExtOrd} (ht : SelfVis K t) (hβ : SelfVis K β) (hβbot : β ≠ ⊥) (s : Finset ExtOrd) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ ∀ x ∈ s, τ x = retune σ t β x := by
  apply ((boundedMap_retune hσ ht hβ).interpolate_iff_source_blocks s).mpr
  intro x _ y _ hb hx
  rw [retune_eq_bot_iff hβbot] at hx ⊢
  exact witness_bot_of_same_block hσ hb hx

/-- The rounded sources of the lowered tops beneath an owner are self-visible at its grade. -/
theorem selfVis_sup_evr {X : Type*} (s : Finset X) (f : X → ExtOrd) (k : ℕ) :
    SelfVis k (s.sup fun x => extVisibilityReplace (f x) k k) := by
  exact Finset.sup_induction (selfVis_bot k) (fun a ha b hb => selfVis_max_of ha hb)
    fun x _ => selfVis_evr_self k (f x)

/-! ## Sufficiency -/

/-- **Sufficiency**: an admissible top support gives a lawful uniform lowering. -/
theorem respects_lower {P : Cell D → ExtOrd} (hP : RespectsSemantics sem P) {K : ℕ}
    (hK : ∀ d, D.grade d ≤ K) {β : ExtOrd} (hβ : SelfVis K β) (hβbot : β ≠ ⊥)
    (hβgt : ∀ d, P d ≠ ⊤ → P d < β) {H : Set (Cell D)} (hH : Admissible sem P H) :
    RespectsSemantics sem (lower P H β) where
  orderly d := by
    by_cases hd : P d = ⊤
    · by_cases hdH : d ∈ H
      · rw [lower_of_mem hd hdH]; exact (selfVis_top_ext _).symm
      · rw [lower_of_not_mem hd hdH]; exact (hβ.mono (hK d)).symm
    · rw [lower_of_ne_top hd]; exact hP.orderly d
  availability Sig Xi₀ hs hg := by
    by_cases hS : P Sig = ⊤
    · by_cases hSH : Sig ∈ H
      · obtain ⟨Xi, hc, hXi⟩ := hH.available Sig hSH Xi₀ hs hg
        refine ⟨Xi, hc, ?_⟩
        rw [lower_of_mem (hH.subset hXi) hXi]; exact le_top
      · obtain ⟨Xi, hc, hle⟩ := hP.availability Sig Xi₀ hs hg
        refine ⟨Xi, hc, ?_⟩
        rw [hS] at hle
        have hXi : P Xi = ⊤ := top_le_iff.mp hle
        rw [lower_of_not_mem hS hSH]
        by_cases hXiH : Xi ∈ H
        · rw [lower_of_mem hXi hXiH]; exact le_top
        · rw [lower_of_not_mem hXi hXiH]
    · obtain ⟨Xi, hc, hle⟩ := hP.availability Sig Xi₀ hs hg
      refine ⟨Xi, hc, ?_⟩
      rw [lower_of_ne_top hS]
      by_cases hXi : P Xi = ⊤
      · by_cases hXiH : Xi ∈ H
        · rw [lower_of_mem hXi hXiH]; exact le_top
        · rw [lower_of_not_mem hXi hXiH]; exact (hβgt Sig hS).le
      · rw [lower_of_ne_top hXi]; exact hle
  locality c := by
    by_cases hc : P c = ⊤
    · by_cases hcH : c ∈ H
      · -- a surviving top owner: the retuned witness
        classical
        let _ := Fintype.ofFinite (D.below (D.cell c))
        obtain ⟨σ, hσ, -, hread⟩ := exists_bounded_exact_capped_witness
          (grade := fun d : D.below (D.cell c) => D.grade d.1) (E := sem.E c)
          (p := fun d => P d.1) (c := ⟨c, GradedLe.refl _⟩) (fun d => d.2.2)
          (by rw [hc]; exact selfVis_top_ext _) (hP.locality c)
        have hread' : ∀ d : D.below (D.cell c), σ (sem.E c d) = P d.1 := fun d => by
          rw [hread d]; change min (P d.1) (P c) = P d.1; rw [hc, min_top_right]
        -- the cut
        let L : Finset (D.below (D.cell c)) := Finset.univ.filter fun d => P d.1 = ⊤ ∧ d.1 ∉ H
        let R : D.below (D.cell c) → ExtOrd := fun d =>
          extVisibilityReplace (sem.E c d) (D.grade c) (D.grade c)
        let t : ExtOrd := L.sup R
        have ht : SelfVis (D.grade c) t := selfVis_sup_evr L (sem.E c) (D.grade c)
        have hcut : ∀ d : D.below (D.cell c), P d.1 = ⊤ → d.1 ∉ H → sem.E c d ≤ t := by
          intro d hd hdH
          exact (le_evr_self _ (D.grade c)).trans
            (Finset.le_sup (f := R) (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd, hdH⟩))
        have hsep : ∀ a : D.below (D.cell c), a.1 ∈ H → ¬ sem.E c a ≤ t := by
          intro a haH hle
          by_cases hL : L.Nonempty
          · obtain ⟨d, hdL, hdt⟩ := Finset.exists_mem_eq_sup L hL R
            obtain ⟨-, hd, hdH⟩ := Finset.mem_filter.mp hdL
            have hlt := hH.separated c hcH a haH d hd hdH
            have hle' : sem.E c a ≤ R d := by rw [← hdt]; exact hle
            exact absurd (hle'.trans_lt hlt) (lt_irrefl _)
          · rw [Finset.not_nonempty_iff_eq_empty] at hL
            have ht0 : t = ⊥ := by simp only [t, hL, Finset.sup_empty]
            rw [ht0, le_bot_iff] at hle
            have h1 := hread' a
            rw [hle, hσ.bot, hH.subset haH] at h1
            exact bot_ne_top h1
        obtain ⟨τ, hτ, hτread⟩ := exists_witness_retune hσ ht (hβ.mono (hK c)) hβbot
          (Finset.univ.image (sem.E c))
        apply hτ.transformsTo
        intro d
        have hg : gTop (D.grade (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)).1) (D.grade d.1) = ⊤ :=
          gTop_of_le d.2.2
        rw [hg, min_top_right, hτread _ (Finset.mem_image_of_mem _ (Finset.mem_univ d)),
          lower_of_mem hc hcH, min_top_right]
        by_cases hd : P d.1 = ⊤
        · by_cases hdH : d.1 ∈ H
          · rw [lower_of_mem hd hdH, retune_of_gt (hsep d hdH), hread', hd]
          · rw [lower_of_not_mem hd hdH, retune_of_le (hcut d hd hdH), hread', hd, min_top_left]
        · rw [lower_of_ne_top hd]
          by_cases hdt : sem.E c d ≤ t
          · rw [retune_of_le hdt, hread', min_eq_left (hβgt _ hd).le]
          · rw [retune_of_gt hdt, hread']
      · -- a lowered top owner: the old target capped at `β`
        have key := TransformsTo.capped (K := D.grade c) (fun d => d.2.2) (hβ.mono (hK c))
          (hP.locality c)
        have e : (fun d : D.below (D.cell c) => min (lower P H β d.1) (lower P H β c)) =
            fun d => min (min (P d.1) (P c)) β := by
          funext d
          rw [lower_of_not_mem hc hcH, hc, min_top_right]
          by_cases hd : P d.1 = ⊤
          · rw [hd, min_top_left]
            by_cases hdH : d.1 ∈ H
            · rw [lower_of_mem hd hdH, min_top_left]
            · rw [lower_of_not_mem hd hdH, min_self]
          · rw [lower_of_ne_top hd]
        rw [e]; exact key
    · -- a proper or bottom owner: a literally unchanged target
      have e : (fun d : D.below (D.cell c) => min (lower P H β d.1) (lower P H β c)) =
          fun d => min (P d.1) (P c) := by
        funext d
        rw [lower_of_ne_top hc]
        by_cases hd : P d.1 = ⊤
        · rw [hd, min_top_left]
          by_cases hdH : d.1 ∈ H
          · rw [lower_of_mem hd hdH, min_top_left]
          · rw [lower_of_not_mem hd hdH, min_eq_right (hβgt c hc).le]
        · rw [lower_of_ne_top hd]
      rw [e]; exact hP.locality c

/-- **The finite top-support criterion**: the uniform lowering is lawful iff the support is
admissible.  The answer does not depend on `β` beyond its visibility and lower bound. -/
theorem respects_lower_iff {P : Cell D → ExtOrd} (hP : RespectsSemantics sem P) {K : ℕ}
    (hK : ∀ d, D.grade d ≤ K) {β : ExtOrd} (hβ : SelfVis K β) (hβbot : β ≠ ⊥) (hβtop : β ≠ ⊤)
    (hβgt : ∀ d, P d ≠ ⊤ → P d < β) {H : Set (Cell D)} (hH : H ⊆ topSet P) :
    RespectsSemantics sem (lower P H β) ↔ TopAvailable D H ∧ SourceSeparated sem P H :=
  ⟨fun h => ⟨(admissible_of_respects_lower hH hβtop h).available,
      (admissible_of_respects_lower hH hβtop h).separated⟩,
    fun h => respects_lower hP hK hβ hβbot hβgt ⟨hH, h.1, h.2⟩⟩

/-! ## Exact readback from a unique or minimal admissible support -/

/-- **Unique admissible support ⇒ exact readback**: if the only admissible support containing
the retained tops `TB` is the whole top set, then a lawful `Q` fixing the non-top labels and
keeping `TB` top is `P`. -/
theorem eq_of_unique_admissible {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    {TB : Set (Cell D)} (huniq : ∀ H, TB ⊆ H → Admissible sem P H → H = topSet P)
    (hoff : ∀ d, P d ≠ ⊤ → Q d = P d) (hTB : ∀ d ∈ TB, Q d = ⊤) : Q = P := by
  have hH : topSet Q = topSet P :=
    huniq _ (fun d hd => hTB d hd) (admissible_of_respects hQ hoff)
  funext d
  by_cases hd : P d = ⊤
  · rw [hd]; exact (mem_topSet.mp (hH ▸ (mem_topSet.mpr hd)))
  · exact hoff d hd

/-- **Minimal admissible support ⇒ exact occurrence of its lowering**: for `H` inclusion-minimal
among admissible supports containing `TB`, a lawful `Q` fixing the non-top labels of
`lower P H β` and keeping `TB` top is `lower P H β`. -/
theorem eq_lower_of_minimal {P Q : Cell D → ExtOrd} (hQ : RespectsSemantics sem Q)
    {TB H : Set (Cell D)} {β : ExtOrd} (hβtop : β ≠ ⊤)
    (hmin : ∀ H', TB ⊆ H' → Admissible sem P H' → H' ⊆ H → H' = H)
    (hoff : ∀ d, lower P H β d ≠ ⊤ → Q d = lower P H β d) (hTB : ∀ d ∈ TB, Q d = ⊤) :
    Q = lower P H β := by
  have hoffP : ∀ d, P d ≠ ⊤ → Q d = P d := fun d hd => by
    rw [hoff d (by rw [lower_of_ne_top hd]; exact hd), lower_of_ne_top hd]
  have hsub : topSet Q ⊆ H := fun d hd => by
    rw [mem_topSet] at hd
    by_contra hdH
    by_cases hP : P d = ⊤
    · have h1 := hoff d (by rw [lower_of_not_mem hP hdH]; exact hβtop)
      rw [lower_of_not_mem hP hdH, hd] at h1
      exact hβtop h1.symm
    · exact hP ((hoffP d hP).symm.trans hd)
  have hH : topSet Q = H := hmin _ (fun d hd => hTB d hd) (admissible_of_respects hQ hoffP) hsub
  funext d
  by_cases hd : lower P H β d = ⊤
  · rw [hd]
    have hdH : d ∈ H := by
      by_contra hdH
      by_cases hP : P d = ⊤
      · exact hβtop ((lower_of_not_mem hP hdH).symm.trans hd)
      · exact hP ((lower_of_ne_top hP).symm.trans hd)
    exact mem_topSet.mp (hH ▸ hdH)
  · exact hoff d hd

end VaughtConjecture.Knight.TopSupport

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CappedDonorSelector
section _Consolidated_007

/-! # The coherent capped-donor selector (notes32 §§1–3, audit5 §§1–2)

The reviewer's notes32 (`/home/freer/work/vc-notes/audit-notes1/`
`notes32_coherent_capped_receiving.md`, audit5): a **whole lawful capped section of the donor**,
determined by one actual private row.

**Reference data** (`Ref`): a request scheme `P` (arity `nP + 1 < N`) with a lawful donor
labelling `p`, every proper donor label of the form `μ i + k` with `k < N` over the finite list
`μ` of distinct non-successor blocks (`p_code`; the block list may be empty); a private scheme
`C` of arity `J ≥ N` — cells above grade `N` are retained — containing an **acquisition face**
`C₀` of arity `N` on which the grade-`N` cap `cap` is full-scope (its index is `(C₀, N)`; its
row, the cap's lower domain, is not enlarged by the larger context), with one representative
`ref i` per block inside `C₀`; the actual private labelling `vact`, lawful,
positive at the cap, reading `μ i + off i` at the representatives and satisfying the
**endpoint margin** `μ i + N < vact cap` for every block (the strengthened bound (1)); and the
common face, a lower set `(A, KA)` of `P` identified with a lower set `(A', KA)` of `C` inside
`C₀` (literally common: the identification transports restricted lawfulness, `face_respects`; see
`Knight/CappedDonorFace.lean` for its derivation from literal face restrictions), on which the
actual tuple has the donor's type (`face_actual`).

Everything the selector reads lives on the **cap's lower domain** `Low = C.below (C₀, N)`,
the cells of `C₀` of grade at most `N`: the cap itself, the representatives and the face.
Sections are therefore labellings of `Low`, lawful for the restricted semantics at the cap; a
section on a larger cutoff restricts to one (`Knight/CappedDonorReceiving.lean`).

**The selector.**  For any labelling `v` of `Low`,

    cut v   = min (v cap) (max_i R_{N,N} (v (ref i)))                      (5)
    sel v d = ⊥ / min (R_{N,k} (v (ref i))) (cut v) / cut v                (6)

according as `p d` is bottom / proper `μ i + k` / top.  Both commute with every `N`-visible cap
(`cut_min`, `sel_min`) and with clipping the cap coordinate (`cut_clip`, `sel_clip`).

**The capped-donor lemma** (`Active.sel_respects`, `Active.sel_face`): for every *active* lawful
`v` (positive cap and references, bottom at the donor-bottom face cells), `sel v` is lawful on
the unchanged `P` and `sel v = v ∧ cut v` on the common face.  The proof is the notes32 one,
from the actual reference row and donor lawfulness, not from an assumed lawful image:

* the actual row `E = C.rows.E cap` and its exact normalized witness read each representative's
  source as `ω·b i + off i` (`srcE_ref`), in the block order of `μ` (`srcBlock_strict`); at a
  proper face cell the source is the replacement of the representative's source
  (`srcE_face_proper`, invisible-image rigidity), at a donor-top face cell it exceeds every
  `N`-endpoint (`srcE_face_top`, from the margin);
* the coded labelling `e = interpolate ∘ p` (`FiniteOrbitEmbedding`) is lawful on `P` and reads
  `ω·(b+1) + k` at proper cells and the common endpoint `L` at donor-top cells;
* for arbitrary lawful `v`, the witness of `v` at `cap` precomposed with source unpadding is a
  bounded map through `N` whose image of `e` is exactly `sel v` (`sel_eq_read`); the source-block
  criterion (`map_respects_iff_rowBlockBottom` with the same-pattern lemma) gives lawfulness.

**The empty block list** is handled explicitly (`sel_of_isEmpty`): with no proper donor label
the selector is identically bottom, which is lawful (`RespectsSemantics.bot`), and no
representative is required.

At the actual context `sel vact = p ∧ cut vact` with `cut vact = max_i (μ i + N)`
(`cut_actual`, `sel_actual`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

theorem Witness.comm_gTop {N : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) (x : ExtOrd)
    {i : ℕ} (hi : i ≤ N) :
    τ (extVisibilityReplace x N i) = extVisibilityReplace (τ x) N i :=
  hτ.clause5 x N (by rw [gTop_of_le le_rfl]; exact le_top) i hi

namespace CappedDonor

/-- **The reference data** of notes32 §1: request scheme, donor, private scheme with cap and
representatives, the actual private labelling with the endpoint margin, and the common face. -/
structure Ref (I : Type*) [Fintype I] (nP N J : ℕ) (P : SemScheme (nP + 1)) (C : SemScheme J)
    where
  /-- The request arity is below the threshold. -/
  arity_lt : nP + 1 < N
  /-- The private context has arity at least the threshold. -/
  N_le : N ≤ J
  /-- The requested blocks. -/
  μ : I → Ordinal.{0}
  μ_limit : ∀ i, limitPart (μ i) = μ i
  μ_inj : Function.Injective μ
  /-- One representative per block. -/
  ref : I → Cell C.scheme
  /-- The representative offsets. -/
  off : I → ℕ
  off_lt : ∀ i, off i < N
  /-- The acquisition face inside the private context. -/
  C₀ : Finset (Fin J)
  /-- The private cap: a cell of grade `N`, full-scope on the acquisition face. -/
  cap : Cell C.scheme
  cap_cell : C.scheme.cell cap = (C₀, N)
  /-- The representatives lie inside the acquisition face. -/
  ref_scope : ∀ i, C.scheme.scope (ref i) ⊆ C₀
  /-- The actual private labelling. -/
  vact : Cell C.scheme → ExtOrd
  vact_respects : RespectsSemantics C.rows vact
  vact_ref : ∀ i, vact (ref i) = ofOrd (μ i + off i)
  /-- The actual cap is positive. -/
  cap_pos : ⊥ < vact cap
  /-- The endpoint margin (1). -/
  margin : ∀ i, ofOrd (μ i + N) < vact cap
  /-- The donor labelling. -/
  p : Cell P.scheme → ExtOrd
  p_respects : RespectsSemantics P.rows p
  /-- Every proper donor label is a requested block plus an offset below the threshold. -/
  p_code : ∀ d, p d ≠ ⊥ → p d ≠ ⊤ → ∃ (i : I) (k : ℕ), k < N ∧ p d = ofOrd (μ i + k)
  /-- The common face (the literal root) as a lower set of each scheme: visible faces `A`, `A'`
  and the root grade `KA` (at most the size of either face; `KA = 0` is the empty root). -/
  A : Finset (Fin (nP + 1))
  A' : Finset (Fin J)
  KA : ℕ
  A_mem : A ∈ P.scheme.plan
  A'_mem : A' ∈ C.scheme.plan
  KA_le_card : KA ≤ A.card
  KA_le_card' : KA ≤ A'.card
  /-- The private copy of the face lies inside the acquisition face. -/
  A'_sub : A' ⊆ C₀
  /-- The identification of the two copies of the face. -/
  face : P.scheme.below (A, KA) ≃ C.scheme.below (A', KA)
  /-- The identification preserves grades (so the portion of the face present at any cutoff is
  the same on both sides). -/
  face_grade : ∀ a, C.scheme.grade (face a).1 = P.scheme.grade a.1
  /-- The actual tuple has the donor's type on the face. -/
  face_actual : ∀ a, vact (face a).1 = p a.1
  /-- The face is literally common **at every grade**: the identification transports restricted
  lawfulness on every graded lower set `(A, k)`, `k ≤ KA`. -/
  face_respects : ∀ (k : ℕ) (hk : k ≤ KA) (r : C.scheme.below (A', k) → ExtOrd),
    RespectsSemanticsBelow C.rows (A', k) r ↔
      RespectsSemanticsBelow P.rows (A, k) (fun a => r
        ⟨(face ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).1,
          ⟨(face ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).2.1,
            (face_grade ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩).trans_le a.2.2⟩⟩)

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## Basic geometry -/

theorem grade_cap : C.scheme.grade R.cap = N := congrArg Prod.snd R.cap_cell

theorem gradeP_le (d : Cell P.scheme) : P.scheme.grade d ≤ nP + 1 :=
  (P.scheme.grade_le_card_scope d).trans (by simpa using Finset.card_le_univ (P.scheme.scope d))

include R in
theorem gradeP_lt_N (d : Cell P.scheme) : P.scheme.grade d < N :=
  (gradeP_le d).trans_lt R.arity_lt

theorem KA_le : R.KA ≤ nP + 1 :=
  R.KA_le_card.trans (by simpa using Finset.card_le_univ R.A)

theorem KA_lt_N : R.KA < N := R.KA_le.trans_lt R.arity_lt

/-- The graded lower sets of the face are in the graded plans (positive grades only). -/
theorem face_mem {k : ℕ} (hk : 0 < k) (hkA : k ≤ R.KA) :
    (R.A, k) ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨R.A_mem, hk, hkA.trans R.KA_le_card⟩

theorem face_mem' {k : ℕ} (hk : 0 < k) (hkA : k ≤ R.KA) :
    (R.A', k) ∈ Plan.gradedPlan C.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨R.A'_mem, hk, hkA.trans R.KA_le_card'⟩

theorem face_symm_grade (b : C.scheme.below (R.A', R.KA)) :
    P.scheme.grade (R.face.symm b).1 = C.scheme.grade b.1 := by
  have h := R.face_grade (R.face.symm b)
  rw [Equiv.apply_symm_apply] at h
  exact h.symm

/-- A face cell of grade at most `k ≤ KA` as a cell of the lower set `(A, k)`. -/
def faceLift {k : ℕ} (hk : k ≤ R.KA) (a : P.scheme.below (R.A, k)) : P.scheme.below (R.A, R.KA) :=
  ⟨a.1, a.2.trans ⟨Finset.Subset.refl _, hk⟩⟩

def faceLift' {k : ℕ} (hk : k ≤ R.KA) (b : C.scheme.below (R.A', k)) :
    C.scheme.below (R.A', R.KA) :=
  ⟨b.1, b.2.trans ⟨Finset.Subset.refl _, hk⟩⟩

/-- **The identification at grade `k ≤ KA`**: the restriction of `face` to the lower sets
`(A, k)`, `(A', k)` — a bijection because the identification preserves grades. -/
def faceAt {k : ℕ} (hk : k ≤ R.KA) : P.scheme.below (R.A, k) ≃ C.scheme.below (R.A', k) where
  toFun a := ⟨(R.face (R.faceLift hk a)).1, ⟨(R.face (R.faceLift hk a)).2.1,
    (R.face_grade (R.faceLift hk a)).trans_le a.2.2⟩⟩
  invFun b := ⟨(R.face.symm (R.faceLift' hk b)).1, ⟨(R.face.symm (R.faceLift' hk b)).2.1,
    (R.face_symm_grade (R.faceLift' hk b)).trans_le b.2.2⟩⟩
  left_inv a := by
    apply Subtype.ext
    change (R.face.symm ⟨(R.face (R.faceLift hk a)).1, _⟩).1 = a.1
    have h : (⟨(R.face (R.faceLift hk a)).1, _⟩ : C.scheme.below (R.A', R.KA)) =
        R.face (R.faceLift hk a) := rfl
    rw [h, Equiv.symm_apply_apply]
    rfl
  right_inv b := by
    apply Subtype.ext
    change (R.face ⟨(R.face.symm (R.faceLift' hk b)).1, _⟩).1 = b.1
    have h : (⟨(R.face.symm (R.faceLift' hk b)).1, _⟩ : P.scheme.below (R.A, R.KA)) =
        R.face.symm (R.faceLift' hk b) := rfl
    rw [h, Equiv.apply_symm_apply]
    rfl

theorem faceAt_val {k : ℕ} (hk : k ≤ R.KA) (a : P.scheme.below (R.A, k)) :
    (R.faceAt hk a).1 = (R.face (R.faceLift hk a)).1 := rfl

theorem faceAt_symm_val {k : ℕ} (hk : k ≤ R.KA) (b : C.scheme.below (R.A', k)) :
    ((R.faceAt hk).symm b).1 = (R.face.symm (R.faceLift' hk b)).1 := rfl

/-- The face is literally common at every grade, through `faceAt`. -/
theorem faceAt_respects {k : ℕ} (hk : k ≤ R.KA) (r : C.scheme.below (R.A', k) → ExtOrd) :
    RespectsSemanticsBelow C.rows (R.A', k) r ↔
      RespectsSemanticsBelow P.rows (R.A, k) (fun a => r (R.faceAt hk a)) :=
  R.face_respects k hk r

theorem finitePart_μ_add (i : I) (k : ℕ) : finitePart (R.μ i + k) = k := by
  have := finitePart_limitPart_add_nat (R.μ i) k
  rwa [R.μ_limit i] at this

/-- The representatives have grade below `N`: their actual labels are `N`-invisible. -/
theorem ref_grade_lt (i : I) : C.scheme.grade (R.ref i) < N := by
  have h : SelfVis (C.scheme.grade (R.ref i)) (R.vact (R.ref i)) :=
    (R.vact_respects.orderly (R.ref i)).symm
  rw [R.vact_ref i, selfVis_ofOrd_iff, R.finitePart_μ_add] at h
  exact h.trans_lt (R.off_lt i)

/-- The lower domain of the cap: the cells of the acquisition face of grade at most `N`. -/
abbrev Low : Type := C.scheme.below (C.scheme.cell R.cap)

/-- A cell of the acquisition face of grade at most `N` as a cell of the cap's lower domain. -/
def lowOf (d : Cell C.scheme) (hs : C.scheme.scope d ⊆ R.C₀) (h : C.scheme.grade d ≤ N) :
    R.Low :=
  ⟨d, by rw [R.cap_cell]; exact ⟨hs, h⟩⟩

/-- The cap in its own lower domain. -/
def capL : R.Low := ⟨R.cap, GradedLe.refl _⟩

/-- A representative in the cap's lower domain. -/
def lowRef (i : I) : R.Low := R.lowOf (R.ref i) (R.ref_scope i) (R.ref_grade_lt i).le

/-- A face cell in the cap's lower domain. -/
def lowFace (a : P.scheme.below (R.A, R.KA)) : R.Low :=
  R.lowOf (R.face a).1 ((R.face a).2.1.trans R.A'_sub) ((R.face a).2.2.trans R.KA_lt_N.le)

/-- The actual reference row. -/
noncomputable abbrev srcE : R.Low → ExtOrd := C.rows.E R.cap

theorem srcE_coded (d : R.Low) : IsCodedLabel N (R.srcE d) := by
  have := C.rows_coded R.cap d
  rwa [R.grade_cap] at this

/-- The actual private labelling on the cap's lower domain. -/
abbrev vactL : R.Low → ExtOrd := fun d => R.vact d.1

theorem vactL_respects : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) R.vactL :=
  R.vact_respects.toBelow _

/-! ## The block and offset of a proper donor label -/

/-- The block of a proper donor label. -/
noncomputable def blk (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : I :=
  (R.p_code d h.1 h.2).choose

/-- The offset of a proper donor label. -/
noncomputable def poff (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : ℕ :=
  (R.p_code d h.1 h.2).choose_spec.choose

theorem poff_lt (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : R.poff d h < N :=
  (R.p_code d h.1 h.2).choose_spec.choose_spec.1

theorem p_eq (d : Cell P.scheme) (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.p d = ofOrd (R.μ (R.blk d h) + R.poff d h) :=
  (R.p_code d h.1 h.2).choose_spec.choose_spec.2

/-! ## The selector -/

/-- The readout cap `β(v)` (5). -/
noncomputable def cut (v : R.Low → ExtOrd) : ExtOrd :=
  min (v R.capL) (Finset.univ.sup fun i => extVisibilityReplace (v (R.lowRef i)) N N)

open Classical in
/-- The capped donor section `G(v)` (6). -/
noncomputable def sel (v : R.Low → ExtOrd) (d : Cell P.scheme) : ExtOrd :=
  if h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤ then
    min (extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h)) (R.cut v)
  else if R.p d = ⊥ then ⊥ else R.cut v

theorem cut_le_cap (v : R.Low → ExtOrd) : R.cut v ≤ v R.capL := min_le_left _ _

theorem sel_of_bot {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d = ⊥) :
    R.sel v d = ⊥ := by
  unfold sel; rw [dite_eq_right (fun h' => h'.1 h), ite_eq_left h]

theorem sel_of_top {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d = ⊤) :
    R.sel v d = R.cut v := by
  unfold sel
  rw [dite_eq_right (fun h' => h'.2 h), ite_eq_right (by rw [h]; exact top_ne_bot)]

theorem sel_of_proper {v : R.Low → ExtOrd} {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.sel v d =
      min (extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h)) (R.cut v) := by
  unfold sel; rw [dite_eq_left h]

theorem sel_le_cut (v : R.Low → ExtOrd) (d : Cell P.scheme) : R.sel v d ≤ R.cut v := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h]; exact min_le_right _ _
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb]; exact bot_le
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩)]

/-- With no requested block the selector is identically bottom. -/
theorem sel_of_isEmpty [IsEmpty I] (v : R.Low → ExtOrd) (d : Cell P.scheme) : R.sel v d = ⊥ := by
  have hcut : R.cut v = ⊥ := by
    unfold cut
    rw [Finset.univ_eq_empty, Finset.sup_empty, min_bot_right]
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · exact (IsEmpty.false (R.blk d h)).elim
  by_cases hb : R.p d = ⊥
  · exact R.sel_of_bot hb
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), hcut]

/-- The cut is `N`-visible. -/
theorem selfVis_cut {v : R.Low → ExtOrd} (hv : SelfVis N (v R.capL)) : SelfVis N (R.cut v) := by
  classical
  refine selfVis_min hv ?_
  induction (Finset.univ : Finset I) using Finset.induction_on with
  | empty => exact selfVis_bot N
  | insert i s _ ih =>
    rw [Finset.sup_insert]
    exact TopSupport.selfVis_max_of (TopSupport.selfVis_evr_self N _) ih

/-! ### Cap naturality (8) -/

theorem sup_min_eq {γ : ExtOrd} (f : I → ExtOrd) :
    (Finset.univ.sup fun i => min (f i) γ) = min (Finset.univ.sup f) γ := by
  rw [min_comm, Finset.sup_inf_distrib_left]
  simp only [min_comm γ]

theorem cut_min {γ : ExtOrd} (hγ : SelfVis N γ) (v : R.Low → ExtOrd) :
    R.cut (fun d => min (v d) γ) = min (R.cut v) γ := by
  unfold cut
  simp only [evr_min_of_selfVis hγ le_rfl le_rfl]
  rw [sup_min_eq, min_min_min_comm, min_self]

theorem sel_min {γ : ExtOrd} (hγ : SelfVis N γ) (v : R.Low → ExtOrd) (d : Cell P.scheme) :
    R.sel (fun d => min (v d) γ) d = min (R.sel v d) γ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, R.cut_min hγ,
      evr_min_of_selfVis hγ le_rfl (R.poff_lt d h).le, min_min_min_comm, min_self]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, R.cut_min hγ]

/-! ### Clipping the cap coordinate -/

theorem cut_clip {v v₁ : R.Low → ExtOrd} {γ : ExtOrd} (hcap : v₁ R.capL = min (v R.capL) γ)
    (href : ∀ i, v₁ (R.lowRef i) = v (R.lowRef i)) : R.cut v₁ = min (R.cut v) γ := by
  unfold cut
  simp only [href, hcap]
  rw [min_right_comm]

theorem sel_clip {v v₁ : R.Low → ExtOrd} {γ : ExtOrd} (hcap : v₁ R.capL = min (v R.capL) γ)
    (href : ∀ i, v₁ (R.lowRef i) = v (R.lowRef i)) (d : Cell P.scheme) :
    R.sel v₁ d = min (R.sel v d) γ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, R.cut_clip hcap href, href, min_assoc]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, R.cut_clip hcap href]

/-! ## Exact witnesses at the cap -/

/-- One exact bounded witness for any labelling of the cap's lower domain lawful there. -/
theorem exists_witness {v : R.Low → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) v) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧ (∀ x, τ x ≤ v R.capL) ∧
      ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : R.Low => C.scheme.grade d.1)
    (c := R.capL) (p := v) (fun d => d.2.2) (hv.orderly R.capL).symm (hv.locality R.capL)
  have hg : C.scheme.grade R.capL.1 = N := R.grade_cap
  rwa [hg] at h

/-- Two ordinal sources with the same `N`-invisible image under a witness through `N` coincide
(ported from the reviewer's private `sources_equal_at_invisible_output`, `ReferenceOrbitIncoming`,
with attribution). -/
theorem sources_eq_of_invisible_image {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    {a b t : Ordinal.{0}} (ha : τ (ofOrd a) = ofOrd t) (hb : τ (ofOrd b) = ofOrd t)
    (ht : finitePart t < N) : a = b := by
  have hcomm : ∀ x i, i ≤ N →
      τ (extVisibilityReplace x N i) = extVisibilityReplace (τ x) N i :=
    fun x i hi => hτ.comm_gTop x hi
  have hnv : ¬ SelfVis N (ofOrd t) := by
    rw [selfVis_ofOrd_iff]; exact not_le_of_gt ht
  have hblock : limitPart a = limitPart b := by
    rcases lt_trichotomy (limitPart a) (limitPart b) with h | h | h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x N le_rfl) h (ha.trans hb.symm)
      exact False.elim (hnv (ha ▸ hv))
    · exact h
    · have hv := selfVis_of_equal_images_separated_blocks hτ.mono
        (fun x => hcomm x N le_rfl) h (hb.trans ha.symm)
      exact False.elim (hnv (hb ▸ hv))
  have hfa := finitePart_eq_of_nonvisible_image hcomm ha ht
  have hfb := finitePart_eq_of_nonvisible_image hcomm hb ht
  rw [← decomposition a, ← decomposition b, hblock, hfa, hfb]

/-! ## The actual row: source blocks and the face equations (3), (4) -/

theorem ref_lt_cap (i : I) : R.vact (R.ref i) < R.vact R.cap :=
  (R.vact_ref i).symm ▸ ((ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
    (Nat.cast_lt.mpr (R.off_lt i)))).trans (R.margin i))

/-- The representative's source is coded in some source block with the representative's
offset. -/
theorem exists_srcBlock (i : I) :
    ∃ b : ℕ, R.srcE (R.lowRef i) = ofOrd (Ordinal.omega0 * b + R.off i) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hr : τ (R.srcE (R.lowRef i)) = ofOrd (R.μ i + R.off i) := by
    rw [hread]
    change min (R.vact (R.ref i)) (R.vact R.cap) = _
    rw [min_eq_left (R.ref_lt_cap i).le, R.vact_ref i]
  rcases R.srcE_coded (R.lowRef i) with hbot | ⟨b, j, -, hcode⟩
  · rw [hbot, hτ.bot] at hr
    exact False.elim (ofOrd_ne_bot _ hr.symm)
  · refine ⟨b, ?_⟩
    have hf := finitePart_eq_of_nonvisible_image (fun x i hi => hτ.comm_gTop x hi) (hcode ▸ hr)
      (by rw [R.finitePart_μ_add]; exact R.off_lt i)
    rw [finitePart_mul_add, R.finitePart_μ_add] at hf
    rw [hcode, hf]

/-- The source block of each representative. -/
noncomputable def srcBlock (i : I) : ℕ := (R.exists_srcBlock i).choose

theorem srcE_ref (i : I) :
    R.srcE (R.lowRef i) = ofOrd (Ordinal.omega0 * R.srcBlock i + R.off i) :=
  (R.exists_srcBlock i).choose_spec

/-- Any witness of any lawful `v` reads the replacement of a representative's source as the
replacement of `v`'s reading, capped. -/
theorem read_ref_rep {v : R.Low → ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (i : I) {k : ℕ} (hk : k ≤ N) :
    τ (ofOrd (Ordinal.omega0 * R.srcBlock i + k)) =
      extVisibilityReplace (min (v (R.lowRef i)) (v R.capL)) N k := by
  rw [← hread (R.lowRef i), ← hτ.comm_gTop _ hk, R.srcE_ref i,
    extVisibilityReplace_rep (limitPart_mul_nat _) (R.off_lt i)]

theorem read_ref_rep_actual {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (R.vactL d) (R.vactL R.capL)) (i : I) {k : ℕ}
    (hk : k ≤ N) : τ (ofOrd (Ordinal.omega0 * R.srcBlock i + k)) = ofOrd (R.μ i + k) := by
  rw [R.read_ref_rep hτ hread i hk]
  change extVisibilityReplace (min (R.vact (R.ref i)) (R.vact R.cap)) N k = _
  rw [min_eq_left (R.ref_lt_cap i).le, R.vact_ref i,
    extVisibilityReplace_rep (R.μ_limit i) (R.off_lt i)]

/-- The source blocks follow the block order (notes32 §2). -/
theorem srcBlock_strict {i j : I} (h : R.μ i < R.μ j) : R.srcBlock i < R.srcBlock j := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  apply lt_of_not_ge
  intro hle
  have hs : ofOrd (Ordinal.omega0 * R.srcBlock j + (0 : ℕ)) ≤
      ofOrd (Ordinal.omega0 * R.srcBlock i + (0 : ℕ)) :=
    ofOrd_le_ofOrd.mpr (by
      simp only [Nat.cast_zero, add_zero]
      exact mul_le_mul_right (Nat.cast_le.mpr hle) _)
  have hh := hτ.mono hs
  rw [R.read_ref_rep_actual hτ hread j (Nat.zero_le _),
    R.read_ref_rep_actual hτ hread i (Nat.zero_le _), ofOrd_le_ofOrd] at hh
  simp only [Nat.cast_zero, add_zero] at hh
  exact not_le_of_gt h hh

/-- The proper face cell's source is the replacement of its block representative's source (3). -/
theorem srcE_face_proper (a : P.scheme.below (R.A, R.KA)) (h : R.p a.1 ≠ ⊥ ∧ R.p a.1 ≠ ⊤) :
    R.srcE (R.lowFace a) =
      ofOrd (Ordinal.omega0 * R.srcBlock (R.blk a.1 h) + R.poff a.1 h) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hlt : ofOrd (R.μ (R.blk a.1 h) + R.poff a.1 h) < R.vact R.cap :=
    (ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
      (Nat.cast_lt.mpr (R.poff_lt a.1 h)))).trans (R.margin _)
  have hface : τ (R.srcE (R.lowFace a)) = ofOrd (R.μ (R.blk a.1 h) + R.poff a.1 h) := by
    rw [hread]
    change min (R.vact (R.face a).1) (R.vact R.cap) = _
    rw [R.face_actual a, R.p_eq a.1 h, min_eq_left hlt.le]
  have hrep := R.read_ref_rep_actual hτ hread (R.blk a.1 h) (R.poff_lt a.1 h).le
  rcases R.srcE_coded (R.lowFace a) with hbot | ⟨b, j, -, hcode⟩
  · rw [hbot, hτ.bot] at hface
    exact False.elim (ofOrd_ne_bot _ hface.symm)
  · rw [hcode] at hface ⊢
    rw [sources_eq_of_invisible_image hτ hface hrep
      (by rw [R.finitePart_μ_add]; exact R.poff_lt a.1 h)]

/-- A donor-top face cell's source exceeds every representative's `N`-endpoint (4). -/
theorem srcE_face_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) (i : I) :
    ofOrd (Ordinal.omega0 * R.srcBlock i + N) < R.srcE (R.lowFace a) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness R.vactL_respects
  have hface : τ (R.srcE (R.lowFace a)) = R.vact R.cap := by
    rw [hread]
    change min (R.vact (R.face a).1) (R.vact R.cap) = _
    rw [R.face_actual a, ht, min_eq_right le_top]
  apply lt_of_not_ge
  intro hle
  have hh := hτ.mono hle
  rw [hface, R.read_ref_rep_actual hτ hread i le_rfl] at hh
  exact not_le_of_gt (R.margin i) hh

/-! ## The coded labelling `e` -/

/-- The padded source block of each requested block. -/
noncomputable def padBlock (i : I) : Ordinal.{0} :=
  Ordinal.omega0 * ((R.srcBlock i + 1 : ℕ) : Ordinal)

theorem padBlock_limit (i : I) : limitPart (R.padBlock i) = R.padBlock i := limitPart_mul_nat _

/-- The fixed source map: the bottom-reflecting block interpolation onto the padded source
blocks. -/
noncomputable def emb : ExtOrd → ExtOrd := FiniteOrbitEmbedding.interpolate N R.μ R.padBlock

/-- The coded labelling `e` of `P` (notes32 §3). -/
noncomputable def e (d : Cell P.scheme) : ExtOrd := R.emb (R.p d)

theorem emb_witness : Witness (gTop N) R.emb :=
  FiniteOrbitEmbedding.interpolate_witness _ _ _ R.padBlock_limit

theorem emb_bot : R.emb ⊥ = ⊥ := by
  change max ⊥ (Finset.univ.sup fun _ => (⊥ : ExtOrd)) = ⊥
  rw [Finset.sup_bot, max_self]

theorem emb_eq_bot_iff (x : ExtOrd) : R.emb x = ⊥ ↔ x = ⊥ :=
  ⟨FiniteOrbitEmbedding.interpolate_reflects_bottom _ _ _ x, fun h => h ▸ R.emb_bot⟩

theorem ray_top (K : ℕ) (μ ν : Ordinal.{0}) :
    FiniteOrbitEmbedding.ray K μ ν ⊤ = ofOrd (ν + K) := rfl

/-- The common endpoint `L` at donor-top cells. -/
theorem emb_top : R.emb ⊤ =
    max (ofOrd ((0 : Ordinal) + N)) (Finset.univ.sup fun i => ofOrd (R.padBlock i + N)) := by
  unfold emb FiniteOrbitEmbedding.interpolate
  simp only [ray_top]

theorem emb_proper (i : I) {k : ℕ} (hk : k ≤ N) :
    R.emb (ofOrd (R.μ i + k)) = ofOrd (R.padBlock i + k) := by
  apply FiniteOrbitEmbedding.interpolate_at N R.μ R.padBlock R.μ_limit R.padBlock_limit
  · intro i j h
    exact (mul_lt_mul_iff_right₀ Ordinal.omega0_pos).mpr
      (Nat.cast_lt.mpr (by have := R.srcBlock_strict h; omega))
  · intro i j h
    rw [R.μ_inj h]
  · intro i _
    exact le_mul_of_one_le_right zero_le (Nat.one_le_cast.mpr (Nat.succ_pos _))
  · exact hk

theorem e_of_bot {d : Cell P.scheme} (h : R.p d = ⊥) : R.e d = ⊥ := by
  unfold e; rw [h, R.emb_bot]

theorem e_of_proper {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.e d = ofOrd (R.padBlock (R.blk d h) + R.poff d h) := by
  unfold e; rw [R.p_eq d h, R.emb_proper _ (R.poff_lt d h).le]

theorem e_eq_bot_iff (d : Cell P.scheme) : R.e d = ⊥ ↔ R.p d = ⊥ := R.emb_eq_bot_iff _

/-- `e` is lawful on the unchanged `P`. -/
theorem e_respects :
    RespectsSemanticsBelow P.rows (Finset.univ, nP + 1) (fun d => R.e d.1) :=
  FiniteOrbitEmbedding.incoming_respects R.μ R.padBlock R.padBlock_limit
    (R.p_respects.toBelow _) (fun d => (R.gradeP_lt_N d.1).le)

/-! ## Readback: the witness of `v` unpadded reads `e` as `sel v` -/

/-- The outer map of a witness `τ` at the cap: `τ ∘ unpad`. -/
noncomputable def read (τ : ExtOrd → ExtOrd) (x : ExtOrd) : ExtOrd := τ (SourceBlockPadding.unpad x)

theorem read_witness {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) : Witness (gTop N) (read τ) :=
  SourceBlockPadding.witness_precompose_unpad hτ

theorem read_boundedMap {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ) :
    BoundedMap N (read τ) :=
  boundedMap_of_witness (read_witness hτ)

theorem unpad_padBlock (i : I) (k : ℕ) :
    SourceBlockPadding.unpad (ofOrd (R.padBlock i + k)) =
      ofOrd (Ordinal.omega0 * R.srcBlock i + k) := by
  rw [padBlock, ← SourceBlockPadding.pad_code, SourceBlockPadding.unpad_pad]

theorem unpad_nat (n : ℕ) : SourceBlockPadding.unpad (ofOrd ((0 : Ordinal) + n)) = ⊥ := by
  rw [SourceBlockPadding.unpad_ofOrd, zero_add,
    ite_eq_right (not_le_of_gt (Ordinal.natCast_lt_omega0 n))]

section Read

variable {v : R.Low → ExtOrd} {τ : ExtOrd → ExtOrd}

theorem read_e_bot (hτ : Witness (gTop N) τ) {d : Cell P.scheme} (h : R.p d = ⊥) :
    read τ (R.e d) = ⊥ := by
  rw [R.e_of_bot h, read, SourceBlockPadding.unpad_bot, hτ.bot]

theorem read_e_proper (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) : read τ (R.e d) = R.sel v d := by
  rw [R.e_of_proper h, read, R.unpad_padBlock, R.read_ref_rep hτ hread _ (R.poff_lt d h).le,
    evr_min_of_selfVis hvis le_rfl (R.poff_lt d h).le, R.sel_of_proper h]
  have hle : extVisibilityReplace (v (R.lowRef (R.blk d h))) N (R.poff d h) ≤
      extVisibilityReplace (v (R.lowRef (R.blk d h))) N N :=
    extVisibilityReplace_le_of_le_selfVis (R.poff_lt d h).le (TopSupport.selfVis_evr_self N _)
      (TopSupport.le_evr_self _ N)
  unfold cut
  rw [← min_assoc, min_eq_left ((min_le_left _ _).trans (hle.trans (Finset.le_sup
    (f := fun i => extVisibilityReplace (v (R.lowRef i)) N N) (Finset.mem_univ _))))]

theorem read_e_top (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    {d : Cell P.scheme} (ht : R.p d = ⊤) : read τ (R.e d) = R.sel v d := by
  rw [R.sel_of_top ht, e, ht, R.emb_top, read, SourceBlockPadding.unpad_mono.map_max,
    Finset.apply_sup_eq_sup_comp SourceBlockPadding.unpad
      (fun _ _ => SourceBlockPadding.unpad_mono.map_max) SourceBlockPadding.unpad_bot, unpad_nat,
    max_bot_left, Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
  unfold cut
  rw [min_comm, ← sup_min_eq]
  congr 1
  funext i
  simp only [Function.comp_apply]
  rw [R.unpad_padBlock, R.read_ref_rep hτ hread i le_rfl, evr_min_of_selfVis hvis le_rfl le_rfl]

/-- **The selector is the readback of `e`** (notes32 §3): for any exact witness of `v` at the
cap, `τ ∘ unpad` carries `e` to `sel v`. -/
theorem sel_eq_read (hτ : Witness (gTop N) τ)
    (hread : ∀ d : R.Low, τ (R.srcE d) = min (v d) (v R.capL)) (hvis : SelfVis N (v R.capL))
    (d : Cell P.scheme) : R.sel v d = read τ (R.e d) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · exact (R.read_e_proper hτ hread hvis h).symm
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.read_e_bot hτ hb]
  · exact (R.read_e_top hτ hread hvis (not_not.mp fun ht => h ⟨hb, ht⟩)).symm

end Read

/-! ## Active sections and the capped-donor lemma -/

/-- An **active** lawful private section on the cap's lower domain: positive cap and references,
bottom at every donor-bottom face cell (the support conditions enforced in the active part of
the construction, notes32 §4). -/
structure Active (v : R.Low → ExtOrd) : Prop where
  respects : RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) v
  cap_pos : v R.capL ≠ ⊥
  ref_pos : ∀ i, v (R.lowRef i) ≠ ⊥
  face_bot : ∀ a : P.scheme.below (R.A, R.KA), R.p a.1 = ⊥ → v (R.lowFace a) = ⊥

theorem Active.selfVis_cap {v : R.Low → ExtOrd} (hv : R.Active v) : SelfVis N (v R.capL) := by
  have h : SelfVis (C.scheme.grade R.cap) (v R.capL) := (hv.respects.orderly R.capL).symm
  rwa [R.grade_cap] at h

theorem Active.cut_ne_bot [Nonempty I] {v : R.Low → ExtOrd} (hv : R.Active v) :
    R.cut v ≠ ⊥ := by
  obtain ⟨i⟩ := ‹Nonempty I›
  intro h
  rcases min_eq_bot.mp h with h | h
  · exact hv.cap_pos h
  · exact extVisibilityReplace_ne_bot (hv.ref_pos i) N N
      (le_bot_iff.mp (h ▸ Finset.le_sup (f := fun i => extVisibilityReplace (v (R.lowRef i)) N N)
        (Finset.mem_univ i)))

/-- With at least one requested block, the selector has exactly the donor's bottom pattern. -/
theorem Active.sel_eq_bot_iff [Nonempty I] {v : R.Low → ExtOrd} (hv : R.Active v)
    (d : Cell P.scheme) : R.sel v d = ⊥ ↔ R.p d = ⊥ := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · simp only [R.sel_of_proper h, h.1, iff_false, min_eq_bot, not_or]
    exact ⟨extVisibilityReplace_ne_bot (hv.ref_pos _) _ _, Active.cut_ne_bot R hv⟩
  by_cases hb : R.p d = ⊥
  · simp only [R.sel_of_bot hb, hb]
  · simp only [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), hb, iff_false]
    exact Active.cut_ne_bot R hv

/-- **The capped-donor lemma, lawfulness**: for every active lawful private section `v`, the
selector `sel v` is lawful on the unchanged request scheme `P`.  With no requested block the
selector is identically bottom. -/
theorem Active.sel_respects {v : R.Low → ExtOrd} (hv : R.Active v) :
    RespectsSemantics P.rows (R.sel v) := by
  rcases isEmpty_or_nonempty I with hI | hI
  · have hsel : R.sel v = fun _ => ⊥ := funext (R.sel_of_isEmpty v)
    rw [hsel]
    exact RespectsSemantics.bot _
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness hv.respects
  have hcap := Active.selfVis_cap R hv
  have hsel : (fun d : P.scheme.below (Finset.univ, nP + 1) => R.sel v d.1) =
      fun d => read τ (R.e d.1) := by
    funext d
    exact R.sel_eq_read hτ hread hcap d.1
  have hB : RespectsSemanticsBelow P.rows (Finset.univ, nP + 1)
      (fun d : P.scheme.below (Finset.univ, nP + 1) => read τ (R.e d.1)) := by
    refine (map_respects_iff_rowBlockBottom R.e_respects (fun d => (R.gradeP_lt_N d.1).le)
      (read_boundedMap hτ)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects R.e_respects) ?_
    intro d
    rw [← R.sel_eq_read hτ hread hcap d.1, Active.sel_eq_bot_iff R hv, R.e_eq_bot_iff]
  rw [← hsel] at hB
  exact hB.toRespects (StageType.gradedLe_univ_succ P.scheme)

/-- **The capped-donor lemma, boundary** (7): on the common face the selector is the private
section capped at the cut. -/
theorem Active.sel_face {v : R.Low → ExtOrd} (hv : R.Active v)
    (a : P.scheme.below (R.A, R.KA)) : R.sel v a.1 = min (v (R.lowFace a)) (R.cut v) := by
  obtain ⟨τ, hτ, -, hread⟩ := R.exists_witness hv.respects
  have hcapvis := Active.selfVis_cap R hv
  by_cases h : R.p a.1 ≠ ⊥ ∧ R.p a.1 ≠ ⊤
  · rw [R.sel_of_proper h]
    have h1 := hread (R.lowFace a)
    rw [R.srcE_face_proper a h, R.read_ref_rep hτ hread _ (R.poff_lt a.1 h).le,
      evr_min_of_selfVis hcapvis le_rfl (R.poff_lt a.1 h).le] at h1
    calc min (extVisibilityReplace (v (R.lowRef (R.blk a.1 h))) N (R.poff a.1 h)) (R.cut v)
        = min (min (extVisibilityReplace (v (R.lowRef (R.blk a.1 h))) N (R.poff a.1 h))
            (v R.capL)) (R.cut v) := by
          rw [min_assoc, min_eq_right (R.cut_le_cap v)]
      _ = min (min (v (R.lowFace a)) (v R.capL)) (R.cut v) := by rw [h1]
      _ = min (v (R.lowFace a)) (R.cut v) := by rw [min_assoc, min_eq_right (R.cut_le_cap v)]
  by_cases hb : R.p a.1 = ⊥
  · rw [R.sel_of_bot hb, hv.face_bot a hb, min_bot_left]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht]
    symm
    apply min_eq_right
    -- every reference endpoint reads below the face value
    have hi : ∀ i, min (extVisibilityReplace (v (R.lowRef i)) N N) (v R.capL) ≤
        v (R.lowFace a) := by
      intro i
      have h1 := hτ.mono (R.srcE_face_top a ht i).le
      rw [R.read_ref_rep hτ hread i le_rfl, evr_min_of_selfVis hcapvis le_rfl le_rfl,
        hread (R.lowFace a)] at h1
      exact h1.trans (min_le_left _ _)
    unfold cut
    rw [min_comm, ← sup_min_eq]
    exact Finset.sup_le fun i _ => hi i

/-! ## The actual context (9) -/

theorem actual_active : R.Active R.vactL where
  respects := R.vactL_respects
  cap_pos := ne_bot_of_gt R.cap_pos
  ref_pos i := by
    change R.vact (R.ref i) ≠ ⊥
    rw [R.vact_ref i]; exact ofOrd_ne_bot _
  face_bot a h := by
    change R.vact (R.face a).1 = ⊥
    rw [R.face_actual a, h]

theorem cut_actual : R.cut R.vactL = Finset.univ.sup fun i => ofOrd (R.μ i + N) := by
  unfold cut
  have hi : ∀ i, extVisibilityReplace (R.vactL (R.lowRef i)) N N = ofOrd (R.μ i + N) := by
    intro i
    change extVisibilityReplace (R.vact (R.ref i)) N N = _
    rw [R.vact_ref i, extVisibilityReplace_rep (R.μ_limit i) (R.off_lt i)]
  simp only [hi]
  exact min_eq_right (Finset.sup_le fun i _ => (R.margin i).le)

/-- The actual private section selects the donor capped at the actual cut. -/
theorem sel_actual (d : Cell P.scheme) : R.sel R.vactL d = min (R.p d) (R.cut R.vactL) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h]
    change min (extVisibilityReplace (R.vact (R.ref (R.blk d h))) N (R.poff d h)) _ = _
    rw [R.vact_ref, extVisibilityReplace_rep (R.μ_limit _) (R.off_lt _), ← R.p_eq d h]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, hb, min_bot_left]
  · rw [R.sel_of_top (not_not.mp fun ht => h ⟨hb, ht⟩), not_not.mp fun ht => h ⟨hb, ht⟩,
      min_top_left]

/-- The actual cut is strictly above every proper donor label. -/
theorem p_lt_cut_actual {d : Cell P.scheme} (h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤) :
    R.p d < R.cut R.vactL := by
  rw [R.cut_actual, R.p_eq d h]
  exact (ofOrd_lt_ofOrd.mpr ((add_lt_add_iff_left _).mpr
    (Nat.cast_lt.mpr (R.poff_lt d h)))).trans_le
    (Finset.le_sup (f := fun i => ofOrd (R.μ i + N)) (Finset.mem_univ _))

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CappedDonorReceiving
section _Consolidated_008

/-! # The gated receiving-input family and both original-state fibres (notes32 §§4–6)

The reviewer's notes32 §§4–6 (audit5 §§3–5) on the coherent capped-donor selector of
`Knight/CappedDonorSelector.lean`: a **constructed family of receiving inputs** — states of the
request scheme `P` and the private scheme `C` at every numerical cutoff `j`, with a free
grade-one gate and numerical persistent shadow fields — and **both original-state fibres**,
proved from the unchanged old bountifulness of `P` and `C` alone.  This is the receiving-input
side only; the physical (legal-probe) realization of notes32 §7 is not here.

**Effective grades.**  At cutoff `j` the present fields of `P` are its lower set
`effP nP j = (univ, min j (nP + 1))` and those of `C` (arity `J ≥ N`) are
`effC J j = (univ, min j J)`; the cap (grade `N`) is present exactly when `N ≤ j`, and then the
cap's lower domain `Low` — the acquisition face's cells of grade at most `N` — is present
(`capLe`); the private cells above grade `N` are present only from their own grade on.  A
section at such a cutoff restricts to the cap's lower domain (`lowC`), which is all the selector
reads.  Caps are
permissible at a scheme's *own* effective grade: an `N`-visible cut is permissible for `P`
because every grade of `P` is below `N` (`selfVis_effP_of_N`); the external cap `γ` is
`j`-visible, hence visible at every present grade, including those above `N`.

**States** (`State j`): lawful current numerical sections `u` of `effP nP j` and `v` of
`effC J j`, the grade-one gate, and **numerical persistent shadows** `shadowP`, `shadowC` —
`1`-visible values for *every* field, present or future (**future-field visibility**).

**The filtered literal face** (newapproach2 §3.1).  The common face `(A, KA)` is the literal
root, of any arity `KA ≥ 0`; at cutoff `j` its **present portion** is the grade-`≤ j` part, and
admissibility demands the two numerical sections to agree on it **at every cutoff**
(`Admissible.face`, through `reqFace`/`privFace`) — not only once the whole face is present.
For `KA > K` this is what lets the low-reference repairs (`CappedDonorRetarget`,
`CappedDonorRelease`) control the already-present high-grade root values.  Installing a face
prescription (`exists_installP`, `exists_installC`) is old bountifulness on the present lower set
`(A, min KA j)` (`faceSec`, `faceCSec`), through the equal-index form
`Semantics.IsBountiful.extend`; an empty present portion (empty root, or `j = 0`) needs no
extension call.
**Admissibility** (`Admissible`): both sections lawful; the whole common face literal whenever
it is present; gate and shadows `1`-visible; each present field's shadow has the field's
numerical support; the finite support guard (11) — a positive gate and cap shadow force positive
reference shadows and the donor's support on the request fields; and the numerical relation
(10), **only when the cap is present**, the gate is positive and the cap is positive:

    u ∧ cut v = sel v        on every request cell.

A positive future cap shadow never forces a positive numerical cap before grade `N`.

**The fibres.**  Both retain the entire common face, every original cap coordinate, and the
**cap receipts** of the gate and of every shadow (`CapReceipts`: agreement below the comparison
cap); at a positive cap the gate and every shadow are retained literally:

* `exists_private_lift` (§5): for an independently lawful private prescription `v₁` agreeing
  with `v` below a permissible `γ`, there is an admissible state with `v₁` literally and `u`
  retained below `γ`.  Two cases when active: `cut v₁ ≤ γ` uses old `P`-bountifulness at `γ`
  from the old ambient `u`; `γ < cut v₁` uses old `P`-bountifulness at `cut v₁` from the lawful
  ambient `sel v₁` with the exact face prescription, whose compatibility hypothesis is the
  capped-donor boundary (7).
* `exists_request_lift` (§6): for a lawful request prescription `u₁` agreeing with `u` below
  `γ`, old `C`-bountifulness installs the face and **clipping every private coordinate of grade
  at least `N` at `γ`** (`clip`, lawful by grade-sensitive capping) restores the relation
  through the clip identities of the selector.
* **Bottom cap** (`offState`): at `γ = ⊥` the gate is switched off and the shadows of the
  present fields recomputed as the `1`-visible roundings of the new values (the future shadows
  are retained); the relation and the guard are then vacuous.  At a positive cap an already
  positive gate is never switched off (the persistence lemma `admissible_persist`).

The **empty block list** needs no representative: the selector is then identically bottom and
the relation is vacuous (`Ref.sel_of_isEmpty`).  The actual pair with the gate on is admissible
at every cutoff (`actual_admissible`), by `sel vact = p ∧ cut vact`.  All old extension calls
are inside the unchanged `P` and `C`; no new-domain bountifulness is an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

/-! ## Bountifulness with equal indices -/

/-- Bountifulness with the source index allowed to equal the target index. -/
theorem Semantics.IsBountiful.extend {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} (hb : sem.IsBountiful) {CI BJ : Finset ι × ℕ}
    (hCI : CI ∈ Plan.gradedPlan D.plan) (hBJ : BJ ∈ Plan.gradedPlan D.plan) (h : GradedLe CI BJ)
    {p : D.below CI → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hcompat : ∀ d : D.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D.below BJ → ExtOrd, RespectsSemanticsBelow sem BJ q' ∧
      (∀ d : D.below BJ, min (q' d) γ = min (q d) γ) ∧
      ∀ d : D.below CI, q' (CellScheme.below.mono h d) = p d := by
  by_cases heq : CI = BJ
  · subst heq
    exact ⟨p, hp, fun d => (hcompat d).symm, fun _ => rfl⟩
  · exact hb CI BJ hCI hBJ h heq p q γ hp hq hγ hcompat

namespace CappedDonor

/-! ## Effective cutoffs -/

/-- The present request fields at cutoff `j`. -/
def effP (nP j : ℕ) : Finset (Fin (nP + 1)) × ℕ := (Finset.univ, min j (nP + 1))

/-- The present private fields at cutoff `j`. -/
def effC (J j : ℕ) : Finset (Fin J) × ℕ := (Finset.univ, min j J)

theorem effP_snd (nP j : ℕ) : (effP nP j).2 = min j (nP + 1) := rfl

theorem effC_snd (J j : ℕ) : (effC J j).2 = min j J := rfl

section Cutoffs

variable {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

theorem effP_mem {j : ℕ} (hj : 0 < j) : effP nP j ∈ Plan.gradedPlan P.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨P.scheme.isPlan.domain_mem, lt_min hj (Nat.succ_pos _), by
    change min j (nP + 1) ≤ (Finset.univ : Finset (Fin (nP + 1))).card
    rw [Finset.card_univ, Fintype.card_fin]
    exact min_le_right _ _⟩

theorem gradeC_le (d : Cell C.scheme) : C.scheme.grade d ≤ J :=
  (C.scheme.grade_le_card_scope d).trans (by simpa using Finset.card_le_univ (C.scheme.scope d))

theorem effC_mem {j : ℕ} (hj : 0 < j) (hJ : 0 < J) : effC J j ∈ Plan.gradedPlan C.scheme.plan :=
  Plan.mem_gradedPlan.mpr ⟨C.scheme.isPlan.domain_mem, lt_min hj hJ, by
    change min j J ≤ (Finset.univ : Finset (Fin J)).card
    rw [Finset.card_univ, Fintype.card_fin]
    exact min_le_right _ _⟩

/-- The clipping caps: `⊤` below grade `N`, `γ` from grade `N` on. -/
noncomputable def clipCap (N : ℕ) (γ : ExtOrd) (k : ℕ) : ExtOrd := if k < N then ⊤ else γ

theorem clipCap_of_lt {γ : ExtOrd} {k : ℕ} (h : k < N) : clipCap N γ k = ⊤ := by
  unfold clipCap; rw [ite_eq_left h]

theorem clipCap_of_le {γ : ExtOrd} {k : ℕ} (h : N ≤ k) : clipCap N γ k = γ := by
  unfold clipCap; rw [ite_eq_right (not_lt.mpr h)]

theorem clipCap_anti (γ : ExtOrd) (k k' : ℕ) (h : k ≤ k') : clipCap N γ k' ≤ clipCap N γ k := by
  unfold clipCap
  split_ifs <;> first | exact le_rfl | exact le_top | omega

/-- Clipping every private coordinate of grade at least `N` at `γ`. -/
noncomputable def clip {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (d : C.scheme.below (effC J j)) : ExtOrd :=
  min (v d) (clipCap N γ (C.scheme.grade d.1))

/-- Clipping is lawful: the external cap is visible at every present grade. -/
theorem clip_respects {j : ℕ} {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    {v : C.scheme.below (effC J j) → ExtOrd} (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (effC J j) (clip (N := N) γ v) := by
  refine hv.gradeCap _ (clipCap_anti γ) ?_
  intro k hk
  unfold clipCap
  split_ifs
  · exact TopSupport.selfVis_top_ext k
  · exact hγ.mono hk

theorem clip_of_lt {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    {d : C.scheme.below (effC J j)} (h : C.scheme.grade d.1 < N) : clip (N := N) γ v d = v d := by
  unfold clip; rw [clipCap_of_lt h, min_top_right]

theorem clip_agree {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (d : C.scheme.below (effC J j)) : min (clip (N := N) γ v d) γ = min (v d) γ := by
  unfold clip clipCap
  split_ifs
  · rw [min_top_right]
  · rw [min_assoc, min_self]

end Cutoffs

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## Effective grades relative to the reference data -/

include R in
theorem effP_snd_le_N (j : ℕ) : (effP nP j).2 ≤ N := (min_le_right _ _).trans R.arity_lt.le

include R in
theorem effP_snd_le_effC (j : ℕ) : (effP nP j).2 ≤ (effC J j).2 :=
  min_le_min_left j (R.arity_lt.le.trans R.N_le)

include R in
theorem effC_mem' {j : ℕ} (hj : 0 < j) : effC J j ∈ Plan.gradedPlan C.scheme.plan :=
  effC_mem hj ((Nat.succ_pos _).trans_le (R.arity_lt.le.trans R.N_le))

include R in
/-- Once the cap is present, every request cell is present. -/
theorem effP_all {j : ℕ} (hj : N ≤ j) (d : Cell P.scheme) :
    GradedLe (P.scheme.cell d) (effP nP j) :=
  ⟨Finset.subset_univ _, le_min ((gradeP_le d).trans (R.arity_lt.le.trans hj)) (gradeP_le d)⟩

/-- Once the cap is present, its whole lower domain is present. -/
theorem capLe {j : ℕ} (hj : N ≤ j) : GradedLe (C.scheme.cell R.cap) (effC J j) := by
  rw [R.cap_cell]
  exact ⟨Finset.subset_univ _, le_min hj R.N_le⟩

/-- The cap as a present field. -/
def capC {j : ℕ} (hj : N ≤ j) : C.scheme.below (effC J j) :=
  CellScheme.below.mono (R.capLe hj) R.capL

/-- The restriction of a present private section to the cap's lower domain. -/
def lowC {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) (d : R.Low) : ExtOrd :=
  v (CellScheme.below.mono (R.capLe hj) d)

theorem lowC_respects {j : ℕ} (hj : N ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell R.cap) (R.lowC hj v) :=
  hv.mono (R.capLe hj)

theorem lowC_cap {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    R.lowC hj v R.capL = v (R.capC hj) := rfl

include R in
theorem selfVis_N_of_effC {j : ℕ} (hj : N ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis N γ := hγ.mono (le_min hj R.N_le)

include R in
theorem selfVis_effP_of_effC {j : ℕ} {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis (effP nP j).2 γ := hγ.mono (R.effP_snd_le_effC j)

include R in
/-- An `N`-visible cut is permissible at the request scheme's own effective grade. -/
theorem selfVis_effP_of_N (j : ℕ) {β : ExtOrd} (hβ : SelfVis N β) : SelfVis (effP nP j).2 β :=
  hβ.mono (R.effP_snd_le_N j)

/-! ## The present portion of the face -/

/-- A face cell present at cutoff `j` as a present request field. -/
def reqFace {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    P.scheme.below (effP nP j) :=
  ⟨a.1, ⟨Finset.subset_univ _, le_min h (gradeP_le a.1)⟩⟩

/-- The private copy of a face cell present at cutoff `j` as a present private field. -/
def privFace {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    C.scheme.below (effC J j) :=
  ⟨(R.face a).1, ⟨Finset.subset_univ _, le_min ((R.face_grade a).trans_le h) (gradeC_le _)⟩⟩

theorem reqFace_val {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    (R.reqFace a h).1 = a.1 := rfl

theorem privFace_val {j : ℕ} (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    (R.privFace a h).1 = (R.face a).1 := rfl

theorem reqFace_congr {j : ℕ} {a a' : P.scheme.below (R.A, R.KA)} (e : a = a')
    (h : P.scheme.grade a.1 ≤ j) (h' : P.scheme.grade a'.1 ≤ j) :
    R.reqFace a h = R.reqFace a' h' := by
  subst e; rfl

theorem privFace_congr {j : ℕ} {a a' : P.scheme.below (R.A, R.KA)} (e : a = a')
    (h : P.scheme.grade a.1 ≤ j) (h' : P.scheme.grade a'.1 ≤ j) :
    R.privFace a h = R.privFace a' h' := by
  subst e; rfl

/-- Every face cell is present once the cap is. -/
theorem face_grade_le_of_N {j : ℕ} (hj : N ≤ j) (a : P.scheme.below (R.A, R.KA)) :
    P.scheme.grade a.1 ≤ j := a.2.2.trans (R.KA_lt_N.le.trans hj)

/-- The present portion `(A, min KA j)` of the face at cutoff `j`. -/
theorem face_le_effP {j : ℕ} : GradedLe (R.A, min R.KA j) (effP nP j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _) ((min_le_left _ _).trans R.KA_le)⟩

theorem face_le_effC {j : ℕ} : GradedLe (R.A', min R.KA j) (effC J j) :=
  ⟨Finset.subset_univ _, le_min (min_le_right _ _)
    ((min_le_left _ _).trans (R.KA_lt_N.le.trans R.N_le))⟩

/-- No face cell is present when the present portion has grade zero. -/
theorem face_absent {j : ℕ} (hk : ¬ 0 < min R.KA j) (a : P.scheme.below (R.A, R.KA))
    (h : P.scheme.grade a.1 ≤ j) : False :=
  hk (lt_min ((P.scheme.grade_pos a.1).trans_le a.2.2) ((P.scheme.grade_pos a.1).trans_le h))

/-- A private section read on the present portion of the request copy of the face. -/
def faceSec {j : ℕ} (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, min R.KA j)) : ExtOrd :=
  v (R.privFace (R.faceLift (min_le_left _ _) a) (a.2.2.trans (min_le_right _ _)))

/-- A request section read on the present portion of the private copy of the face. -/
def faceCSec {j : ℕ} (u : P.scheme.below (effP nP j) → ExtOrd)
    (b : C.scheme.below (R.A', min R.KA j)) : ExtOrd :=
  u (R.reqFace (R.face.symm (R.faceLift' (min_le_left _ _) b))
    (by rw [R.face_symm_grade]; exact b.2.2.trans (min_le_right _ _)))

theorem faceSec_respects {j : ℕ} {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow P.rows (R.A, min R.KA j) (R.faceSec v) :=
  (R.faceAt_respects (min_le_left _ _) _).mp (hv.mono R.face_le_effC)

theorem faceCSec_respects {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u) :
    RespectsSemanticsBelow C.rows (R.A', min R.KA j) (R.faceCSec u) := by
  refine (R.faceAt_respects (min_le_left _ _) (R.faceCSec u)).mpr ?_
  have heq : (fun a : P.scheme.below (R.A, min R.KA j) =>
      R.faceCSec u (R.faceAt (min_le_left _ _) a)) =
      fun a => u (CellScheme.below.mono R.face_le_effP a) := by
    funext a
    unfold faceCSec
    congr 1
    apply Subtype.ext
    change (R.face.symm (R.faceLift' _ (R.faceAt _ a))).1 = a.1
    have h : R.faceLift' (min_le_left R.KA j) (R.faceAt (min_le_left _ _) a) =
        R.face (R.faceLift (min_le_left _ _) a) := rfl
    rw [h, Equiv.symm_apply_apply]
    rfl
  rw [heq]
  exact hu.mono R.face_le_effP

theorem lowC_face {j : ℕ} (hj : N ≤ j) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) :
    R.lowC hj v (R.lowFace a) = v (R.privFace a (R.face_grade_le_of_N hj a)) := rfl

/-! ## States and admissibility -/

/-- A state at cutoff `j`: the present numerical sections, the gate, and the numerical
persistent shadows of every field (present or future). -/
structure State (R : Ref I nP N J P C) (j : ℕ) where
  /-- The current request section. -/
  u : P.scheme.below (effP nP j) → ExtOrd
  /-- The current private section. -/
  v : C.scheme.below (effC J j) → ExtOrd
  /-- The free grade-one gate. -/
  gate : ExtOrd
  /-- The persistent grade-one shadow of every request field. -/
  shadowP : Cell P.scheme → ExtOrd
  /-- The persistent grade-one shadow of every private field. -/
  shadowC : Cell C.scheme → ExtOrd

/-- **Admissibility** (notes32 §4): lawful sections, the literal common face on its present
portion (at every cutoff), `1`-visible gate and shadows, shadows carrying the present numerical
supports, the support guard (11), and the numerical relation (10) whenever the cap is present,
the gate is positive and the cap is positive. -/
structure Admissible {j : ℕ} (st : R.State j) : Prop where
  u_respects : RespectsSemanticsBelow P.rows (effP nP j) st.u
  v_respects : RespectsSemanticsBelow C.rows (effC J j) st.v
  face : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
    st.u (R.reqFace a h) = st.v (R.privFace a h)
  gate_vis : SelfVis 1 st.gate
  shadowP_vis : ∀ d, SelfVis 1 (st.shadowP d)
  shadowC_vis : ∀ d, SelfVis 1 (st.shadowC d)
  shadowP_iff : ∀ d : P.scheme.below (effP nP j), st.shadowP d.1 ≠ ⊥ ↔ st.u d ≠ ⊥
  shadowC_iff : ∀ d : C.scheme.below (effC J j), st.shadowC d.1 ≠ ⊥ ↔ st.v d ≠ ⊥
  support : st.gate ≠ ⊥ → st.shadowC R.cap ≠ ⊥ →
    (∀ i, st.shadowC (R.ref i) ≠ ⊥) ∧ ∀ d, st.shadowP d ≠ ⊥ ↔ R.p d ≠ ⊥
  relation : ∀ (hj : N ≤ j), st.gate ≠ ⊥ → st.v (R.capC hj) ≠ ⊥ →
    ∀ d : P.scheme.below (effP nP j),
      min (st.u d) (R.cut (R.lowC hj st.v)) = R.sel (R.lowC hj st.v) d.1

/-- In an active admissible state the restricted private section is active for the selector. -/
theorem Admissible.active {j : ℕ} {st : R.State j} (hst : R.Admissible st) (hj : N ≤ j)
    (hg : st.gate ≠ ⊥) (hc : st.v (R.capC hj) ≠ ⊥) : R.Active (R.lowC hj st.v) := by
  obtain ⟨href, hsupp⟩ := hst.support hg ((hst.shadowC_iff (R.capC hj)).mpr hc)
  refine ⟨R.lowC_respects hj hst.v_respects, hc, fun i => ?_, ?_⟩
  · exact (hst.shadowC_iff (CellScheme.below.mono (R.capLe hj) (R.lowRef i))).mp (href i)
  · intro a ha
    have hu : st.u (R.reqFace a (R.face_grade_le_of_N hj a)) = ⊥ := by
      by_contra hne
      exact (hsupp a.1).mp ((hst.shadowP_iff _).mpr hne) ha
    rw [R.lowC_face, ← hst.face a (R.face_grade_le_of_N hj a), hu]

/-! ## Cap receipts, persistence at a positive cap, and the bottom-cap state -/

/-- **Cap receipts**: the gate and every shadow of the new state agree with the old ones below
the comparison cap `γ`. -/
def CapReceipts {j : ℕ} (γ : ExtOrd) (st st₁ : R.State j) : Prop :=
  min st₁.gate γ = min st.gate γ ∧ (∀ d, min (st₁.shadowP d) γ = min (st.shadowP d) γ) ∧
    ∀ d, min (st₁.shadowC d) γ = min (st.shadowC d) γ

theorem capReceipts_bot {j : ℕ} (st st₁ : R.State j) : R.CapReceipts ⊥ st st₁ :=
  ⟨by rw [min_bot_right, min_bot_right], fun _ => by rw [min_bot_right, min_bot_right],
    fun _ => by rw [min_bot_right, min_bot_right]⟩

theorem capReceipts_of_eq {j : ℕ} (γ : ExtOrd) {st st₁ : R.State j} (hg : st₁.gate = st.gate)
    (hP : st₁.shadowP = st.shadowP) (hC : st₁.shadowC = st.shadowC) : R.CapReceipts γ st st₁ :=
  ⟨by rw [hg], fun _ => by rw [hP], fun _ => by rw [hC]⟩

/-- **Persistence**: at a positive cap the gate and every shadow are retained; new lawful
sections agreeing with the old ones below the cap, with the literal face and the relation, form
an admissible state. -/
theorem admissible_persist {j : ℕ} {st : R.State j} (hst : R.Admissible st) {γ : ExtOrd}
    (hγ : γ ≠ ⊥) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hu : ∀ d, min (u₁ d) γ = min (st.u d) γ) (hv : ∀ d, min (v₁ d) γ = min (st.v d) γ)
    (hface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₁ (R.privFace a h))
    (hrel : ∀ (hj : N ≤ j), st.gate ≠ ⊥ → v₁ (R.capC hj) ≠ ⊥ →
      ∀ d : P.scheme.below (effP nP j),
        min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1) :
    R.Admissible ⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩ where
  u_respects := hu₁
  v_respects := hv₁
  face := hface
  gate_vis := hst.gate_vis
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff d := by
    rw [hst.shadowP_iff d]
    exact not_congr (bottom_pattern_of_cap_agreement hγ hu d).symm
  shadowC_iff d := by
    rw [hst.shadowC_iff d]
    exact not_congr (bottom_pattern_of_cap_agreement hγ hv d).symm
  support := hst.support
  relation := hrel

open Classical in
/-- **The bottom-cap state**: the gate switched off, the shadows of the present fields
recomputed as the `1`-visible roundings of the new sections, the shadows of the future fields
retained. -/
noncomputable def offState {j : ℕ} (st : R.State j) (u₁ : P.scheme.below (effP nP j) → ExtOrd)
    (v₁ : C.scheme.below (effC J j) → ExtOrd) : R.State j where
  u := u₁
  v := v₁
  gate := ⊥
  shadowP d := if h : GradedLe (P.scheme.cell d) (effP nP j) then
    extVisibilityReplace (u₁ ⟨d, h⟩) 1 1 else st.shadowP d
  shadowC d := if h : GradedLe (C.scheme.cell d) (effC J j) then
    extVisibilityReplace (v₁ ⟨d, h⟩) 1 1 else st.shadowC d

open Classical in
theorem admissible_off {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₁ (R.privFace a h)) :
    R.Admissible (R.offState st u₁ v₁) where
  u_respects := hu₁
  v_respects := hv₁
  face := hface
  gate_vis := selfVis_bot 1
  shadowP_vis d := by
    change SelfVis 1 (if h : GradedLe (P.scheme.cell d) (effP nP j) then
      extVisibilityReplace (u₁ ⟨d, h⟩) 1 1 else st.shadowP d)
    split_ifs
    · exact TopSupport.selfVis_evr_self 1 _
    · exact hst.shadowP_vis d
  shadowC_vis d := by
    change SelfVis 1 (if h : GradedLe (C.scheme.cell d) (effC J j) then
      extVisibilityReplace (v₁ ⟨d, h⟩) 1 1 else st.shadowC d)
    split_ifs
    · exact TopSupport.selfVis_evr_self 1 _
    · exact hst.shadowC_vis d
  shadowP_iff d := by
    change (if h : GradedLe (P.scheme.cell d.1) (effP nP j) then
      extVisibilityReplace (u₁ ⟨d.1, h⟩) 1 1 else st.shadowP d.1) ≠ ⊥ ↔ u₁ d ≠ ⊥
    rw [dite_eq_left d.2]
    exact not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff d := by
    change (if h : GradedLe (C.scheme.cell d.1) (effC J j) then
      extVisibilityReplace (v₁ ⟨d.1, h⟩) 1 1 else st.shadowC d.1) ≠ ⊥ ↔ v₁ d ≠ ⊥
    rw [dite_eq_left d.2]
    exact not_congr (evr_eq_bot_iff 1 1)
  support h := (h rfl).elim
  relation _ h := (h rfl).elim

/-! ## Installing a face prescription by old bountifulness -/

/-- Old `P`-bountifulness installs a lawful private face prescription into a request section at
a permissible cap, on the present portion of the face; nothing is done when that portion is
empty. -/
theorem exists_installP {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
    (hu : RespectsSemanticsBelow P.rows (effP nP j) u)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effP nP j).2 γ)
    (hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (u (R.reqFace a h)) γ = min (v₁ (R.privFace a h)) γ) :
    ∃ u₁ : P.scheme.below (effP nP j) → ExtOrd, RespectsSemanticsBelow P.rows (effP nP j) u₁ ∧
      (∀ d, min (u₁ d) γ = min (u d) γ) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v₁ (R.privFace a h) := by
  by_cases hk : 0 < min R.KA j
  · obtain ⟨u₁, hu₁, hcap, hface⟩ := P.bountiful.extend (R.face_mem hk (min_le_left _ _))
      (effP_mem (hk.trans_le (min_le_right _ _))) R.face_le_effP (R.faceSec_respects hv₁) hu hγ
      (fun a => hcompat (R.faceLift (min_le_left _ _) a) (a.2.2.trans (min_le_right _ _)))
    exact ⟨u₁, hu₁, hcap, fun a h => hface ⟨a.1, ⟨a.2.1, le_min a.2.2 h⟩⟩⟩
  · exact ⟨u, hu, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩

/-- Old `C`-bountifulness installs a lawful request face prescription into a private section at
a permissible cap, on the present portion of the face; nothing is done when that portion is
empty. -/
theorem exists_installC {j : ℕ} {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ) :
    ∃ v₁ : C.scheme.below (effC J j) → ExtOrd, RespectsSemanticsBelow C.rows (effC J j) v₁ ∧
      (∀ d, min (v₁ d) γ = min (v d) γ) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u₁ (R.reqFace a h) = v₁ (R.privFace a h) := by
  by_cases hk : 0 < min R.KA j
  · obtain ⟨v₁, hv₁, hcap, hface⟩ := C.bountiful.extend (R.face_mem' hk (min_le_left _ _))
      (R.effC_mem' (hk.trans_le (min_le_right _ _))) R.face_le_effC (R.faceCSec_respects hu₁) hv
      hγ (by
        intro b
        have hb : P.scheme.grade (R.face.symm (R.faceLift' (min_le_left _ _) b)).1 ≤ j := by
          rw [R.face_symm_grade]; exact b.2.2.trans (min_le_right _ _)
        have h := hcompat (R.face.symm (R.faceLift' (min_le_left _ _) b)) hb
        have e : R.privFace (R.face.symm (R.faceLift' (min_le_left _ _) b)) hb =
            CellScheme.below.mono R.face_le_effC b := by
          apply Subtype.ext
          change (R.face (R.face.symm (R.faceLift' _ b))).1 = b.1
          rw [Equiv.apply_symm_apply]
          rfl
        rw [e] at h
        exact h)
    refine ⟨v₁, hv₁, hcap, fun a h => ?_⟩
    have hb : GradedLe (C.scheme.cell (R.face a).1) (R.A', min R.KA j) :=
      ⟨(R.face a).2.1, le_min ((R.face_grade a).trans_le a.2.2) ((R.face_grade a).trans_le h)⟩
    have h1 := hface ⟨(R.face a).1, hb⟩
    have e : R.face.symm (R.faceLift' (min_le_left _ _) ⟨(R.face a).1, hb⟩) = a := by
      change R.face.symm (R.face a) = a
      exact Equiv.symm_apply_apply _ _
    unfold faceCSec at h1
    rw [R.reqFace_congr e _ h] at h1
    exact h1.symm
  · exact ⟨v, hv, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩

/-! ## Clipping the coordinates of grade at least `N` -/

theorem clip_cap {j : ℕ} (hj : N ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd) :
    R.lowC hj (clip (N := N) γ v) R.capL = min (R.lowC hj v R.capL) γ := by
  change min (v (R.capC hj)) (clipCap N γ (C.scheme.grade R.cap)) = _
  rw [R.grade_cap, clipCap_of_le le_rfl]
  rfl

theorem clip_ref {j : ℕ} (hj : N ≤ j) (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (i : I) : R.lowC hj (clip (N := N) γ v) (R.lowRef i) = R.lowC hj v (R.lowRef i) :=
  clip_of_lt γ v (R.ref_grade_lt i)

theorem clip_face {j : ℕ} (γ : ExtOrd) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j) :
    clip (N := N) γ v (R.privFace a h) = v (R.privFace a h) :=
  clip_of_lt γ v (by rw [R.privFace_val, R.face_grade]; exact a.2.2.trans_lt R.KA_lt_N)

/-! ## The private-context-prescribed fibre (notes32 §5) -/

/-- **The private fibre**: an independently lawful private prescription `v₁` agreeing with the
current private section below a permissible cap `γ` lifts to an admissible state retaining `v₁`
literally, the whole request cap vector `u ∧ γ`, the entire common face, the cap receipts of the
gate and of every shadow — and, at a positive cap, the gate and every shadow literally.  The only
extension operation is old `P`-bountifulness. -/
theorem exists_private_lift {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {v₁ : C.scheme.below (effC J j) → ExtOrd} (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ st₁.v = v₁ ∧ (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧
      R.CapReceipts γ st st₁ ∧
      (γ ≠ ⊥ → st₁.gate = st.gate ∧ st₁.shadowP = st.shadowP ∧ st₁.shadowC = st.shadowC) := by
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (st.u (R.reqFace a h)) γ = min (v₁ (R.privFace a h)) γ := by
    intro a h
    rw [hst.face a h]
    exact (hagree _).symm
  by_cases hbot : γ = ⊥
  · -- bottom cap: switch the gate off
    subst hbot
    obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ (selfVis_bot _) hcompat
    exact ⟨R.offState st u₁ v₁, R.admissible_off hst hu₁ hv₁ hface, rfl, hcap,
      R.capReceipts_bot _ _, fun h => absurd rfl h⟩
  have hγP : SelfVis (effP nP j).2 γ := R.selfVis_effP_of_effC hγ
  have hpat := bottom_pattern_of_cap_agreement hbot hagree
  by_cases hact : ∃ hj : N ≤ j, st.gate ≠ ⊥ ∧ st.v (R.capC hj) ≠ ⊥
  · obtain ⟨hj, hg, hc⟩ := hact
    have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
    have hA₀ := Admissible.active R hst hj hg hc
    have hrel₀ := hst.relation hj hg hc
    have hA₁ : R.Active (R.lowC hj v₁) :=
      ⟨R.lowC_respects hj hv₁, fun h => hc ((hpat _).mp h),
        fun i h => hA₀.ref_pos i ((hpat _).mp h), fun a ha => (hpat _).mpr (hA₀.face_bot a ha)⟩
    have hVγ : (fun d => min (R.lowC hj v₁ d) γ) = fun d => min (R.lowC hj st.v d) γ :=
      funext fun d => hagree _
    have hcutγ : min (R.cut (R.lowC hj v₁)) γ = min (R.cut (R.lowC hj st.v)) γ := by
      rw [← R.cut_min hγN, ← R.cut_min hγN, hVγ]
    have hselγ : ∀ e, min (R.sel (R.lowC hj v₁) e) γ = min (R.sel (R.lowC hj st.v) e) γ := by
      intro e
      rw [← R.sel_min hγN, ← R.sel_min hγN, hVγ]
    have hcutvis : SelfVis N (R.cut (R.lowC hj v₁)) :=
      R.selfVis_cut (Active.selfVis_cap R hA₁)
    by_cases hβ : R.cut (R.lowC hj v₁) ≤ γ
    · -- the cut is at most the cap: extend from the old ambient at `γ`
      obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ hγP hcompat
      refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
        R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface ?_, rfl, hcap,
        R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
      intro hj' _ _ d
      change min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1
      have hβ' : R.cut (R.lowC hj v₁) = min (R.cut (R.lowC hj st.v)) γ := by
        rw [← hcutγ, min_eq_left hβ]
      calc min (u₁ d) (R.cut (R.lowC hj v₁))
          = min (min (u₁ d) γ) (R.cut (R.lowC hj v₁)) := by rw [min_assoc, min_eq_right hβ]
        _ = min (min (st.u d) γ) (R.cut (R.lowC hj v₁)) := by rw [hcap d]
        _ = min (st.u d) (R.cut (R.lowC hj v₁)) := by rw [min_assoc, min_eq_right hβ]
        _ = min (min (st.u d) (R.cut (R.lowC hj st.v))) γ := by rw [hβ', min_assoc]
        _ = min (R.sel (R.lowC hj st.v) d.1) γ := by rw [hrel₀ d]
        _ = min (R.sel (R.lowC hj v₁) d.1) γ := (hselγ d.1).symm
        _ = R.sel (R.lowC hj v₁) d.1 := min_eq_left ((R.sel_le_cut _ d.1).trans hβ)
    · -- the cap is below the cut: extend from the lawful selector at the cut
      have hγβ : γ ≤ R.cut (R.lowC hj v₁) := (not_le.mp hβ).le
      obtain ⟨u₁, hu₁, hcap₁, hface₁⟩ := R.exists_installP
        (u := fun d => R.sel (R.lowC hj v₁) d.1) ((Active.sel_respects R hA₁).toBelow _) hv₁
        (R.selfVis_effP_of_N j hcutvis) (by
          intro a h
          change min (R.sel (R.lowC hj v₁) a.1) (R.cut (R.lowC hj v₁)) =
            min (v₁ (R.privFace a h)) (R.cut (R.lowC hj v₁))
          rw [Active.sel_face R hA₁ a, R.lowC_face, min_assoc, min_self])
      have hrel₁ : ∀ d, min (u₁ d) (R.cut (R.lowC hj v₁)) = R.sel (R.lowC hj v₁) d.1 := by
        intro d
        rw [hcap₁ d]
        exact min_eq_left (R.sel_le_cut _ d.1)
      have hcap : ∀ d, min (u₁ d) γ = min (st.u d) γ := by
        intro d
        calc min (u₁ d) γ
            = min (min (u₁ d) (R.cut (R.lowC hj v₁))) γ := by
              rw [min_assoc, min_eq_right hγβ]
          _ = min (R.sel (R.lowC hj v₁) d.1) γ := by rw [hrel₁ d]
          _ = min (R.sel (R.lowC hj st.v) d.1) γ := hselγ d.1
          _ = min (min (st.u d) (R.cut (R.lowC hj st.v))) γ := by rw [hrel₀ d]
          _ = min (st.u d) (min (R.cut (R.lowC hj v₁)) γ) := by rw [min_assoc, hcutγ]
          _ = min (st.u d) γ := by rw [min_eq_right hγβ]
      refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
        R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface₁ ?_, rfl, hcap,
        R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
      intro _ _ _ d
      exact hrel₁ d
  · -- inactive: plain matching-face bountifulness; the relation stays vacuous
    obtain ⟨u₁, hu₁, hcap, hface⟩ := R.exists_installP hst.u_respects hv₁ hγP hcompat
    refine ⟨⟨u₁, v₁, st.gate, st.shadowP, st.shadowC⟩,
      R.admissible_persist hst hbot hu₁ hv₁ hcap hagree hface ?_, rfl, hcap,
      R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩
    intro hj hg hc
    exact absurd ⟨hj, hg, fun h => hc ((hpat _).mpr h)⟩ hact

/-! ## The request-prescribed fibre (notes32 §6) -/

/-- **The clipped request state**: a lawful request prescription agreeing with the current one
below a positive permissible cap, together with a lawful private section carrying the prescribed
face and agreeing with the current one below the cap, give an admissible state after clipping the
private coordinates of grade at least `N` at the cap; the clipped section retains the private cap
vector. -/
theorem admissible_clip {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ)
    (hbot : γ ≠ ⊥) {v₀ : C.scheme.below (effC J j) → ExtOrd}
    (hv₀ : RespectsSemanticsBelow C.rows (effC J j) v₀) (hcap₀ : ∀ d, min (v₀ d) γ = min (st.v d) γ)
    (hface₀ : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      u₁ (R.reqFace a h) = v₀ (R.privFace a h)) :
    R.Admissible ⟨u₁, clip (N := N) γ v₀, st.gate, st.shadowP, st.shadowC⟩ ∧
      ∀ d, min (clip (N := N) γ v₀ d) γ = min (st.v d) γ := by
  have hclip : ∀ d, min (clip (N := N) γ v₀ d) γ = min (st.v d) γ := fun d => by
    rw [clip_agree, hcap₀ d]
  refine ⟨R.admissible_persist hst hbot hu₁ (clip_respects hγ hv₀) hagree hclip
    (fun a h => by rw [hface₀ a h, R.clip_face]) ?_, hclip⟩
  intro hj hg hc d
  have hγN : SelfVis N γ := R.selfVis_N_of_effC hj hγ
  have hcap' : R.lowC hj (clip (N := N) γ v₀) R.capL = min (R.lowC hj v₀ R.capL) γ :=
    R.clip_cap hj γ v₀
  have href' : ∀ i, R.lowC hj (clip (N := N) γ v₀) (R.lowRef i) = R.lowC hj v₀ (R.lowRef i) :=
    R.clip_ref hj γ v₀
  have hcut₁ : R.cut (R.lowC hj (clip (N := N) γ v₀)) = min (R.cut (R.lowC hj v₀)) γ :=
    R.cut_clip hcap' href'
  have hsel₁ : R.sel (R.lowC hj (clip (N := N) γ v₀)) d.1 =
      min (R.sel (R.lowC hj v₀) d.1) γ :=
    R.sel_clip hcap' href' d.1
  have hV₀γ : (fun e => min (R.lowC hj v₀ e) γ) = fun e => min (R.lowC hj st.v e) γ :=
    funext fun e => hcap₀ _
  have hcutγ : min (R.cut (R.lowC hj v₀)) γ = min (R.cut (R.lowC hj st.v)) γ := by
    rw [← R.cut_min hγN, ← R.cut_min hγN, hV₀γ]
  have hselγ : min (R.sel (R.lowC hj v₀) d.1) γ = min (R.sel (R.lowC hj st.v) d.1) γ := by
    rw [← R.sel_min hγN, ← R.sel_min hγN, hV₀γ]
  have hc₀ : st.v (R.capC hj) ≠ ⊥ := by
    intro h
    apply hc
    change R.lowC hj (clip (N := N) γ v₀) R.capL = ⊥
    rw [hcap']
    change min (v₀ (R.capC hj)) γ = ⊥
    rw [hcap₀, h, min_bot_left]
  have hrel₀ := hst.relation hj hg hc₀ d
  calc min (u₁ d) (R.cut (R.lowC hj (clip (N := N) γ v₀)))
      = min (min (u₁ d) γ) (R.cut (R.lowC hj v₀)) := by
        rw [hcut₁, min_comm (R.cut _) γ, ← min_assoc]
    _ = min (min (st.u d) γ) (R.cut (R.lowC hj v₀)) := by rw [hagree d]
    _ = min (st.u d) (min (R.cut (R.lowC hj st.v)) γ) := by
        rw [min_assoc, min_comm γ, hcutγ]
    _ = min (R.sel (R.lowC hj st.v) d.1) γ := by rw [← min_assoc, hrel₀]
    _ = R.sel (R.lowC hj (clip (N := N) γ v₀)) d.1 := by rw [hsel₁, hselγ]

/-- **The request fibre**: a lawful request prescription `u₁` agreeing with the current request
section below a permissible cap `γ` lifts to an admissible state retaining `u₁` literally, the
whole private cap vector `v ∧ γ`, the entire common face, the cap receipts — and, at a positive
cap, the gate and every shadow literally.  Old `C`-bountifulness installs the face; clipping the
coordinates of grade at least `N` at `γ` restores the relation. -/
theorem exists_request_lift {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    {u₁ : P.scheme.below (effP nP j) → ExtOrd} (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁)
    {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ st₁.u = u₁ ∧ (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧
      R.CapReceipts γ st st₁ ∧
      (γ ≠ ⊥ → st₁.gate = st.gate ∧ st₁.shadowP = st.shadowP ∧ st₁.shadowC = st.shadowC) := by
  have hcompat : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
      min (st.v (R.privFace a h)) γ = min (u₁ (R.reqFace a h)) γ := by
    intro a h
    rw [← hst.face a h]
    exact (hagree _).symm
  obtain ⟨v₀, hv₀, hcap₀, hface₀⟩ := R.exists_installC hst.v_respects hu₁ hγ hcompat
  by_cases hbot : γ = ⊥
  · subst hbot
    exact ⟨R.offState st u₁ v₀, R.admissible_off hst hu₁ hv₀ hface₀, rfl, hcap₀,
      R.capReceipts_bot _ _, fun h => absurd rfl h⟩
  obtain ⟨hadm, hclip⟩ := R.admissible_clip hst hu₁ hγ hagree hbot hv₀ hcap₀ hface₀
  exact ⟨⟨u₁, clip (N := N) γ v₀, st.gate, st.shadowP, st.shadowC⟩, hadm, rfl, hclip,
    R.capReceipts_of_eq γ rfl rfl rfl, fun _ => ⟨rfl, rfl, rfl⟩⟩

/-! ## The actual state -/

/-- The actual pair — the donor on the request scheme and the actual private labelling — with
the gate on and the shadows the `1`-visible roundings of the actual values, at any cutoff. -/
noncomputable def actualState (j : ℕ) : R.State j where
  u d := R.p d.1
  v d := R.vact d.1
  gate := ⊤
  shadowP d := extVisibilityReplace (R.p d) 1 1
  shadowC d := extVisibilityReplace (R.vact d) 1 1

/-- The actual pair is admissible with a positive gate (notes32 §8, first step): it matches on
the face and satisfies the relation by `sel_actual`. -/
theorem actual_admissible (j : ℕ) : R.Admissible (R.actualState j) where
  u_respects := R.p_respects.toBelow _
  v_respects := R.vact_respects.toBelow _
  face a _ := (R.face_actual a).symm
  gate_vis := TopSupport.selfVis_top_ext 1
  shadowP_vis _ := TopSupport.selfVis_evr_self 1 _
  shadowC_vis _ := TopSupport.selfVis_evr_self 1 _
  shadowP_iff _ := not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff _ := not_congr (evr_eq_bot_iff 1 1)
  support _ _ := ⟨fun i => by
    change extVisibilityReplace (R.vact (R.ref i)) 1 1 ≠ ⊥
    rw [R.vact_ref, ne_eq, evr_eq_bot_iff]
    exact ofOrd_ne_bot _, fun _ => not_congr (evr_eq_bot_iff 1 1)⟩
  relation _ _ _ d := by
    change min (R.p d.1) (R.cut R.vactL) = R.sel R.vactL d.1
    exact (R.sel_actual d.1).symm

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CappedDonorContext
section _Consolidated_009

/-! # The receiving input from an actual model (notes32 §1, the adapter)

The capped-donor reference data `CappedDonor.Ref` — hence the receiving-input family and both
fibres of `Knight/CappedDonorReceiving.lean` — **obtained from an actual model**: a model `R`,
a realized root tuple `t` of type `p`, and a lawful stage-`α` donor `q`, a coface of `p` (the
request scheme on `A + x` with the actual tuple's type on `A`).

* The **requests** are the block and offset of every proper donor label (`donorRequests`,
  `mem_donorRequests`); their blocks are non-successors below the stage (`donorRequests_ok`).
  The block list `blocks q` may be empty: no representative is then required.
* The **private context** is the reference context with the endpoint margin
  (`exists_referenceContext_margin`, floor `n + 1`), of arity `J = C.m ≥ N`; its cap is the
  full-scope grade-`N` controller `FullController` dominating the reference cap, so the
  acquisition face is the whole context here (`C₀ = univ`).
* The **common face** is literal: the root type is the restriction of the context along the
  projection (the model's consistency clause) and of the donor along the initial segment (the
  coface condition), so `commonFace` / `commonFace_respects` supply the identification and its
  lawfulness transport **at every grade** (`commonFace_grade`, `commonFace_val_congr`), and the
  labels agree on the face (`face_actual`) by `StageType.label_castCell`.  The root arity is
  arbitrary: `KA = n`, with `n = 0` the empty root (the empty face is visible).

`exists_ref` packages all of this: the reference data exists with the donor as `p`, the actual
context labelling as `vact` and the controller as `cap`.  The only model clauses used are those
of the existing reference-context construction (Uniformity, High-Grade Dominance) and
consistency; the margin is supplied by the same High-Grade Dominance step with a larger finite
bound, so no branch is left unsupplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower StageType KnightRealization Value ExtOrd AmalgamationPlan CellScheme.restrictFace

namespace CappedDonor

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}

/-! ## The requests of a donor -/

/-- The block request of a proper label: its block and offset. -/
noncomputable def properRequest : ExtOrd → Option BlockRequest
  | some (some β) => some ⟨limitPart β, finitePart β⟩
  | _ => none

theorem properRequest_ofOrd (β : Ordinal.{0}) :
    properRequest (ofOrd β) = some ⟨limitPart β, finitePart β⟩ := rfl

theorem properRequest_eq_some {x : ExtOrd} {r : BlockRequest} (h : properRequest x = some r) :
    ∃ β : Ordinal.{0}, x = ofOrd β ∧ r = ⟨limitPart β, finitePart β⟩ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact nomatch h
  · exact nomatch h
  · rw [properRequest_ofOrd] at h
    exact ⟨β, rfl, (Option.some.inj h).symm⟩

/-- The requests of a donor: the block and offset of each proper label. -/
noncomputable def donorRequests (q : S α.1 (n + 1)) : List BlockRequest :=
  (List.finRange q.scheme.scheme.card).filterMap fun d => properRequest (q.label d)

theorem mem_donorRequests {q : S α.1 (n + 1)} {r : BlockRequest} :
    r ∈ donorRequests q ↔ ∃ (d : Cell q.scheme.scheme) (β : Ordinal.{0}),
      q.label d = ofOrd β ∧ r = ⟨limitPart β, finitePart β⟩ := by
  unfold donorRequests
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨d, -, hd⟩
    obtain ⟨β, hβ, hr⟩ := properRequest_eq_some hd
    exact ⟨d, β, hβ, hr⟩
  · rintro ⟨d, β, hβ, rfl⟩
    exact ⟨d, List.mem_finRange d, by rw [hβ, properRequest_ofOrd]⟩

/-- The limit part of an ordinal is a non-successor (ported from the reviewer's private lemma in
`FiniteBlockBridge`, with attribution). -/
theorem isNonSuccessor_limitPart (δ : Ordinal.{0}) : IsNonSuccessor (limitPart δ) := by
  by_cases h0 : limitPart δ = 0
  · exact Or.inl h0
  · refine Or.inr ?_
    rw [Order.isSuccLimit_iff]
    refine ⟨by simpa using h0, (Ordinal.isSuccPrelimit_iff_omega0_dvd).2 ?_⟩
    exact ⟨δ / Ordinal.omega0, rfl⟩

/-- The requested blocks are non-successors below the stage. -/
theorem donorRequests_ok (q : S α.1 (n + 1)) :
    ∀ r ∈ donorRequests q, IsNonSuccessor r.block ∧ r.block < α.1 := by
  intro r hr
  obtain ⟨d, β, hβ, rfl⟩ := mem_donorRequests.mp hr
  refine ⟨isNonSuccessor_limitPart β, ?_⟩
  rcases q.label_bound d with h | h
  · rw [hβ, ofOrd_lt_ofOrd] at h
    exact (limitPart_le β).trans_lt h
  · rw [hβ] at h
    exact absurd h (ofOrd_ne_top β)

open Classical in
/-- The blocks of a request list. -/
noncomputable def blocksOf (reqs : List BlockRequest) : Finset Ordinal.{0} :=
  reqs.toFinset.image BlockRequest.block

open Classical in
theorem mem_blocksOf {reqs : List BlockRequest} {μ : Ordinal.{0}} :
    μ ∈ blocksOf reqs ↔ ∃ r ∈ reqs, r.block = μ := by
  unfold blocksOf
  simp only [Finset.mem_image, List.mem_toFinset]

/-- The requested blocks of a donor. -/
noncomputable def blocks (q : S α.1 (n + 1)) : Finset Ordinal.{0} := blocksOf (donorRequests q)

theorem mem_blocks {q : S α.1 (n + 1)} {μ : Ordinal.{0}} :
    μ ∈ blocks q ↔ ∃ r ∈ donorRequests q, r.block = μ := mem_blocksOf

/-- The comparison-only block-zero request (audit18 §5): block `0`, requested offset `0`; the
actual offset of its representative is observed by the context construction. -/
def zeroRequest : BlockRequest := ⟨0, 0⟩

/-- Block zero is a non-successor below every limit stage. -/
theorem zeroRequest_ok : Value.IsNonSuccessor zeroRequest.block ∧ zeroRequest.block < α.1 :=
  ⟨Or.inl rfl, by
    rcases eq_or_ne α.1 0 with h | h
    · exact absurd (by rw [h, ← Ordinal.bot_eq_zero]; exact isMin_bot) α.2.not_isMin
    · exact pos_iff_ne_zero.mpr h⟩

/-! ## The reference data from the model -/

/-- **The receiving input from a reference context**: over a realized root tuple `t` of type `p`
(any arity, the empty root included), a lawful donor `q`, a coface of `p`, and a reference
context with the endpoint margin for a request list containing the donor's requests, there are a
full-scope grade-`N` controller and capped-donor reference data over the blocks of the list whose
donor is `q`, whose actual private labelling is the context's, and whose cap is the controller.
Extra requests are
**comparison-only references**: representatives acquired and their offsets observed before the
threshold is chosen.  This form exports the geometric receipts of the construction: the block map
is the block itself (`μ = Subtype.val`), the faces, representatives and offsets are the context's,
and the face identification is the literal common face `commonFace`. -/
theorem ref_of_referenceContext' (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) (q : S α.1 (n + 1)) (hq : IsCoface p q) {reqs : List BlockRequest}
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) (C : ReferenceContext R t reqs)
    (hNmin : n + 1 < C.N) (hcap_pos : ⊥ < C.p₀.label C.capBase)
    (hmargin : ∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) :
    ∃ (F : C.FullController) (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj ∧ Rf.A = Finset.univ.image Fin.castSuccEmb ∧
      Rf.μ = Subtype.val ∧ Rf.C₀ = Finset.univ ∧ Rf.ref = (fun i => C.repBase i.1) ∧
      Rf.off = (fun i => C.repOff i.1) ∧
      ∃ (hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan)
        (hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme)
        (hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan)
        (hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme),
        HEq Rf.face (commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n) := by
  classical
  obtain ⟨F⟩ := C.exists_fullController
  -- the consistency clause: the root type is the restriction of the context along the projection
  have hcons : typeMap C.proj C.p₀ = some p := by
    have h := hM.consistent C.ctx C.p₀ C.proj C.eval_ctx
    rw [C.proj_ctx, hp, knightTower_pull] at h
    exact h.symm
  have hvC : Finset.univ.image C.proj ∈ C.p₀.scheme.scheme.plan :=
    (typeMap_isSome_iff _ _).mp (by rw [hcons]; rfl)
  have hC' : C.p₀.restrictFace C.proj hvC = p := by
    have h := hcons
    rw [typeMap_eq_some _ _ hvC, Option.some.injEq] at h
    exact h
  -- the coface condition: the root type is the restriction of the donor along the initial face
  have hvP : Finset.univ.image Fin.castSuccEmb ∈ q.scheme.scheme.plan := hq.extendsDomain.visible
  have hP' : q.restrictFace Fin.castSuccEmb hvP = p := by
    have h : typeMap Fin.castSuccEmb q = some p := hq
    rw [typeMap_eq_some _ _ hvP, Option.some.injEq] at h
    exact h
  have hP : q.scheme.restrictFace Fin.castSuccEmb hvP = p.scheme := congrArg StageType.scheme hP'
  have hC : C.p₀.scheme.restrictFace C.proj hvC = p.scheme := congrArg StageType.scheme hC'
  -- the controller's grade is at most the context arity
  have hNm : C.N ≤ C.m := by
    have h := C.p₀.scheme.scheme.grade_le_card_scope F.cell
    rw [show C.p₀.scheme.scheme.grade F.cell = C.N from congrArg Prod.snd F.index,
      show C.p₀.scheme.scheme.scope F.cell = Finset.univ from congrArg Prod.fst F.index,
      Finset.card_univ, Fintype.card_fin] at h
    exact h
  -- each block is the block of a request
  have hblk : ∀ i : ↥(blocksOf reqs), ∃ r ∈ reqs, r.block = i.1 := fun i =>
    mem_blocksOf.mp i.2
  refine ⟨F, {
    arity_lt := hNmin
    N_le := hNm
    μ := Subtype.val
    μ_limit := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      rw [← hrb]
      exact limitPart_eq_self_of_isNonSuccessor (hreqs r hr).1
    μ_inj := Subtype.val_injective
    ref := fun i => C.repBase i.1
    off := fun i => C.repOff i.1
    off_lt := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := C.rep_off_lt r hr
      rwa [hrb] at h
    C₀ := Finset.univ
    cap := F.cell
    cap_cell := F.index
    ref_scope := fun _ => Finset.subset_univ _
    vact := C.p₀.label
    vact_respects := C.p₀.respects
    vact_ref := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := C.rep_label r hr
      rwa [hrb] at h
    cap_pos := hcap_pos.trans_le F.dominates
    margin := fun i => by
      obtain ⟨r, hr, hrb⟩ := hblk i
      have h := hmargin r hr
      rw [hrb] at h
      exact h.trans_le F.dominates
    p := q.label
    p_respects := q.respects
    p_code := fun d hb ht => by
      rcases ExtOrd.cases (q.label d) with h | h | ⟨β, hβ⟩
      · exact absurd h hb
      · exact absurd h ht
      have hr : (⟨limitPart β, finitePart β⟩ : BlockRequest) ∈ reqs :=
        hsub _ (mem_donorRequests.mpr ⟨d, β, hβ, rfl⟩)
      refine ⟨⟨limitPart β, mem_blocksOf.mpr ⟨_, hr, rfl⟩⟩, finitePart β, C.offset_lt _ hr, ?_⟩
      rw [hβ]
      exact congrArg ofOrd (decomposition β).symm
    A := Finset.univ.image Fin.castSuccEmb
    A' := Finset.univ.image C.proj
    KA := n
    A_mem := hvP
    A'_mem := hvC
    KA_le_card := by
      rw [Finset.card_image_of_injective _ Fin.castSuccEmb.injective, Finset.card_univ,
        Fintype.card_fin]
    KA_le_card' := by
      rw [Finset.card_image_of_injective _ C.proj.injective, Finset.card_univ, Fintype.card_fin]
    A'_sub := Finset.subset_univ _
    face := commonFace Fin.castSuccEmb hvP hP C.proj hvC hC n
    face_grade := commonFace_grade Fin.castSuccEmb hvP hP C.proj hvC hC n
    face_actual := fun a => by
      rw [commonFace_val]
      exact (StageType.label_castCell hC'.symm _).trans ((StageType.label_castCell hP' _).trans
        (congrArg q.label (toCell_belowEquiv_symm_val _ _ _ _ a)))
    face_respects := fun k hk r => by
      refine (commonFace_respects Fin.castSuccEmb hvP hP C.proj hvC hC k r).trans ?_
      refine Iff.of_eq (congrArg (RespectsSemanticsBelow q.scheme.rows _) (funext fun a => ?_))
      congr 1
      apply Subtype.ext
      exact commonFace_val_congr Fin.castSuccEmb hvP hP C.proj hvC hC k a _ rfl }, rfl, rfl, rfl,
    rfl, rfl, rfl, rfl, rfl, rfl, rfl, hvP, hP, hvC, hC, HEq.rfl⟩

/-- **The receiving input from a reference context** (the geometric receipts of
`ref_of_referenceContext'` dropped). -/
theorem ref_of_referenceContext (hM : R.IsModel) (p : S α.1 n)
    (hp : R.eval t = some p) (q : S α.1 (n + 1)) (hq : IsCoface p q) {reqs : List BlockRequest}
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) (C : ReferenceContext R t reqs)
    (hNmin : n + 1 < C.N) (hcap_pos : ⊥ < C.p₀.label C.capBase)
    (hmargin : ∀ r ∈ reqs, ofOrd (r.block + C.N) < C.p₀.label C.capBase) :
    ∃ (F : C.FullController) (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      Rf.A' = Finset.univ.image C.proj := by
  obtain ⟨F, Rf, h1, h2, h3, h4, h5, -⟩ :=
    ref_of_referenceContext' hM p hp q hq hreqs hsub C hNmin hcap_pos hmargin
  exact ⟨F, Rf, h1, h2, h3, h4, h5⟩

/-- **The receiving input exists in every model, for any request list containing the donor's
requests** (the reference context with the margin, then `ref_of_referenceContext`). -/
theorem exists_ref_of_reqs (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) (reqs : List BlockRequest)
    (hreqs : ∀ r ∈ reqs, Value.IsNonSuccessor r.block ∧ r.block < α.1)
    (hsub : ∀ r ∈ donorRequests q, r ∈ reqs) :
    ∃ (C : ReferenceContext R t reqs) (F : C.FullController)
      (Rf : Ref ↥(blocksOf reqs) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n := by
  obtain ⟨C, hNmin, hcap_pos, hmargin⟩ :=
    exists_referenceContext_margin hM p hp reqs hreqs (n + 1)
  obtain ⟨F, Rf, h1, h2, h3, h4, -⟩ :=
    ref_of_referenceContext hM p hp q hq hreqs hsub C hNmin hcap_pos hmargin
  exact ⟨C, F, Rf, h1, h2, h3, h4⟩

/-- **The receiving input exists in every model** (the donor's own requests). -/
theorem exists_ref (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (C : ReferenceContext R t (donorRequests q)) (F : C.FullController)
      (Rf : Ref ↥(blocks q) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n :=
  exists_ref_of_reqs hM p hp q hq (donorRequests q) (donorRequests_ok q) fun _ h => h

/-- **The comparison-only reference** (audit18 §5): with the block-zero request added, the
reference data always has a block (`0`), so the actual cut is positive — with no proper donor
block, `cut vact = N` instead of bottom.  The order of choices is the context construction's:
acquire the representative, observe its offset, choose the threshold above it, request the
controller.  This changes the chosen reference data; it does not make the empty maximum
positive. -/
theorem exists_ref_zero (hM : R.IsModel) (p : S α.1 n) (hp : R.eval t = some p)
    (q : S α.1 (n + 1)) (hq : IsCoface p q) :
    ∃ (C : ReferenceContext R t (zeroRequest :: donorRequests q)) (F : C.FullController)
      (Rf : Ref ↥(blocksOf (zeroRequest :: donorRequests q)) n C.N C.m q.scheme C.p₀.scheme),
      Rf.p = q.label ∧ Rf.vact = C.p₀.label ∧ Rf.cap = F.cell ∧ Rf.KA = n ∧
      (0 : Ordinal.{0}) ∈ blocksOf (zeroRequest :: donorRequests q) ∧ ⊥ < Rf.cut Rf.vactL := by
  obtain ⟨C, F, Rf, hp', hv, hc, hKA⟩ := exists_ref_of_reqs hM p hp q hq
    (zeroRequest :: donorRequests q) (by
      intro r hr
      rcases List.mem_cons.mp hr with rfl | hr
      · exact zeroRequest_ok
      · exact donorRequests_ok q r hr)
    (fun r hr => List.mem_cons_of_mem _ hr)
  have h0 : (0 : Ordinal.{0}) ∈ blocksOf (zeroRequest :: donorRequests q) :=
    mem_blocksOf.mpr ⟨zeroRequest, List.mem_cons_self, rfl⟩
  refine ⟨C, F, Rf, hp', hv, hc, hKA, h0, ?_⟩
  rw [Rf.cut_actual]
  exact (bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)).trans_le
    (Finset.le_sup (f := fun i : ↥(blocksOf (zeroRequest :: donorRequests q)) =>
      ofOrd (Rf.μ i + C.N)) (Finset.mem_univ ⟨0, h0⟩))

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.CappedDonorFields
section _Consolidated_010

/-! # The complete field vector of the receiving family (the compiler-facing adapter)

The receiving-input family of `Knight/CappedDonorReceiving.lean` read as **one fixed field
inventory** with numerical and persistent components, the cross-grade restriction of states, and
the non-top readback of notes32 §8.

**Field inventory** (`Field`): one field per request cell (`req`), one per private cell
(`priv`), and the gate.  Each field has a grade (`Field.grade`): the cell's grade, and `1` for
the gate.  A field is *present* at cutoff `j` when its grade is at most `j`
(`present_req_iff`, `present_priv_iff`: the request and private lower sets `effP`, `effC` are
exactly the present cells).  A state at cutoff `j` has

* a **numerical value** at every present field (`State.numeric`), and
* a **persistent value** at every field, present or future (`State.persistent`): the gate itself
  and the numerical `1`-visible shadows.

For an admissible state the numerical value of a present field is self-visible at the field's
grade (`numeric_selfVis`), every persistent value is `1`-visible (`persistent_selfVis`), and the
persistent value of a present field carries exactly the field's numerical support
(`persistent_ne_bot_iff`).  The cap receipts of both fibres are receipts for **every** persistent
field, present or not (`capReceipts_iff`).

**Restriction across grades** (`restrict`): lowering the cutoff drops the numerical fields above
it and retains every persistent field; admissibility is preserved (`Admissible.restrict`) — the
face, the guard and the relation are forgotten only where their fields disappear — and the
persistent vector is unchanged (`restrict_persistent`), the numerical vector is the restriction
(`restrict_numeric`); restriction is coherent (`restrict_restrict`, `restrict_self`).

**Non-top readback** (notes32 §8, the receiving half): in any admissible state at a cutoff where
the cap is present, with a positive gate and with the actual cap and reference values, every
request field with a non-top donor label reads back the donor label literally, every donor-top
field reads at least the actual cut, and every donor-bottom field is bottom
(`nonTop_readback`).  The cut is `cut_actual`, the maximum of the reference-block endpoints —
not the private cap — so this is proper-cut correctness at the block endpoints; with no proper
block the cut is bottom and bottom-label correctness comes from the support guard alone, not from
cancellation at a positive cut.  The existence of a physical probe realizing such a state is a
separate obligation, not asserted here.

**Where the numerical relation first activates.**  Every request field has grade below `N`, so
the request vector is complete at cutoff `N - 1`, before the cap is numerically present; at the
step `N - 1 → N` only the private fields of grade `N` are added.  The cross-grade completion
property at that step is not derived here from the two same-grade fibres.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

/-! ## The field inventory -/

/-- The field inventory: request fields, private fields, and the gate. -/
inductive Field {nP J : ℕ} (P : SemScheme (nP + 1)) (C : SemScheme J)
  | req (d : Cell P.scheme)
  | priv (d : Cell C.scheme)
  | gate

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-- The grade of a field: the cell's grade, and `1` for the gate. -/
def Field.grade : Field P C → ℕ
  | .req d => P.scheme.grade d
  | .priv d => C.scheme.grade d
  | .gate => 1

/-- A request cell is present at cutoff `j` exactly when its grade is at most `j`. -/
theorem present_req_iff (j : ℕ) (d : Cell P.scheme) :
    GradedLe (P.scheme.cell d) (effP nP j) ↔ P.scheme.grade d ≤ j :=
  ⟨fun h => h.2.trans (min_le_left _ _),
    fun h => ⟨Finset.subset_univ _, le_min h (Ref.gradeP_le d)⟩⟩

/-- A private cell is present at cutoff `j` exactly when its grade is at most `j`. -/
theorem present_priv_iff (j : ℕ) (d : Cell C.scheme) :
    GradedLe (C.scheme.cell d) (effC J j) ↔ C.scheme.grade d ≤ j :=
  ⟨fun h => h.2.trans (min_le_left _ _), fun h => ⟨Finset.subset_univ _, le_min h (gradeC_le d)⟩⟩

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-- The numerical value of a present field. -/
def State.numeric {j : ℕ} (st : R.State j) : (f : Field P C) → f.grade ≤ j → ExtOrd
  | .req d, h => st.u ⟨d, (present_req_iff j d).mpr h⟩
  | .priv d, h => st.v ⟨d, (present_priv_iff j d).mpr h⟩
  | .gate, _ => st.gate

/-- The persistent value of every field: the gate and the numerical shadows. -/
def State.persistent {j : ℕ} (st : R.State j) : Field P C → ExtOrd
  | .req d => st.shadowP d
  | .priv d => st.shadowC d
  | .gate => st.gate

/-- Numerical values are self-visible at their field's grade. -/
theorem Admissible.numeric_selfVis {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) (h : f.grade ≤ j) : SelfVis f.grade (st.numeric f h) := by
  cases f with
  | req d => exact (hst.u_respects.orderly ⟨d, (present_req_iff j d).mpr h⟩).symm
  | priv d => exact (hst.v_respects.orderly ⟨d, (present_priv_iff j d).mpr h⟩).symm
  | gate => exact hst.gate_vis

/-- Persistent values are `1`-visible. -/
theorem Admissible.persistent_selfVis {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) : SelfVis 1 (st.persistent f) := by
  cases f with
  | req d => exact hst.shadowP_vis d
  | priv d => exact hst.shadowC_vis d
  | gate => exact hst.gate_vis

/-- The persistent value of a present field carries exactly its numerical support. -/
theorem Admissible.persistent_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (f : Field P C) (h : f.grade ≤ j) : st.persistent f ≠ ⊥ ↔ st.numeric f h ≠ ⊥ := by
  cases f with
  | req d => exact hst.shadowP_iff ⟨d, (present_req_iff j d).mpr h⟩
  | priv d => exact hst.shadowC_iff ⟨d, (present_priv_iff j d).mpr h⟩
  | gate => exact Iff.rfl

/-- The cap receipts are receipts for every persistent field, present or future. -/
theorem capReceipts_iff {j : ℕ} (γ : ExtOrd) (st st₁ : R.State j) :
    R.CapReceipts γ st st₁ ↔
      ∀ f : Field P C, min (st₁.persistent f) γ = min (st.persistent f) γ := by
  constructor
  · rintro ⟨hg, hP, hC⟩ f
    cases f with
    | req d => exact hP d
    | priv d => exact hC d
    | gate => exact hg
  · intro h
    exact ⟨h .gate, fun d => h (.req d), fun d => h (.priv d)⟩

/-! ## Restriction across grades -/

theorem effP_mono {j' j : ℕ} (h : j' ≤ j) : GradedLe (effP nP j') (effP nP j) :=
  ⟨Finset.Subset.refl _, min_le_min_right _ h⟩

theorem effC_mono {j' j : ℕ} (h : j' ≤ j) : GradedLe (effC J j') (effC J j) :=
  ⟨Finset.Subset.refl _, min_le_min_right _ h⟩

/-- **Restriction to a lower cutoff**: the numerical fields above the cutoff are dropped, every
persistent field is retained. -/
def restrict {j' j : ℕ} (h : j' ≤ j) (st : R.State j) : R.State j' where
  u d := st.u (CellScheme.below.mono (effP_mono h) d)
  v d := st.v (CellScheme.below.mono (effC_mono h) d)
  gate := st.gate
  shadowP := st.shadowP
  shadowC := st.shadowC

theorem restrict_persistent {j' j : ℕ} (h : j' ≤ j) (st : R.State j) :
    (restrict h st).persistent = st.persistent := by
  funext f
  cases f <;> rfl

theorem restrict_numeric {j' j : ℕ} (h : j' ≤ j) (st : R.State j) (f : Field P C)
    (hf : f.grade ≤ j') : (restrict h st).numeric f hf = st.numeric f (hf.trans h) := by
  cases f <;> rfl

theorem restrict_self {j : ℕ} (st : R.State j) : restrict le_rfl st = st := rfl

theorem restrict_restrict {j'' j' j : ℕ} (h' : j'' ≤ j') (h : j' ≤ j) (st : R.State j) :
    restrict h' (restrict h st) = restrict (h'.trans h) st := rfl

/-- **Admissibility is preserved by restriction**: the face, the support guard and the relation
are inherited wherever their fields remain present. -/
theorem Admissible.restrict {j' j : ℕ} (h : j' ≤ j) {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (restrict h st) where
  u_respects := hst.u_respects.mono (effP_mono h)
  v_respects := hst.v_respects.mono (effC_mono h)
  face a ha := hst.face a (ha.trans h)
  gate_vis := hst.gate_vis
  shadowP_vis := hst.shadowP_vis
  shadowC_vis := hst.shadowC_vis
  shadowP_iff d := hst.shadowP_iff (CellScheme.below.mono (effP_mono h) d)
  shadowC_iff d := hst.shadowC_iff (CellScheme.below.mono (effC_mono h) d)
  support := hst.support
  relation hj hg hc d := hst.relation (hj.trans h) hg hc (CellScheme.below.mono (effP_mono h) d)

/-! ## The non-top readback (notes32 §8) -/

/-- The cut depends only on the cap and reference values. -/
theorem cut_congr {v₁ v₂ : R.Low → ExtOrd} (hcap : v₁ R.capL = v₂ R.capL)
    (href : ∀ i, v₁ (R.lowRef i) = v₂ (R.lowRef i)) : R.cut v₁ = R.cut v₂ := by
  unfold cut
  simp only [hcap, href]

/-- The selector depends only on the cap and reference values. -/
theorem sel_congr {v₁ v₂ : R.Low → ExtOrd} (hcap : v₁ R.capL = v₂ R.capL)
    (href : ∀ i, v₁ (R.lowRef i) = v₂ (R.lowRef i)) (d : Cell P.scheme) :
    R.sel v₁ d = R.sel v₂ d := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, cut_congr hcap href, href]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, cut_congr hcap href]

/-- **The non-top readback**: an admissible state with the cap present, a positive gate, and the
actual cap and reference values reads every non-top donor label back literally, every donor-top
field at least at the actual cut, and every donor-bottom field as bottom.  The cut is the maximum
of the reference-block endpoints (`cut_actual`); donor-bottom correctness comes from the support
guard, which also covers the empty block list. -/
theorem nonTop_readback {j : ℕ} (hj : N ≤ j) {st : R.State j} (hst : R.Admissible st)
    (hg : st.gate ≠ ⊥) (hcap : st.v (R.capC hj) = R.vact R.cap)
    (href : ∀ i, st.v (CellScheme.below.mono (R.capLe hj) (R.lowRef i)) = R.vact (R.ref i)) :
    (∀ d : P.scheme.below (effP nP j), R.p d.1 ≠ ⊤ → st.u d = R.p d.1) ∧
      (∀ d : P.scheme.below (effP nP j), R.p d.1 = ⊤ → R.cut R.vactL ≤ st.u d) := by
  have hc : st.v (R.capC hj) ≠ ⊥ := by rw [hcap]; exact ne_bot_of_gt R.cap_pos
  have hrel := hst.relation hj hg hc
  have hcut : R.cut (R.lowC hj st.v) = R.cut R.vactL := cut_congr hcap href
  have hsel : ∀ d, R.sel (R.lowC hj st.v) d = R.sel R.vactL d := sel_congr hcap href
  -- the support guard: the request section has the donor's bottom pattern
  obtain ⟨-, hsupp⟩ := hst.support hg ((hst.shadowC_iff (R.capC hj)).mpr hc)
  have hpat : ∀ d : P.scheme.below (effP nP j), st.u d = ⊥ ↔ R.p d.1 = ⊥ := fun d =>
    not_iff_not.mp ((hst.shadowP_iff d).symm.trans (hsupp d.1))
  refine ⟨fun d ht => ?_, fun d ht => ?_⟩
  · by_cases hb : R.p d.1 = ⊥
    · rw [hb]; exact (hpat d).mpr hb
    · have hlt := R.p_lt_cut_actual ⟨hb, ht⟩
      have h := hrel d
      rw [hcut, hsel, R.sel_actual, min_eq_left hlt.le] at h
      rcases le_total (st.u d) (R.cut R.vactL) with hle | hle
      · rwa [min_eq_left hle] at h
      · rw [min_eq_right hle] at h
        exact absurd h hlt.ne'
  · have h := hrel d
    rw [hcut, hsel, R.sel_actual, ht, min_top_left] at h
    exact (min_eq_right_iff.mp h)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.CappedDonorSource
section _Consolidated_011

/-! # The synchronized source-profile family and its normalization (the source-family adapter)

The **source profiles** are the specialization of the receiving family of
`Knight/CappedDonorReceiving.lean` in which the two-component state is one field vector: the
persistent value of every *present* field is the `1`-visible rounding of its numerical value
(`Synchronized`), while the persistent values of *future* fields are retained as they are.  Such
a state is determined by its single source vector `State.sourceProfile` (numerical values at
present fields, persistent values at future fields): `persistent = R₁ ∘ sourceProfile`
(`Synchronized`, `synchronized_iff`).

This is a specialization of the source family only.  Arbitrary physical sections are **not**
required to satisfy it (a positive persistent shadow with a bottom numerical owner at an inactive
controller is a legitimate physical section but not a source profile); nothing here extracts a
source profile from a physical section, and no positive-continuability filtering is imposed.

* **Resynchronization** (`resync`): recompute the present persistent fields from the numerical
  values, retain the future ones.  It preserves admissibility (`Admissible.resync`) and makes any
  admissible state synchronized (`resync_synchronized`); when the numerical fields agree with a
  synchronized state below a permissible cap, the cap receipts of every persistent field survive
  resynchronization (`resync_capReceipts`).
* **Both same-grade fibres on source profiles** (`exists_private_lift_sync`,
  `exists_request_lift_sync`): the general fibres followed by resynchronization — the lifted
  state is admissible and synchronized, retains the prescription literally and the other section
  below the cap, and carries **complete cap receipts** for every persistent field, present or
  future.  At bottom cap the general fibres already resynchronize (`offState`).
* **Normalization preservation** (`mapState`, `Admissible.map`, `Synchronized.map`): applying a
  bottom-reflecting normalized witness `σ` with suppressor `gTop K`, `K` at least the grades
  currently present and at least `1` (the arity form `K ≥ J` is `Admissible.map_of_arity`), to
  every field —
  the shape of the incoming normalization maps (`FiniteOrbitEmbedding.interpolate`,
  `SourceBlockPadding.pad`; `Admissible.interpolate`, `Admissible.pad`) — preserves admissibility
  and synchronization.  The selector commutes with such maps (`cut_map`, `sel_map`), so the
  numerical relation is preserved exactly; supports are preserved because `σ` reflects bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The source profile and synchronization -/

/-- A present request cell as a present field. -/
def reqCell {j : ℕ} (d : Cell P.scheme) (h : P.scheme.grade d ≤ j) : P.scheme.below (effP nP j) :=
  ⟨d, (present_req_iff j d).mpr h⟩

/-- A present private cell as a present field. -/
def privCell {j : ℕ} (d : Cell C.scheme) (h : C.scheme.grade d ≤ j) : C.scheme.below (effC J j) :=
  ⟨d, (present_priv_iff j d).mpr h⟩

/-- The single source field vector: numerical values at present fields, persistent values at
future fields. -/
noncomputable def State.sourceProfile {j : ℕ} (st : R.State j) (f : Field P C) : ExtOrd :=
  if h : f.grade ≤ j then st.numeric f h else st.persistent f

theorem State.sourceProfile_of_present {j : ℕ} (st : R.State j) {f : Field P C}
    (h : f.grade ≤ j) : st.sourceProfile f = st.numeric f h := by
  unfold State.sourceProfile; rw [dite_eq_left h]

theorem State.sourceProfile_of_future {j : ℕ} (st : R.State j) {f : Field P C}
    (h : ¬ f.grade ≤ j) : st.sourceProfile f = st.persistent f := by
  unfold State.sourceProfile; rw [dite_eq_right h]

/-- **Synchronized**: every persistent value is the `1`-visible rounding of the source vector. -/
def Synchronized {j : ℕ} (st : R.State j) : Prop :=
  ∀ f : Field P C, st.persistent f = extVisibilityReplace (st.sourceProfile f) 1 1

theorem Synchronized.shadowP {j : ℕ} {st : R.State j} (hs : Synchronized st)
    (d : P.scheme.below (effP nP j)) : st.shadowP d.1 = extVisibilityReplace (st.u d) 1 1 := by
  have h := hs (.req d.1)
  rw [st.sourceProfile_of_present (f := .req d.1) ((present_req_iff j d.1).mp d.2)] at h
  exact h

theorem Synchronized.shadowC {j : ℕ} {st : R.State j} (hs : Synchronized st)
    (d : C.scheme.below (effC J j)) : st.shadowC d.1 = extVisibilityReplace (st.v d) 1 1 := by
  have h := hs (.priv d.1)
  rw [st.sourceProfile_of_present (f := .priv d.1) ((present_priv_iff j d.1).mp d.2)] at h
  exact h

theorem Synchronized.shadowP' {j : ℕ} {st : R.State j} (hs : Synchronized st) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) : st.shadowP d = extVisibilityReplace (st.u (reqCell d h)) 1 1 :=
  hs.shadowP (reqCell d h)

theorem Synchronized.shadowC' {j : ℕ} {st : R.State j} (hs : Synchronized st) (d : Cell C.scheme)
    (h : C.scheme.grade d ≤ j) : st.shadowC d = extVisibilityReplace (st.v (privCell d h)) 1 1 :=
  hs.shadowC (privCell d h)

/-- Synchronization of an admissible state is the synchronization of its present cells. -/
theorem synchronized_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    Synchronized st ↔
      (∀ d : P.scheme.below (effP nP j), st.shadowP d.1 = extVisibilityReplace (st.u d) 1 1) ∧
      ∀ d : C.scheme.below (effC J j), st.shadowC d.1 = extVisibilityReplace (st.v d) 1 1 := by
  refine ⟨fun hs => ⟨hs.shadowP, hs.shadowC⟩, fun ⟨hP, hC⟩ f => ?_⟩
  by_cases h : f.grade ≤ j
  · rw [st.sourceProfile_of_present h]
    cases f with
    | req d => exact hP ⟨d, (present_req_iff j d).mpr h⟩
    | priv d => exact hC ⟨d, (present_priv_iff j d).mpr h⟩
    | gate => exact hst.gate_vis.symm
  · rw [st.sourceProfile_of_future h]
    exact (hst.persistent_selfVis f).symm

/-! ## Resynchronization -/

/-- Recompute the present persistent fields from the numerical values; retain the future ones. -/
noncomputable def resync {j : ℕ} (st : R.State j) : R.State j where
  u := st.u
  v := st.v
  gate := st.gate
  shadowP d := if h : P.scheme.grade d ≤ j then
    extVisibilityReplace (st.u (reqCell d h)) 1 1 else st.shadowP d
  shadowC d := if h : C.scheme.grade d ≤ j then
    extVisibilityReplace (st.v (privCell d h)) 1 1 else st.shadowC d

theorem resync_shadowP_of_present {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) :
    (resync st).shadowP d = extVisibilityReplace (st.u (reqCell d h)) 1 1 := by
  change (if h : P.scheme.grade d ≤ j then
    extVisibilityReplace (st.u (reqCell d h)) 1 1 else st.shadowP d) = _
  rw [dite_eq_left h]

theorem resync_shadowC_of_present {j : ℕ} (st : R.State j) (d : Cell C.scheme)
    (h : C.scheme.grade d ≤ j) :
    (resync st).shadowC d = extVisibilityReplace (st.v (privCell d h)) 1 1 := by
  change (if h : C.scheme.grade d ≤ j then
    extVisibilityReplace (st.v (privCell d h)) 1 1 else st.shadowC d) = _
  rw [dite_eq_left h]

theorem resync_shadowP_of_future {j : ℕ} (st : R.State j) {d : Cell P.scheme}
    (h : ¬ P.scheme.grade d ≤ j) : (resync st).shadowP d = st.shadowP d := by
  change (if h : P.scheme.grade d ≤ j then _ else st.shadowP d) = _
  rw [dite_eq_right h]

theorem resync_shadowC_of_future {j : ℕ} (st : R.State j) {d : Cell C.scheme}
    (h : ¬ C.scheme.grade d ≤ j) : (resync st).shadowC d = st.shadowC d := by
  change (if h : C.scheme.grade d ≤ j then _ else st.shadowC d) = _
  rw [dite_eq_right h]

/-- Resynchronization preserves every persistent support. -/
theorem resync_shadowP_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (d : Cell P.scheme) : (resync st).shadowP d ≠ ⊥ ↔ st.shadowP d ≠ ⊥ := by
  by_cases h : P.scheme.grade d ≤ j
  · rw [resync_shadowP_of_present st d h]
    exact (not_congr (evr_eq_bot_iff 1 1)).trans (hst.shadowP_iff (reqCell d h)).symm
  · rw [resync_shadowP_of_future st h]

theorem resync_shadowC_ne_bot_iff {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (d : Cell C.scheme) : (resync st).shadowC d ≠ ⊥ ↔ st.shadowC d ≠ ⊥ := by
  by_cases h : C.scheme.grade d ≤ j
  · rw [resync_shadowC_of_present st d h]
    exact (not_congr (evr_eq_bot_iff 1 1)).trans (hst.shadowC_iff (privCell d h)).symm
  · rw [resync_shadowC_of_future st h]

/-- Resynchronization preserves admissibility. -/
theorem Admissible.resync {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (resync st) where
  u_respects := hst.u_respects
  v_respects := hst.v_respects
  face := hst.face
  gate_vis := hst.gate_vis
  shadowP_vis d := by
    by_cases h : P.scheme.grade d ≤ j
    · rw [resync_shadowP_of_present st d h]
      exact TopSupport.selfVis_evr_self 1 _
    · rw [resync_shadowP_of_future st h]; exact hst.shadowP_vis d
  shadowC_vis d := by
    by_cases h : C.scheme.grade d ≤ j
    · rw [resync_shadowC_of_present st d h]
      exact TopSupport.selfVis_evr_self 1 _
    · rw [resync_shadowC_of_future st h]; exact hst.shadowC_vis d
  shadowP_iff d := by
    rw [resync_shadowP_of_present st d.1 ((present_req_iff j d.1).mp d.2)]
    exact not_congr (evr_eq_bot_iff 1 1)
  shadowC_iff d := by
    rw [resync_shadowC_of_present st d.1 ((present_priv_iff j d.1).mp d.2)]
    exact not_congr (evr_eq_bot_iff 1 1)
  support hg hc := by
    obtain ⟨href, hsupp⟩ := hst.support hg ((resync_shadowC_ne_bot_iff hst R.cap).mp hc)
    exact ⟨fun i => (resync_shadowC_ne_bot_iff hst _).mpr (href i),
      fun d => (resync_shadowP_ne_bot_iff hst d).trans (hsupp d)⟩
  relation := hst.relation

/-- The resynchronized state of an admissible state is synchronized. -/
theorem resync_synchronized {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    Synchronized (resync st) :=
  (synchronized_iff hst.resync).mpr
    ⟨fun d => resync_shadowP_of_present st d.1 ((present_req_iff j d.1).mp d.2),
      fun d => resync_shadowC_of_present st d.1 ((present_priv_iff j d.1).mp d.2)⟩

include R in
/-- The comparison cap of a nonempty cutoff is `1`-visible. -/
theorem selfVis_one_of_effC {j : ℕ} (hj : 1 ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis 1 γ := by
  have hJ : 1 ≤ J := (Nat.succ_pos _).trans_le (R.arity_lt.le.trans R.N_le)
  exact hγ.mono (le_min hj hJ)

include R in
/-- **Cap receipts survive resynchronization**: if the numerical fields of a new admissible state
agree below a permissible cap with those of a synchronized state, and the persistent fields carry
receipts, then the resynchronized new state carries receipts for every persistent field. -/
theorem resync_capReceipts {j : ℕ} {st st₁ : R.State j} (hs : Synchronized st) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hu : ∀ d, min (st₁.u d) γ = min (st.u d) γ)
    (hv : ∀ d, min (st₁.v d) γ = min (st.v d) γ) (hrec : R.CapReceipts γ st st₁) :
    R.CapReceipts γ st (resync st₁) := by
  obtain ⟨hg, hP, hC⟩ := hrec
  refine ⟨hg, fun d => ?_, fun d => ?_⟩
  · by_cases h : P.scheme.grade d ≤ j
    · have h1 : SelfVis 1 γ := selfVis_one_of_effC (R := R) ((P.scheme.grade_pos d).trans_le h) hγ
      rw [resync_shadowP_of_present st₁ d h, hs.shadowP' d h,
        ← evr_min_of_selfVis h1 le_rfl le_rfl, ← evr_min_of_selfVis h1 le_rfl le_rfl,
        hu (reqCell d h)]
    · rw [resync_shadowP_of_future st₁ h]; exact hP d
  · by_cases h : C.scheme.grade d ≤ j
    · have h1 : SelfVis 1 γ := selfVis_one_of_effC (R := R) ((C.scheme.grade_pos d).trans_le h) hγ
      rw [resync_shadowC_of_present st₁ d h, hs.shadowC' d h,
        ← evr_min_of_selfVis h1 le_rfl le_rfl, ← evr_min_of_selfVis h1 le_rfl le_rfl,
        hv (privCell d h)]
    · rw [resync_shadowC_of_future st₁ h]; exact hC d

/-! ## Both same-grade fibres on source profiles -/

/-- **The private fibre on source profiles**: the general private fibre followed by
resynchronization; the lift is admissible and synchronized, with complete cap receipts. -/
theorem exists_private_lift_sync {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hs : Synchronized st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.v = v₁ ∧
      (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧ R.CapReceipts γ st st₁ := by
  obtain ⟨st₁, hst₁, hv, hu, hrec, -⟩ := R.exists_private_lift hst hv₁ hγ hagree
  refine ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, hv, hu, ?_⟩
  exact resync_capReceipts (R := R) hs hγ hu (fun d => by rw [hv]; exact hagree d) hrec

/-- **The request fibre on source profiles**: the general request fibre followed by
resynchronization; the lift is admissible and synchronized, with complete cap receipts. -/
theorem exists_request_lift_sync {j : ℕ} {st : R.State j} (hst : R.Admissible st)
    (hs : Synchronized st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.u = u₁ ∧
      (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧ R.CapReceipts γ st st₁ := by
  obtain ⟨st₁, hst₁, hu, hv, hrec, -⟩ := R.exists_request_lift hst hu₁ hγ hagree
  refine ⟨resync st₁, hst₁.resync, resync_synchronized hst₁, hu, hv, ?_⟩
  exact resync_capReceipts (R := R) hs hγ (fun d => by rw [hu]; exact hagree d) hv hrec

/-! ## Normalization preservation -/

/-- Apply a scalar map to every field of a state. -/
def mapState {j : ℕ} (σ : ExtOrd → ExtOrd) (st : R.State j) : R.State j where
  u d := σ (st.u d)
  v d := σ (st.v d)
  gate := σ st.gate
  shadowP d := σ (st.shadowP d)
  shadowC d := σ (st.shadowC d)

theorem sourceProfile_map (σ : ExtOrd → ExtOrd) {j : ℕ} (st : R.State j) (f : Field P C) :
    (mapState σ st).sourceProfile f = σ (st.sourceProfile f) := by
  by_cases h : f.grade ≤ j
  · rw [State.sourceProfile_of_present _ h, State.sourceProfile_of_present _ h]
    cases f <;> rfl
  · rw [State.sourceProfile_of_future _ h, State.sourceProfile_of_future _ h]
    cases f <;> rfl

section Map

variable {K : ℕ} {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop K) σ)

include hσ

theorem map_comm {k : ℕ} (hk : k ≤ K) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    σ (extVisibilityReplace x k i) = extVisibilityReplace (σ x) k i :=
  hσ.clause5 x k (by rw [gTop_of_le hk]; exact le_top) i hi

theorem selfVis_map {k : ℕ} (hk : k ≤ K) {x : ExtOrd} (h : SelfVis k x) : SelfVis k (σ x) := by
  change extVisibilityReplace (σ x) k k = σ x
  rw [← map_comm hσ hk x le_rfl, h]

theorem map_ne_bot_iff (hbot : ∀ x, σ x = ⊥ → x = ⊥) (x : ExtOrd) : σ x ≠ ⊥ ↔ x ≠ ⊥ :=
  not_congr ⟨hbot x, fun h => by rw [h, hσ.bot]⟩

theorem map_sup (f : I → ExtOrd) :
    σ (Finset.univ.sup f) = Finset.univ.sup fun i => σ (f i) :=
  Finset.apply_sup_eq_sup_comp σ (fun _ _ => hσ.mono.map_max) hσ.bot

/-- The cut commutes with a normalized witness through `N`. -/
theorem cut_map (hN : N ≤ K) (v : R.Low → ExtOrd) : R.cut (fun d => σ (v d)) = σ (R.cut v) := by
  unfold cut
  rw [hσ.mono.map_min, map_sup hσ]
  congr 2
  funext i
  exact (map_comm hσ hN _ le_rfl).symm

/-- The selector commutes with a normalized witness through `N`. -/
theorem sel_map (hN : N ≤ K) (v : R.Low → ExtOrd) (d : Cell P.scheme) :
    R.sel (fun d => σ (v d)) d = σ (R.sel v d) := by
  by_cases h : R.p d ≠ ⊥ ∧ R.p d ≠ ⊤
  · rw [R.sel_of_proper h, R.sel_of_proper h, cut_map hσ hN, hσ.mono.map_min,
      map_comm hσ hN _ (R.poff_lt d h).le]
  by_cases hb : R.p d = ⊥
  · rw [R.sel_of_bot hb, R.sel_of_bot hb, hσ.bot]
  · have ht := not_not.mp fun ht => h ⟨hb, ht⟩
    rw [R.sel_of_top ht, R.sel_of_top ht, cut_map hσ hN]

/-- **Admissibility is preserved by every bottom-reflecting normalized witness through the grades
currently present** (and grade one, for the gate and the persistent fields): lawfulness by
`FiniteOrbitEmbedding.map_respects`, visibility and supports by commutation and bottom reflection,
the relation by `cut_map`/`sel_map` — which needs commutation through `N` only when the cap is
present, i.e. when `N` is among the present grades. -/
theorem Admissible.map {j : ℕ} (hK : (effC J j).2 ≤ K) (h1 : 1 ≤ K)
    (hbot : ∀ x, σ x = ⊥ → x = ⊥) {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (mapState σ st) where
  u_respects := FiniteOrbitEmbedding.map_respects hst.u_respects
    (fun d => d.2.2.trans ((R.effP_snd_le_effC j).trans hK)) hσ hbot
  v_respects := FiniteOrbitEmbedding.map_respects hst.v_respects (fun d => d.2.2.trans hK) hσ hbot
  face a h := congrArg σ (hst.face a h)
  gate_vis := selfVis_map hσ h1 hst.gate_vis
  shadowP_vis d := selfVis_map hσ h1 (hst.shadowP_vis d)
  shadowC_vis d := selfVis_map hσ h1 (hst.shadowC_vis d)
  shadowP_iff d := (map_ne_bot_iff hσ hbot _).trans ((hst.shadowP_iff d).trans
    (map_ne_bot_iff hσ hbot _).symm)
  shadowC_iff d := (map_ne_bot_iff hσ hbot _).trans ((hst.shadowC_iff d).trans
    (map_ne_bot_iff hσ hbot _).symm)
  support hg hc := by
    obtain ⟨href, hsupp⟩ := hst.support ((map_ne_bot_iff hσ hbot _).mp hg)
      ((map_ne_bot_iff hσ hbot _).mp hc)
    exact ⟨fun i => (map_ne_bot_iff hσ hbot _).mpr (href i),
      fun d => (map_ne_bot_iff hσ hbot _).trans (hsupp d)⟩
  relation hj hg hc d := by
    have hN : N ≤ K := (le_min hj R.N_le).trans hK
    have h := hst.relation hj ((map_ne_bot_iff hσ hbot _).mp hg)
      ((map_ne_bot_iff hσ hbot _).mp hc) d
    change min (σ (st.u d)) (R.cut (fun e => σ (R.lowC hj st.v e))) =
      R.sel (fun e => σ (R.lowC hj st.v e)) d.1
    rw [cut_map hσ hN, sel_map hσ hN, ← hσ.mono.map_min, h]

/-- The arity form: a witness through the whole private arity. -/
theorem Admissible.map_of_arity (hK : J ≤ K) (hbot : ∀ x, σ x = ⊥ → x = ⊥) {j : ℕ}
    {st : R.State j} (hst : R.Admissible st) : R.Admissible (mapState σ st) :=
  hst.map hσ ((min_le_right _ _).trans hK)
    ((Nat.succ_pos _).trans_le (R.arity_lt.le.trans (R.N_le.trans hK))) hbot

/-- Synchronization is preserved by every normalized witness through a grade at least `1`. -/
theorem Synchronized.map (hK : 1 ≤ K) {j : ℕ} {st : R.State j} (hs : Synchronized st) :
    Synchronized (mapState σ st) := by
  intro f
  rw [sourceProfile_map σ, ← map_comm hσ hK _ le_rfl, ← hs f]
  cases f <;> rfl

end Map

/-- The incoming block interpolation preserves admissibility. -/
theorem Admissible.interpolate {I' : Type*} [Fintype I'] {K : ℕ} (hK : J ≤ K)
    (μ ν : I' → Ordinal.{0}) (hν : ∀ i, limitPart (ν i) = ν i) {j : ℕ} {st : R.State j}
    (hst : R.Admissible st) :
    R.Admissible (mapState (FiniteOrbitEmbedding.interpolate K μ ν) st) :=
  hst.map_of_arity (FiniteOrbitEmbedding.interpolate_witness K μ ν hν) hK
    (FiniteOrbitEmbedding.interpolate_reflects_bottom K μ ν)

/-- Source-block padding preserves admissibility. -/
theorem Admissible.pad {j : ℕ} {st : R.State j} (hst : R.Admissible st) :
    R.Admissible (mapState SourceBlockPadding.pad st) :=
  hst.map_of_arity (SourceBlockPadding.pad_step J).normalizedWitness le_rfl
    SourceBlockPadding.pad_reflects_bottom

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.CappedDonorLowRef
section _Consolidated_012

/-! # The two-threshold (LOW/HIGH) receiving family: low reference, states, policy (audit16 §1)

The reviewer's audit16 / `same_grade_LOW_HIGH.md` (audit-notes4) strengthen the receiving family
of `Knight/CappedDonorReceiving.lean` by a **stored cutoff** `b` of numerical grade `K` and a
second numerical condition **LOW**, present from grade `K`, next to the selector relation
**HIGH** of grade `N`.  This module sets up the data; the row operations, the fibres and the
normalization are in the following modules.

**The low reference** (`LowRef`): an original grade-`K` owner `c` of the private scheme whose
scope contains the private copy of the common face, a source cell `r ≤ c`, and the **strict
source gap** (GAP) on the *original* row of `c`, stated as explicit inputs:

    h = R_K(E_c r) < E_c c,      h < E_c a   for every donor-top face cell a.

Every donor-top occurrence has grade at most `K` (`top_grade`) and `K < N`.  **No bound on the
root arity** is imposed (newapproach2 §3.2): only the grade-`≤ K` part of the face lies in the
owner's lower domain (`faceLow`), and that is all the low reference reads — every donor-top face
cell has grade at most `K`, so its source gap is stated.  Nothing here is derived from the
receiving construction; these are the reference-row facts the note lists as inputs.

**The frontier** `e v = v c ∧ R_K (v r)` of a lawful section is `K`-visible (`e_selfVis`), at
most every donor-top face value (`e_le_top`, from GAP through the exact normalized witness of
the section at `c`), and commutes with every `K`-visible cap (`e_min`).

**Two-threshold states** (`TState`): a receiving state together with the stored cutoff.
**Admissibility** (`TAdmissible`): the receiving admissibility, `1`-visibility of `b` (its
persistent observation) and `K`-visibility once `b` is numerically present (`K ≤ j`), and, for a
positive gate,

    LOW  (K ≤ j) :  m(u) < b < H  ⟹  max b (e v) ≤ u t   for every donor-top field t,
    HIGH (N ≤ j) :  b ∧ H = cut v,

where `m(u)` is the maximum of the request fields with a non-top donor label (present or
future, read from the source vector, empty maximum bottom: `nonTopMax`) and `H` is the cap field
(numerical once present, persistent before: `capField`).  The selector half of HIGH is the
receiving relation.

**The cutoff policy** (`policy`, audit16 (2)): below `N` a positive-cap repair keeps `b` when
`H ≤ b` and clips it at the comparison cap otherwise; it is `K`-visible, carries `b`'s cap
receipt (`policy_min`), and can only activate LOW when it is the clipped value below the cap
(`policy_barrier`).  The **actual pair** with `b` the actual cut is admissible: HIGH is
`cut_actual ≤ vact cap` and LOW is discharged because every donor-top field is literally top
(`actual_tadmissible`), without imposing any physical history.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Order facts about visibility replacement -/

/-- A `k`-visible value strictly below `x` stays strictly below every `k`-replacement of `x`. -/
theorem lt_evr_of_selfVis_lt {k i : ℕ} {a x : ExtOrd} (ha : SelfVis k a) (hax : a < x) :
    a < extVisibilityReplace x k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd hax not_lt_bot
  · rw [extVisibilityReplace_top]; exact hax
  · rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    split_ifs with hβ
    · unfold ordinalReplace
      rcases ExtOrd.cases a with rfl | rfl | ⟨α, rfl⟩
      · exact bot_lt_iff_ne_bot.mpr (ofOrd_ne_bot _)
      · exact absurd hax not_top_lt
      · rw [selfVis_ofOrd_iff] at ha
        rw [ofOrd_lt_ofOrd] at hax ⊢
        apply lt_of_limitPart_lt
        rw [limitPart_limitPart_add_nat]
        by_contra hle
        have hle' : limitPart β ≤ limitPart α := not_lt.mp hle
        have h1 : limitPart β + (k : Ordinal) ≤ α :=
          calc limitPart β + (k : Ordinal) ≤ limitPart α + k := add_le_add_left hle' _
            _ ≤ limitPart α + (finitePart α : Ordinal) :=
              (add_le_add_iff_left _).mpr (Nat.cast_le.mpr ha)
            _ = α := decomposition α
        have h2 : β < limitPart β + (k : Ordinal) := by
          conv_lhs => rw [← decomposition β]
          exact (add_lt_add_iff_left _).mpr (Nat.cast_lt.mpr hβ)
        exact absurd (h2.trans_le h1) (not_lt.mpr hax.le)
    · exact hax

/-- A replacement through `k ≤ K` of a value at most a `K`-visible `b` stays at most `b`. -/
theorem evr_le_of_le_selfVis {K k i : ℕ} {b x : ExtOrd} (hb : SelfVis K b) (hk : k ≤ K)
    (hi : i ≤ k) (hx : x ≤ b) : extVisibilityReplace x k i ≤ b :=
  extVisibilityReplace_le_of_le_selfVis hi (hb.mono hk) hx

/-- Cap agreement below a cap pins every value strictly below the cap. -/
theorem eq_of_capAgree_of_lt {x y γ : ExtOrd} (h : min x γ = min y γ) (hx : x < γ) : y = x := by
  rw [min_eq_left hx.le] at h
  rcases le_total y γ with hy | hy
  · rw [min_eq_left hy] at h
    exact h.symm
  · rw [min_eq_right hy] at h
    exact absurd h hx.ne

/-- Cap agreement below a cap and a value at least the cap force the other value at least the
cap. -/
theorem le_of_capAgree_of_le {x y γ : ExtOrd} (h : min x γ = min y γ) (hx : γ ≤ x) : γ ≤ y := by
  rw [min_eq_right hx] at h
  exact h.symm ▸ min_le_left _ _

namespace CappedDonor

/-! ## The cutoff policy -/

/-- The cutoff policy (audit16 (2)): keep `b` when `H ≤ b`, clip it at `γ` otherwise. -/
noncomputable def policy (b H γ : ExtOrd) : ExtOrd := if H ≤ b then b else min b γ

theorem policy_of_le {b H γ : ExtOrd} (h : H ≤ b) : policy b H γ = b := by
  unfold policy; rw [ite_eq_left h]

theorem policy_of_lt {b H γ : ExtOrd} (h : b < H) : policy b H γ = min b γ := by
  unfold policy; rw [ite_eq_right (not_le.mpr h)]

theorem policy_le (b H γ : ExtOrd) : policy b H γ ≤ b := by
  unfold policy; split_ifs
  · exact le_rfl
  · exact min_le_left _ _

/-- The policy carries the cap receipt of `b`. -/
theorem policy_min (b H γ : ExtOrd) : min (policy b H γ) γ = min b γ := by
  unfold policy; split_ifs
  · rfl
  · rw [min_assoc, min_self]

theorem policy_selfVis {K : ℕ} {b H γ : ExtOrd} (hb : SelfVis K b) (hγ : SelfVis K γ) :
    SelfVis K (policy b H γ) := by
  unfold policy; split_ifs
  · exact hb
  · exact selfVis_min hb hγ

/-- **The activation barrier** (audit16 (3)): the policy value is below `H` only in the clipped
branch, where it is at most `γ` and the old cutoff was below `H`. -/
theorem policy_barrier {b H γ : ExtOrd} (h : policy b H γ < H) :
    policy b H γ = min b γ ∧ policy b H γ ≤ γ ∧ b < H := by
  have hlt : b < H := by
    by_contra hle
    rw [policy_of_le (not_lt.mp hle)] at h
    exact absurd h (not_lt.mpr (not_lt.mp hle))
  exact ⟨policy_of_lt hlt, by rw [policy_of_lt hlt]; exact min_le_right _ _, hlt⟩

/-- **The floor cap** (audit16 (4)): floors built from cap-equivalent data are cap-equivalent. -/
theorem floor_min {b b' e e' γ : ExtOrd} (hb : min b' γ = min b γ) (he : min e' γ = min e γ) :
    min (max b' e') γ = min (max b e) γ := by
  rw [min_max_distrib_right, min_max_distrib_right, hb, he]

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  (R : Ref I nP N J P C)

/-! ## The low reference -/

/-- **The low reference** (same_grade_LOW_HIGH §2, explicit inputs): an original grade-`K` owner
`c` of the private scheme whose scope contains the private copy of the face, a source cell
`r ≤ c`, the strict source gap on the original row of `c`, and the grade bounds: donor-top
occurrences have grade at most `K`, and `K < N`.  The root arity is unrestricted. -/
structure LowRef (K : ℕ) where
  K_pos : 1 ≤ K
  K_lt_N : K < N
  /-- The low reference owner. -/
  c : Cell C.scheme
  c_grade : C.scheme.grade c = K
  /-- The low reference source, below its owner. -/
  r : C.scheme.below (C.scheme.cell c)
  /-- The private copy of the face lies in the owner's scope. -/
  A'_sub : R.A' ⊆ C.scheme.scope c
  /-- Every donor-top occurrence has grade at most `K`. -/
  top_grade : ∀ d, R.p d = ⊤ → P.scheme.grade d ≤ K
  /-- The strict source gap at the owner (GAP). -/
  gap_c : extVisibilityReplace (C.rows.E c r) K K < C.rows.E c ⟨c, GradedLe.refl _⟩
  /-- The strict source gap at every donor-top face cell (GAP). -/
  gap_top : ∀ (a : P.scheme.below (R.A, R.KA))
    (h : GradedLe (C.scheme.cell (R.face a).1) (C.scheme.cell c)),
    R.p a.1 = ⊤ → extVisibilityReplace (C.rows.E c r) K K < C.rows.E c ⟨(R.face a).1, h⟩

namespace LowRef

variable {R} {K : ℕ} (L : R.LowRef K)

/-- The lower domain of the low reference owner. -/
abbrev Dom : Type := C.scheme.below (C.scheme.cell L.c)

/-- The owner in its own lower domain. -/
def cL : L.Dom := ⟨L.c, GradedLe.refl _⟩

theorem grade_dom (d : L.Dom) : C.scheme.grade d.1 ≤ K := d.2.2.trans_eq L.c_grade

/-- A face cell of grade at most `K` lies in the owner's lower domain. -/
theorem face_le_dom (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    GradedLe (C.scheme.cell (R.face a).1) (C.scheme.cell L.c) :=
  ⟨(R.face a).2.1.trans L.A'_sub, (R.face_grade a).trans_le (h.trans_eq L.c_grade.symm)⟩

/-- A face cell of grade at most `K` in the owner's lower domain. -/
def faceLow (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) : L.Dom :=
  ⟨(R.face a).1, L.face_le_dom a h⟩

theorem faceLow_val (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    (L.faceLow a h).1 = (R.face a).1 := rfl

/-- The rounded source of the low reference. -/
noncomputable def h : ExtOrd := extVisibilityReplace (C.rows.E L.c L.r) K K

theorem h_selfVis : SelfVis K L.h := TopSupport.selfVis_evr_self K _

theorem h_lt_c : L.h < C.rows.E L.c L.cL := L.gap_c

theorem h_lt_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) :
    L.h < C.rows.E L.c (L.faceLow a (L.top_grade a.1 ht)) :=
  L.gap_top a (L.face_le_dom a (L.top_grade a.1 ht)) ht

theorem srcE_r_le_h : C.rows.E L.c L.r ≤ L.h := TopSupport.le_evr_self _ K

/-! ## The frontier -/

/-- The frontier `e v = v c ∧ R_K (v r)`. -/
noncomputable def e (v : L.Dom → ExtOrd) : ExtOrd :=
  min (v L.cL) (extVisibilityReplace (v L.r) K K)

theorem e_le_c (v : L.Dom → ExtOrd) : L.e v ≤ v L.cL := min_le_left _ _

theorem e_congr {v₁ v₂ : L.Dom → ExtOrd} (hc : v₁ L.cL = v₂ L.cL) (hr : v₁ L.r = v₂ L.r) :
    L.e v₁ = L.e v₂ := by
  unfold e; rw [hc, hr]

/-- The frontier commutes with every `K`-visible cap. -/
theorem e_min {γ : ExtOrd} (hγ : SelfVis K γ) (v : L.Dom → ExtOrd) :
    L.e (fun d => min (v d) γ) = min (L.e v) γ := by
  unfold e
  rw [evr_min_of_selfVis hγ le_rfl le_rfl, min_min_min_comm, min_self]

section Lawful

variable {v : L.Dom → ExtOrd} (hv : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) v)
include hv

theorem c_selfVis : SelfVis K (v L.cL) := by
  have h : SelfVis (C.scheme.grade L.c) (v L.cL) := (hv.orderly L.cL).symm
  rwa [L.c_grade] at h

theorem e_selfVis : SelfVis K (L.e v) :=
  selfVis_min (L.c_selfVis hv) (TopSupport.selfVis_evr_self K _)

/-- One exact bounded witness for any lawful labelling of the owner's lower domain. -/
theorem exists_witness : ∃ τ : ExtOrd → ExtOrd, Witness (gTop K) τ ∧ (∀ x, τ x ≤ v L.cL) ∧
    ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL) := by
  have h := exists_bounded_exact_capped_witness (grade := fun d : L.Dom => C.scheme.grade d.1)
    (c := L.cL) (p := v) (fun d => d.2.2) (hv.orderly L.cL).symm (hv.locality L.cL)
  have hg : C.scheme.grade L.cL.1 = K := L.c_grade
  rwa [hg] at h

omit hv in
/-- The frontier is the witness's reading of the rounded source. -/
theorem e_eq_read {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ)
    (hread : ∀ d : L.Dom, τ (C.rows.E L.c d) = min (v d) (v L.cL)) (hvis : SelfVis K (v L.cL)) :
    L.e v = τ L.h := by
  unfold e h
  rw [hτ.comm_gTop _ le_rfl, hread, evr_min_of_selfVis hvis le_rfl le_rfl, min_comm]

/-- The frontier is at most every donor-top face value (GAP through the witness). -/
theorem e_le_top (a : P.scheme.below (R.A, R.KA)) (ht : R.p a.1 = ⊤) :
    L.e v ≤ v (L.faceLow a (L.top_grade a.1 ht)) := by
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hv
  rw [L.e_eq_read hτ hread (L.c_selfVis hv)]
  exact (hτ.mono (L.h_lt_top a ht).le).trans ((hread _).le.trans (min_le_left _ _))

end Lawful

/-! ## The frontier at a cutoff -/

theorem domLe {j : ℕ} (hj : K ≤ j) : GradedLe (C.scheme.cell L.c) (effC J j) :=
  ⟨Finset.subset_univ _, by
    change C.scheme.grade L.c ≤ min j J
    rw [L.c_grade]; exact le_min hj (L.K_lt_N.le.trans R.N_le)⟩

/-- The restriction of a present private section to the owner's lower domain. -/
def lowD {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) (d : L.Dom) : ExtOrd :=
  v (CellScheme.below.mono (L.domLe hj) d)

theorem lowD_respects {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) :
    RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (L.lowD hj v) :=
  hv.mono (L.domLe hj)

theorem lowD_face {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd)
    (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K) :
    L.lowD hj v (L.faceLow a h) = v (R.privFace a (h.trans hj)) := rfl

/-- The frontier of a present private section. -/
noncomputable def eC {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) : ExtOrd :=
  L.e (L.lowD hj v)

theorem eC_selfVis {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) : SelfVis K (L.eC hj v) :=
  L.e_selfVis (L.lowD_respects hj hv)

theorem eC_min {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis K γ)
    (v : C.scheme.below (effC J j) → ExtOrd) :
    L.eC hj (fun d => min (v d) γ) = min (L.eC hj v) γ :=
  L.e_min hγ (L.lowD hj v)

/-- Cap agreement of two present sections gives cap agreement of their frontiers. -/
theorem eC_agree {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis K γ)
    {v v₁ : C.scheme.below (effC J j) → ExtOrd} (hagree : ∀ d, min (v₁ d) γ = min (v d) γ) :
    min (L.eC hj v₁) γ = min (L.eC hj v) γ := by
  rw [← L.eC_min hj hγ, ← L.eC_min hj hγ]
  congr 1
  funext d
  exact hagree _

theorem eC_le_top {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) (a : P.scheme.below (R.A, R.KA))
    (ht : R.p a.1 = ⊤) : L.eC hj v ≤ v (R.privFace a ((L.top_grade a.1 ht).trans hj)) :=
  L.e_le_top (L.lowD_respects hj hv) a ht

include L in
/-- A cap permissible at the cutoff is `K`-visible once the low reference is present. -/
theorem selfVis_K_of_effC {j : ℕ} (hj : K ≤ j) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ) :
    SelfVis K γ := hγ.mono (le_min hj ((L.K_lt_N).le.trans R.N_le))

end LowRef

/-! ## Two-threshold states -/

/-- A two-threshold state: a receiving state and the stored cutoff. -/
structure TState (R : Ref I nP N J P C) (j : ℕ) where
  /-- The receiving state. -/
  st : R.State j
  /-- The stored cutoff. -/
  b : ExtOrd

variable {R}

open Classical in
/-- The maximum of the request fields with a non-top donor label, present or future (empty
maximum bottom). -/
noncomputable def State.nonTopMax {j : ℕ} (st : R.State j) : ExtOrd :=
  (Finset.univ.filter fun d : Cell P.scheme => R.p d ≠ ⊤).sup fun d => st.sourceProfile (.req d)

/-- The cap field: numerical once present, persistent before. -/
noncomputable def State.capField {j : ℕ} (st : R.State j) : ExtOrd := st.sourceProfile (.priv R.cap)

theorem State.le_nonTopMax {j : ℕ} (st : R.State j) {d : Cell P.scheme} (hd : R.p d ≠ ⊤) :
    st.sourceProfile (.req d) ≤ st.nonTopMax := by
  classical
  exact Finset.le_sup (f := fun d => st.sourceProfile (.req d)) (Finset.mem_filter.mpr
    ⟨Finset.mem_univ _, hd⟩)

theorem State.nonTopMax_lt_iff {j : ℕ} (st : R.State j) {b : ExtOrd} (hb : ⊥ < b) :
    st.nonTopMax < b ↔ ∀ d, R.p d ≠ ⊤ → st.sourceProfile (.req d) < b := by
  classical
  unfold State.nonTopMax
  rw [Finset.sup_lt_iff hb]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]

theorem State.nonTopMax_congr {j : ℕ} {st st₁ : R.State j}
    (h : ∀ d, R.p d ≠ ⊤ → st₁.sourceProfile (.req d) = st.sourceProfile (.req d)) :
    st₁.nonTopMax = st.nonTopMax := by
  classical
  unfold State.nonTopMax
  apply Finset.sup_congr rfl
  intro d hd
  exact h d (Finset.mem_filter.mp hd).2

theorem State.capField_of_present {j : ℕ} (st : R.State j) (hj : N ≤ j) :
    st.capField = st.v (R.capC hj) := by
  unfold State.capField
  rw [st.sourceProfile_of_present (f := .priv R.cap) (by
    change C.scheme.grade R.cap ≤ j; rw [R.grade_cap]; exact hj)]
  rfl

theorem State.capField_of_future {j : ℕ} (st : R.State j) (hj : ¬ N ≤ j) :
    st.capField = st.shadowC R.cap := by
  unfold State.capField
  rw [st.sourceProfile_of_future (f := .priv R.cap) (by
    change ¬ C.scheme.grade R.cap ≤ j; rw [R.grade_cap]; exact hj)]
  rfl

theorem State.sourceProfile_req_of_present {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : P.scheme.grade d ≤ j) : st.sourceProfile (.req d) = st.u (reqCell d h) :=
  st.sourceProfile_of_present (f := .req d) h

theorem State.sourceProfile_req_of_future {j : ℕ} (st : R.State j) (d : Cell P.scheme)
    (h : ¬ P.scheme.grade d ≤ j) : st.sourceProfile (.req d) = st.shadowP d :=
  st.sourceProfile_of_future (f := .req d) h

/-- **Two-threshold admissibility**: receiving admissibility, `K`-visibility of the stored
cutoff, LOW from grade `K` and HIGH from grade `N` (its selector half is the receiving
relation). -/
structure LowRef.TAdmissible {K : ℕ} (L : R.LowRef K) {j : ℕ} (S : R.TState j) : Prop where
  adm : R.Admissible S.st
  /-- The stored cutoff's persistent grade-one observation. -/
  b_vis : SelfVis 1 S.b
  /-- The stored cutoff is `K`-visible once numerically present. -/
  b_visK : K ≤ j → SelfVis K S.b
  low : ∀ hj : K ≤ j, S.st.gate ≠ ⊥ → S.st.nonTopMax < S.b → S.b < S.st.capField →
    ∀ t (ht : R.p t = ⊤),
      max S.b (L.eC hj S.st.v) ≤ S.st.u (reqCell t ((L.top_grade t ht).trans hj))
  high : ∀ hj : N ≤ j, S.st.gate ≠ ⊥ → min S.b (S.st.v (R.capC hj)) = R.cut (R.lowC hj S.st.v)

/-! ## The actual state -/

variable (R) in
/-- The actual two-threshold state: the actual pair with the stored cutoff the actual cut. -/
noncomputable def actualTState (j : ℕ) : R.TState j := ⟨R.actualState j, R.cut R.vactL⟩

/-- The actual state is admissible: HIGH because the actual cut is below the actual cap, LOW
because every donor-top field is literally top — no physical history is imposed. -/
theorem LowRef.actual_tadmissible {K : ℕ} (L : R.LowRef K) (j : ℕ) :
    L.TAdmissible (R.actualTState j) where
  adm := R.actual_admissible j
  b_vis := (R.selfVis_cut (Active.selfVis_cap R R.actual_active)).mono (L.K_pos.trans L.K_lt_N.le)
  b_visK _ := (R.selfVis_cut (Active.selfVis_cap R R.actual_active)).mono L.K_lt_N.le
  low _ _ _ _ t ht := by
    change _ ≤ R.p t
    rw [ht]; exact le_top
  high _ _ := by
    change min (R.cut R.vactL) (R.vact R.cap) = R.cut R.vactL
    exact min_eq_left (R.cut_le_cap _)

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CappedDonorNormalization
section _Consolidated_013

/-! # Canonical normalization of the receiving family on the complete field inventory

The paired point/orbit normalization of the reviewer's `PairedSlotEncoding` /
`PairedSlotIncoming` (ported with attribution) instantiated on the **complete receiving-field
inventory** `Field P C` — every request field, every private field (present or future) and the
gate — at the current cutoff `j`.

* The **inventory** of a state is the set of ordinal values of its single source vector
  (`State.inventory`); the **canonical incoming encoder** is the paired-slot encoder of that
  inventory at grade `j` (`State.encoder`), a bottom-reflecting normalized witness with suppressor
  `gTop j` that leaves literal top literally.  **Normalization** applies it to every field
  (`normalizeState`); on the source vector it is exactly the paired-slot `normalize`
  (`sourceProfile_normalizeState`).
* **Preservation.**  Normalization preserves admissibility (`normalizeState_admissible`) and
  synchronization (`normalizeState_synchronized`) — this is `Admissible.map` at the *current*
  grade `j`, not the private arity: the encoder commutes with replacement through the grades
  present, and through `N` exactly when the cap is present.
* **Coded, short, literal top.**  Every normalized source value other than literal top lies in the
  coded alphabet with block bound `2·|Field P C|` (`normalizeState_coded`, the inventory count of
  the complete field vector, no boundary-cardinality substitute); every normalized source value
  is `j`-short (`normalizeState_short`); literal top and bottom are preserved
  (`normalizeState_top`, `normalizeState_bot_iff`).
* **Relative prefix preservation.**  Two states agreeing on every source field below a
  `j`-visible cut `h` have the same normalized value at every field whose value lies below `h`
  (`normalizeState_prefix`): the codes below the cut are determined by the prefix.
* **Normalized repairs stay in the catalogue.**  Both same-grade fibres on source profiles
  compose with normalization: the lift and its normalization are admissible and synchronized,
  the normalized lift is coded and short, and the cap receipts of the lift are those of the
  source-profile fibres (`exists_private_lift_normalized`, `exists_request_lift_normalized`).

Nothing here extracts a source profile from a physical section; the physical decoder side
(`PairedSlotDecoder`) is not used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

namespace CappedDonor

variable {nP J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}

/-- The field inventory as a sum type. -/
def Field.equivSum : Field P C ≃ Cell P.scheme ⊕ Cell C.scheme ⊕ Unit where
  toFun
    | .req d => Sum.inl d
    | .priv d => Sum.inr (Sum.inl d)
    | .gate => Sum.inr (Sum.inr ())
  invFun
    | Sum.inl d => .req d
    | Sum.inr (Sum.inl d) => .priv d
    | Sum.inr (Sum.inr _) => .gate
  left_inv f := by cases f <;> rfl
  right_inv s := by rcases s with d | d | ⟨⟩ <;> rfl

instance : Fintype (Field P C) := Fintype.ofEquiv _ Field.equivSum.symm

namespace Ref

variable {I : Type*} [Fintype I] {N : ℕ} {R : Ref I nP N J P C}

/-! ## The inventory and the canonical incoming encoder -/

/-- The receiving inventory of a state: the ordinal values of its source vector. -/
noncomputable def State.inventory {j : ℕ} (st : R.State j) : Finset Ordinal.{0} :=
  PairedSlotEncoding.values st.sourceProfile

/-- The canonical incoming encoder of a state at its cutoff. -/
noncomputable def State.encoder {j : ℕ} (st : R.State j) : ExtOrd → ExtOrd :=
  PairedSlotIncoming.encoder j st.inventory

theorem State.encoder_witness {j : ℕ} (st : R.State j) : Witness (gTop j) st.encoder :=
  PairedSlotIncoming.encoder_witness j st.inventory

theorem State.encoder_reflects_bottom {j : ℕ} (st : R.State j) (x : ExtOrd)
    (h : st.encoder x = ⊥) : x = ⊥ :=
  PairedSlotIncoming.encoder_reflects_bottom j st.inventory x h

/-- The encoder leaves literal top literally. -/
theorem State.encoder_top {j : ℕ} (st : R.State j) : st.encoder ⊤ = ⊤ := by
  unfold State.encoder PairedSlotIncoming.encoder
  rw [ite_eq_left rfl]

/-- **Canonical normalization** of a state: the encoder applied to every field. -/
noncomputable def normalizeState {j : ℕ} (st : R.State j) : R.State j := mapState st.encoder st

/-- On the source vector, normalization is the paired-slot normalization. -/
theorem sourceProfile_normalizeState {j : ℕ} (st : R.State j) (f : Field P C) :
    (normalizeState st).sourceProfile f = PairedSlotEncoding.normalize j st.sourceProfile f := by
  rw [normalizeState, sourceProfile_map]
  exact PairedSlotIncoming.encoder_profile j st.sourceProfile f

/-! ## Preservation -/

/-- Normalization preserves admissibility, at the current grade. -/
theorem normalizeState_admissible {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) : R.Admissible (normalizeState st) :=
  hst.map st.encoder_witness (min_le_left j J) hj st.encoder_reflects_bottom

/-- Normalization preserves synchronization. -/
theorem normalizeState_synchronized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hs : Synchronized st) : Synchronized (normalizeState st) :=
  hs.map st.encoder_witness hj

/-! ## Coded, short, literal top -/

/-- Every normalized source value other than literal top lies in the coded alphabet with block
bound twice the size of the complete field inventory. -/
theorem normalizeState_coded {j : ℕ} (st : R.State j) (f : Field P C)
    (hf : st.sourceProfile f ≠ ⊤) :
    (normalizeState st).sourceProfile f ∈
      ExtOrd.codedAlphabet (2 * Fintype.card (Field P C)) j := by
  rw [sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_mem j st.sourceProfile f hf

/-- Every normalized source value is `j`-short. -/
theorem normalizeState_short {j : ℕ} (st : R.State j) (f : Field P C) :
    SharpWitnessComposition.Short j ((normalizeState st).sourceProfile f) := by
  rw [sourceProfile_normalizeState]
  rcases ExtOrd.cases (st.sourceProfile f) with hb | ht | ⟨a, ha⟩
  · exact Or.inl ((PairedSlotEncoding.normalize_bot_iff j _ f).mpr hb)
  · exact Or.inr (Or.inl (by simp only [PairedSlotEncoding.normalize, ht]))
  · refine Or.inr (Or.inr ⟨_, PairedSlotEncoding.normalize_ofOrd ha, ?_⟩)
    rw [finitePart_mul_add]
    exact PairedSlotEncoding.offset_le j _ a

/-- Literal top is preserved. -/
theorem normalizeState_top {j : ℕ} (st : R.State j) (f : Field P C)
    (hf : st.sourceProfile f = ⊤) : (normalizeState st).sourceProfile f = ⊤ := by
  rw [sourceProfile_normalizeState]
  simp only [PairedSlotEncoding.normalize, hf]

/-- Bottom is preserved and reflected. -/
theorem normalizeState_bot_iff {j : ℕ} (st : R.State j) (f : Field P C) :
    (normalizeState st).sourceProfile f = ⊥ ↔ st.sourceProfile f = ⊥ := by
  rw [sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_bot_iff j _ f

/-! ## Relative prefix preservation -/

/-- States agreeing on every source field below a `j`-visible cut have the same normalized value
at every field whose value lies below the cut. -/
theorem normalizeState_prefix {j : ℕ} {st st' : R.State j} {h : Ordinal.{0}}
    (hh : j ≤ finitePart h)
    (hpq : ∀ f, min (st.sourceProfile f) (ofOrd h) = min (st'.sourceProfile f) (ofOrd h))
    (f : Field P C) (hf : st.sourceProfile f < ofOrd h) :
    (normalizeState st).sourceProfile f = (normalizeState st').sourceProfile f := by
  rw [sourceProfile_normalizeState, sourceProfile_normalizeState]
  exact PairedSlotEncoding.normalize_prefix hh hpq f hf

/-! ## Normalized repairs stay in the catalogue -/

/-- The private fibre on source profiles, followed by normalization: the lift and its
normalization are admissible and synchronized; the normalized lift is coded and short. -/
theorem exists_private_lift_normalized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) (hs : Synchronized st) {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (v₁ d) γ = min (st.v d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.v = v₁ ∧
      (∀ d, min (st₁.u d) γ = min (st.u d) γ) ∧ R.CapReceipts γ st st₁ ∧
      R.Admissible (normalizeState st₁) ∧ Synchronized (normalizeState st₁) ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeState st₁).sourceProfile f) := by
  obtain ⟨st₁, hst₁, hs₁, hv, hu, hrec⟩ := R.exists_private_lift_sync hst hs hv₁ hγ hagree
  exact ⟨st₁, hst₁, hs₁, hv, hu, hrec, normalizeState_admissible hj hst₁,
    normalizeState_synchronized hj hs₁, normalizeState_short st₁⟩

/-- The request fibre on source profiles, followed by normalization. -/
theorem exists_request_lift_normalized {j : ℕ} (hj : 1 ≤ j) {st : R.State j}
    (hst : R.Admissible st) (hs : Synchronized st) {u₁ : P.scheme.below (effP nP j) → ExtOrd}
    (hu₁ : RespectsSemanticsBelow P.rows (effP nP j) u₁) {γ : ExtOrd}
    (hγ : SelfVis (effC J j).2 γ) (hagree : ∀ d, min (u₁ d) γ = min (st.u d) γ) :
    ∃ st₁ : R.State j, R.Admissible st₁ ∧ Synchronized st₁ ∧ st₁.u = u₁ ∧
      (∀ d, min (st₁.v d) γ = min (st.v d) γ) ∧ R.CapReceipts γ st st₁ ∧
      R.Admissible (normalizeState st₁) ∧ Synchronized (normalizeState st₁) ∧
      ∀ f, SharpWitnessComposition.Short j ((normalizeState st₁).sourceProfile f) := by
  obtain ⟨st₁, hst₁, hs₁, hu, hv, hrec⟩ := R.exists_request_lift_sync hst hs hu₁ hγ hagree
  exact ⟨st₁, hst₁, hs₁, hu, hv, hrec, normalizeState_admissible hj hst₁,
    normalizeState_synchronized hj hs₁, normalizeState_short st₁⟩

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.CappedDonorRelease
section _Consolidated_014

/-! # Exact release of the private frontier (audit16 §2, note §3.2)

The second original-row operation of the two-threshold family, on the **unchanged private scheme
`C`**, from the strict source gap (GAP) and numerical shielding.

Every extension call below goes through the equal-index form of bountifulness
(`Semantics.IsBountiful.extend`, in `CappedDonorReceiving`), so no separate case is needed when
the owner's lower domain is the whole cutoff or the low face is the owner's whole lower domain.

**Exact frontier release, arbitrary root** (`LowRef.exists_release`; newapproach2 §5): let `v`
be lawful at a cutoff `j ≥ K`, let `γ > ⊥` be permissible there, and suppose the frontier
exceeds `γ` while every present donor non-top face value is strictly below `γ` (SHIELD, on the
whole present root, high grades included).  Then there is a lawful `v'` with the whole present
face literal, every value retained below `γ`, the low source exactly `γ`, the owner's value not
lowered, and frontier exactly `γ`:

* with `L = v c > γ` and `τ` the exact normalized witness of `v` at `c`, retune
  `ν x = τ x ∧ γ` for `x ≤ h` and `ν x = τ x` above `h` (`releaseShifter`) — bounded, monotone
  and replacement-compatible through `K` because `h` is `K`-visible (`releaseShifter_witness`);
* `w = ν ∘ E_c` is lawful on the owner's whole lower domain by source-block transport: it has the
  bottom pattern of the lawful capped old target `v ∧ L = τ ∘ E_c` because `γ` is positive;
  GAP keeps the donor-top face values at `τ ∘ E_c`, SHIELD keeps the non-top ones, so
  `w = v ∧ L` on the face, `w c = L` and `w r = γ`;
* restore the exact **grade-`≤ K` part of the face** at cap `L` inside the owner's lower domain
  (`L` is a valid grade-`K` cap there; an empty low part needs no call) and prescribe the result
  into the cutoff at cap `γ` by old `C`-bountifulness — two extension calls inside the unchanged
  `C`;
* a face cell of grade above `K` is donor non-top, so SHIELD and the `γ`-cap agreement fix its
  value exactly: the two caps `L` (through `K` only) and `γ` (at the cutoff) are kept apart.

This may alter private values above `γ`; it does not retain them literally.  Still-future
coordinates are outside the current numerical domain and are untouched when the lemma is applied
to a source-state fibre.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd SharpWitnessComposition AmalgamationPlan

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C} {K : ℕ} (L : R.LowRef K)

namespace LowRef

/-! ## The release shifter -/

/-- The release shifter: the old witness capped at `γ` up to `h`, the old witness above. -/
noncomputable def releaseShifter (τ : ExtOrd → ExtOrd) (h γ : ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x ≤ h then min (τ x) γ else τ x

omit L in
theorem releaseShifter_of_le {τ : ExtOrd → ExtOrd} {h γ x : ExtOrd} (hx : x ≤ h) :
    releaseShifter τ h γ x = min (τ x) γ := by
  unfold releaseShifter; rw [ite_eq_left hx]

omit L in
theorem releaseShifter_of_lt {τ : ExtOrd → ExtOrd} {h γ x : ExtOrd} (hx : h < x) :
    releaseShifter τ h γ x = τ x := by
  unfold releaseShifter; rw [ite_eq_right (not_le.mpr hx)]

omit L in
theorem releaseShifter_eq_bot_iff {τ : ExtOrd → ExtOrd} {h γ : ExtOrd} (hγ : γ ≠ ⊥) (x : ExtOrd) :
    releaseShifter τ h γ x = ⊥ ↔ τ x = ⊥ := by
  unfold releaseShifter
  split_ifs
  · simp only [min_eq_bot, hγ, or_false]
  · exact Iff.rfl

omit L in
theorem releaseShifter_le {τ : ExtOrd → ExtOrd} (h γ x : ExtOrd) :
    releaseShifter τ h γ x ≤ τ x := by
  unfold releaseShifter
  split_ifs
  · exact min_le_left _ _
  · exact le_rfl

omit L in
/-- The release shifter is a normalized witness through `K` whenever the old witness is, the
split point `h` and the cap `γ` are `K`-visible and `γ` is positive. -/
theorem releaseShifter_witness {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop K) τ) {h γ : ExtOrd}
    (hh : SelfVis K h) (hγ : SelfVis K γ) (hγpos : γ ≠ ⊥) :
    Witness (gTop K) (releaseShifter τ h γ) where
  anti := hτ.anti
  vis := hτ.vis
  bot := by rw [releaseShifter_of_le bot_le, hτ.bot, min_bot_left]
  mono := by
    intro x y hxy
    by_cases hy : y ≤ h
    · rw [releaseShifter_of_le (hxy.trans hy), releaseShifter_of_le hy]
      exact min_le_min_right _ (hτ.mono hxy)
    · rw [releaseShifter_of_lt (not_le.mp hy)]
      exact (releaseShifter_le h γ x).trans (hτ.mono hxy)
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ K
    · have h1 : τ (extVisibilityReplace x kk i) = extVisibilityReplace (τ x) kk i :=
        hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi
      by_cases hx : x ≤ h
      · rw [releaseShifter_of_le hx, releaseShifter_of_le (evr_le_of_le_selfVis hh hkk hi hx), h1,
          evr_min_of_selfVis hγ hkk hi]
      · rw [releaseShifter_of_lt (not_le.mp hx),
          releaseShifter_of_lt (lt_evr_of_selfVis_lt (hh.mono hkk) (not_le.mp hx)), h1]
    · rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : τ x = ⊥ := (releaseShifter_eq_bot_iff hγpos x).mp hle
      have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
        rw [hτ.clause5 x kk (by rw [gTop_of_gt (not_le.mp hkk), hx]) i hi, hx,
          extVisibilityReplace_bot]
      rw [hle, extVisibilityReplace_bot]
      exact (releaseShifter_eq_bot_iff hγpos _).mpr h1

/-! ## Geometry of the owner's lower domain at a cutoff -/

/-- The low part of the face lies in the owner's lower domain. -/
theorem faceLe : GradedLe (R.A', min R.KA K) (C.scheme.cell L.c) :=
  ⟨L.A'_sub, (min_le_right _ _).trans_eq L.c_grade.symm⟩

theorem grade_cell_c : (C.scheme.cell L.c).2 = K := L.c_grade

/-- The owner as a present private cell. -/
def cC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC J j) := CellScheme.below.mono (L.domLe hj) L.cL

/-- The low source as a present private cell. -/
def rC {j : ℕ} (hj : K ≤ j) : C.scheme.below (effC J j) := CellScheme.below.mono (L.domLe hj) L.r

theorem lowD_cL {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.lowD hj v L.cL = v (L.cC hj) := rfl

theorem lowD_r {j : ℕ} (hj : K ≤ j) (v : C.scheme.below (effC J j) → ExtOrd) :
    L.lowD hj v L.r = v (L.rC hj) := rfl

/-- The frontier bounds the low source from below at a positive cap. -/
theorem le_r_of_lt_e {v : L.Dom → ExtOrd} {γ : ExtOrd} (hγ : SelfVis K γ) (he : γ < L.e v) :
    γ ≤ v L.r := by
  by_contra hlt
  have h1 : extVisibilityReplace (v L.r) K K ≤ γ :=
    evr_le_of_le_selfVis hγ le_rfl le_rfl (not_le.mp hlt).le
  exact absurd ((he.trans_le (min_le_right _ _)).trans_le h1) (lt_irrefl _)

/-! ## Exact frontier release -/

/-- **Exact frontier release, arbitrary root** (audit16 §2 (1), note §3.2; newapproach2 §5):
with the frontier above a positive permissible cap `γ` and every present donor non-top face
value strictly below `γ` (SHIELD), there is a lawful private section with the whole present face
literal, every value retained below `γ`, the low source exactly `γ`, the owner's value not
lowered, and frontier exactly `γ`. -/
theorem exists_release {j : ℕ} (hj : K ≤ j) {v : C.scheme.below (effC J j) → ExtOrd}
    (hv : RespectsSemanticsBelow C.rows (effC J j) v) {γ : ExtOrd} (hγ : SelfVis (effC J j).2 γ)
    (hγpos : γ ≠ ⊥) (he : γ < L.eC hj v)
    (hshield : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 ≠ ⊤ →
      v (R.privFace a h) < γ) :
    ∃ v' : C.scheme.below (effC J j) → ExtOrd, RespectsSemanticsBelow C.rows (effC J j) v' ∧
      (∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        v' (R.privFace a h) = v (R.privFace a h)) ∧
      (∀ d, min (v' d) γ = min (v d) γ) ∧ v' (L.rC hj) = γ ∧ v (L.cC hj) ≤ v' (L.cC hj) ∧
      L.eC hj v' = γ := by
  have hγK : SelfVis K γ := L.selfVis_K_of_effC hj hγ
  -- the old section on the owner's lower domain and its exact witness
  set w₀ := L.lowD hj v with hw₀def
  have hw₀ : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w₀ := L.lowD_respects hj hv
  have hLvis : SelfVis K (w₀ L.cL) := L.c_selfVis hw₀
  have hγL : γ < w₀ L.cL := he.trans_le (L.e_le_c _)
  have hγr : γ ≤ w₀ L.r := L.le_r_of_lt_e hγK he
  obtain ⟨τ, hτ, -, hread⟩ := L.exists_witness hw₀
  -- the retuned shifter and the released section on the owner's lower domain
  have hν : Witness (gTop K) (releaseShifter τ L.h γ) :=
    releaseShifter_witness hτ L.h_selfVis hγK hγpos
  set w : L.Dom → ExtOrd := fun d => releaseShifter τ L.h γ (C.rows.E L.c d) with hwdef
  have hE : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (C.rows.E L.c) := C.consistent L.c
  have hgrade : ∀ d : L.Dom, C.scheme.grade d.1 ≤ K := L.grade_dom
  -- the capped old target is lawful with the same bottom pattern
  have hcapL : extVisibilityReplace (w₀ L.cL) (C.scheme.cell L.c).2 (C.scheme.cell L.c).2 =
      w₀ L.cL := by
    rw [L.grade_cell_c]; exact hLvis
  have ht : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) (fun d => τ (C.rows.E L.c d)) := by
    have := hw₀.cap hcapL
    have heq : (fun d : L.Dom => τ (C.rows.E L.c d)) = fun d => min (w₀ d) (w₀ L.cL) :=
      funext hread
    rw [heq]; exact this
  have hw : RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w := by
    refine (map_respects_iff_rowBlockBottom hE hgrade (boundedMap_of_witness hν)).mpr ?_
    refine rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects ht) fun d => ?_
    exact releaseShifter_eq_bot_iff hγpos _
  -- values of the released section
  have hwc : w L.cL = w₀ L.cL := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.cL) = _
    rw [releaseShifter_of_lt L.h_lt_c, hread, min_self]
  have hwr : w L.r = γ := by
    change releaseShifter τ L.h γ (C.rows.E L.c L.r) = _
    rw [releaseShifter_of_le L.srcE_r_le_h, hread]
    exact min_eq_right (le_min hγr hγL.le)
  have hwcap : ∀ d, min (w d) γ = min (w₀ d) γ := by
    intro d
    change min (releaseShifter τ L.h γ (C.rows.E L.c d)) γ = _
    unfold releaseShifter
    split_ifs
    · rw [hread, min_assoc, min_self, min_assoc, min_eq_right hγL.le]
    · rw [hread, min_assoc, min_eq_right hγL.le]
  have hwface : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
      w (L.faceLow a h) = min (w₀ (L.faceLow a h)) (w₀ L.cL) := by
    intro a h
    change releaseShifter τ L.h γ (C.rows.E L.c (L.faceLow a h)) = _
    by_cases hat : R.p a.1 = ⊤
    · have hlt : L.h < C.rows.E L.c (L.faceLow a h) := L.h_lt_top a hat
      rw [releaseShifter_of_lt hlt, hread]
    · have hlt : w₀ (L.faceLow a h) < γ := hshield a (h.trans hj) hat
      unfold releaseShifter
      split_ifs
      · rw [hread, min_eq_left ((min_le_left _ _).trans hlt.le)]
      · rw [hread]
  -- restore the exact low part of the face at cap `L` inside the owner's lower domain
  have hrest : ∃ w' : L.Dom → ExtOrd, RespectsSemanticsBelow C.rows (C.scheme.cell L.c) w' ∧
      (∀ d, min (w' d) (w₀ L.cL) = min (w d) (w₀ L.cL)) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
        w' (L.faceLow a h) = w₀ (L.faceLow a h) := by
    by_cases hk : 0 < min R.KA K
    · obtain ⟨w', hw', hcap', hface'⟩ := C.bountiful.extend (R.face_mem' hk (min_le_left _ _))
        (C.scheme.cell_mem L.c) L.faceLe (hw₀.mono L.faceLe) hw hcapL (by
          intro x
          have hx : P.scheme.grade (R.face.symm (R.faceLift' (min_le_left _ _) x)).1 ≤ K := by
            rw [R.face_symm_grade]; exact x.2.2.trans (min_le_right _ _)
          have e : CellScheme.below.mono L.faceLe x =
              L.faceLow (R.face.symm (R.faceLift' (min_le_left _ _) x)) hx := by
            apply Subtype.ext
            change x.1 = (R.face (R.face.symm (R.faceLift' _ x))).1
            rw [Equiv.apply_symm_apply]
            rfl
          rw [e, hwface _ hx, min_assoc, min_self])
      refine ⟨w', hw', hcap', fun a h => ?_⟩
      have hb : GradedLe (C.scheme.cell (R.face a).1) (R.A', min R.KA K) :=
        ⟨(R.face a).2.1, le_min ((R.face_grade a).trans_le a.2.2) ((R.face_grade a).trans_le h)⟩
      exact hface' ⟨(R.face a).1, hb⟩
    · exact ⟨w, hw, fun _ => rfl, fun a h => (R.face_absent hk a h).elim⟩
  obtain ⟨w', hw', hcap', hface'⟩ := hrest
  have hw'r : w' L.r = γ := by
    have h := hcap' L.r
    rw [hwr, min_eq_left hγL.le] at h
    exact eq_of_capAgree_of_lt (x := γ) (by rw [min_eq_left hγL.le]; exact h.symm) hγL
  have hw'c : w₀ L.cL ≤ w' L.cL := by
    have h := hcap' L.cL
    rw [hwc, min_self] at h
    exact le_of_capAgree_of_le (x := w₀ L.cL) (by rw [min_self]; exact h.symm) le_rfl
  have hw'cap : ∀ d, min (w' d) γ = min (w₀ d) γ := by
    intro d
    calc min (w' d) γ = min (min (w' d) (w₀ L.cL)) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (min (w d) (w₀ L.cL)) γ := by rw [hcap' d]
      _ = min (w d) γ := by rw [min_assoc, min_eq_right hγL.le]
      _ = min (w₀ d) γ := hwcap d
  -- prescribe the released lower section into the cutoff at cap `γ`
  obtain ⟨v', hv', hcap, hlow⟩ := C.bountiful.extend (C.scheme.cell_mem L.c)
    (R.effC_mem' (L.K_pos.trans hj)) (L.domLe hj) hw' hv hγ (fun d => (hw'cap d).symm)
  have hlowD : L.lowD hj v' = w' := funext fun d => hlow d
  refine ⟨v', hv', fun a h => ?_, hcap, ?_, ?_, ?_⟩
  · by_cases hK : P.scheme.grade a.1 ≤ K
    · change L.lowD hj v' (L.faceLow a hK) = L.lowD hj v (L.faceLow a hK)
      rw [hlowD]
      exact hface' a hK
    · exact eq_of_capAgree_of_lt (hcap _).symm (hshield a h fun ht => hK (L.top_grade a.1 ht))
  · change L.lowD hj v' L.r = γ
    rw [hlowD, hw'r]
  · change L.lowD hj v L.cL ≤ L.lowD hj v' L.cL
    rw [hlowD]; exact hw'c
  · unfold eC
    rw [hlowD]
    unfold e
    rw [hw'r, evr_eq_self_of_selfVis hγK, min_eq_right (hγL.le.trans hw'c)]

end LowRef

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.CappedDonorRetarget
section _Consolidated_015

/-! # Uniform top retargeting and exact old-face restoration (audit16 §2, note §3.1)

The first of the two original-row operations of the two-threshold family: on the **unchanged
request scheme `P`**, using only its original rows and the original donor.

**Vertical gluing** (`RespectsSemanticsBelow.glue`): a lawful section on a lower grade set and a
lawful section on the full set with the same scope glue to a lawful section when, at every owner
above the lower grade, the lower section reads like the full one below the owner's own value.

**Uniform retargeting** (`retargetTops`, `retargetTops_respects`): let `u` be lawful at a cutoff
`j ≥ K`,
let `b` be positive and `K`-visible with every donor non-top value strictly below `b` and every
donor-top value at least `b`, and let `η ≥ b` be `K`-visible.  Replacing every designated
donor-top value by `η` and retaining every other value is lawful.  At a donor non-top owner the
capped target is unchanged.  At a donor-top owner `o` (grade `k ≤ K`) the original donor gives
`R_k(E_o d) < E_o t` between donor non-top and donor-top sources (`srcP_nonTop_lt_top`, from
the donor's exact witness at `o`); with `a_o` the maximum of the rounded non-top sources, the
new shifter is the exact normalized witness of `u` at `o` below `a_o`, constantly `η` above, and
bottom wherever the old witness is bottom — monotone, replacement-compatible through `k`, and
bottom-closed above `k` (`retargetShifter_witness`).  Availability uses the donor's witnesses at
designated tops and `u`'s witnesses elsewhere.  This is per-owner surgery, not one scalar
function of the values.

**Exact old-face restoration, arbitrary root** (`exists_retarget_restore`; newapproach2 §4):
given further a lawful private section whose present face values agree with `u` at every donor
non-top face cell and are at least `η` at every donor-top face cell, there is a lawful section
at the cutoff with the whole present face literally that section's, every donor non-top value
literally `u`'s, and every donor-top value at least `η`: restore only the **grade-`≤ K` part of
the face** inside the retargeted section through the effective grade `min K (arity P)` by old
`P`-bountifulness at cap `η`, then attach the unchanged higher-grade values by gluing — every
higher owner is donor non-top and lies below `b ≤ η`, so its whole locality target is unchanged.
The higher-grade face cells are donor non-top, so their prescribed values are `u`'s and the
gluing restores them too.  No bound `KA ≤ K` on the root arity is needed; an empty low part
needs no extension call.  The cap `η` is used as a bountifulness cap only through `K`, never at
a higher grade.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd AmalgamationPlan

/-! ## Vertical gluing -/

section Glue

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {sem : Semantics D}

open Classical in
/-- The glued section: the lower section on the lower set, the full section above. -/
noncomputable def glueSection {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : GradedLe (D.cell d.1) CI then w ⟨d.1, hd⟩ else q d

theorem glueSection_of_le {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) {d : D.below BJ} (hd : GradedLe (D.cell d.1) CI) :
    glueSection w q d = w ⟨d.1, hd⟩ := by
  unfold glueSection; rw [dite_eq_left hd]

theorem glueSection_of_not_le {CI BJ : Finset ι × ℕ} (w : D.below CI → ExtOrd)
    (q : D.below BJ → ExtOrd) {d : D.below BJ} (hd : ¬ GradedLe (D.cell d.1) CI) :
    glueSection w q d = q d := by
  unfold glueSection; rw [dite_eq_right hd]

/-- **Vertical gluing**: with `CI` of the same scope as `BJ` and lower grade, a lawful section
`w` on `CI` and a lawful section `q` on `BJ` glue to a lawful section on `BJ` provided that, at
every owner `Sig` of `BJ` above `CI`, `w` reads like `q` below `Sig` capped at `q Sig`. -/
theorem RespectsSemanticsBelow.glue {CI BJ : Finset ι × ℕ} (h : GradedLe CI BJ)
    (hscope : CI.1 = BJ.1) {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q)
    {w : D.below CI → ExtOrd} (hw : RespectsSemanticsBelow sem CI w)
    (hcompat : ∀ Sig : D.below BJ, ¬ GradedLe (D.cell Sig.1) CI →
      ∀ (d : D.below (D.cell Sig.1)) (hd : GradedLe (D.cell d.1) CI),
        min (w ⟨d.1, hd⟩) (q Sig) = min (q (CellScheme.below.incl Sig d)) (q Sig)) :
    RespectsSemanticsBelow sem BJ (glueSection w q) where
  orderly d := by
    by_cases hd : GradedLe (D.cell d.1) CI
    · rw [glueSection_of_le w q hd]; exact hw.orderly ⟨d.1, hd⟩
    · rw [glueSection_of_not_le w q hd]; exact hq.orderly d
  locality Sig := by
    by_cases hS : GradedLe (D.cell Sig.1) CI
    · have key := hw.locality ⟨Sig.1, hS⟩
      have heq : (fun d : D.below (D.cell Sig.1) =>
          min (glueSection w q (CellScheme.below.incl Sig d)) (glueSection w q Sig)) =
          fun d => min (w (CellScheme.below.incl ⟨Sig.1, hS⟩ d)) (w ⟨Sig.1, hS⟩) := by
        funext d
        rw [glueSection_of_le w q hS, glueSection_of_le w q (d.2.trans hS)]
        rfl
      rw [heq]; exact key
    · have key := hq.locality Sig
      have heq : (fun d : D.below (D.cell Sig.1) =>
          min (glueSection w q (CellScheme.below.incl Sig d)) (glueSection w q Sig)) =
          fun d => min (q (CellScheme.below.incl Sig d)) (q Sig) := by
        funext d
        rw [glueSection_of_not_le w q hS]
        by_cases hd : GradedLe (D.cell d.1) CI
        · rw [glueSection_of_le w q (d := CellScheme.below.incl Sig d) hd]
          exact hcompat Sig hS d hd
        · rw [glueSection_of_not_le w q (d := CellScheme.below.incl Sig d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : GradedLe (D.cell Sig.1) CI
    · have hX : GradedLe (D.cell Xi₀.1) CI :=
        ⟨by rw [hscope]; exact Xi₀.2.1, by
          change D.grade Xi₀.1 ≤ CI.2
          rw [← hg]; exact hS.2⟩
      obtain ⟨Xi, hcell, hle⟩ := hw.availability ⟨Sig.1, hS⟩ ⟨Xi₀.1, hX⟩ hs hg
      refine ⟨⟨Xi.1, Xi.2.trans h⟩, hcell, ?_⟩
      rw [glueSection_of_le w q hS, glueSection_of_le w q (d := ⟨Xi.1, Xi.2.trans h⟩) Xi.2]
      exact hle
    · obtain ⟨Xi, hcell, hle⟩ := hq.availability Sig Xi₀ hs hg
      have hX : ¬ GradedLe (D.cell Xi.1) CI := by
        intro hX
        apply hS
        refine ⟨by rw [hscope]; exact Sig.2.1, ?_⟩
        have h1 : D.grade Xi.1 = D.grade Xi₀.1 := congrArg Prod.snd hcell
        change D.grade Sig.1 ≤ CI.2
        rw [hg, ← h1]; exact hX.2
      refine ⟨Xi, hcell, ?_⟩
      rw [glueSection_of_not_le w q hS, glueSection_of_not_le w q hX]
      exact hle

end Glue

namespace CappedDonor

namespace Ref

variable {I : Type*} [Fintype I] {nP N J : ℕ} {P : SemScheme (nP + 1)} {C : SemScheme J}
  {R : Ref I nP N J P C}

/-! ## The donor's source separation at a donor-top owner -/

/-- At a donor-top owner, the original donor separates the sources: every donor non-top source
rounded at the owner's grade lies strictly below every donor-top source. -/
theorem srcP_nonTop_lt_top {j : ℕ} (o : P.scheme.below (effP nP j)) (ho : R.p o.1 = ⊤)
    (d t : P.scheme.below (P.scheme.cell o.1)) (hd : R.p d.1 ≠ ⊤) (ht : R.p t.1 = ⊤) :
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1) <
      P.rows.E o.1 t := by
  have hp := R.p_respects.toBelow (effP nP j)
  obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
    (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
    (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => R.p d.1) (fun d => d.2.2)
    (hp.orderly o).symm (hp.locality o)
  have hd' : τ (P.rows.E o.1 d) = R.p d.1 := by
    rw [hread]
    change min (R.p d.1) (R.p o.1) = _
    rw [ho, min_top_right]
  have ht' : τ (P.rows.E o.1 t) = ⊤ := by
    rw [hread]
    change min (R.p t.1) (R.p o.1) = _
    rw [ho, ht, min_top_right]
  by_contra hle
  have h := hτ.mono (not_lt.mp hle)
  rw [ht', hτ.comm_gTop _ le_rfl, hd', top_le_iff] at h
  exact TopSupport.evr_ne_top hd _ _ h

/-! ## Uniform retargeting -/

open Classical in
/-- Replace every designated donor-top value by `η`, retain every other value. -/
noncomputable def retargetTops {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    (d : P.scheme.below (effP nP j)) : ExtOrd :=
  if R.p d.1 = ⊤ then η else u d

theorem retargetTops_of_top {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    {d : P.scheme.below (effP nP j)} (h : R.p d.1 = ⊤) : retargetTops (R := R) η u d = η := by
  unfold retargetTops; rw [ite_eq_left h]

theorem retargetTops_of_nonTop {j : ℕ} (η : ExtOrd) (u : P.scheme.below (effP nP j) → ExtOrd)
    {d : P.scheme.below (effP nP j)} (h : R.p d.1 ≠ ⊤) : retargetTops (R := R) η u d = u d := by
  unfold retargetTops; rw [ite_eq_right h]

section Retarget

variable {K : ℕ} (L : R.LowRef K) {j : ℕ} {u : P.scheme.below (effP nP j) → ExtOrd}
  {b η : ExtOrd}

/-- The hypotheses of the retargeting lemma: a lawful section whose donor non-top values lie
strictly below a positive `K`-visible `b` and whose donor-top values are at least `b`, and a
`K`-visible target `η ≥ b`. -/
structure RetargetData (u : P.scheme.below (effP nP j) → ExtOrd) (b η : ExtOrd) : Prop where
  respects : RespectsSemanticsBelow P.rows (effP nP j) u
  b_vis : SelfVis K b
  b_pos : ⊥ < b
  nonTop_lt : ∀ d, R.p d.1 ≠ ⊤ → u d < b
  top_ge : ∀ d, R.p d.1 = ⊤ → b ≤ u d
  η_vis : SelfVis K η
  b_le_η : b ≤ η

variable (hj : K ≤ j) (hu : RetargetData (R := R) (K := K) u b η)

include L hj hu

omit L hj in
theorem RetargetData.retargetTops_le (d : P.scheme.below (effP nP j)) :
    retargetTops (R := R) η u d ≤ η := by
  by_cases h : R.p d.1 = ⊤
  · rw [retargetTops_of_top η u h]
  · rw [retargetTops_of_nonTop η u h]; exact ((hu.nonTop_lt d h).le.trans hu.b_le_η)

omit L hj in
theorem RetargetData.top_pos {d : P.scheme.below (effP nP j)} (h : R.p d.1 = ⊤) : ⊥ < u d :=
  hu.b_pos.trans_le (hu.top_ge d h)

omit hj in
/-- The rounded non-top sources below an owner. -/
noncomputable def RetargetData.srcMax (o : P.scheme.below (effP nP j)) : ExtOrd :=
  letI := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  (Finset.univ.filter fun d : P.scheme.below (P.scheme.cell o.1) => R.p d.1 ≠ ⊤).sup
    fun d => extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1)

omit L hj hu in
theorem RetargetData.srcMax_selfVis (o : P.scheme.below (effP nP j)) :
    SelfVis (P.scheme.grade o.1) (RetargetData.srcMax (R := R) o) :=
  TopSupport.selfVis_sup_evr _ _ _

omit L hj hu in
theorem RetargetData.le_srcMax (o : P.scheme.below (effP nP j))
    {d : P.scheme.below (P.scheme.cell o.1)} (hd : R.p d.1 ≠ ⊤) :
    P.rows.E o.1 d ≤ RetargetData.srcMax (R := R) o := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  exact (TopSupport.le_evr_self _ _).trans (Finset.le_sup (f := fun d =>
    extVisibilityReplace (P.rows.E o.1 d) (P.scheme.grade o.1) (P.scheme.grade o.1))
    (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hd⟩))

omit L hj hu in
/-- Every donor-top source below a donor-top owner exceeds the rounded non-top sources. -/
theorem RetargetData.srcMax_lt_top (o : P.scheme.below (effP nP j)) (ho : R.p o.1 = ⊤)
    {t : P.scheme.below (P.scheme.cell o.1)} (ht : R.p t.1 = ⊤) :
    RetargetData.srcMax (R := R) o < P.rows.E o.1 t := by
  let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
  have hpos : ⊥ < P.rows.E o.1 t := by
    have hp := R.p_respects.toBelow (effP nP j)
    obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
      (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
      (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => R.p d.1) (fun d => d.2.2)
      (hp.orderly o).symm (hp.locality o)
    have h := hread t
    change τ (P.rows.E o.1 t) = min (R.p t.1) (R.p o.1) at h
    rw [ht, ho, min_top_right] at h
    apply bot_lt_iff_ne_bot.mpr
    intro hbot
    rw [hbot, hτ.bot] at h
    exact bot_ne_top h
  unfold RetargetData.srcMax
  rw [Finset.sup_lt_iff hpos]
  intro d hd
  exact R.srcP_nonTop_lt_top o ho d t (Finset.mem_filter.mp hd).2 ht

/-- The shifter at a donor-top owner: the old witness where it is bottom or below the rounded
non-top sources, constantly `η` above. -/
noncomputable def retargetShifter (τ : ExtOrd → ExtOrd) (a η : ExtOrd) (x : ExtOrd) : ExtOrd :=
  if τ x = ⊥ then ⊥ else if x ≤ a then τ x else η

omit L hj hu in
theorem retargetShifter_of_bot {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (h : τ x = ⊥) :
    retargetShifter τ a η x = ⊥ := by
  unfold retargetShifter; rw [ite_eq_left h]

omit L hj hu in
theorem retargetShifter_of_le {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (hx : x ≤ a) :
    retargetShifter τ a η x = τ x := by
  unfold retargetShifter
  by_cases h : τ x = ⊥
  · rw [ite_eq_left h, h]
  · rw [ite_eq_right h, ite_eq_left hx]

omit L hj hu in
theorem retargetShifter_of_lt {τ : ExtOrd → ExtOrd} {a η x : ExtOrd} (h : τ x ≠ ⊥) (hx : a < x) :
    retargetShifter τ a η x = η := by
  unfold retargetShifter; rw [ite_eq_right h, ite_eq_right (not_le.mpr hx)]

omit L hj hu in
/-- The retargeting shifter is a normalized witness through `k` whenever the old witness is, the
split point is `k`-visible with the old witness at most `b ≤ η` there, and `η` is `k`-visible and
positive. -/
theorem retargetShifter_witness {k : ℕ} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop k) τ)
    {a b η : ExtOrd} (ha : SelfVis k a) (hτa : τ a ≤ b) (hbη : b ≤ η) (hη : SelfVis k η)
    (hηpos : ⊥ < η) : Witness (gTop k) (retargetShifter τ a η) where
  anti := hτ.anti
  vis := hτ.vis
  bot := retargetShifter_of_bot hτ.bot
  mono := by
    intro x y hxy
    by_cases hx : τ x = ⊥
    · rw [retargetShifter_of_bot hx]; exact bot_le
    have hy : τ y ≠ ⊥ := fun hy => hx (le_bot_iff.mp (hy ▸ hτ.mono hxy))
    by_cases hya : y ≤ a
    · rw [retargetShifter_of_le (hxy.trans hya), retargetShifter_of_le hya]
      exact hτ.mono hxy
    · rw [retargetShifter_of_lt hy (not_le.mp hya)]
      by_cases hxa : x ≤ a
      · rw [retargetShifter_of_le hxa]
        exact (hτ.mono hxa).trans (hτa.trans hbη)
      · rw [retargetShifter_of_lt hx (not_le.mp hxa)]
  clause5 := by
    intro x kk hle i hi
    by_cases hkk : kk ≤ k
    · by_cases hx : τ x = ⊥
      · have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
          rw [hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi, hx,
            extVisibilityReplace_bot]
        rw [retargetShifter_of_bot hx, retargetShifter_of_bot h1, extVisibilityReplace_bot]
      · have h1 : τ (extVisibilityReplace x kk i) = extVisibilityReplace (τ x) kk i :=
          hτ.clause5 x kk (by rw [gTop_of_le hkk]; exact le_top) i hi
        by_cases hxa : x ≤ a
        · have h2 : extVisibilityReplace x kk i ≤ a := evr_le_of_le_selfVis ha hkk hi hxa
          rw [retargetShifter_of_le hxa, retargetShifter_of_le h2, h1]
        · have h2 : a < extVisibilityReplace x kk i :=
            lt_evr_of_selfVis_lt (ha.mono hkk) (not_le.mp hxa)
          have h3 : τ (extVisibilityReplace x kk i) ≠ ⊥ := by
            rw [h1]; exact extVisibilityReplace_ne_bot hx _ _
          rw [retargetShifter_of_lt hx (not_le.mp hxa), retargetShifter_of_lt h3 h2,
            evr_eq_self_of_selfVis (hη.mono hkk) i]
    · -- above `k` the suppressor is bottom: bottom is closed under replacement
      rw [gTop_of_gt (not_le.mp hkk), le_bot_iff] at hle
      have hx : τ x = ⊥ := by
        by_contra hx
        unfold retargetShifter at hle
        rw [ite_eq_right hx] at hle
        split_ifs at hle with hxa
        · exact hx hle
        · exact absurd hle (ne_bot_of_gt hηpos)
      have h1 : τ (extVisibilityReplace x kk i) = ⊥ := by
        rw [hτ.clause5 x kk (by rw [gTop_of_gt (not_le.mp hkk), hx]) i hi, hx,
          extVisibilityReplace_bot]
      rw [hle, retargetShifter_of_bot h1, extVisibilityReplace_bot]

omit hj in
/-- **Uniform top retargeting is lawful** (audit16 §2, note §3.1). -/
theorem RetargetData.retargetTops_respects :
    RespectsSemanticsBelow P.rows (effP nP j) (retargetTops (R := R) η u) where
  orderly d := by
    by_cases h : R.p d.1 = ⊤
    · rw [retargetTops_of_top η u h]
      exact (hu.η_vis.mono ((L.top_grade d.1 h).trans_eq' rfl)).symm
    · rw [retargetTops_of_nonTop η u h]; exact hu.respects.orderly d
  locality o := by
    by_cases ho : R.p o.1 = ⊤
    · -- a donor-top owner: per-owner surgery on the exact witness
      obtain ⟨τ, hτ, -, hread⟩ := exists_bounded_exact_capped_witness
        (grade := fun d : P.scheme.below (P.scheme.cell o.1) => P.scheme.grade d.1)
        (c := ⟨o.1, GradedLe.refl _⟩) (p := fun d => u (CellScheme.below.incl o d))
        (fun d => d.2.2) (hu.respects.orderly o).symm (hu.respects.locality o)
      have hko : P.scheme.grade o.1 ≤ K := L.top_grade o.1 ho
      have hτa : τ (RetargetData.srcMax (R := R) o) ≤ b := by
        let _ := Fintype.ofFinite (P.scheme.below (P.scheme.cell o.1))
        unfold RetargetData.srcMax
        rw [Finset.apply_sup_eq_sup_comp τ (fun _ _ => hτ.mono.map_max) hτ.bot]
        refine Finset.sup_le fun d hd => ?_
        simp only [Function.comp_apply]
        rw [hτ.comm_gTop _ le_rfl, hread]
        change extVisibilityReplace (min (u (CellScheme.below.incl o d)) (u o)) _ _ ≤ b
        exact evr_le_of_le_selfVis hu.b_vis hko le_rfl ((min_le_left _ _).trans
          (hu.nonTop_lt _ (Finset.mem_filter.mp hd).2).le)
      have hw := retargetShifter_witness hτ (RetargetData.srcMax_selfVis (R := R) o) hτa
        hu.b_le_η (hu.η_vis.mono hko) (hu.b_pos.trans_le hu.b_le_η)
      refine hw.transformsTo fun d => ?_
      have hg : gTop (P.scheme.grade (⟨o.1, GradedLe.refl _⟩ :
          P.scheme.below (P.scheme.cell o.1)).1) (P.scheme.grade d.1) = ⊤ :=
        gTop_of_le d.2.2
      rw [hg, min_top_right, retargetTops_of_top η u ho]
      by_cases hd : R.p d.1 = ⊤
      · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd, min_self]
        have hne : τ (P.rows.E o.1 d) ≠ ⊥ := by
          rw [hread]
          change min (u (CellScheme.below.incl o d)) (u o) ≠ ⊥
          exact ne_bot_of_gt (lt_min (hu.top_pos hd) (hu.top_pos ho))
        rw [retargetShifter_of_lt hne (RetargetData.srcMax_lt_top (R := R) o ho hd)]
      · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd,
          retargetShifter_of_le (RetargetData.le_srcMax (R := R) o hd), hread]
        change min (u (CellScheme.below.incl o d)) η = min (u (CellScheme.below.incl o d)) (u o)
        rw [min_eq_left ((hu.nonTop_lt _ hd).le.trans hu.b_le_η),
          min_eq_left ((hu.nonTop_lt _ hd).le.trans (hu.top_ge o ho))]
    · -- a donor non-top owner: the capped target is unchanged
      have key := hu.respects.locality o
      have heq : (fun d : P.scheme.below (P.scheme.cell o.1) =>
          min (retargetTops (R := R) η u (CellScheme.below.incl o d))
            (retargetTops (R := R) η u o)) =
          fun d => min (u (CellScheme.below.incl o d)) (u o) := by
        funext d
        rw [retargetTops_of_nonTop η u ho]
        by_cases hd : R.p d.1 = ⊤
        · rw [retargetTops_of_top η u (d := CellScheme.below.incl o d) hd,
            min_eq_right ((hu.nonTop_lt o ho).le.trans hu.b_le_η),
            min_eq_right ((hu.nonTop_lt o ho).le.trans (hu.top_ge _ hd))]
        · rw [retargetTops_of_nonTop η u (d := CellScheme.below.incl o d) hd]
      rw [heq]; exact key
  availability Sig Xi₀ hs hg := by
    by_cases hS : R.p Sig.1 = ⊤
    · obtain ⟨Xi, hcell, hle⟩ := (R.p_respects.toBelow (effP nP j)).availability Sig Xi₀ hs hg
      have hX : R.p Xi.1 = ⊤ := top_le_iff.mp (hS ▸ hle)
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_top η u hS, retargetTops_of_top η u hX]
    · obtain ⟨Xi, hcell, hle⟩ := hu.respects.availability Sig Xi₀ hs hg
      refine ⟨Xi, hcell, ?_⟩
      rw [retargetTops_of_nonTop η u hS]
      by_cases hX : R.p Xi.1 = ⊤
      · rw [retargetTops_of_top η u hX]
        exact (hu.nonTop_lt Sig hS).le.trans hu.b_le_η
      · rw [retargetTops_of_nonTop η u hX]; exact hle

/-! ## Exact old-face restoration -/

/-- **Exact old-face restoration, arbitrary root** (audit16 §2, note §3.1; newapproach2 §4): a
lawful private section whose present face values agree with `u` at the donor non-top face cells
and are at least `η` at the donor-top face cells is matched, on the whole present face, by a
lawful section at the cutoff that retains every donor non-top value literally and puts every
donor-top value at least `η`.  Only the grade-`≤ K` part of the face goes through bountifulness;
the higher-grade face values are attached by vertical gluing. -/
theorem exists_retarget_restore {v₁ : C.scheme.below (effC J j) → ExtOrd}
    (hv₁ : RespectsSemanticsBelow C.rows (effC J j) v₁)
    (hnon : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 ≠ ⊤ →
      v₁ (R.privFace a h) = u (R.reqFace a h))
    (htop : ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j), R.p a.1 = ⊤ →
      η ≤ v₁ (R.privFace a h)) :
    ∃ u' : P.scheme.below (effP nP j) → ExtOrd, RespectsSemanticsBelow P.rows (effP nP j) u' ∧
      (∀ d, R.p d.1 ≠ ⊤ → u' d = u d) ∧ (∀ d, R.p d.1 = ⊤ → η ≤ u' d) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ j),
        u' (R.reqFace a h) = v₁ (R.privFace a h) := by
  have hw := hu.retargetTops_respects L
  -- the lower set through the effective grade `min K (arity P)`
  have hKj : GradedLe (effP nP K) (effP nP j) := effP_mono hj
  have hwK : RespectsSemanticsBelow P.rows (effP nP K)
      (fun d => retargetTops (R := R) η u (CellScheme.below.mono hKj d)) := hw.mono hKj
  have hηK : extVisibilityReplace η (effP nP K).2 (effP nP K).2 = η :=
    hu.η_vis.mono (min_le_left _ _)
  -- restore the grade-`≤ K` part of the face inside the effective grade-`K` lower set
  have hrest : ∃ u'' : P.scheme.below (effP nP K) → ExtOrd,
      RespectsSemanticsBelow P.rows (effP nP K) u'' ∧
      (∀ d, min (u'' d) η = min (retargetTops (R := R) η u (CellScheme.below.mono hKj d)) η) ∧
      ∀ (a : P.scheme.below (R.A, R.KA)) (h : P.scheme.grade a.1 ≤ K),
        u'' (R.reqFace a h) = v₁ (R.privFace a (h.trans hj)) := by
    by_cases hk : 0 < min R.KA K
    · have hv₁K : RespectsSemanticsBelow C.rows (effC J K)
          (fun d => v₁ (CellScheme.below.mono (effC_mono hj) d)) := hv₁.mono (effC_mono hj)
      obtain ⟨u'', hu'', hcap, hface⟩ := P.bountiful.extend (R.face_mem hk (min_le_left _ _))
        (effP_mem L.K_pos) R.face_le_effP (R.faceSec_respects hv₁K) hwK hηK (by
          intro a
          have ha : P.scheme.grade a.1 ≤ K := a.2.2.trans (min_le_right _ _)
          by_cases hat : R.p a.1 = ⊤
          · rw [retargetTops_of_top η u (d := CellScheme.below.mono hKj
              (CellScheme.below.mono R.face_le_effP a)) hat, min_self]
            exact (min_eq_right (htop (R.faceLift (min_le_left _ _) a) (ha.trans hj) hat)).symm
          · rw [retargetTops_of_nonTop η u (d := CellScheme.below.mono hKj
              (CellScheme.below.mono R.face_le_effP a)) hat]
            exact congrArg (fun x => min x η)
              (hnon (R.faceLift (min_le_left _ _) a) (ha.trans hj) hat).symm)
      exact ⟨u'', hu'', hcap, fun a h => hface ⟨a.1, ⟨a.2.1, le_min a.2.2 h⟩⟩⟩
    · exact ⟨fun d => retargetTops (R := R) η u (CellScheme.below.mono hKj d), hwK, fun _ => rfl,
        fun a h => (R.face_absent hk a h).elim⟩
  obtain ⟨u'', hu'', hcap, hface⟩ := hrest
  -- the values of the restored lower section
  have hlowNon : ∀ d : P.scheme.below (effP nP K), R.p d.1 ≠ ⊤ →
      u'' d = u (CellScheme.below.mono hKj d) := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_nonTop η u (d := CellScheme.below.mono hKj d) hd] at h
    exact eq_of_capAgree_of_lt h.symm ((hu.nonTop_lt _ hd).trans_le hu.b_le_η)
  have hlowTop : ∀ d : P.scheme.below (effP nP K), R.p d.1 = ⊤ → η ≤ u'' d := by
    intro d hd
    have h := hcap d
    rw [retargetTops_of_top η u (d := CellScheme.below.mono hKj d) hd, min_self] at h
    exact le_of_capAgree_of_le (x := η) (by rw [min_self]; exact h.symm) le_rfl
  have hhighNon : ∀ d : P.scheme.below (effP nP j), ¬ GradedLe (P.scheme.cell d.1) (effP nP K) →
      R.p d.1 ≠ ⊤ := by
    intro d hd ht
    exact hd ⟨Finset.subset_univ _, le_min (L.top_grade d.1 ht) (gradeP_le d.1)⟩
  refine ⟨glueSection u'' u, hu.respects.glue hKj rfl hu'' ?_, ?_, ?_, ?_⟩
  · intro Sig hS d hd
    have hSn := hhighNon Sig hS
    by_cases hdt : R.p d.1 = ⊤
    · rw [min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.b_le_η.trans
        (hlowTop ⟨d.1, hd⟩ hdt))),
        min_eq_right ((hu.nonTop_lt Sig hSn).le.trans (hu.top_ge _ hdt))]
    · rw [hlowNon ⟨d.1, hd⟩ hdt]; rfl
  · intro d hd
    by_cases h : GradedLe (P.scheme.cell d.1) (effP nP K)
    · rw [glueSection_of_le u'' u h, hlowNon ⟨d.1, h⟩ hd]; rfl
    · rw [glueSection_of_not_le u'' u h]
  · intro d hd
    have h : GradedLe (P.scheme.cell d.1) (effP nP K) :=
      ⟨Finset.subset_univ _, le_min (L.top_grade d.1 hd) (gradeP_le d.1)⟩
    rw [glueSection_of_le u'' u h]
    exact hlowTop ⟨d.1, h⟩ hd
  · intro a h
    by_cases hK : P.scheme.grade a.1 ≤ K
    · have hg : GradedLe (P.scheme.cell a.1) (effP nP K) :=
        ⟨Finset.subset_univ _, le_min hK (gradeP_le a.1)⟩
      rw [glueSection_of_le u'' u (d := R.reqFace a h) hg]
      exact hface a hK
    · have hg : ¬ GradedLe (P.scheme.cell a.1) (effP nP K) := fun hg =>
        hK (hg.2.trans (min_le_left _ _))
      rw [glueSection_of_not_le u'' u (d := R.reqFace a h) hg]
      exact (hnon a h fun ht => hK (L.top_grade a.1 ht)).symm

end Retarget

end Ref

end CappedDonor

end VaughtConjecture.Knight

end

end _Consolidated_015
