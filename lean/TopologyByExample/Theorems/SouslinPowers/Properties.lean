/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Positive
public import TopologyByExample.Theorems.SouslinPowers.FiniteProducts
public import TopologyByExample.Theorems.ProjectiveTree.Realization
public import TopologyByExample.Theorems.ProjectiveProperties
import TopologyByExample.Spaces.ProjectiveParity.Basic
import TopologyByExample.Theorems.ProjectiveLindelof
import TopologyByExample.Theorems.ProjectiveImplications

/-!
# Rothberger selection in all lower powers

The summands are functionally countable and completely regular.
Lindelöfness in the lower powers then implies both functional
countability and the Rothberger property, even for powers of
arbitrary subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

namespace Family

variable (P : Family I)

open CoverGames

/-- Every countable subset of the sum is closed. -/
theorem countable_closed : CountableSetsClosed P.X :=
  ⟨fun _ hs ↦ isClosed_sigma_iff.mpr fun i ↦ (P.part i).countable_closed.out _
    (hs.preimage (IsEmbedding.sigmaMk (σ := P.Piece) (i := i)).injective)⟩

/-- The sum is Tychonoff. -/
theorem tychonoff : CompletelyRegularSpace P.X ∧ T2Space P.X :=
  ⟨ProjectiveParity.Family.completelyRegular_sigma P.Piece,inferInstance⟩

/-- Each summand and thus the entire sum are functionally countable. -/
theorem functionally_countable [Countable I] : FunctionallyCountable P.X := by
  refine FunctionallyCountable.of_images (A := P.Piece) ?_
    (fun i ↦ Sigma.mk i) (fun _ ↦ continuous_sigmaMk) (fun x ↦ ⟨x.1,x.2,rfl⟩)
  intro i g hg
  obtain ⟨F,-,he⟩ := (P.part i).presentation.countable_images hg
  rw [he]
  exact countable_iUnion fun n ↦ countable_range (F n)

/-- All subspaces of the sum are Lindelöf. -/
theorem hereditarily_lindelof [Countable I] : HereditarilyLindelofSpace P.X := by
  refine ⟨fun S _ ↦ ?_⟩
  let e (i) (x : P.Piece i) : P.X := ⟨i,x⟩
  have he : S = ⋃ i, e i '' (e i ⁻¹' S) := by
    refine subset_antisymm ?_ (iUnion_subset fun i ↦ image_preimage_subset _ _)
    rintro ⟨i,x⟩ hx
    exact mem_iUnion.mpr ⟨i,x,hx,rfl⟩
  rw [he]
  refine isLindelof_iUnion fun i ↦ ?_
  have := (P.part i).hereditarily_lindelof
  exact (HereditarilyLindelofSpace.isLindelof _).image
    (show Continuous (e i) from continuous_sigmaMk)

/-- The lower powers of any subspace are Lindelöf, functionally
countable and Rothberger. -/
theorem lower [Finite I] (S : Set P.X) (hn : n < Nat.card I) :
    LindelofSpace (Fin n → S) ∧ FunctionallyCountable (Fin n → S) ∧
      Wins .point .one .sequence (Fin n → S) := by
  have := P.tychonoff.1
  let f (x : Fin n → S) := fun i ↦ (x i).val
  have hf : IsInducing f :=
    IsInducing.piMap (A := fun _ : Fin n ↦ ↥S) (B := fun _ ↦ P.X)
      (f := fun _ ↦ Subtype.val) (fun _ ↦ IsInducing.subtypeVal)
  have he : f '' univ = P.power S n := by
    refine subset_antisymm ?_ ?_
    · rintro _ ⟨x,-,rfl⟩ i
      exact (x i).property
    exact fun x hx ↦ ⟨fun i ↦ ⟨x i,hx i⟩,trivial,rfl⟩
  have hl : LindelofSpace (Fin n → S) :=
    isLindelof_univ_iff.mp (hf.isLindelof_iff.mpr (he.symm ▸ P.positive S hn))
  have hc := FunctionallyCountable.lindelof_induced
    (Y := fun _ : Fin n ↦ P.X) hf (fun _ ↦ P.functionally_countable)
  exact ⟨hl,hc,hc.projectivelyGamma.rothberger.rothberger⟩

end Family

end TopologyByExample.ProjectivePowers
