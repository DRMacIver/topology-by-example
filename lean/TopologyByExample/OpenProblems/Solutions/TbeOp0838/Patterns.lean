/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Matrix
public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Power
import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Partition

/-!
# A single matrix for all countable supports

On a stationary set the part of each support below its own index is a
fixed countable root. The remaining positions can all be indexed by the
same subset of the natural numbers. A subfamily of full size therefore
gives arbitrarily high tuples of the form required by the matrix theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Order
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

private theorem enumerate_family (F : Index → Set Index) (hc : ∀ i, (F i).Countable)
    {S : Set Index} (hs : #S = L) : ∃ T ⊆ S, #T = L ∧
      ∃ (P : Type) (_ : Countable P) (a : Index → P → Index),
      ∀ i ∈ T, range (a i) = F i ∧ Function.Injective (a i) := by
  classical
  have aux (i : Index) : ∃ R : Set ℕ, Nonempty (↥R ≃ ↥(F i)) := by
    obtain ⟨e⟩ := (le_def _ ℕ).mp
      ((le_aleph0_iff_set_countable.mpr (hc i)).trans_eq mk_nat.symm)
    exact ⟨range e, ⟨(Equiv.ofInjective e e.injective).symm⟩⟩
  choose g hg using aux
  have hcard : #(Set ℕ) < L := by
    rw [mk_set, mk_nat, two_power_aleph0]
    exact (lt_succ 𝔠).trans ((lt_succ K).trans (lt_succ M))
  obtain ⟨R, hr⟩ := thin hs g hcard
  let T := S ∩ g ⁻¹' {R}
  have he (i) (hi : i ∈ T) : ∃ a : R → Index, range a = F i ∧ Function.Injective a := by
    have h := hg i
    rw [show g i = R from hi.2] at h
    obtain ⟨e⟩ := h
    exact ⟨Subtype.val ∘ e, by rw [range_comp, e.surjective.range_eq, image_univ,
      Subtype.range_coe], Subtype.val_injective.comp e.injective⟩
  choose! a ha using he
  exact ⟨T, inter_subset_left, hr, R, inferInstance, a, ha⟩

/-- At the third successor of the continuum there is an interval-valued matrix
realizing all prescribed countable patterns between the petals of large families. -/
public theorem exists_patterns : ∃ c, Patterns c := by
  classical
  obtain ⟨c, hc⟩ := exists_matrix
  refine ⟨c, fun U hu hi ↦ ?_⟩
  obtain ⟨S, -, hs, R, hr, hR⟩ := stationary_root countable_power_M U hu
    stationary_E (Subset.refl _)
  let F (i : Index) := U i \ Iio i
  obtain ⟨T, ht, ht', P, hp, a, ha⟩ :=
    enumerate_family F (fun i ↦ (hu i).mono sdiff_subset) (full_size hs)
  have hn : Nonempty P := by
    have hne : T.Nonempty :=
      nonempty_coe_sort.mp (mk_ne_zero_iff.mp (ht'.trans_ne regular_L.ne_zero))
    obtain ⟨i, hiT⟩ := hne
    have h : i ∈ F i := ⟨hi i, lt_irrefl i⟩
    rw [← (ha i hiT).1] at h
    obtain ⟨p, -⟩ := h
    exact ⟨p⟩
  have hlt (i) (hti : i ∈ T) (s : P) : i ≤ a i s := by
    have h : a i s ∈ F i := (ha _ hti).1 ▸ mem_range_self s
    exact not_lt.mp h.2
  refine ⟨T, R, P, hp, a, ht', hr, ?_, ?_, ?_⟩
  · intro i hti r hri
    rw [← hR _ (ht hti)] at hri
    exact hri.2
  · intro i hti
    refine ⟨?_, (ha i hti).2, hlt i hti⟩
    rw [(ha i hti).1, ← hR _ (ht hti)]
    exact (inter_union_sdiff (U i) (Iio i)).symm
  · intro B hb hB m
    exact hc P a B hB (fun i hi ↦ ⟨(ha i (hb hi)).2, hlt i (hb hi)⟩) m

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
