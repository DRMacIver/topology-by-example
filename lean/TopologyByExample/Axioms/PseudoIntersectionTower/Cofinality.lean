/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Gap

/-!
# The smaller side of a gap

If every small collection of lower endpoints is bounded strictly by another, recursively
match the upper endpoints with increasing lower endpoints. The nested intervals then have
a common selector on infinitely many rows. Hence some family of size below `𝔭` must be
cofinal on the lower side. Its minimum possible size is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument.Gap

variable {I : Set ℕ} {a b : Stage → ℕ → ℕ}

/-- A set of indices cofinal among the lower endpoints under eventual domination. -/
def Covers (I : Set ℕ) (a : Stage → ℕ → ℕ) (S : Set Stage) : Prop :=
  ∀ i, ∃ j ∈ S, ∀ᶠ n in along I, a i n ≤ a j n

/-- The decided comparisons give a strict upper bound for any noncofinal family. -/
theorem dominates (h : Gap I a b) {S : Set Stage} (hs : ¬Covers I a S) :
    ∃ j, ∀ i ∈ S, ∀ᶠ n in along I, a i n < a j n := by
  unfold Covers at hs
  rw [not_forall] at hs
  obtain ⟨j, hj⟩ := hs
  exact ⟨j, fun i hi ↦ (h.compare j i).resolve_left (fun he ↦ hj ⟨i, hi, he⟩)⟩

private theorem small_cover (h : Gap I a b) (hp : pseudoIntersectionNumber < 𝔱) :
    ∃ S : Set Stage, #S < pseudoIntersectionNumber ∧ Covers I a S := by
  classical
  by_contra! hn
  have H (i : Stage) (f : Iio i → Stage) :
      ∃ j, ∀ k ∈ insert i (range f), ∀ᶠ n in along I, a k n < a j n :=
    h.dominates (hn _ (mk_insert_le.trans_lt
      (add_one_lt_of_lt uncountable_p.le (mk_range_le.trans_lt (stage_lt i)))))
  let d : Stage → Stage := wellFounded_lt.fix fun i rec ↦
    (H i fun j ↦ rec j.val j.property).choose
  have hd (i : Stage) : ∀ k ∈ insert i (d '' Iio i), ∀ᶠ n in along I, a k n < a (d i) n := by
    have he : d i = (H i fun j ↦ d j.val).choose := by
      conv => lhs; unfold d; rw [WellFounded.fix_eq]
    rw [he]
    rintro k (rfl | ⟨j, hj, rfl⟩)
    · exact (H _ _).choose_spec _ (mem_insert _ _)
    · exact (H i fun j ↦ d j.val).choose_spec _ (mem_insert_of_mem _
        (mem_range_self (⟨j, hj⟩ : Iio i)))
  let P (i : Stage) (n : ℕ) (x : Fin (n + 1)) := a (d i) n < x.val ∧ x.val ≤ b i n
  have hi (i) : ∀ᶠ n in along I, ∃ x, P i n x := by
    filter_upwards [h.between (d i) i] with n hn
    exact ⟨⟨b i n, Nat.lt_succ_of_le (h.bound i n)⟩, hn, le_rfl⟩
  have hdec (i j) (hij : i < j) : ∀ᶠ n in along I, ∀ x, P j n x → P i n x := by
    filter_upwards [h.decreasing i j hij,
      hd j _ (mem_insert_of_mem _ (mem_image_of_mem d hij))] with n hb ha
    exact fun _ hx ↦ ⟨ha.trans hx.1, hx.2.trans hb.le⟩
  obtain ⟨x, J, hJ, hJI, hx⟩ := select_chain h.infinite (mk_stage.trans_lt hp) P hi hdec
  apply h.empty J hJ hJI (fun n ↦ (x n).val) _ (fun i ↦ (hx i).mono fun _ h ↦ h.2)
  intro i
  filter_upwards [(hd i i (mem_insert _ _)).filter_mono (along_mono hJI), hx i] with n ha h
  exact ha.trans h.1

private theorem infinite_cover (h : Gap I a b) {S : Set Stage} (hs : Covers I a S) :
    S.Infinite := by
  classical
  intro hfin
  let d := fun n ↦ hfin.toFinset.sup (fun i ↦ a i n)
  refine h.empty I h.infinite .rfl (fun n ↦ d n + 1) (fun i ↦ ?_) (fun i ↦ ?_)
  · obtain ⟨j, hj, he⟩ := hs i
    filter_upwards [he] with n hn
    exact Nat.lt_succ_of_le (hn.trans (Finset.le_sup (f := fun i ↦ a i n)
      (hfin.mem_toFinset.2 hj)))
  · filter_upwards [h.between i i, hfin.eventually_all.2 (fun j _ ↦ h.between j i)] with n hh hn
    exact (Finset.sup_lt_iff (Nat.zero_lt_of_lt hh)).2 fun j hj ↦ hn j (hfin.mem_toFinset.1 hj)

/-- Enumerate a cofinal family of least size. Each initial segment of this enumeration
is strictly bounded by some lower endpoint. No regularity of `𝔭` is assumed. -/
theorem basis (h : Gap I a b) (hp : pseudoIntersectionNumber < 𝔱) :
    ∃ (κ : Cardinal.{0}) (_ : ℵ₀ ≤ κ) (_ : κ < pseudoIntersectionNumber)
      (c d : κ.ord.ToType → Stage),
      (∀ i, ∃ k, ∀ᶠ n in along I, a i n ≤ a (c k) n) ∧
      ∀ j k, j ≤ k → ∀ᶠ n in along I, a (c j) n < a (d k) n := by
  obtain ⟨T, hT, ht⟩ := h.small_cover hp
  let C := {κ : Cardinal.{0} | ∃ S, Covers I a S ∧ #S = κ}
  obtain ⟨S, hs, hcard⟩ := show ∃ S, Covers I a S ∧ #S = sInf C from
    csInf_mem (show C.Nonempty from ⟨_, T, ht, rfl⟩)
  have hk : #S < pseudoIntersectionNumber :=
    hcard.trans_lt ((csInf_le' (show #T ∈ C from ⟨T, ht, rfl⟩)).trans_lt hT)
  have hi := aleph0_le_mk_iff.mpr (h.infinite_cover hs).to_subtype
  obtain ⟨e⟩ := Cardinal.eq.1 (mk_ord_toType (#S))
  let c := fun k ↦ (e k).val
  have H (k : (#S).ord.ToType) : ∃ j, ∀ i ∈ c '' Iic k, ∀ᶠ n in along I, a i n < a j n := by
    apply h.dominates
    intro hcof
    have hle : #S ≤ #(c '' Iic k) :=
      hcard.trans_le (csInf_le' (show #(c '' Iic k) ∈ C from ⟨_, hcof, rfl⟩))
    have hlt := mk_Iic_lt k (by rw [mk_ord_toType, Ordinal.type_toType])
      (by rw [mk_ord_toType]; exact hi)
    rw [mk_ord_toType] at hlt
    exact hlt.not_ge (hle.trans mk_image_le)
  choose d hd using H
  refine ⟨#S, hi, hk, c, d, fun i ↦ ?_, fun j k hj ↦ hd k _ (mem_image_of_mem c hj)⟩
  obtain ⟨j, hj, hle⟩ := hs i
  exact ⟨e.symm ⟨j, hj⟩, by simpa only [c, Equiv.apply_symm_apply]⟩

end TopologyByExample.CardinalCharacteristics.TowerArgument.Gap
