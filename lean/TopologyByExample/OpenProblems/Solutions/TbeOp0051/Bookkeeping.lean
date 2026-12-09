/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Basic

/-!
# Tomita's construction: cardinal bookkeeping

This file collects the set-theoretic bookkeeping for the transfinite construction in Tomita's
Theorem 10 (case `M = 1`), whose common definitions are in the file `Basic`.

* Initial segments of `Kap` and of `Idx` have cardinality below the continuum, and every
  countable subset of `Kap` is strictly bounded (the continuum has uncountable cofinality).
* The subgroup of the free group supported on a set of fewer than continuum indices has fewer
  than continuum elements, and there are exactly continuum injective sequences in the free group.
* A fixed enumeration `enum : Kap → Seq` composed with the first coordinate of a bijection
  `Kap ≃ Kap × Kap` lists every injective sequence continuum many times (`stageSeq`), so that
  each sequence is handled at stages outside any set of fewer than continuum stages.
* `task α` is the sequence attached to the generator `genIdx α`: the sequence `stageSeq α` if
  all its supports lie below `genIdx α`, and nothing otherwise. Every injective sequence is the
  task of continuum many stages (`exists_task_eq`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Tomita

open TopologyByExample.Wallace.TriangularPreprocess

noncomputable section

/-! ## The order on `Idx` -/

theorem genIdx_lt_genIdx {β ρ : Kap} : genIdx β < genIdx ρ ↔ β < ρ :=
  Sum.Lex.inr_lt_inr_iff

theorem badIdx_lt_genIdx (p : Fin 2 × ℕ) (α : Kap) : badIdx p < genIdx α :=
  Sum.Lex.inl_lt_inr (toLex p) α

theorem genIdx_injective : Function.Injective genIdx := fun _ _ h =>
  Sum.inr_injective (toLex.injective h)

theorem badIdx_injective : Function.Injective badIdx := fun _ _ h =>
  toLex.injective (Sum.inl_injective (toLex.injective h))

/-- Every index is a `badIdx` or a `genIdx`. -/
theorem idx_cases (x : Idx) : (∃ p, x = badIdx p) ∨ ∃ γ, x = genIdx γ := by
  rcases h : ofLex x with p | γ
  · exact Or.inl ⟨ofLex p, by rw [← toLex_ofLex x, h]; rfl⟩
  · exact Or.inr ⟨γ, by rw [← toLex_ofLex x, h]; rfl⟩

/-! ## Cardinal facts -/

theorem mk_Iio_kap_lt (α : Kap) : #(Set.Iio α) < 𝔠 := by
  have h := Cardinal.mk_Iio_lt α (by rw [mk_continuumIndex, Ordinal.type_toType])
  rwa [mk_continuumIndex] at h

theorem mk_Iic_kap_lt (α : Kap) : #(Set.Iic α) < 𝔠 := by
  rw [← Set.insert_Iio]
  exact (Cardinal.mk_insert_le).trans_lt <| Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum
    (mk_Iio_kap_lt α) (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum)

theorem exists_gt_of_countable {C : Set Kap} (hC : C.Countable) : ∃ β : Kap, ∀ γ ∈ C, γ < β :=
  exists_strict_upperBound_of_countable hC

theorem mk_range_badIdx_lt : #(Set.range badIdx) < 𝔠 :=
  (Cardinal.le_aleph0_iff_set_countable.mpr (Set.countable_range badIdx)).trans_lt
    Cardinal.aleph0_lt_continuum

theorem mk_Iio_idx_lt (s : Idx) : #(Set.Iio s) < 𝔠 := by
  rcases idx_cases s with ⟨p, rfl⟩ | ⟨α, rfl⟩
  · refine (Cardinal.mk_le_mk_of_subset ?_).trans_lt mk_range_badIdx_lt
    intro x hx
    rcases idx_cases x with ⟨q, rfl⟩ | ⟨γ, rfl⟩
    · exact ⟨q, rfl⟩
    · exact absurd hx Sum.Lex.not_inr_lt_inl
  · have hsub : Set.Iio (genIdx α) ⊆ Set.range badIdx ∪ genIdx '' Set.Iio α := by
      intro x hx
      rcases idx_cases x with ⟨q, rfl⟩ | ⟨γ, rfl⟩
      · exact Or.inl ⟨q, rfl⟩
      · exact Or.inr ⟨γ, genIdx_lt_genIdx.mp hx, rfl⟩
    refine (Cardinal.mk_le_mk_of_subset hsub).trans_lt <| (Cardinal.mk_union_le _ _).trans_lt <|
      Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum mk_range_badIdx_lt <|
        Cardinal.mk_image_le.trans_lt (mk_Iio_kap_lt α)

theorem mk_supported_lt {I : Set Idx} (hI : #I < 𝔠) : #(supported I) < 𝔠 := by
  classical
  have h1 : #(supported I) = #(I →₀ ℤ) :=
    Cardinal.mk_congr (Finsupp.supportedEquivFinsupp (M := ℤ) (R := ℤ) I).toEquiv
  have h2 : #(I →₀ ℤ) ≤ #(List (I × ℤ)) :=
    (Cardinal.mk_le_of_injective (Finsupp.graph_injective I ℤ)).trans
      (Cardinal.mk_le_of_surjective List.toFinset_surjective)
  have h3 : #(I × ℤ) < 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_int]
    exact Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hI Cardinal.aleph0_lt_continuum
  rw [h1]
  exact h2.trans_lt <| (Cardinal.mk_list_le_max _).trans_lt <|
    max_lt Cardinal.aleph0_lt_continuum h3

theorem mk_idx : #Idx = 𝔠 := by
  change #((Fin 2 × ℕ) ⊕ Kap) = 𝔠
  rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, mk_continuumIndex]
  have hc : #(Fin 2 × ℕ) ≤ 𝔠 :=
    (Cardinal.mk_le_aleph0 (α := Fin 2 × ℕ)).trans Cardinal.aleph0_le_continuum
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum hc

theorem mk_free : #Free = 𝔠 := by
  have : Infinite Idx := Cardinal.aleph0_le_mk_iff.mp <| by
    simpa only [mk_idx] using Cardinal.aleph0_le_continuum
  change #(Idx →₀ ℤ) = 𝔠
  rw [Cardinal.mk_finsupp_of_infinite, mk_idx, Cardinal.mk_int]
  exact max_eq_left Cardinal.aleph0_le_continuum

theorem mk_seq : #Seq = 𝔠 := by
  apply le_antisymm
  · refine (Cardinal.mk_subtype_le _).trans_eq ?_
    rw [Cardinal.mk_arrow, mk_free, Cardinal.mk_nat]
    simpa only [Cardinal.lift_id] using Cardinal.continuum_power_aleph0
  · rw [← mk_continuumIndex]
    let f : Kap → Seq := fun α =>
      ⟨fun n => Finsupp.single (genIdx α) (n : ℤ), fun m n h => by
        simpa using congrArg (fun z : Free => z (genIdx α)) h⟩
    refine Cardinal.mk_le_of_injective (f := f) fun α β h => ?_
    have h1 := congrArg (fun s : Seq => s.val 1 (genIdx α)) h
    by_contra hne
    have hne' : genIdx β ≠ genIdx α := fun e => hne (genIdx_injective e).symm
    simp [f, hne'] at h1

/-! ## Bookkeeping -/

/-- A fixed bijection of `Kap` with the injective sequences of the free group. -/
def enumEquiv : Kap ≃ Seq :=
  Classical.choice (Cardinal.eq.mp (mk_continuumIndex.trans mk_seq.symm))

/-- A fixed surjection of `Kap` onto the injective sequences of the free group. -/
def enum : Kap → Seq := enumEquiv

theorem enum_surjective : Function.Surjective enum :=
  enumEquiv.surjective

theorem mk_kap_prod : #(Kap × Kap) = 𝔠 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, mk_continuumIndex]
  exact Cardinal.mul_eq_self Cardinal.aleph0_le_continuum

/-- A fixed bijection of `Kap` with `Kap × Kap`. -/
def pairEquiv : Kap ≃ Kap × Kap :=
  Classical.choice (Cardinal.eq.mp (mk_continuumIndex.trans mk_kap_prod.symm))

/-- The sequence handled at stage `α`. -/
def stageSeq (α : Kap) : Seq := enum (pairEquiv α).fst

theorem exists_stageSeq_eq_notMem (h : Seq) {Y : Set Kap} (hY : #Y < 𝔠) :
    ∃ α, α ∉ Y ∧ stageSeq α = h := by
  obtain ⟨γ, hγ⟩ := enum_surjective h
  let f : Kap → Kap := fun β => pairEquiv.symm (γ, β)
  have hf : Function.Injective f := fun a b hab => by
    simpa [f] using hab
  have hrange : ¬ Set.range f ⊆ Y := by
    intro hsub
    have := (Cardinal.mk_le_mk_of_subset hsub).trans_lt hY
    rw [Cardinal.mk_range_eq f hf, mk_continuumIndex] at this
    exact lt_irrefl _ this
  obtain ⟨_, ⟨β, rfl⟩, hβ⟩ := Set.not_subset.mp hrange
  exact ⟨f β, hβ, by simp [stageSeq, f, hγ]⟩

theorem exists_stageSeq_eq (h : Seq) (β : Kap) : ∃ α, β < α ∧ stageSeq α = h := by
  obtain ⟨α, hα, he⟩ := exists_stageSeq_eq_notMem h (mk_Iic_kap_lt β)
  exact ⟨α, not_le.mp hα, he⟩

open scoped Classical in
/-- The task attached to the generator `genIdx α`: the sequence `stageSeq α` when all of its
supports lie below `genIdx α`. -/
def task (α : Kap) : Option Seq :=
  if ∀ k, ↑((stageSeq α).val k).support ⊆ Set.Iio (genIdx α) then some (stageSeq α) else none

theorem task_support {α : Kap} {h : Seq} (hα : task α = some h) (k : ℕ) :
    ↑(h.val k).support ⊆ Set.Iio (genIdx α) := by
  unfold task at hα
  split_ifs at hα with hc
  cases hα
  exact hc k

theorem exists_task_eq (h : Seq) {Y : Set Kap} (hY : #Y < 𝔠) :
    ∃ ρ, ρ ∉ Y ∧ task ρ = some h := by
  let C : Set Kap := ⋃ k, genIdx ⁻¹' ↑(h.val k).support
  have hC : C.Countable := Set.countable_iUnion fun k =>
    ((h.val k).support.finite_toSet.preimage genIdx_injective.injOn).countable
  obtain ⟨β, hβ⟩ := exists_gt_of_countable hC
  have hY' : #(Y ∪ Set.Iic β : Set Kap) < 𝔠 :=
    (Cardinal.mk_union_le _ _).trans_lt <|
      Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hY (mk_Iic_kap_lt β)
  obtain ⟨ρ, hρ, he⟩ := exists_stageSeq_eq_notMem h hY'
  have hβρ : β < ρ := not_le.mp fun hle => hρ (Or.inr hle)
  refine ⟨ρ, fun hy => hρ (Or.inl hy), ?_⟩
  have hsupp : ∀ k, ↑((stageSeq ρ).val k).support ⊆ Set.Iio (genIdx ρ) := by
    intro k x hx
    rw [he] at hx
    rcases idx_cases x with ⟨p, rfl⟩ | ⟨γ, rfl⟩
    · exact badIdx_lt_genIdx p ρ
    · exact genIdx_lt_genIdx.mpr ((hβ γ (Set.mem_iUnion.mpr ⟨k, hx⟩)).trans hβρ)
  rw [task]
  split_ifs with hc
  · rw [he]
  · exact absurd hsupp hc

end

end TopologyByExample.Tomita
