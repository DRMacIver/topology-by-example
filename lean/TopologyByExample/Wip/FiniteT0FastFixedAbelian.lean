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

theorem pack {c : Code} {n : ℕ} (w : Fence.Walk c.Space n) (h : PathConnectedSpace c.Space)
    (p : (⟨false, true, false, false⟩ : Pi1Values).Agrees c.Space)
    (f : OrderFixedPointProperty c.Space) {eu : Bool} (e : decide (c.euler = 0) = eu) :
    ∀ i, (coordinate i).holds (FixedWedge.fenced (.ofCode c) w).carrier ↔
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
  refine FixedWedge.fenced_agrees (.ofCode c) nd
    (iff_of_true (show FixedPointProperty c.Space from fixedPointProperty_iff.mpr f) rfl)
    ?_ rfl ?_ w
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

/-- A path visiting every point of the 28-point order. -/
@[expose] def path0 : Fence.Walk fixedAbelian0Code.Space 28 :=
  Fence.Data.walk
    ⟨[0, 5, 1, 8, 2, 17, 6, 3, 7, 9, 10, 11, 4, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23, 24,
      25, 26, 27],
    [0, 1, 1, 2, 2, 0, 3, 3, 3, 3, 2, 4, 4, 4, 4, 4, 4, 4, 4, 11, 4, 4, 15, 14, 16, 17, 17, 27],
    [0, 2, 4, 7, 12, 1, 6, 8, 3, 9, 10, 11, 13, 14, 15, 16, 17, 5, 18, 19, 20, 21, 22, 23, 24,
      25, 26, 27]⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The rigid finite order for profile 18359488. -/
@[expose] def nonzeroModel : Certified 18359488 := by
  refine ⟨FixedWedge.fenced (.ofCode fixedAbelian0Code) path0, ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data false true true true = wordRow32 18359488 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack path0 fixedAbelian0_pathConnectedSpace fixedAbelian0_pi1Values fixedAbelian0Code_fpp
    (by decide +kernel)

theorem nonzero : wordRow32 18359488 ∈ realisedRows := nonzeroModel.mem

/-- A path visiting every point of the 39-point order. -/
@[expose] def path1 : Fence.Walk fixedAbelian1Code.Space 39 :=
  Fence.Data.walk
    ⟨[0, 6, 1, 9, 2, 18, 7, 3, 8, 10, 11, 12, 5, 13, 14, 15, 16, 17, 22, 23, 24, 25, 26, 27, 28,
      29, 30, 31, 19, 4, 20, 21, 32, 33, 34, 35, 36, 37, 38],
    [0, 1, 1, 2, 2, 0, 3, 3, 3, 3, 2, 5, 5, 5, 5, 5, 5, 5, 5, 12, 5, 5, 16, 15, 17, 18, 18, 5,
      4, 4, 5, 5, 19, 21, 21, 35, 34, 33, 38],
    [0, 2, 4, 7, 29, 12, 1, 6, 8, 3, 9, 10, 11, 13, 14, 15, 16, 17, 5, 28, 30, 31, 18, 19, 20,
      21, 22, 23, 24, 25, 26, 27, 32, 33, 34, 35, 36, 37, 38]⟩
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- The rigid finite order for profile 2165843136. -/
@[expose] def zeroModel : Certified 2165843136 := by
  refine ⟨FixedWedge.fenced (.ofCode fixedAbelian1Code) path1, ?_⟩
  unfold Model.Realises
  have eq : FixedWedge.profile data true true true true = wordRow32 2165843136 := by
    funext i
    fin_cases i <;> rfl
  rw [← eq]
  exact pack path1 fixedAbelian1_pathConnectedSpace fixedAbelian1_pi1Values fixedAbelian1Code_fpp
    (by decide +kernel)

theorem zero : wordRow32 2165843136 ∈ realisedRows := zeroModel.mem

assert_standard_axioms nonzero
assert_standard_axioms zero

end TopologyByExample.FinitePoset.FixedAbelian
