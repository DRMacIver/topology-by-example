/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Countably supported products of W-spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

variable {I : Type*} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- A subspace of an arbitrary product of W-spaces is a W-space
if any two of its points differ in at most countably many coordinates.
This includes every subspace of a Sigma product. -/
theorem supported_w (h : ∀ i, WSpace (Y i)) {S : Set (∀ i, Y i)}
    (hs : ∀ x y : S, {i | x.val i ≠ y.val i}.Countable) : WSpace S := by
  classical
  refine ⟨fun x ↦ ?_⟩
  choose U hu hw using fun i ↦ (h i).out (x.val i)
  choose e he using fun y ↦ countable_iff_exists_injOn.mp (hs x y)
  let B (y : S) (n : ℕ) := {i | x.val i ≠ y.val i ∧ e y i ≤ n}
  have hf : ∀ y n, (B y n).Finite := fun y n ↦
    Set.Finite.of_injOn (f := e y) (fun _ hi ↦ hi.2)
      ((he y).mono (fun _ hi ↦ hi.1)) (finite_Iic n)
  let A (n : ℕ) (t : Fin n → S) := ⋃ y ∈ range t, B y n
  have ha : ∀ n t, (A n t).Finite := fun n t ↦
    (finite_range t).biUnion fun y _ ↦ hf y n
  let replay (n : ℕ) (t : Fin n → S) (k : ℕ) (i : I) (r : Fin k) :=
    if hr : n - k + r.val < n then (t ⟨_, hr⟩).val i else x.val i
  let V (n : ℕ) (t : Fin n → S) := ⋂ k ∈ Iic n, ⋂ i ∈ A n t,
    {y : S | y.val i ∈ U i k (replay n t k i)}
  refine ⟨V, fun n t ↦ ?_, fun s hs ↦ ?_⟩
  · refine (biInter_mem (finite_Iic _)).mpr fun k _ ↦ (biInter_mem (ha n t)).mpr fun i _ ↦ ?_
    have hc : Continuous (fun y : S ↦ y.val i) := (continuous_apply i).comp continuous_subtypeVal
    exact hc.continuousAt.preimage_mem_nhds (hu i k _)
  apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
  refine tendsto_pi_nhds.mpr fun i ↦ ?_
  by_cases hfix : ∀ m, x.val i = (s m).val i
  · exact (tendsto_const_nhds (x := x.val i)).congr hfix
  obtain ⟨m, hm⟩ := not_forall.mp hfix
  let j := m + 1 + e (s m) i
  let q := fun k ↦ (s (j + k)).val i
  have hwq : Tendsto q atTop (𝓝 (x.val i)) := by
    apply hw i
    intro k
    have hi : i ∈ A (j + k) (past s (j + k)) :=
      mem_iUnion₂.mpr ⟨s m, ⟨⟨m, by unfold j; omega⟩, rfl⟩, hm, by unfold j; omega⟩
    have hr : replay (j + k) (past s (j + k)) k i = past q k := by
      funext r
      simp only [replay, Nat.add_sub_cancel, dite_eq_left (Nat.add_lt_add_left r.isLt j)]
      rfl
    have hm' := mem_iInter₂.mp (mem_iInter₂.mp (hs (j + k)) k (show k ≤ j + k by omega)) i hi
    rw [← hr]
    exact hm'
  apply (tendsto_add_atTop_iff_nat j).mp
  exact hwq.congr (fun k ↦ by simp [q, add_comm j k])

end TopologyByExample.OrderedCantorPairs
