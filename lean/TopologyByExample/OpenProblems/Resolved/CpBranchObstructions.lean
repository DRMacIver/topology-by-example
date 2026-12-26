/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBranchFamily
public import TopologyByExample.OpenProblems.Resolved.CpDiscreteObstruction

/-!
# A uniformly dense Lindelöf subspace does not control the extent of Cₚ(X)

Aguilar-Velázquez and Rojas-Hernández answered the Lindelöf and normality
questions negatively in *On uniformly dense Lindelöf subspaces of function
spaces*, Topology Appl. (2021), doi:10.1016/j.topol.2021.107833. We give an
independent construction. Its spikes form a closed discrete family of size
continuum, so the countable-extent question has a negative answer as well.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpBranches

open X TkachukCpOpenProblems

private theorem bad (c : Branch → ℕ) :
    ¬ NormalSpace (CpSpace (X c)) ∧ ¬ topExtent (CpSpace (X c)) ≤ ℵ₀ := by
  classical
  let g (a : Branch) : CpSpace (X c) := ⟨spike a, continuous_spike a⟩
  let m : Branch → X c := mark
  have hm (a b : Branch) : (g a).val (m b) ≠ 0 ↔ a = b := by
    by_cases h : b = a
    · subst b
      simp only [g, m, spike, iff_true]
      exact (show 0 < 1 / (c a + 1 : ℝ) from Nat.one_div_pos_of_nat).ne'
    · simp [g, m, spike, h, Ne.symm h]
  have hi : Function.Injective g := by
    intro a b he
    apply (hm a b).mp
    rw [he]
    exact (hm b b).mpr rfl
  apply CpDiscreteObstruction.obstruction (card c) g hi
  refine CpDiscreteObstruction.closed_images g m hm ?_ ?_
  · intro x hx
    cases x with
    | tip => exact continuous_const
    | mark a => exact (hx ⟨a, rfl⟩).elim
    | node j n s =>
      have hp : Continuous (fun a : Branch ↦ pref a n) :=
        continuous_pi fun i ↦ continuous_apply i.val
      let h := fun b : Fin n → Bool ↦ if s = b then 1 / (j + 1 : ℝ) else 0
      simp only [g, spike]
      exact (continuous_of_discreteTopology (f := h)).comp hp
  · intro f a hf
    refine tendsto_nhds_unique ((continuous_iff.mp f.property).1 a)
      (((continuous_iff.mp (g a).property).1 a).congr' ?_)
    filter_upwards with n
    exact (hf _ (by simp [m])).symm

private theorem small (Z : Type) [TopologicalSpace Z] [LindelofSpace Z] :
    topExtent Z ≤ ℵ₀ := by
  unfold topExtent
  refine csSup_le ⟨0, ∅, isClosed_empty,
    isDiscrete_iff_discreteTopology.mpr inferInstance, by simp only [Cardinal.mk_eq_zero]⟩ ?_
  rintro μ ⟨D, hDc, hDd, rfl⟩
  exact mk_le_aleph0_iff.mpr (hDc.isLindelof.countable_of_isDiscrete hDd).to_subtype

/-- TBE-OP-1100, Tkachuk vol. 2, 4.3.1. -/
public theorem not_lindelof : ¬ CpUniformlyDenseLindelofImpliesLindelof := by
  intro h
  obtain ⟨c, hc⟩ := exists_good
  have : LindelofSpace (CpSpace (X c)) := h _ _ inferInstance (uniform c) (lindelof hc)
  exact (bad c).2 (small _)

/-- TBE-OP-1895, Tkachuk vol. 2, 4.3.2. -/
public theorem not_normal : ¬ CpUniformlyDenseNormalImpliesNormal := by
  intro h
  obtain ⟨c, hc⟩ := exists_good
  have hi : IsEmbedding (Subtype.val : CpSpace (X c) → X c → ℝ) := ⟨⟨rfl⟩, Subtype.val_injective⟩
  have : T35Space (CpSpace (X c)) := hi.t35Space
  have : LindelofSpace (Y c) := lindelof hc
  exact (bad c).1 (h _ _ inferInstance (uniform c) inferInstance)

/-- TBE-OP-2307, Tkachuk vol. 2, 4.3.8. -/
public theorem not_extent : ¬ CpUniformlyDenseCountableExtentImpliesCountableExtent := by
  intro h
  obtain ⟨c, hc⟩ := exists_good
  have : LindelofSpace (Y c) := lindelof hc
  exact (bad c).2 (h _ _ inferInstance (uniform c) (small _))

end TopologyByExample.OpenProblems.Resolved.CpBranches
