/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FSpaceDeletion.Local
public import TopologyByExample.Theorems.SplitLuzin.Regular
import TopologyByExample.Theorems.SeparationVariants

/-!
# F-space subspaces of the split refinement

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

open FSpaceDeletion

variable {S : Set ℝ}

/-- Ordinary one-sided intervals suffice modulo countable exceptions. -/
theorem basis_at (x : Twin S) : BasisAt x := by
  obtain ⟨V, hv⟩ := (𝓝 x.label).exists_antitone_basis
  let B (n : ℕ) := basic x (interior (V n)) ∅
  refine ⟨B, fun n ↦ (basic_open isOpen_interior (mem_interior_iff_mem_nhds.mpr (hv.mem n))
    countable_empty).mem_nhds (centre _ _ _), ?_⟩
  intro U hu
  obtain ⟨W, hw, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, C, ha, hx, hc, hs⟩ := open_iff.mp ho _ hm
  obtain ⟨n, hn⟩ := hv.mem_iff.mp (ha.mem_nhds hx)
  refine ⟨n, (fibres C hc).mono ?_⟩
  rintro y ⟨h, h'⟩
  rcases h with rfl | ⟨hy, hy', -⟩
  · exact (h' (hw hm)).elim
  exact by_contra fun h ↦ h' (hw (hs (.inr ⟨hn (interior_subset hy), hy', h⟩)))

/-- Every F-space subspace is discrete, for arbitrary label sets. -/
theorem discrete_of_fSpace (A : Set (Twin S)) [FSpace A] : DiscreteTopology A := by
  have := countable_closed (S := S)
  have := closed_subtype A
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have h : (real (S := S) ⁻¹' {real x.val}).Countable := by
    refine (fibres {x.val.label} (countable_singleton _)).mono ?_
    intro y hy
    exact Subtype.ext hy
  exact isolated (BasisAt.subtype x (basis_at x.val))
    (continuous_real.comp continuous_subtypeVal) (h.preimage Subtype.val_injective)

theorem countable_of_fSpace (h : IsLuzinSet S) (A : Set (Twin S)) [FSpace A] :
    A.Countable := by
  have := discrete_of_fSpace A
  exact countable_if h A (.inl inferInstance)

theorem not_fSpace (h : IsLuzinSet S) : ¬ FSpace (Twin S) := by
  intro hf
  have := countable_closed (S := S)
  have : DiscreteTopology (Twin S) := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦
      isolated (basis_at x) continuous_real ?_
    refine (fibres {x.label} (countable_singleton _)).mono ?_
    intro y hy
    exact Subtype.ext hy
  exact not_countable_dimensional h ⟨fun _ ↦ univ,
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩, fun _ ↦ inferInstance⟩

end TopologyByExample.SplitLuzin
