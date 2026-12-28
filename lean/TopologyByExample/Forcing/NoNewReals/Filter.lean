/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Criterion
public import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# Generic filters on submodels

A filter on a countable elementary submodel `K` which meets all dense subsets in `K` of a stage of
an iteration, and conditions which are lower bounds of such filters.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {θ N K a b c g o p q r s t v w x y : ZFSet.{u}}

/-- The set `g` of conditions of the stage `a` in `K` is upward closed in `K`, and meets the dense
subsets of the stage in `K`. -/
structure Filt (S : CSIterSpec M κ) (K a g : ZFSet.{u}) : Prop where
  sub : ∀ t ∈ g, t ∈ K ∧ t ∈ (full S).P ∧ dom t ⊆ a
  up : ∀ t ∈ g, ∀ t' ∈ K, dom t' ⊆ a → (full S).Le t t' → t' ∈ g
  meets : ∀ D ∈ K, (∀ x ∈ D, x ∈ (full S).P ∧ dom x ⊆ a) →
    (∀ x ∈ (full S).P, dom x ⊆ a → ∃ d ∈ D, (full S).Le d x) → ∃ u ∈ D, u ∈ g

/-- The condition `q` is a lower bound of `g`. -/
@[expose] def LB (S : CSIterSpec M κ) (q g : ZFSet.{u}) : Prop := ∀ t ∈ g, (full S).Le q t

/-- Lower bounds of filters are generic for the submodel. -/
theorem Filt.genAt (h : Filt S K b g) (hq : q ∈ (full S).P) (hqb : dom q ⊆ b) (hl : LB S q g) :
    GenAt S b K q := by
  refine ⟨hq, hqb, fun D hD hDs hDd v hv hvb hvq ↦ ?_⟩
  obtain ⟨u, hu, hug⟩ := h.meets D hD hDs hDd
  exact ⟨u, hu, (h.sub u hug).1, v, hv, hvb, .refl hv, hvq.trans (hl u hug)⟩

/-- Elements of the submodel which are not incompatible with a filter belong to it. -/
theorem Filt.mem_of (h : Filt S K b g) (hK : Model M.carrier θ K) (hP : (full S).P ∈ K)
    (hl : (full S).le ∈ K) (hbK : b ∈ K) (hsK : s ∈ K) (hsb : dom s ⊆ b)
    (hc : ∀ t ∈ g, ∃ w, dom w ⊆ b ∧ (full S).Le w t ∧ (full S).Le w s) : s ∈ g := by
  let D := ZFSet.sep (fun x ↦ dom x ⊆ b ∧ (ZFSet.pair x s ∈ (full S).le ∨
    ∀ y ∈ (full S).P, dom y ⊆ b → ZFSet.pair y x ∈ (full S).le → ZFSet.pair y s ∉ (full S).le))
      (full S).P
  have hR : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ 0) ⊆ ρ 1 ∧ (ZFSet.pair (ρ 0) (ρ 2) ∈ ρ 3 ∨
      ∀ y ∈ ρ 4, dom y ⊆ ρ 1 → ZFSet.pair y (ρ 0) ∈ ρ 3 → ZFSet.pair y (ρ 2) ∉ ρ 3) :=
    (pureDelta0_dom_subset 0 1).and ((PureDelta0.pair_mem 0 2 3).or (.ball 4
      ((pureDelta0_dom_subset 0 2).imp ((PureDelta0.pair_mem 0 1 4).imp
        (PureDelta0.pair_mem 0 3 4).not))))
  have hD : D ∈ K := hK.sep hP hR [b, s, (full S).le, (full S).P] (by simp [hbK, hsK, hl, hP])
    fun _ _ ↦ Iff.rfl
  obtain ⟨u, hu, hug⟩ := h.meets D hD (fun x hx ↦
    ⟨(ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2.1⟩) fun x hx hxb ↦ by
      by_cases hy : ∃ y ∈ (full S).P, dom y ⊆ b ∧ (full S).Le y x ∧ (full S).Le y s
      · obtain ⟨y, hy, hyb, hyx, hys⟩ := hy
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyb, .inl hys⟩, hyx⟩
      · push Not at hy
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxb, .inr hy⟩, .refl hx⟩
  rcases (ZFSet.mem_sep.mp hu).2.2 with h' | h'
  · exact h.up u hug s hsK hsb h'
  · obtain ⟨w, hwb, hwu, hws⟩ := hc u hug
    exact (h' w hwu.mem_left hwb hwu hws).elim

/-- The entry at `c` of a condition in a submodel belongs to the submodel. -/
theorem entryAt_mem (ho : TopName S o) (hc : c ∈ κ) (hK : Model M.carrier θ K) (hoK : o ∈ K)
    (hcK : c ∈ K) (hp : p ∈ (full S).P) (hpK : p ∈ K) : entryAt o c p ∈ K := by
  rcases entryAt_eq ho hc hp with h | ⟨-, h⟩
  · rw [← apply_eq_of_mem (spec_of hp).2.1 h]
    exact elemSubmodel_apply_mem hK.mem hK.regular hK.elem.2.2 hpK hcK (spec_of hp).2.1
      (mem_dom.mpr ⟨_, h⟩)
  · rw [h]
    exact elemSubmodel_apply_mem hK.mem hK.regular hK.elem.2.2 hoK hcK ho.func (ho.dom_subset hc)

section Entry

variable (ho : TopName S o) (hc : c ∈ κ)

include ho hc

/-- The entry at `c` is a name for an element of the iterand. -/
theorem entryAt_B (hp : p ∈ (full S).P) : entryAt o c p ∈ (csIterStageQ M S hc).B := by
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  exact (entry (pad_le ho hC hCκ hCc (ZFSet.mem_insert_of_mem κ hc) hp).mem_left hc
    (mem_dom_pad_self ho hc)).1

/-- The value of the entry at `c` belongs to the iterand if the generic filter contains the
restriction. -/
theorem val_entryAt_mem (hp : p ∈ (full S).P) {G : Set ZFSet.{u}}
    (hG : IsGeneric (before S hc) G) (hpG : restrict p c ∈ G) :
    val G (entryAt o c p) ∈ ((csIterStageQ M S hc).eval hG).P := by
  obtain ⟨hC, hCκ, hCc⟩ := pad_args hc S.κ_mem
  set Q := csIterStageQ M S hc
  obtain ⟨hB, hf⟩ := entry (pad_le ho hC hCκ hCc (ZFSet.mem_insert_of_mem κ hc) hp).mem_left hc
    (mem_dom_pad_self ho hc)
  rw [restrict_pad] at hf
  rw [Q.eval_P hG]
  exact (truth_mem hG (TransitiveModel.trans Q.B_mem hB) Q.Q_P_mem (Q.B_names _ hB)
    Q.Q_P_name).mpr ⟨_, hpG, hf⟩

end Entry

/-- The order of the values of the entries at `c`, for a tree stage. -/
theorem TreeStage.entry_condLe (hS : TreeStage S o c) (hc : c ∈ κ) (h : (full S).Le p q)
    (hqc : dom q ⊆ insert c c) {G : Set ZFSet.{u}} (hG : IsGeneric (before S hc) G)
    (hpG : restrict p c ∈ G) : CondLe (val G (entryAt o c p)) (val G (entryAt o c q)) := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  have := le_entry hS.top hc h.mem_left h.mem_right hqc (t := restrict p c) dom_restrict_subset
    (.refl (restrict_mem_P hcI h.mem_left)) (restrict_le hcI h) (fun w hw _ _ ↦ hw.trans h) hG hpG
  rw [hS.eval hc G hG] at this
  exact (le_iff.mp this).2.2

/-- Extend a condition at a successor by checking the order of a single entry
in every intermediate extension containing the stronger prefix. -/
theorem insert_le_of_eval (ho : TopName S o) (hc : c ∈ κ) (ht : t ∈ (full S).P)
    (htc : dom t ⊆ insert c c) (hqc : dom q ⊆ c) (hqt : (full S).Le q (restrict t c))
    {σ : ZFSet.{u}} (hσ : σ ∈ (csIterStageQ M S hc).B)
    (hf : ForcesMem (before S hc) q σ (csIterStageQ M S hc).qP)
    (hle : ∀ G (hG : IsGeneric (before S hc) G), q ∈ G →
      ((csIterStageQ M S hc).eval hG).Le (val G σ) (val G (entryAt o c t))) :
    (full S).Le (insert (ZFSet.pair c σ) q) t := by
  have hcI := ZFSet.mem_insert_of_mem κ hc
  let P := before S hc
  let Q := csIterStageQ M S hc
  have hqP : q ∈ P.P := (mem_stage hcI).mpr ⟨hqt.mem_left, hqc⟩
  obtain ⟨hz, hzr, hzt, -⟩ := splice_spec hcI ht hqc hqt
  have hzd : dom (splice q c t) ⊆ insert c c := fun y hy ↦ by
    rcases mem_dom_splice.mp hy with h | h
    exacts [ZFSet.mem_insert_of_mem _ (hqc h), htc h.1]
  have hze : entryAt o c (splice q c t) = entryAt o c t := by
    refine entryAt_of ho hc hz ((entryAt_eq ho hc ht).imp (fun h ↦ ?_) fun h ↦
      ⟨fun h' ↦ ?_, h.2⟩)
    · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨h, _, _, rfl, ZFSet.mem_irrefl _⟩))
    · rcases mem_dom_splice.mp h' with h' | h'
      exacts [ZFSet.mem_irrefl _ (hqc h'), h.1 h'.1]
  have hσM := TransitiveModel.trans Q.B_mem hσ
  have heB := entryAt_B ho hc ht
  have hins := insert_le ho hc hz hzd hσ (by rwa [hzr]) (by
    rw [hzr, hze]
    refine (forcesMem_iff_forall_generic M P hqP (opairName_mem (empty_mem _) hσM
      (TransitiveModel.trans Q.B_mem heB)) Q.Q_le_mem (isName_opairName P.one_mem_P
        (Q.B_names _ hσ) (Q.B_names _ heB)) Q.Q_le_name).mpr fun G hG hqG ↦ ?_
    rw [val_opairName (show ∅ ∈ G from hG.one_mem), ← Q.eval_le hG]
    exact hle G hG hqG)
  rw [hzr] at hins
  exact hins.trans hzt

end TopologyByExample.Forcing.NoNewReals
