/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest

/-!
# One-point compactification need not preserve radiality

The deleted Tychonoff plank is radial. Away from the last ordinal in the first coordinate
it is locally first countable. The remaining points lie on open rows homeomorphic to
the closed ordinal interval `[0, ω₁]`, which is radial. Restoring the corner by one-point
compactification gives the full plank, which fails to be radial at that corner.

R. Leek uses this compactification in *Radiality and spokes*, Theorem III.2.7.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology Function OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4932

open DeletedTychonoffPlank CompactHausdorff

private abbrev Plank := OnePoint OmegaOne × OnePoint ℕ

private theorem puncture_open : IsOpenEmbedding (Subtype.val : DeletedTychonoffPlank → Plank) :=
  isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal

/-- The deleted plank has an open cover by radial subspaces. -/
theorem radial_deletedPlank : RadialSpace DeletedTychonoffPlank := by
  constructor
  intro A p hp
  have chart {Y : Type} [TopologicalSpace Y] (hY : RadialSpace Y)
      {f : Y → DeletedTychonoffPlank} (hf : IsOpenEmbedding f) (y : Y) (hy : f y = p) :
      ∃ (S : Set DeletedTychonoffPlank) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
        S ⊆ A ∧ Tendsto (Subtype.val : S → _) atTop (𝓝 p) := by
    have h' : y ∈ closure (f ⁻¹' A) := by
      rw [← hf.isOpenMap.preimage_closure_eq_closure_preimage hf.continuous]
      change f y ∈ closure A
      rwa [hy]
    obtain ⟨S, _, _, _, hSA, hlim⟩ := hY.out _ _ h'
    rw [← hy]
    exact exists_wellOrdered_subset_of_net (I := S) (f := fun z ↦ f z.val)
      (fun z ↦ hSA z.property) ((hf.continuous.tendsto y).comp hlim)
  rcases p with ⟨⟨a, k⟩, hp'⟩
  induction a using OnePoint.rec with
  | coe a =>
    have : SecondCountableTopology (OnePoint ℕ) :=
      (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
    let f : OmegaOne × OnePoint ℕ → DeletedTychonoffPlank := fun z ↦ mkCoe z.1 z.2
    have hf : IsOpenEmbedding f := .of_comp _ puncture_open
      (OnePoint.isOpenEmbedding_coe.prodMap IsOpenEmbedding.id)
    exact chart (frechetUrysohn_radial (X := OmegaOne × OnePoint ℕ)) hf (a, k) rfl
  | infty =>
    induction k using OnePoint.rec with
    | infty => exact (hp' rfl).elim
    | coe n =>
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
        simpa only [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap
          ({n} : Set ℕ) (isOpen_discrete _)
      have he : IsOpenEmbedding (fun a : OnePoint OmegaOne ↦ (a, (n : OnePoint ℕ))) := by
        refine ⟨isEmbedding_prodMkLeft _, ?_⟩
        convert hopen.preimage (continuous_snd (X := OnePoint OmegaOne)) using 1
        ext ⟨a, k⟩
        simp [mem_singleton_iff, eq_comm]
      exact chart (linearlyOrderable_radial OmegaOnePlusOne.linearlyOrderable)
        (.of_comp (fun a ↦ mkNat a n) puncture_open he) ∞ rfl

/-- The compactification restores the nonradial corner of the Tychonoff plank. -/
theorem disproved : ¬ FrontierMined.TransferOnePointRadial := by
  intro h
  let e : OnePoint DeletedTychonoffPlank ≃ₜ Plank :=
    OnePoint.equivOfIsEmbeddingOfRangeEq (∞, ∞) Subtype.val puncture_open.isEmbedding
      Subtype.range_coe
  exact tychonoffPlank_not_radial ((Homeomorph.radialSpace_iff (e.trans
    TychonoffPlank.onePointHomeomorph)).mp (h _ radial_deletedPlank))

end TopologyByExample.OpenProblems.Solutions.TbeOp4932
