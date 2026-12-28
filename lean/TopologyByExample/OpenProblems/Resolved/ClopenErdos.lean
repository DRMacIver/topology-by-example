/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenCodes
public import TopologyByExample.Spaces.TinyBundle010
public import TopologyByExample.Spaces.TinyBundle013
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.LocallyFinite

/-!
# Clopen tests on complete Erdős space

Closed metric balls are intersections of clopen sets. A sequence converging
against clopen tests must converge in the metric. Indeed, otherwise a
subsequence stays outside a fixed ball, and one can surround its terms by
a locally finite family of clopen sets missing a neighbourhood of the limit.

The radial function used for the levels is small far from zero. Every
nonempty clopen subset has arbitrarily small values of this function.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

open Metric
open scoped lp ENNReal

/-- Points outside a closed ball admit clopen neighbourhoods missing it. -/
theorem avoid_ball (x y : CompleteErdosSpace) {r : ℝ} (hr : 0 ≤ r)
    (hy : r < dist y x) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ y ∈ W ∧ W ⊆ (closedBall x r)ᶜ := by
  have hd : dyadicValues.Countable := (Set.countable_range _).insert 0
  let : ZeroDimensionalSpace dyadicValues := hd.zeroDimensionalSpace
  let p : CompleteErdosSpace → ℕ → dyadicValues := fun z i ↦ ⟨z.val i, z.property i⟩
  have hp : Continuous p := continuous_pi fun i ↦
    ((ErdosSpace.continuous_coordinate i).comp
      CompleteErdosSpace.isometry_inclusion.continuous).subtype_mk _
  let C : Set (ℕ → dyadicValues) :=
    ⋂ S : Finset ℕ, {u | ∑ i ∈ S, ‖(u i).val - x.val i‖ ^ (2 : ℝ≥0∞).toReal ≤
      r ^ (2 : ℝ≥0∞).toReal}
  have hc : IsClosed C := isClosed_iInter fun S ↦ isClosed_le
    (continuous_finsetSum _ fun i _ ↦
      ((continuous_subtypeVal.comp (continuous_apply i)).sub continuous_const).norm.rpow_const
        (fun _ ↦ Or.inr (by norm_num))) continuous_const
  have he : ∀ z, p z ∈ C ↔ dist z x ≤ r := by
    intro z
    change p z ∈ C ↔ dist z.val x.val ≤ r
    rw [dist_eq_norm]
    constructor
    · exact fun h ↦ lp.norm_le_of_forall_sum_le (by norm_num) hr (mem_iInter.mp h)
    · exact fun h ↦ mem_iInter.mpr fun S ↦
        (lp.sum_rpow_le_norm_rpow (by norm_num) (z.val - x.val) S).trans
          (Real.rpow_le_rpow (norm_nonneg _) h (by norm_num))
  obtain ⟨U, hu, huy, huc⟩ := exists_isClopen_mem_of_isOpen hc.isOpen_compl
    (show p y ∈ Cᶜ from fun h ↦ hy.not_ge ((he y).mp h))
  exact ⟨p ⁻¹' U, hu.preimage hp, huy, fun z hz h ↦ huc hz ((he z).mpr h)⟩

private theorem cuts (x : CompleteErdosSpace) :
    ∃ H : ℕ → Set CompleteErdosSpace, (∀ n, IsClopen (H n) ∧ x ∈ H n) ∧
      ∀ y ≠ x, ∃ n, y ∉ H n := by
  obtain ⟨B, hb⟩ := exists_seq_basis CompleteErdosSpace
  have aux (i : ℕ) : ∃ U : Set CompleteErdosSpace, IsClopen U ∧ x ∈ U ∧
      ((∃ V, IsClopen V ∧ x ∈ V ∧ B i ⊆ Vᶜ) → B i ⊆ Uᶜ) := by
    by_cases h : ∃ V, IsClopen V ∧ x ∈ V ∧ B i ⊆ Vᶜ
    · obtain ⟨V, hv, hx, hsub⟩ := h
      exact ⟨V, hv, hx, fun _ ↦ hsub⟩
    exact ⟨univ, isClopen_univ, mem_univ _, fun e ↦ (h e).elim⟩
  choose H hc hx hs using aux
  refine ⟨H, fun i ↦ ⟨hc i, hx i⟩, fun y hy ↦ ?_⟩
  obtain ⟨V, hv, hxv, hyv⟩ := exists_isClopen_of_totally_separated hy.symm
  obtain ⟨_, ⟨i, rfl⟩, hiy, hi⟩ := hb.exists_subset_of_mem_open hyv hv.compl.2
  exact ⟨i, hs i ⟨V, hv, hxv, hi⟩ hiy⟩

theorem detects_erdos (x : CompleteErdosSpace) : Detects x := by
  classical
  intro I l _ f hf
  refine Metric.tendsto_nhds.mpr fun ε he ↦ ?_
  by_contra h
  obtain ⟨a, ha, far⟩ := exists_seq_forall_of_frequently
    (show ∃ᶠ i in l, ¬dist (f i) x < ε from fun he' ↦ h (he'.mono fun _ hh ↦ not_not.mp hh))
  obtain ⟨H, hh, hsep⟩ := cuts x
  choose W hw haW hW using fun n ↦ avoid_ball x (f (a n)) (half_pos he).le
    ((half_lt_self he).trans_le (not_lt.mp (far n)))
  let V (n : ℕ) := W n ∩ ⋂ j ∈ Finset.range n, if f (a n) ∈ H j then H j else univ
  have hc (n : ℕ) : IsClopen (V n) := (hw n).inter
    (isClopen_biInter_finset fun j _ ↦ by
      split
      · exact (hh j).1
      · exact isClopen_univ)
  have hmem (n : ℕ) : f (a n) ∈ V n := by
    refine ⟨haW n, mem_iInter₂.mpr fun j _ ↦ ?_⟩
    split
    · assumption
    · exact mem_univ _
  have hl : LocallyFinite V := by
    intro z
    by_cases hz : z = x
    · subst z
      refine ⟨closedBall x (ε / 2), closedBall_mem_nhds _ (half_pos he),
        (finite_empty.subset fun i hi ↦ ?_)⟩
      obtain ⟨w, hwv, hwx⟩ := hi
      exact (hW i hwv.1 hwx).elim
    obtain ⟨j, hj⟩ := hsep z hz
    obtain ⟨N, hn⟩ := eventually_atTop.1 (ha.eventually (hf _ (hh j).1 (hh j).2))
    refine ⟨(H j)ᶜ, ((hh j).1.compl.2).mem_nhds hj,
      (finite_Iic (max N j)).subset fun i hi ↦ ?_⟩
    change i ≤ max N j
    by_contra! hn'
    obtain ⟨w, hwv, hw'⟩ := hi
    have hwj := mem_iInter₂.mp hwv.2 j (Finset.mem_range.mpr ((le_max_right N j).trans_lt hn'))
    rw [ite_eq_left (hn i ((le_max_left N j).trans hn'.le))] at hwj
    exact hw' hwj
  have hu : IsClopen (⋃ n, V n) :=
    ⟨hl.isClosed_iUnion fun n ↦ (hc n).1, isOpen_iUnion fun n ↦ (hc n).2⟩
  have hx : x ∈ (⋃ n, V n)ᶜ := by
    intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact hW n hn.1 (mem_closedBall_self (half_pos he).le)
  obtain ⟨n, hn⟩ := (ha.eventually (hf _ hu.compl hx)).exists
  exact hn (mem_iUnion.mpr ⟨n, hmem n⟩)

/-- A positive height tending to zero at large norms. -/
def height (x : CompleteErdosSpace) : ℝ := (‖x.val‖ + 1)⁻¹

theorem height_cont : Continuous height :=
  (continuous_subtypeVal.norm.add continuous_const).inv₀ fun y ↦ by
    change ‖y.val‖ + 1 ≠ 0
    positivity

@[simp] theorem height_zero : height 0 = 1 := by
  change (‖(0 : ℓ²(ℕ, ℝ))‖ + 1)⁻¹ = 1
  simp

theorem height_small {U : Set CompleteErdosSpace} (hu : IsClopen U) (hn : U.Nonempty)
    {V : Set ℝ} (hv : V ∈ 𝓝 0) : ∃ x ∈ U, height x ∈ V := by
  obtain ⟨ε, he, hes⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨x, hx, h⟩ := CompleteErdosSpace.exists_norm_gt_of_isClopen hu hn ε⁻¹
  change ε⁻¹ < ‖x.val‖ at h
  refine ⟨x, hx, hes ?_⟩
  rw [mem_ball, Real.dist_eq, sub_zero, abs_of_pos (show 0 < height x by unfold height; positivity)]
  exact (inv_lt_comm₀ (by positivity) he).mpr (lt_trans h (by linarith))

/-- Outside any fixed band about height one, a point can be cut off by a
clopen set missing a smaller band chosen independently of that point. -/
theorem height_buffer {V : Set ℝ} (hv : V ∈ 𝓝 0) :
    ∃ W ∈ 𝓝 (0 : ℝ), ∀ x, 1 - height x ∉ V →
      ∃ U, IsClopen U ∧ x ∈ U ∧ ∀ y ∈ U, 1 - height y ∉ W := by
  have h : Continuous fun x ↦ 1 - height x := continuous_const.sub height_cont
  have hn : (fun x ↦ 1 - height x) ⁻¹' V ∈ 𝓝 (0 : CompleteErdosSpace) :=
    h.continuousAt.preimage_mem_nhds (by simpa)
  obtain ⟨r, hr, hrs⟩ := Metric.mem_nhds_iff.mp hn
  let s := r / 2
  have hs : 0 < s := half_pos hr
  have hl : (s + 1)⁻¹ < (1 : ℝ) := inv_lt_one_of_one_lt₀ (by linarith)
  refine ⟨Iio (1 - (s + 1)⁻¹), Iio_mem_nhds (sub_pos.mpr hl), fun x hx ↦ ?_⟩
  have hle : r ≤ dist x 0 := le_of_not_gt fun h ↦ hx (hrs h)
  obtain ⟨U, hu, hux, huc⟩ := avoid_ball 0 x hs.le ((half_lt_self hr).trans_le hle)
  refine ⟨U, hu, hux, fun y hy hy' ↦ huc hy ?_⟩
  change 1 - (‖y.val‖ + 1)⁻¹ < 1 - (s + 1)⁻¹ at hy'
  have hi : (s + 1)⁻¹ < (‖y.val‖ + 1)⁻¹ := by linarith
  have hy₂ := (inv_lt_inv₀ (by positivity) (by positivity)).mp hi
  change dist y.val (0 : ℓ²(ℕ, ℝ)) ≤ s
  rw [dist_zero_right]
  linarith

end TopologyByExample.OpenProblems.Resolved.ClopenTree
