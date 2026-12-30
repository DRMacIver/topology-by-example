/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Selection
import Mathlib.Data.Fin.Tuple.Basic

/-!
# The part of a finite power with some low coordinate

Below a given height there are only countably many points.
Fixing one coordinate to one of these values gives a copy
of the preceding power.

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

/-- At most countably many points of the sum have bounded height. -/
theorem countable_low [Countable I] (b : OmegaOne) :
    {x : P.X | P.rank x ≤ b}.Countable := by
  let f (i : I) (v : Node) : P.X := ⟨i,P.pt i v⟩
  have hc := countable_names (levels.symm b)
  refine (countable_iUnion fun i ↦ hc.image (f i)).mono ?_
  rintro ⟨i,x⟩ hx
  obtain ⟨v,rfl⟩ := P.pt_onto i x
  change (P.part i).tree.height (P.pt i v) ≤ b at hx
  rw [P.pt_height] at hx
  exact mem_iUnion.mpr ⟨i,v,levels.le_symm_apply.mpr hx,rfl⟩

/-- The subspace of tuples with some low coordinate is Lindelöf
as soon as the preceding power is Lindelöf. -/
theorem strips [Countable I] (b : OmegaOne) {S : Set P.X}
    (h : IsLindelof (P.power S n)) :
    IsLindelof {x ∈ P.power S (n + 1) | ∃ i, P.rank (x i) ≤ b} := by
  let L := {y ∈ S | P.rank y ≤ b}
  have : Countable L := ((P.countable_low b).mono (show L ⊆ _ from fun _ hy ↦ hy.2)).to_subtype
  let g (i : Fin (n + 1)) (y : L) (x : Fin n → P.X) : Fin (n + 1) → P.X :=
    Fin.insertNth (α := fun _ ↦ P.X) i y.val x
  have hc (i y) : Continuous (g i y) := by
    refine continuous_pi fun j ↦ ?_
    cases j using Fin.succAboveCases i
    · simp only [g,Fin.insertNth_apply_same]
      exact continuous_const
    simp only [g,Fin.insertNth_apply_succAbove]
    exact continuous_apply _
  have he : {x ∈ P.power S (n + 1) | ∃ i, P.rank (x i) ≤ b} =
      ⋃ i, ⋃ y : L, g i y '' P.power S n := by
    refine subset_antisymm ?_ (iUnion₂_subset fun i y ↦ ?_)
    · rintro x ⟨hx,i,hi⟩
      refine mem_iUnion₂.mpr ⟨i,⟨x i,hx i,hi⟩,x ∘ i.succAbove,fun k ↦ hx _,?_⟩
      exact Fin.insertNth_eq_iff.mpr ⟨rfl,rfl⟩
    rintro _ ⟨x,hx,rfl⟩
    refine ⟨fun j ↦ ?_,i,?_⟩
    · cases j using Fin.succAboveCases i
      · simpa only [g,Fin.insertNth_apply_same] using y.property.1
      · simp only [g,Fin.insertNth_apply_succAbove]
        exact hx _
    simpa only [g,Fin.insertNth_apply_same] using y.property.2
  rw [he]
  exact isLindelof_iUnion fun i ↦ isLindelof_iUnion fun y ↦ h.image (hc i y)

end Family

end TopologyByExample.ProjectivePowers
