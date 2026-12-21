/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PromotedGroupTheoryHigman
public import TopologyByExample.Theorems.CWComplexProperties
public import Mathlib.GroupTheory.Finiteness
public import Mathlib.Algebra.Group.Torsion

/-!
# Finite generation and torsion in a double

The two images of a finite generating set generate the amalgamated double,
even if the common subgroup is infinitely generated. For a torsion-free
factor and injective amalgamation maps the normal form theorem also
excludes torsion. Both properties pass to every basepoint of a path
connected space with this fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Monoid

namespace TopologyByExample.OpenDouble

variable {G H : Type} [Group G] [Group H] (φ : H →* G)

/-- The images of generators in the two factors together generate the double. -/
theorem double_fg [Group.FG G] : Group.FG (PushoutI (fun _ : Bool ↦ φ)) := by
  obtain ⟨S, hS, hfin⟩ := Group.fg_iff.mp (inferInstance : Group.FG G)
  let ψ := fun _ : Bool ↦ φ
  let T : Set (PushoutI ψ) := ⋃ i, PushoutI.of i '' S
  refine Group.fg_iff.mpr ⟨T, ?_, finite_iUnion fun i ↦ hfin.image _⟩
  let K := Subgroup.closure T
  have cover (i : Bool) (g : G) : PushoutI.of i g ∈ K := by
    have h : Subgroup.closure S ≤ K.comap (PushoutI.of i) := by
      rw [Subgroup.closure_le]
      exact fun x hx ↦ Subgroup.subset_closure (mem_iUnion.mpr ⟨i, x, hx, rfl⟩)
    rw [hS] at h
    exact h (Subgroup.mem_top g)
  refine eq_top_iff.mpr fun x _ ↦ PushoutI.induction_on x cover ?_ ?_
  · intro h
    rw [← PushoutI.of_apply_eq_base ψ false]
    exact cover false _
  · exact fun _ _ ↦ K.mul_mem

/-- An identification with the double at one basepoint gives finite generation
and torsion freeness at all basepoints. -/
theorem of_amalgam {Z : Type} [TopologicalSpace Z] [PathConnectedSpace Z]
    [Group.FG G] [IsMulTorsionFree G] (hφ : Function.Injective φ) (z : Z)
    (e : FundamentalGroup Z z ≃* PushoutI (fun _ : Bool ↦ φ)) :
    FinitelyGeneratedFundamentalGroupSpace Z ∧ TorsionFreeFundamentalGroupSpace Z := by
  let E (w : Z) := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected w z).trans e
  have : Group.FG (PushoutI (fun _ : Bool ↦ φ)) := double_fg φ
  have : IsMulTorsionFree (PushoutI (fun _ : Bool ↦ φ)) :=
    GroupTheory.PushoutI.isMulTorsionFree (fun _ ↦ hφ)
  refine ⟨⟨fun w ↦ Group.fg_of_surjective (f := (E w).symm.toMonoidHom)
    (E w).symm.surjective⟩, ⟨?_⟩⟩
  intro w g n hn hg
  apply (E w).injective
  rw [map_one, ← pow_eq_one_iff_left hn, ← map_pow, hg, map_one]

end TopologyByExample.OpenDouble
