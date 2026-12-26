/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Relations

/-!
# A positive closed set outside a coded null set

Deleting the tail from position two on leaves at least half the mass.
Tests that a clopen retains a given amount of mass are countable tests
on finite prefixes of the null code, so have Boolean truth values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open MeasureTheory Set

namespace TopologyByExample.Forcing.Cichon.Localization

open Preparation Preparation.Random Point

/-- The closed set of points avoiding all pieces of the code from slot two on. -/
def kernel (z : ℕ → ℕ) : Set Bits := ⋂ M, (strip z 2 (M + 2))ᶜ

theorem kernel_not_visits {z : ℕ → ℕ} {w : Bits} (hw : w ∈ kernel z) : ¬ Visits z w := by
  intro h
  obtain ⟨n, hn, hmem⟩ := h 2
  exact (mem_iInter.mp hw n) (mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨hn, by omega⟩, hmem⟩)

private theorem strip_mono (z : ℕ → ℕ) {i j : ℕ} (hij : i ≤ j) :
    strip z 2 i ⊆ strip z 2 j := by
  intro w hw
  obtain ⟨n, hn, hw⟩ := mem_iUnion₂.mp hw
  obtain ⟨hl, hu⟩ := Finset.mem_Ico.mp hn
  exact mem_iUnion₂.mpr ⟨n, Finset.mem_Ico.mpr ⟨hl, hu.trans_le hij⟩, hw⟩

theorem kernel_bound_iff (z : ℕ → ℕ) {C : Set Bits} (hC : IsClopen C) (r : ℝ) :
    r ≤ μ.real (kernel z ∩ C) ↔ ∀ M, r ≤ μ.real ((strip z 2 (M + 2))ᶜ ∩ C) := by
  constructor
  · exact fun h M ↦ h.trans (measureReal_mono
      (inter_subset_inter (iInter_subset _ M) Subset.rfl))
  let S (M : ℕ) := (strip z 2 (M + 2))ᶜ ∩ C
  have ht := tendsto_measure_iInter_atTop (μ := μ) (s := S)
    (fun M ↦ (((strip_clopen z 2 (M + 2)).compl.inter hC).isOpen.measurableSet).nullMeasurableSet)
    (fun _ _ h ↦ inter_subset_inter (compl_subset_compl.mpr
      (strip_mono z (Nat.add_le_add_right h 2))) Subset.rfl) ⟨0, measure_ne_top _ _⟩
  have he : (⋂ M, S M) = kernel z ∩ C := by
    ext w
    simp [kernel, S, forall_and]
  rw [he] at ht
  exact ge_of_tendsto' ((ENNReal.tendsto_toReal (measure_ne_top μ _)).comp ht)

theorem kernel_pos (z : ℕ → ℕ) : 0 < μ.real (kernel z) := by
  have h : (2⁻¹ : ℝ) ≤ μ.real (kernel z ∩ univ) := by
    apply (kernel_bound_iff z isClopen_univ _).mpr
    intro M
    rw [inter_univ, probReal_compl_eq_one_sub (strip_clopen _ _ _).isOpen.measurableSet]
    have h := strip_bound z (N := 2) (M := M + 2) (by omega)
    norm_num [cost] at h
    linarith
  rw [inter_univ] at h
  exact lt_of_lt_of_le (by norm_num) h

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem represented_kernel_bound (z : RealName B) {C : Set Bits} (hC : IsClopen C) (r : ℝ) :
    Represented fun w ↦ r ≤ μ.real (kernel (real w z) ∩ C) := by
  simp_rw [kernel_bound_iff _ hC]
  apply Represented.all
  intro M
  let k := M + 2
  let extend (x : Fin k → ℕ) (n : ℕ) := if h : n < k then x ⟨n, h⟩ else 0
  let init (w : Point B) := fun i : Fin k ↦ real w z i
  have hi : Readable init := Readable.function fun i ↦ readable_read (z i)
  have he (w : Point B) : strip (real w z) 2 k = strip (extend (init w)) 2 k := by
    refine iUnion₂_congr fun n hn ↦ ?_
    simp [extend, (Finset.mem_Ico.mp hn).2, init]
  exact (hi.test fun a ↦ r ≤ μ.real ((strip (extend a) 2 k)ᶜ ∩ C)).congr fun w ↦ by
    rw [← he]

theorem represented_kernel_pos (z : RealName B) {C : Set Bits} (hC : IsClopen C) :
    Represented fun w ↦ 0 < μ.real (kernel (real w z) ∩ C) := by
  have h := Represented.some
    (p := fun w n ↦ (2⁻¹ : ℝ) ^ n ≤ μ.real (kernel (real w z) ∩ C))
    (fun n : ℕ ↦ represented_kernel_bound z hC ((2⁻¹ : ℝ) ^ n))
  exact h.congr fun _ ↦ ⟨by rintro ⟨n, hn⟩; exact lt_of_lt_of_le (by positivity) hn,
    fun h ↦ (exists_pow_lt_of_lt_one h (by norm_num : (2⁻¹ : ℝ) < 1)).imp fun _ hi ↦ hi.le⟩

end TopologyByExample.Forcing.Cichon.Localization
