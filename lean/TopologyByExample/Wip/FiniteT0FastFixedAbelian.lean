/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastFixedAbelianCodes
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
import TopologyByExample.Slices.FiniteT0.VanKampenCover
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Fixed-point rows with infinite abelian fundamental group and torsion

Torsion in the fundamental group obstructs asphericity and forces
covering dimension at least two. Since the group is abelian, the same
torsion occurs in integral homology. Infinitude rules out rational acyclicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.FixedAbelian

open FiniteT0 UpperBound CWComplexes Pi1Cert Pi1Cert.Examples

/-- Homotopy coordinates shared by both marked abelian examples. -/
@[expose] def data : HomotopyValues :=
  ⟨false, false, true, false, false, false, false, false, false⟩

theorem pack {c : Code} (h : PathConnectedSpace c.Space)
    (p : (⟨false, true, false, false⟩ : Pi1Values).Agrees c.Space)
    (f : OrderFixedPointProperty c.Space) {eu : Bool} (e : decide (c.euler = 0) = eu) :
    ∀ i, (coordinate i).holds (FixedWedge.breakSymmetry (.ofCode c)).carrier ↔
      FixedWedge.profile data eu true true true i = true := by
  have := p.abelianFundamentalGroup.mpr rfl
  have nt : ¬ TorsionFreeFundamentalGroupSpace c.Space :=
    fun t ↦ Bool.false_ne_true (p.torsionFreeFundamentalGroup.mp t)
  have nq : ¬ RationallyAcyclicSpace c.Space := fun _ ↦
    Bool.false_ne_true (p.finiteFundamentalGroup.mp
      finiteFundamentalGroup_of_rationallyAcyclic_of_abelian)
  have nd : ¬ DimAtMostOneSpace c.Space := fun _ ↦
    nt (dimAtMostOneSpace_torsionFreeFundamentalGroup doubleOverlapCoverFreeFundamentalGroup)
  have : PathConnectedSpace (Model.ofCode c).carrier := h
  refine FixedWedge.marked_agrees (.ofCode c) nd
    (iff_of_true (show FixedPointProperty c.Space from fixedPointProperty_iff.mpr f) rfl) ?_ rfl ?_
  · change data.Agrees c.Space
    exact ⟨p.simplyConnected, iff_of_false (fun _ ↦
      nt torsionFreeFundamentalGroupSpace_of_aspherical) Bool.false_ne_true,
      p.abelianFundamentalGroup, p.finiteFundamentalGroup, p.torsionFreeFundamentalGroup,
      iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
      iff_of_false nq Bool.false_ne_true, iff_of_false (fun _ ↦
        nt torsionFreeFundamentalGroup_of_abelian_of_torsionFreeHomology) Bool.false_ne_true,
      iff_of_false (fun _ ↦ nt torsionFreeFundamentalGroup_of_abelian_of_trivialFirstHomology)
        Bool.false_ne_true⟩
  · change EulerCharacteristicZeroSpace c.Space ↔ _
    rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, Code.eulerNumber_space, ← e,
      decide_eq_true_iff]

/-- The marked finite order for profile 18359488. -/
@[expose] def nonzeroModel : Certified 18359488 := by
  refine ⟨FixedWedge.breakSymmetry (.ofCode fixedAbelian0Code), ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data false true true true = wordRow32 18359488 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack fixedAbelian0_pathConnectedSpace fixedAbelian0_pi1Values fixedAbelian0Code_fpp
    (by decide +kernel)

theorem nonzero : wordRow32 18359488 ∈ realisedRows := nonzeroModel.mem

/-- The marked finite order for profile 2165843136. -/
@[expose] def zeroModel : Certified 2165843136 := by
  refine ⟨FixedWedge.breakSymmetry (.ofCode fixedAbelian1Code), ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data true true true true = wordRow32 2165843136 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack fixedAbelian1_pathConnectedSpace fixedAbelian1_pi1Values fixedAbelian1Code_fpp
    (by decide +kernel)

theorem zero : wordRow32 2165843136 ∈ realisedRows := zeroModel.mem

assert_standard_axioms nonzero
assert_standard_axioms zero

end TopologyByExample.FinitePoset.FixedAbelian
