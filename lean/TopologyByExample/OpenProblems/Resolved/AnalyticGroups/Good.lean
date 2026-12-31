/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Choose
public import Mathlib.Topology.Algebra.Group.Pointwise

/-!
# Local witnesses avoiding convergent sequences

Small perturbations of an ordinary convergent sequence give a witness
for its limit. At points not directly approachable by such a sequence,
take a union along a decreasing sequence of neighborhoods. Sequential
density then gives witnesses everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

open scoped Pointwise

variable {G : Type} [Group G] [TopologicalSpace G]

/-- A set avoiding both the closed set and all injective convergent
sequences can approach the point after division by elements of `H`. -/
def Good (P H : Set G) (z : G) : Prop :=
  ∀ W ∈ 𝓝 z, ∃ B ⊆ W \ P, NoSeq B ∧ z ∈ closure (B * H⁻¹)

variable [IsTopologicalGroup G] {P H : Set G} {z : G}

/-- Directly approachable points have witnesses given by perturbed sequences. -/
theorem good_of_seqClosure (hc : IsClosed P) (hh : Escapes H) (hz : z ∈ seqClosure Pᶜ) :
    Good P H z := by
  intro W hw
  obtain ⟨u, hu, hl⟩ := hz
  choose k hk hw' using fun n : ℕ ↦ ((eventually_ge_atTop n).and
    (hl.eventually (eventually_mem_set.mpr (interior_mem_nhds.mpr hw)))).exists
  have hkt : Tendsto k atTop atTop := tendsto_atTop_mono hk tendsto_id
  have hV (n : ℕ) : {d : G | u (k n) * d ∈ W \ P} ∈ 𝓝 (1 : G) := by
    have ht : Tendsto (fun d : G ↦ u (k n) * d) (𝓝 1) (𝓝 (u (k n))) := by
      simpa only [mul_one] using (continuous_const.mul continuous_id').tendsto
        (f := fun d : G ↦ u (k n) * d) 1
    exact ht (inter_mem (mem_interior_iff_mem_nhds.mp (hw' n)) (hc.isOpen_compl.mem_nhds (hu _)))
  obtain ⟨d, hd, he⟩ := hh _ hV
  let v (n : ℕ) := u (k n) * d n
  refine ⟨range v, range_subset_iff.mpr (fun n ↦ (hd n).2),
    NoSeq.of_range (no_subseq_mul (hl.comp hkt) he),
    mem_closure_of_tendsto (hl.comp hkt) (Eventually.of_forall fun n ↦ ?_)⟩
  have hmem := mul_mem_mul (mem_range_self (f := v) n) (inv_mem_inv.mpr (hd n).1)
  simpa only [v, mul_inv_cancel_right, comp_apply] using hmem

/-- The witnesses persist under sequential limits. -/
theorem good_seqClosed [Countable G] [T2Space G] (hc : IsClosed P) (hh : Escapes H) :
    IsSeqClosed {z | Good P H z} := by
  intro u x hu hl
  by_cases h : x ∈ seqClosure Pᶜ
  · exact good_of_seqClosure hc hh h
  intro W hw
  obtain ⟨U, hU⟩ := shrinking x
  choose k hk hm using fun n : ℕ ↦ ((eventually_ge_atTop n).and (hl.eventually
    (eventually_mem_set.mpr (inter_mem (interior_mem_nhds.mpr hw) (hU.nhds n))))).exists
  have hkt : Tendsto k atTop atTop := tendsto_atTop_mono hk tendsto_id
  choose B hb hn hz using fun n ↦ (hu (k n)) (interior W ∩ U n)
    ((isOpen_interior.inter (hU.open n)).mem_nhds (hm n))
  have hb' : ⋃ n, B n ⊆ W \ P := by
    refine iUnion_subset fun n y hy ↦ ?_
    exact ⟨interior_subset (hb n hy).1.1, (hb n hy).2⟩
  refine ⟨⋃ n, B n, hb', hU.iUnion hn (fun n _ h ↦ (hb n h).1.2) ?_, ?_⟩
  · rintro ⟨v, hv, ht⟩
    exact h ⟨v, fun n ↦ (hb' (hv n)).2, ht⟩
  · refine isClosed_closure.mem_of_tendsto (hl.comp hkt) (Eventually.of_forall fun n ↦ ?_)
    exact closure_mono (mul_subset_mul_right (subset_iUnion B n)) (hz n)

/-- Sequential density of the complement gives witnesses at every point. -/
theorem good_all [Countable G] [T2Space G] (hc : IsClosed P)
    (hd : ∀ F : Set G, IsSeqClosed F → Pᶜ ⊆ F → F = univ) (hh : Escapes H) (z : G) :
    Good P H z :=
  (hd _ (good_seqClosed hc hh) fun _ hp ↦
    good_of_seqClosure hc hh (subset_seqClosure hp)).symm.subset (mem_univ z)

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
