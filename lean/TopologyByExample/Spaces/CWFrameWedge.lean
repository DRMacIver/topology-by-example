/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameWedgeHSpace
public import TopologyByExample.Spaces.CWPowerNegative

/-!
# A wedge with four suspensions of the complex projective plane

Each attachment lowers the Euler characteristic by two. Starting from a
finite order complex of Euler characteristic eight gives Euler characteristic
zero, while retaining the fixed point property of the initial space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWFrame.Wedge

open CWComplexes CWPower ComplexPlane Filter IcosahedralSpheres
open scoped unitInterval

attribute [local instance] plane_t2 plane_cw plane_compact plane_path plane_nontrivial
  plane_homogeneous

/-- Equip the suspension with its bottom cone point. -/
def negative : Based :=
  let _ := plane_cw.cw.some
  { X := Negative
    t2 := negative_cw.t2
    compact := negative_compact
    cells := CWSuspension.cells (X := Plane)
    vertex := ⟨false⟩
    U := CWSuspension.away 1
    opened := CWSuspension.open_away 1
    mem := CWSuspension.bottom_mem_away (Classical.arbitrary Plane)
    contraction := CWSuspension.coneContraction (Classical.arbitrary Plane)
    stab := SuspensionSpheres.suspension_finiteStabilizerOrbits _ }

private theorem hasEuler_of_number (b : Based) (k : ℤ)
    (h : Lefschetz.number (ContinuousMap.id b.X) = k) : HasEuler b.X k := by
  have := b.cw
  obtain ⟨z, hz⟩ := cw_compact_hasEuler_all b.X
  have he := hz ℚ
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he.value.and he.bounded)
  have htrace (n : ℕ) : LinearMap.trace ℚ (SingularHomology ℚ b.X n)
      (singularHomologyMap ℚ (ContinuousMap.id b.X) n).hom =
        (Module.finrank ℚ (SingularHomology ℚ b.X n) : ℚ) := by
    have := he.finite n
    rw [singularHomologyMap_id]
    exact LinearMap.trace_id _ _
  rw [Lefschetz.number_eq_sum _ N (fun n hn ↦ (hN n hn.le).2)] at h
  simp_rw [htrace] at h
  have hk : partialEuler ℚ b.X N = k := by
    unfold partialEuler
    exact_mod_cast h
  rwa [← hk, (hN N le_rfl).1]

variable (P : Type) [PartialOrder P] [Fintype P] [Nonempty (McCord.Realization P)]

/-- The order complex based at a vertex, with its open star. -/
def initial : Based where
  X := McCord.Realization P
  t2 := McCord.Realization.cwComplexSpace.t2
  compact := McCord.compactSpace_realization
  cells := McCord.Realization.cwComplex
  vertex := Vertex.cell P
  U := McCord.Realization.openStar (Vertex.elt P)
  opened := McCord.Realization.isOpen_openStar _
  mem := Vertex.vertex_mem_openStar P
  contraction := Vertex.contraction P
  stab := McCord.Realization.finiteStabilizerOrbits_of_card_support (Vertex.vertex_card P)

/-- Attach four suspensions at the same vertex. -/
def bouquet : Based :=
  ((((initial P).join negative).join negative).join negative).join negative

/-- The underlying wedge of the order complex and four suspensions. -/
abbrev Space := (bouquet P).X

private theorem four (p : Based → Prop) (h : ∀ b, p b → p (b.join negative))
    (h₀ : p (initial P)) : p (bouquet P) :=
  h _ (h _ (h _ (h _ h₀)))

/-- Each identification is at zero-cells. -/
theorem cw : CWComplexSpace (Space P) := (bouquet P).cw

/-- A finite wedge of compact spaces is compact. -/
theorem compact : CompactSpace (Space P) := (bouquet P).compact

/-- The stabilizer of the common vertex already has finitely many orbits. -/
theorem orbits : FinitelyManyOrbitsSpace (Space P) := (bouquet P).stab.finitelyManyOrbits

/-- Simple connectivity follows by van Kampen. -/
theorem simple (h : SimplyConnectedSpace (McCord.Realization P)) :
    SimplyConnectedSpace (Space P) :=
  four P (fun b ↦ SimplyConnectedSpace b.X) (fun b hb ↦ b.join_simple negative hb negative_simply) h

/-- In particular the wedge is path connected. -/
theorem pathConnected (h : SimplyConnectedSpace (McCord.Realization P)) :
    PathConnectedSpace (Space P) := by
  have := simple P h
  infer_instance

/-- Removing the vertex disconnects the last suspension from the rest. -/
theorem nonhomogeneous (h : SimplyConnectedSpace (McCord.Realization P)) :
    ¬HomogeneousSpace (Space P) := by
  have := pathConnected P h
  have : Nontrivial negative.X := by
    let a := Classical.arbitrary Plane
    exact ⟨CWSuspension.q (a, 0), CWSuspension.q (a, 1), fun he ↦
      (show (0 : I) ≠ 1 from zero_ne_one) (congrArg (CWSuspension.ht (X := Plane)) he)⟩
  let b := (((initial P).join negative).join negative).join negative
  have : Nontrivial b.X := WedgeAt.nontrivial_of_right (Y := negative.X)
  exact b.join_nonhomogeneous negative (inferInstanceAs (PreconnectedSpace (Space P)))

/-- Each of the five summands has the fixed point property. -/
theorem fpp (h : FixedPointProperty (McCord.Realization P)) : FixedPointProperty (Space P) :=
  four P (fun b ↦ FixedPointProperty b.X) (fun b hb ↦ b.join_fpp negative hb negative_fixed) h

/-- The positive-degree homology of the wedge splits over the summands. -/
theorem homology (h : TorsionFreeHomologySpace (McCord.Realization P)) :
    TorsionFreeHomologySpace (Space P) :=
  four P (fun b ↦ TorsionFreeHomologySpace b.X)
    (fun b hb ↦ b.join_homology negative hb negative_free) h

/-- Starting with eight, the four attachments lower the Euler characteristic to zero. -/
theorem euler (h : Lefschetz.number (ContinuousMap.id (McCord.Realization P)) = 8) :
    EulerCharacteristicZeroSpace (Space P) := by
  have hn : HasEuler negative.X (-1) :=
    hasEuler_of_number negative (-1) (by norm_num; exact negative_id)
  have h₀ : HasEuler (initial P).X 8 :=
    hasEuler_of_number (initial P) 8 (by norm_num; exact h)
  have h₁ := (initial P).join_euler negative h₀ hn
  have h₂ := ((initial P).join negative).join_euler negative h₁ hn
  have h₃ := (((initial P).join negative).join negative).join_euler negative h₂ hn
  have he : HasEuler (Space P) 0 :=
    ((((initial P).join negative).join negative).join negative).join_euler negative h₃ hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he.value.and he.bounded)
  exact ⟨N + 1, fun n hn ↦ (hN n (by omega)).2, he.finite, (hN N le_rfl).1⟩

/-- A multiplication would transfer to the first summand by pointed homotopy domination. -/
theorem noH (h : ¬AdmitsHSpaceStructure (McCord.Realization P)) :
    ¬AdmitsHSpaceStructure (Space P) := by
  have := negative_simply
  exact four P (fun b ↦ ¬AdmitsHSpaceStructure b.X)
    (fun b hb ↦ b.join_noH negative (inferInstanceAs (PathConnectedSpace Negative)) hb) h

end TopologyByExample.CWFrame.Wedge
