/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Rank
import TopologyByExample.Theorems.NumberOfOpenSets.Singular

/-!
# Choosing the cardinal for the independent rows

If the least size of a set meeting positive multiples has countable
cofinality, cover it by countably many smaller initial segments. Applying
the power estimate to this cover gives a smaller cardinal for the rows,
which can be chosen invariant under countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open Widths MixedGroups

/-- The maximal size that κ independent rows can distinguish in the construction. -/
def capacity (κ : Cardinal.{0}) : Cardinal.{0} := 2 ^ ((2 : Cardinal) ^ κ)

theorem capacity_mono : Monotone capacity := fun _ _ h ↦
  power_le_power_left (by norm_num) (power_le_power_left (by norm_num) h)

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
    [T2Space G] [PseudocompactSpace G]

theorem piece_bound {I : Type} [Countable I] {A : I → Set G} (h : Meets (⋃ i, A i)) :
    ∃ i n, 0 < n ∧ #(times G n).range ≤ capacity (max #(A i) ℵ₀) := by
  let K i := (AddSubgroup.closure (A i)).topologicalClosure
  have hk : Meets (⋃ i, (K i : Set G)) := by
    intro x
    obtain ⟨n, hn, hx⟩ := h x
    exact ⟨n, hn, iUnion_mono (fun i ↦ AddSubgroup.subset_closure.trans subset_closure) hx⟩
  obtain ⟨i, n, hn, hk'⟩ := power_cover (fun i ↦ isClosed_closure) hk
  exact ⟨i, n, hn, (mk_le_mk_of_subset hk').trans
    (ShelahThin.closure_bound (le_max_right _ _) (MixedGroups.mk_closure _))⟩

theorem capacity_bound (h : Cardinals.GCH.{0}) {X : Set G}
    (hx : Meets X) (hg : ℵ₀ < #X) :
    ∃ κ : Cardinal.{0}, 𝔠 ≤ κ ∧ κ ^ ℵ₀ ≤ κ ∧ κ ≤ #X ∧
      ∃ n, 0 < n ∧ #(times G n).range ≤ capacity κ := by
  by_cases hc : ℵ₀ < (#X).ord.cof
  · have hle : 𝔠 ≤ #X := by
      rw [Cardinals.ch_of_gch h, ← succ_aleph0]
      exact Order.succ_le_of_lt hg
    refine ⟨#X, hle, ?_, le_rfl, ?_⟩
    · apply Cardinals.countable_power_le_of_bounded hg.le hc
      intro μ hm
      let ν := max μ ℵ₀
      have hn : ℵ₀ ≤ ν := le_max_right _ _
      have hv : ν < #X := max_lt hm hg
      refine (power_le_power_right ((le_max_left _ _).trans (cantor ν).le)).trans ?_
      rw [← power_mul, mul_aleph0_eq hn, h _ hn]
      exact Order.succ_le_of_lt hv
    · obtain ⟨i, n, hn, he⟩ := piece_bound (A := fun _ : Unit ↦ X) (by rw [iUnion_const]; exact hx)
      exact ⟨n, hn, by simpa [max_eq_left hg.le] using he⟩
  let I := (#X).ord.ToType
  have hi : #I = #X := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp hi
  obtain ⟨S, hS, he⟩ := Order.exists_cof_eq I
  have : Countable S := le_aleph0_iff_set_countable.mp
    ((he.trans (Ordinal.cof_toType _)).le.trans (le_of_not_gt hc))
  let A (i : S) := (fun z : I ↦ (e z).val) '' Iic i.val
  have hcov : Meets (⋃ i, A i) := by
    intro x
    obtain ⟨n, hn, hxn⟩ := hx x
    let y : X := ⟨_, hxn⟩
    obtain ⟨i, hi', hy⟩ := hS (e.symm y)
    refine ⟨n, hn, mem_iUnion.mpr ⟨⟨i, hi'⟩, _, hy, ?_⟩⟩
    exact congrArg Subtype.val (e.apply_symm_apply y)
  obtain ⟨i, n, hn, hle⟩ := piece_bound hcov
  let μ := max #(A i) ℵ₀
  have hl : μ < #X := max_lt (mk_image_le.trans_lt
    ((mk_Iic_lt i.val (by simp [I]) (hg.le.trans_eq hi.symm)).trans_eq hi)) hg
  have hm : ℵ₀ ≤ μ := le_max_right _ _
  refine ⟨2 ^ μ, ?_, ?_, ?_, n, hn, hle.trans (capacity_mono (cantor _).le)⟩
  · rw [← two_power_aleph0]
    exact power_le_power_left (by norm_num) hm
  · rw [← power_mul, mul_aleph0_eq hm]
  · rw [h _ hm]
    exact Order.succ_le_of_lt hl

end TopologyByExample.OpenProblems.Resolved.Fibres
