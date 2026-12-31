/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Mixed
public import TopologyByExample.Theorems.ProjectiveFree.Square

/-!
# Lindelöf squares in the sum of the three projection spaces

Each square of a subspace decomposes into squares inside a
single projection and subsets of the mixed products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

/-- The disjoint sum of the three projections. -/
abbrev SumSpace := Σ i, P.X i

/-- Every subspace of the sum has Lindelöf square. -/
theorem subspace (S : Set P.SumSpace) : IsLindelof (S ×ˢ S) := by
  let T (i : Fin 3) := Sigma.mk i ⁻¹' S
  have hl (i j : Fin 3) : IsLindelof (T i ×ˢ T j) := by
    by_cases h : i = j
    · subst j
      exact subspace_square (D := P.part i) (reflects_pairs (encoding i) P.free) (T i)
    have := P.mixed h
    exact HereditarilyLindelofSpace.isLindelof _
  let f (i j : Fin 3) (p : P.X i × P.X j) : P.SumSpace × P.SumSpace :=
    (⟨i,p.1⟩,⟨j,p.2⟩)
  have he : S ×ˢ S = ⋃ i, ⋃ j, f i j '' (T i ×ˢ T j) := by
    refine subset_antisymm ?_ (iUnion₂_subset fun i j ↦ ?_)
    · rintro ⟨⟨i,x⟩,⟨j,y⟩⟩ hp
      exact mem_iUnion₂.mpr ⟨i,j,(x,y),hp,rfl⟩
    rintro _ ⟨p,hp,rfl⟩
    exact hp
  rw [he]
  have hc (i j : Fin 3) : Continuous (f i j) := by
    have h₁ : Continuous (fun p : P.X i × P.X j ↦ (⟨i,p.1⟩ : P.SumSpace)) :=
      (continuous_sigmaMk (σ := fun k ↦ ↥(P.X k)) (i := i)).comp
        (show Continuous (Prod.fst : P.X i × P.X j → P.X i) from continuous_fst)
    have h₂ : Continuous (fun p : P.X i × P.X j ↦ (⟨j,p.2⟩ : P.SumSpace)) :=
      (continuous_sigmaMk (σ := fun k ↦ ↥(P.X k)) (i := j)).comp
        (show Continuous (Prod.snd : P.X i × P.X j → P.X j) from continuous_snd)
    exact h₁.prodMk h₂
  exact isLindelof_iUnion fun i ↦ isLindelof_iUnion fun j ↦ (hl i j).image (hc i j)

/-- In particular, the whole sum has Lindelöf square. -/
theorem square : LindelofSquare P.SumSpace := by
  apply isLindelof_univ_iff.mp
  simpa only [univ_prod_univ] using P.subspace univ

end Family

end TopologyByExample.ProjectiveParity
