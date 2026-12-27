/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Solenoid
public import TopologyByExample.Theorems.MinimalPowers.Subproducts

/-!
# A dense countably compact subgroup from a countably complete ultrafilter

An element belongs to the subgroup when its character at almost every coordinate kills
the integer one. A countable set of elements has a common large set of such coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {I : Type} (u : Ultrafilter I)

/-- The kernel of evaluation at one modulo the ultrafilter. -/
def kernel : Subgroup (I → solenoid) where
  carrier := {x | ∀ᶠ i in (u : Filter I), atRat 1 (x i) = 1}
  one_mem' := Eventually.of_forall fun _ ↦ map_one _
  mul_mem' := by
    intro x y hx hy
    exact (Eventually.and hx hy).mono fun i h ↦
      (map_mul (atRat 1) (x i) (y i)).trans (by rw [h.1, h.2, one_mul])
  inv_mem' := by
    intro x hx
    exact Eventually.mono hx fun i h ↦
      (map_inv (atRat 1) (x i)).trans (by rw [h, inv_one])

theorem in_kernel {x : I → solenoid} :
    x ∈ kernel u ↔ ∀ᶠ i in (u : Filter I), atRat 1 (x i) = 1 := Iff.rfl

theorem dense_kernel (hu : ∀ i, {i} ∉ u) : Dense (kernel u : Set (I → solenoid)) := by
  classical
  intro x
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨F, V, hV, h⟩ := isOpen_pi_iff.mp hU _ hx
  let z (i : I) := if i ∈ F then x i else 1
  refine ⟨z, h (fun i hi ↦ ?_), (in_kernel _).mpr ?_⟩
  · rw [show z i = x i from ite_eq_left hi]
    exact (hV _ hi).2
  have he (i : I) : ∀ᶠ j in (u : Filter I), j ≠ i :=
    Ultrafilter.compl_mem_iff_notMem.mpr (hu i)
  filter_upwards [(eventually_all_finset F).mpr fun i _ ↦ he i] with j hj
  rw [show z j = 1 from ite_eq_right (fun h ↦ hj j h rfl), map_one]

theorem compact_kernel (hu : CountableInterFilter (u : Filter I)) :
    IsCountablyCompact (kernel u : Set (I → solenoid)) := by
  rw [isCountablyCompact_iff_seq_clusterPt]
  intro x hx
  obtain ⟨z, _, hz⟩ := isCompact_univ.exists_mapClusterPt (u := x) (f := atTop) (by simp)
  obtain ⟨r, hr⟩ := eventually_atTop.mp hx
  have hs (n : ℕ) : ∀ᶠ i in (u : Filter I), atRat 1 (x (r + n) i) = 1 :=
    hr _ (Nat.le_add_right r n)
  refine ⟨z, (in_kernel _).mpr ?_, hz⟩
  filter_upwards [eventually_countable_forall.mpr hs] with i hi
  apply cluster_value hz ((atRat 1).continuous.comp (continuous_apply i))
  filter_upwards [eventually_ge_atTop r] with n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
  exact hi k

end TopologyByExample.MinimalPowers
