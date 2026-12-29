/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Stages

/-!
# Excluding simultaneous limits of rows

A vector added at a stage cannot belong to the hull of the earlier labels.
Consequently, if all the rows have limits in the group at the same free
ultrafilter, then those limits first appear together at one stage. Their
classes modulo the preceding group are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Submodule

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

open scoped Cardinal

variable {I J B : Type} [LinearOrder I] [WellFoundedLT I]

namespace Plan

variable (A : Plan I B)

/-- The span of the added limits consists entirely of limits of sequences
from the preceding group. -/
theorem extra_limit (i : I) {x : Cube B} (hx : x ∈ A.extra i (A.prior i)) :
    ∃ s : ℕ → Cube B, (∀ n, s n ∈ A.prior i) ∧ ulim (A.P.p i) s = x := by
  induction hx using span_induction with
  | mem v hv =>
    obtain ⟨s, ⟨_, hs⟩, rfl⟩ := hv
    exact ⟨s, hs, rfl⟩
  | zero =>
    exact ⟨0, fun _ ↦ zero_mem _, ulim_of_eq (.of_forall fun _ ↦ rfl)⟩
  | add _ _ _ _ hx hy =>
    obtain ⟨s, hs, rfl⟩ := hx
    obtain ⟨t, ht, rfl⟩ := hy
    exact ⟨s + t, fun n ↦ add_mem (hs n) (ht n), ulim_add _ _ _⟩
  | smul c _ _ hx =>
    obtain ⟨s, hs, rfl⟩ := hx
    exact ⟨c • s, fun n ↦ (A.prior i).smul_mem _ (hs n), ulim_smul _ _ _⟩

theorem mem_prior_of_hull (i : I) {x : Cube B} (hx : x ∈ A.stage i)
    (hh : x ∈ A.P.hull (Iio i) B) : x ∈ A.prior i := by
  rw [A.stage_eq] at hx
  obtain ⟨u, hu, v, hv, rfl⟩ := mem_sup.mp hx
  obtain ⟨s, hs, rfl⟩ := A.extra_limit i hv
  have he := A.P.fresh (Iio i) (show i ∉ Iio i from lt_irrefl i)
    (fun n ↦ A.prior_hull i (hs n)) (by simpa using sub_mem hh (A.prior_hull i hu))
  obtain ⟨n, hn⟩ := he.exists
  exact add_mem hu (hn ▸ hs n)

/-- The union of the stages. -/
def group : Submodule Bit (Cube B) := ⨆ i, A.stage i

variable [Nonempty I]

theorem first {x : Cube B} (hx : x ∈ A.group) (hx' : x ∉ base B) :
    ∃ i, x ∈ A.stage i ∧ x ∉ A.P.hull (Iio i) B := by
  let S := {i | x ∈ A.stage i}
  have hS : S.Nonempty := (mem_iSup_of_directed A.stage A.monotone.directed_le).mp hx
  let i := wellFounded_lt.min S hS
  have hi : x ∈ A.stage i := wellFounded_lt.min_mem S hS
  refine ⟨i, hi, fun hh ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := (A.mem_prior (A.mem_prior_of_hull i hi hh)).resolve_left hx'
  exact wellFounded_lt.not_lt_min S hj' hj

variable (C : Plan I (J × ℕ))

/-- At least one row lacks a limit in the group at each free ultrafilter. -/
theorem rows_missing [Infinite J] (hC : ∀ i, #(C.family i) < #J)
    {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite) :
    ¬∀ j : J, row p j ∈ C.group := by
  classical
  intro h
  choose t ht hfirst using fun j ↦ C.first (h j) (row_notMem_base hp j)
  have hle (j k : J) : t j ≤ t k := by
    by_contra! hlt
    apply hfirst j
    have hm := C.P.hull_mono (Iic_subset_Iio.mpr hlt) (C.stage_hull _ (ht k))
    simpa [move_row] using C.P.move_mem _ k j hm
  obtain ⟨k⟩ := (inferInstance : Nonempty J)
  let i := t k
  have ht' : ∀ j, row p j ∈ C.prior i ⊔ C.extra i (C.prior i) := by
    rw [← C.stage_eq]
    exact fun j ↦ C.monotone (hle j k) (ht j)
  choose u hu v hv he using fun j ↦ mem_sup.mp (ht' j)
  have hinj : Injective v := by
    intro a b hab
    by_contra hne
    have hm : row p a - row p b ∈ C.P.hull (Iio i) _ := by
      rw [← he a, ← he b, hab, add_sub_add_right_eq_sub]
      exact C.prior_hull i (sub_mem (hu a) (hu b))
    apply hfirst a
    rw [le_antisymm (hle a k) (hle k a)]
    simpa [map_sub, move_row, Ne.symm hne] using C.P.move_mem _ a a hm
  have hsize : #(C.extra i (C.prior i)) < #J :=
    span_lt (aleph0_le_mk _) ((mk_image_le.trans
      (mk_le_mk_of_subset (sep_subset _ _))).trans_lt (hC i))
  exact hsize.not_ge (mk_le_of_injective (f := fun j ↦
    (⟨v j, hv j⟩ : C.extra i (C.prior i))) fun _ _ e ↦ hinj (congrArg Subtype.val e))

end Plan

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
