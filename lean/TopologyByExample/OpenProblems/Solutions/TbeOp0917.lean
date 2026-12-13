/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0917.Count
public import TopologyByExample.OpenProblems.Solutions.TbeOp0917.Local

/-!
# A metric continuum without exactly k-to-one maps

This proves TBE-OP-0917, Heath's Question 9. A published answer is given by
J. Krzempek, *Finite-to-one maps and dimension*, Fund. Math. 182 (2004),
Example 5.1 and Theorem 5.2. Here we use a different witness, the scheduled
tree of pseudo-arcs from the solution of TBE-OP-5371. The local count of
subcontinua meeting only at their center singles out the points of a dense
set. Hence no two nonempty disjoint open sets can be homeomorphic. The
Baire argument in Local then rules out each finite multiplicity at least two.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

open HoustonAndNadlerContinua

/-- The tree has no two disjoint homeomorphic nonempty open subsets. -/
theorem no_twins : ¬ Twins Space := by
  rintro ⟨U, V, hu, hv, hne, hd, g, h, hg, hh, hm, hm', hinv, hinv'⟩
  obtain ⟨⟨i, k⟩, hp⟩ := denseRange_markPoint.exists_mem_open hu hne
  change markPoint i k ∈ U at hp
  have h₁ := (arms_at_mark i k hu hp).image hg hinv.injOn hm
  obtain ⟨j, l, he⟩ := h₁.is_mark
  have hq : markPoint j l ∈ V := he.symm ▸ hm hp
  have h₂ := (arms_at_mark j l hv hq).image hh hinv'.injOn hm'
  rw [← he] at h₁
  rw [he, hinv hp] at h₂
  obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp (le_antisymm (arms_bound h₁) (arms_bound h₂))
  exact disjoint_left.mp hd hp hq

theorem polish : PolishSpace Space := by
  have : IsCompletelyMetrizableSpace PseudoArcConstruction.Space :=
    isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  exact polishSpace_attached base parent attachment

/-- Nondegeneracy, compactness and connectedness of the witness. -/
theorem metric_continuum : IsMetricContinuum Space := by
  have := polish
  have : Nontrivial Space :=
    (stagePiece_injective (o := base) (attachment := attachment) parent_lt 0).nontrivial
  have : PreconnectedSpace Space := by
    have he : trunc parent_lt 0 ⁻¹' finiteStage 0 = (univ : Set Space) :=
      eq_univ_of_forall (trunc_mem_finiteStage parent_lt 0)
    refine ⟨?_⟩
    rw [← he]
    exact preconnected_preimage_trunc parent_lt (preconnected_finiteStage parent_lt 0) Subset.rfl
  exact ⟨⟨inferInstance, compactSpace_attached _ _ _, ⟨inferInstance⟩, inferInstance⟩,
    inferInstance⟩

/-- The same space works for all finite multiplicities at least two. -/
theorem no_exactly {k : ℕ} (hk : 2 ≤ k) {Y : Type} [TopologicalSpace Y]
    {f : Space → Y} (hy : IsMetricContinuum Y) (hf : Continuous f) : ¬ IsExactlyKToOne k f := by
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hy
  have := polish
  have : CompactSpace Space := metric_continuum.1.2.1
  exact fun h ↦ no_twins (twins_of_exactly hf h hk)

/-- Heath's question, with multiplicity three. -/
theorem proved : HeathContinuumWithoutExactlyKToOneMap :=
  ⟨Space, inferInstance, 3, metric_continuum, le_rfl, fun _ _ _ hy hf ↦
    no_exactly (by decide) hy hf⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917
