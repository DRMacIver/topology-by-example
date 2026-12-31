/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.SingularExact
public import TopologyByExample.Spaces.CWManifoldBase
import all TopologyByExample.Theorems.CWHopf
public import Mathlib.Topology.Covering.Quotient

/-!
# A resolution from a contractible covering space

Singular simplices form a free set under deck translations. Each
simplex in the base has a lift and any two lifts differ by a deck
translation. The orbit complex is the singular complex of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz (Simplex)
open CWComplexes CWComplexes.CyclicChains

variable {G X U : Type} [Group G] [TopologicalSpace X] [TopologicalSpace U]
  [MulAction G U] [ContinuousConstSMul G U] {p : U → X} (hp : IsQuotientCoveringMap p G)

include hp in
theorem free_simplex (n : ℕ) : IsCancelSMul G (Simplex U n) where
  right_cancel' g h s he :=
    hp.isCancelSMul.right_cancel' g h (s (.single 0)) (DFunLike.congr_fun he _)

omit [ContinuousConstSMul G U] in
theorem simplex_surjective (n : ℕ) :
    Surjective (fun s : Simplex U n ↦ (⟨p, hp.continuous⟩ : C(U, X)).comp s) :=
  CoverTransfer.onto hp n

theorem simplex_orbit (n : ℕ) (a b : Simplex U n) :
    (⟨p, hp.continuous⟩ : C(U, X)).comp a = (⟨p, hp.continuous⟩ : C(U, X)).comp b ↔
      ∃ g : G, g • b = a := CoverTransfer.orbit hp n a b

/-- Use the simplices in the base as orbit labels. -/
def simplices (n : ℕ) : Projection G (Simplex U n) (Simplex X n) where
  label := fun s ↦ (⟨p, hp.continuous⟩ : C(U, X)).comp s
  lift := surjInv (simplex_surjective hp n)
  section_eq := surjInv_eq (simplex_surjective hp n)
  orbit := simplex_orbit hp n

/-- Deck transformations commute with the singular differential. -/
theorem deck_boundary (n) (g : G) (z : ConcreteChain ℤ U (n + 1)) :
    concreteBoundary ℤ U n (translate g z) = translate g (concreteBoundary ℤ U n z) := by
  let h : C(U, U) := ⟨(g • ·), continuous_const_smul g⟩
  exact DFunLike.congr_fun (concreteBoundary_comp_mapChain ℤ h n) z

variable [ContractibleSpace U]

/-- The augmented free resolution on singular simplices of the cover. -/
def singular : Resolution G where
  B := Simplex U
  act := fun _ ↦ inferInstance
  free := free_simplex hp
  base := ContinuousMap.const _ (Classical.arbitrary U)
  d := concreteBoundary ℤ U
  dd n z := DFunLike.congr_fun (concreteBoundary_comp_concreteBoundary ℤ U n) z
  equiv := deck_boundary
  exact₀ := exact_zero U
  exactS := exact_positive U
  C := Simplex X
  π := simplices hp

omit [ContractibleSpace U] in
theorem simplices_put (n) (z) :
    (simplices hp n).put z = castChainIntToRat n
      (concreteMapChain ℤ (⟨p, hp.continuous⟩ : C(U, X)) n z) := by
  induction z using chain_induction with
  | zero => simp only [map_zero]
  | add _ _ hx hy => simp only [map_add, hx, hy]
  | term x k =>
    simp only [map_zsmul, Projection.put_atom]
    rw [atom, concreteMapChain_single, castChainIntToRat_single, Int.cast_one]
    rfl

theorem singular_boundary (n : ℕ) : (singular hp).δ n = concreteBoundary ℚ X n := by
  apply ((singular hp).π _).ext
  intro z
  rw [Resolution.δ_put]
  change ConcreteChain ℤ U (n + 1) at z
  change (simplices hp n).put (concreteBoundary ℤ U n z) =
    concreteBoundary ℚ X n ((simplices hp (n + 1)).put z)
  rw [simplices_put, simplices_put hp (n + 1) z, concreteBoundary_castChainIntToRat]
  exact congrArg (castChainIntToRat n)
    (DFunLike.congr_fun (concreteBoundary_comp_mapChain ℤ _ n).symm z)

end TopologyByExample.OrbitLefschetz
