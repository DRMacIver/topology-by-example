/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Elementary.DiamondTable
public import TopologyByExample.Forcing.Boolean.Elementary.Height

/-!
# Guessing the numbering at a proper cut

Give each stage a distinct subset of the first uncountable ordinal.
In a countable elementary model its trace determines the stage among
the stages of that model. At each proper cut choose any numbering of
the preceding stages by countable ordinals. Use the diamond table
to guess two relations on these ordinals, reporting the bits of each
subset and the order on the range. On the diagonal the order relation
records the range itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {d p b δ i j e A B D θ K α β : ZFSet.{u}}

/-- Inclusion for two sets in an elementary model can be checked on their traces. -/
theorem Elementary.ElemModel.subset_of_trace (h : ElemModel V θ K) (ha : A ∈ K) (hb : B ∈ K)
    (he : ∀ x ∈ K, x ∈ A → x ∈ B) : A ⊆ B := by
  intro x hx
  by_contra hn
  obtain ⟨y, hy, ha', hb'⟩ := h.find ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 2).not)
    [A, B] (by simp [ha, hb]) (P := fun y ↦ y ∈ A ∧ y ∉ B) (fun _ _ ↦ Iff.rfl)
    ⟨x, h.down (h.member ha) hx, hx, hn⟩
  exact hb' (he _ hy ha')

namespace CaptureSmall

open DiamondTable

/-- A diamond table with distinct subsets assigned to the stages. -/
structure StageCodes (V : Set ZFSet.{u}) [TransitiveModel V] (d p b : ZFSet.{u}) : Prop
    extends DiamondTable V d p where
  /-- The assignment is internal. -/
  labels : b ∈ V
  /-- Distinct stages have different labels. -/
  stages : IsInjection (aleph2In V) (powersetIn V (aleph1In V)) b

theorem exists_stageCodes (h : DiamondIn V) : ∃ d p b, StageCodes V d p b := by
  obtain ⟨d, p, ht⟩ := exists_table h
  have ho := aleph1In_mem (M := V)
  have hi : HasInjectionIn V (aleph2In V) (powersetIn V (aleph1In V)) := by
    apply hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem ho) ho
    intro hc
    exact not_hasSurjectionIn_powersetIn ho (hasSurjectionIn_of_hasInjectionIn
      (powersetIn_mem ho) ho ((mem_powersetIn ho).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hc)
  obtain ⟨b, hb, h⟩ := hi
  exact ⟨d, p, b, ht, hb, h⟩

/-- The predicted comparison, including equality. -/
def later (d p δ α β : ZFSet.{u}) := entry d p δ (zfNat 1) α β

/-- Look up the stage by matching all bits of its trace. -/
def numbered (d p b δ i α : ZFSet.{u}) := later d p δ α α ∧
  ∀ β ∈ δ, entry d p δ ∅ α β ↔ β ∈ apply b i

/-- The prediction is correct on the stages of A. -/
structure Compression (d p b δ e A : ZFSet.{u}) : Prop where
  /-- All numbers are below the height. -/
  range : ∀ i ∈ A, apply e i ∈ δ
  /-- The label determines the unique number for each stage. -/
  lookup : ∀ i ∈ A, ∀ α ∈ δ, numbered d p b δ i α ↔ α = apply e i
  /-- The guessed upper interval is exactly the image of the upper interval in A. -/
  interval : ∀ i ∈ A, ∀ β ∈ δ, later d p δ (apply e i) β ↔ ∃ l ∈ A, l ∉ i ∧ β = apply e l
  /-- The guessed range contains only the numbers of stages in A. -/
  of_later : ∀ β ∈ δ, later d p δ β β → ∃ l ∈ A, β = apply e l
  /-- Different stages of A have different numbers. -/
  inj : ∀ i ∈ A, ∀ l ∈ A, apply e i = apply e l → i = l

namespace StageCodes

variable (h : StageCodes V d p b)
include h

/-- The trace of a stage label identifies the stage in the model. -/
theorem separate (hk : ElemModel V θ K) (hb : b ∈ K)
    (hi : i ∈ K ∩ aleph2In V) (hj : j ∈ K ∩ aleph2In V)
    (he : ∀ ξ ∈ K ∩ aleph1In V, ξ ∈ apply b i ↔ ξ ∈ apply b j) : i = j := by
  obtain ⟨hi, hi'⟩ := ZFSet.mem_inter.mp hi
  obtain ⟨hj, hj'⟩ := ZFSet.mem_inter.mp hj
  have hu := hk.lookup hb hi
  have hv := hk.lookup hb hj
  have hi'' := ((mem_powersetIn aleph1In_mem).mp (apply_mem_codomain h.stages.1 hi')).2
  have hj'' := ((mem_powersetIn aleph1In_mem).mp (apply_mem_codomain h.stages.1 hj')).2
  apply h.stages.apply_inj hi' hj'
  exact ZFSet.ext fun _ ↦ ⟨fun h ↦ hk.subset_of_trace hu hv (fun _ hξ ha ↦
    (he _ (ZFSet.mem_inter.mpr ⟨hξ, hi'' ha⟩)).mp ha) h,
    fun h ↦ hk.subset_of_trace hv hu (fun _ hξ ha ↦
      (he _ (ZFSet.mem_inter.mpr ⟨hξ, hj'' ha⟩)).mpr ha) h⟩

/-- Every fixed numbering is predicted correctly at all model heights
in a stationary subset of the first uncountable ordinal. -/
theorem guess_cut (hj : j ∈ aleph2In V) (he : e ∈ V) (hi : IsInjection j (aleph1In V) e) :
    ∃ σ ∈ V, IsStationaryIn V σ ∧
      ∀ θ K, ElemModel V θ K → p ∈ K → b ∈ K → e ∈ K → K ∩ aleph1In V ∈ σ →
        Compression d p b (K ∩ aleph1In V) e (K ∩ j) := by
  let R (n α β : ZFSet.{u}) := ∃ i ∈ j, α = apply e i ∧
    ((n = ∅ ∧ β ∈ apply b i) ∨ (n ≠ ∅ ∧ ∃ l ∈ j, l ∉ i ∧ β = apply e l))
  have hr : Definable3 V R := by
    have hj' := trans aleph2In_mem hj
    have hb := h.labels
    unfold R
    zfdef [def_app, app_mem]
  obtain ⟨σ, hm, hs, hg⟩ := h.guess hr
  refine ⟨σ, hm, hs, fun θ K hk hp hb he' hd ↦ ?_⟩
  let δ := K ∩ aleph1In V
  have hδ := hg θ K hk hp hd
  have hR (α) (ha : α ∈ δ) (β) (hb : β ∈ δ) :
      later d p δ α β ↔ ∃ i ∈ j, α = apply e i ∧ ∃ l ∈ j, l ∉ i ∧ β = apply e l := by
    unfold later
    rw [hδ _ (zfNat_mem_omega 1) _ ha _ hb]
    have hn : zfNat.{u} 1 ≠ ∅ := by
      have hz : (∅ : ZFSet.{u}) ∈ zfNat 1 := ZFSet.mem_insert _ _
      exact fun h ↦ ZFSet.notMem_empty _ (h ▸ hz)
    simp [R, hn]
  have hu (i) (hi' : i ∈ K ∩ j) : apply e i ∈ δ := by
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hi'
    exact ZFSet.mem_inter.mpr ⟨hk.lookup he' h₁, apply_mem_codomain hi.1 h₂⟩
  have hl (i) (hi' : i ∈ K ∩ j) (β) (hβ : β ∈ δ) :
      later d p δ (apply e i) β ↔ ∃ l ∈ K ∩ j, l ∉ i ∧ β = apply e l := by
    rw [hR _ (hu i hi') β hβ]
    have ht := (ZFSet.mem_inter.mp hi').2
    constructor
    · rintro ⟨i', hi'', heq, l, hl, hn, rfl⟩
      obtain rfl := hi.apply_inj ht hi'' heq
      exact ⟨l, ZFSet.mem_inter.mpr ⟨(hk.apply_mem_iff he' hi hl).mp
        (ZFSet.mem_inter.mp hβ).1, hl⟩, hn, rfl⟩
    rintro ⟨l, h', hn, heq⟩
    exact ⟨i, ht, rfl, l, (ZFSet.mem_inter.mp h').2, hn, heq⟩
  have hbit (i) (hi' : i ∈ K ∩ j) (β) (hβ : β ∈ δ) :
      entry d p δ ∅ (apply e i) β ↔ β ∈ apply b i := by
    rw [hδ _ ZFSet.omega_zero _ (hu _ hi') _ hβ]
    have ht := (ZFSet.mem_inter.mp hi').2
    simp only [R, ne_eq, not_true_eq_false, false_and, true_and, or_false]
    constructor
    · rintro ⟨i', hi'', heq, h'⟩
      obtain rfl := hi.apply_inj ht hi'' heq
      exact h'
    exact fun h' ↦ ⟨i, ht, rfl, h'⟩
  have hrange (α) (hα : α ∈ δ) (h₁ : later d p δ α α) : ∃ k ∈ K ∩ j, α = apply e k := by
    obtain ⟨k, hk', rfl, -⟩ := (hR _ hα _ hα).mp h₁
    exact ⟨k, ZFSet.mem_inter.mpr ⟨(hk.apply_mem_iff he' hi hk').mp
      (ZFSet.mem_inter.mp hα).1, hk'⟩, rfl⟩
  refine ⟨hu, ?_, hl, hrange, fun _ h _ h' ↦
    hi.apply_inj (ZFSet.mem_inter.mp h).2 (ZFSet.mem_inter.mp h').2⟩
  intro i hi' α hα
  constructor
  · rintro ⟨h₁, h₂⟩
    obtain ⟨k, hm', rfl⟩ := hrange α hα h₁
    have hsub : K ∩ j ⊆ K ∩ aleph2In V := fun _ hz ↦
      let ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp hz
      ZFSet.mem_inter.mpr ⟨h₁, isOrdinal_aleph2In.isTransitive _ hj h₂⟩
    have heq := h.separate hk hb (hsub hm') (hsub hi') fun β hβ ↦
      (hbit k hm' β hβ).symm.trans (h₂ β hβ)
    exact congrArg (apply e) heq
  rintro rfl
  exact ⟨(hl _ hi' _ hα).mpr ⟨_, hi', ZFSet.mem_irrefl _, rfl⟩, hbit i hi'⟩

end StageCodes

end CaptureSmall

end TopologyByExample.Forcing
