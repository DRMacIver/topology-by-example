/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointStar
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# Testing homology and simple connectedness on subspaces containing compact sets

A singular cycle has compact support, and a loop has compact image. Thus to show a
homology group or a fundamental group vanishes, it suffices to put every compact set
in some subspace with that property. The subspaces need not be open or nested.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set CategoryTheory

namespace TopologyByExample.CompactVanishing

variable {Y : Type*} [TopologicalSpace Y]

/-- Every class lifts to a member of any family cofinal for containment of compact sets. -/
theorem lift (R : Type) [CommRing R] (n : ℕ) {P : Set Y → Prop}
    (h : ∀ C : Set Y, IsCompact C → ∃ U : Set Y, C ⊆ U ∧ P U)
    (x : SingularHomology R Y n) :
    ∃ U : Set Y, P U ∧ ∃ y : SingularHomology R U n,
      singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ n y = x := by
  obtain ⟨C, hc, z, rfl⟩ := compact_support_singularHomology R n x
  obtain ⟨U, hu, hp⟩ := h C hc
  let i : C(C, U) := ⟨inclusion hu, continuous_inclusion hu⟩
  let j : C(U, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  refine ⟨U, hp, singularHomologyMap R i n z, ?_⟩
  change (singularHomologyMap R i n ≫ singularHomologyMap R j n) z = _
  rw [← singularHomologyMap_comp]
  rfl

/-- Positive-degree homology vanishes if it vanishes on subspaces containing
arbitrary compact sets. -/
theorem vanish (R : Type) [CommRing R] (m : ℕ)
    (h : ∀ C : Set Y, IsCompact C → ∃ U : Set Y, C ⊆ U ∧
      Subsingleton (SingularHomology R U (m + 1))) :
    Subsingleton (SingularHomology R Y (m + 1)) := by
  refine subsingleton_of_forall_eq 0 fun x ↦ ?_
  obtain ⟨U, hu, y, rfl⟩ := lift R (m + 1) h x
  rw [hu.elim y 0, map_zero]

/-- A path connected space is simply connected if every compact set lies in
a simply connected subspace. -/
theorem simply [PathConnectedSpace Y]
    (h : ∀ C : Set Y, IsCompact C → ∃ U : Set Y, C ⊆ U ∧ SimplyConnectedSpace U) :
    SimplyConnectedSpace Y := by
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun x γ ↦ ?_⟩
  obtain ⟨U, hu, hs⟩ := h (range γ) (isCompact_range γ.continuous)
  let u : U := ⟨x, hu ⟨0, γ.source⟩⟩
  let p : Path u u := {
    toFun := fun t ↦ ⟨γ t, hu (mem_range_self t)⟩
    continuous_toFun := γ.continuous.subtype_mk _
    source' := Subtype.ext γ.source
    target' := Subtype.ext γ.target
  }
  exact ((simply_connected_iff_loops_nullhomotopic.mp hs).2 u p).map
    (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, Y))

end TopologyByExample.CompactVanishing
