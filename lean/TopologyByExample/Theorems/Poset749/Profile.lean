/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.Poset749.Order
public import TopologyByExample.Theorems.Poset749.Results
public import TopologyByExample.Theorems.PresentationConsequences.Euler
import Mathlib.Tactic.Abel

/-!
# The complete profiles of two 27-point orders

The original order and the order with four comparisons removed have
the same 32 properties. Both are rigid and admit a common fixed-point-free map.
Their positive integral homology is free with ranks three and two in
degrees one and two and vanishes above those degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationModel.Case749cf4fa

/-! ## Two rigid orders and a common fixed-point-free map

First identify labels by the pair of sizes of their principal sets.
The comparisons with identified labels give another round of fixed
points, and then the whole order. An order map to a four-point crown
moves all points of both spaces.
-/

section

open Function

open FinitePoset

namespace Fixing

section

variable {P : Type*} [PartialOrder P] [Fintype P] [DecidableLE P]

/-- The sizes of the principal ideal and principal filter. -/
def sizes (x : P) : ℕ × ℕ := (Fintype.card {y // y ≤ x}, Fintype.card {y // x ≤ y})

theorem sizes_apply {e : Equiv.Perm P} (he : PreservesOrder e) (x : P) :
    sizes (e x) = sizes x := by
  symm
  exact Prod.ext (Fintype.card_congr (e.subtypeEquiv (p := fun y ↦ y ≤ x)
      (q := fun y ↦ y ≤ e x) (fun y ↦ (he y x).symm)))
    (Fintype.card_congr (e.subtypeEquiv (p := fun y ↦ x ≤ y)
      (q := fun y ↦ e x ≤ y) (fun y ↦ (he x y).symm)))

/-- Distinguish x by its sizes and its comparisons with a list of anchors. -/
def Identifies (a : List P) (x : P) : Prop :=
  ∀ y : P, sizes y = sizes x →
    (∀ z ∈ a, (y ≤ z ↔ x ≤ z) ∧ (z ≤ y ↔ z ≤ x)) → y = x

instance [DecidableEq P] (a : List P) (x : P) : Decidable (Identifies a x) := by
  unfold Identifies
  infer_instance

theorem fix {e : Equiv.Perm P} (he : PreservesOrder e) {a : List P}
    (ha : ∀ z ∈ a, e z = z) {x : P} (hx : Identifies a x) : e x = x := by
  refine hx (e x) (sizes_apply he x) fun z hz ↦ ?_
  simpa only [ha z hz] using And.intro (he x z) (he z x)

/-- A two-stage rigidity criterion using fixed anchors. -/
theorem rigid {a b : List P}
    (ha : ∀ x ∈ a, ∀ y : P, sizes y = sizes x → y = x)
    (hb : ∀ x ∈ b, Identifies a x)
    (hc : ∀ x, Identifies b x) : OrderRigid P := by
  intro e he
  have h₁ : ∀ x ∈ a, e x = x := fun x hx ↦ ha x hx _ (sizes_apply he x)
  have h₂ : ∀ x ∈ b, e x = x := fun x hx ↦ fix he h₁ (hb x hx)
  exact fun x ↦ fix he h₂ (hc x)

end

variable {c : Code} (h : c.n = 27)

/-- A common label in either 27-point space. -/
def atLabel (i : Fin 27) : c.Space := ⟨i, h.symm ▸ i.isLt⟩

/-- These labels are fixed by sizes alone. -/
def first : List c.Space := [0, 1, 4, 16, 21].map (atLabel h)

/-- These labels are fixed by size and comparisons to the first list. -/
def second : List c.Space := [0, 4, 9, 11, 17, 26].map (atLabel h)

/-- Interchange the two minima and the two maxima of the crown on 0,2,17,20
and extend the map to the rest of the order. -/
def rotate (x : c.Space) : c.Space :=
  atLabel h <| match x.val with
    | 2 | 3 | 14 | 16 => 0
    | 0 | 1 | 4 | 7 | 8 | 9 | 15 => 2
    | 6 | 11 | 13 | 19 | 20 | 21 => 17
    | _ => 20

end Fixing

open Fixing

theorem rigid : RigidSpace code.Space :=
  rigidSpace_iff.mpr <| Fixing.rigid (a := first (c := code) rfl)
    (b := second (c := code) rfl) (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem rigid_aux : RigidSpace Q :=
  rigidSpace_iff.mpr <| Fixing.rigid (a := first (c := reduced) rfl)
    (b := second (c := reduced) rfl) (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem not_fpp : ¬ FixedPointProperty code.Space := by
  intro h
  obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp h (rotate (c := code) rfl) (by decide +kernel)
  exact (show ∀ x : code.Space, rotate (c := code) rfl x ≠ x by decide +kernel) x hx

theorem not_fpp_aux : ¬ FixedPointProperty Q := by
  intro h
  obtain ⟨x, hx⟩ := fixedPointProperty_iff.mp h (rotate (c := reduced) rfl) (by decide +kernel)
  exact (show ∀ x : Q, rotate (c := reduced) rfl x ≠ x by decide +kernel) x hx

end

/-! ## Integral homology of the two-commutator example

The two columns are zero in the exponent matrix. The regular-cover
comparison therefore gives free integral homology in degrees one and
two, with ranks three and two, respectively.
-/

section

open Function CategoryTheory

open PresentationHomology PresentationHomology.Examples
open PresentationHomology.Identities.Tests (pair)
open FinitePoset FiniteT0

local instance : NeZero pair.gens := ⟨by decide⟩
local instance : NeZero pair.rels.length := ⟨by decide⟩

theorem exponents_zero (j : Fin pair.rels.length) : exponents ℤ (rel pair j) = 0 := by
  let a := FreeGroup.of (1 : Fin pair.gens)
  let b := FreeGroup.of (0 : Fin pair.gens)
  let d := FreeGroup.of (2 : Fin pair.gens)
  have h₀ : rel pair 0 = b * a * b⁻¹ * a⁻¹ := rfl
  have h₁ : rel pair 1 = b * d * b⁻¹ * d⁻¹ := rfl
  rcases (show ∀ j : Fin pair.rels.length, j = 0 ∨ j = 1 by decide) j with rfl | rfl
  · simp only [h₀, exponents_mul, exponents_inv]
    abel
  simp only [h₁, exponents_mul, exponents_inv]
  abel

theorem matrix_zero : exponentMap ℤ (rel pair) = 0 := by
  apply Finsupp.lhom_ext'
  intro j
  apply LinearMap.ext
  intro x
  simp [exponentMap, exponents_zero]

section

variable {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
  [AsphericalSpace X] {x : X} (e : FundamentalGroup X x ≃* pair.Group)

/-- A basis of first homology indexed by the letters. -/
def firstHomology :
    SingularHomology ℤ X 1 ≃ₗ[ℤ] (Fin 3 →₀ ℤ) :=
  (firstSpaceIso ℤ (regularUniversalCoverOfFiniteT0 x) e (presents pair)).toLinearEquiv.trans
    (Submodule.quotEquivOfEqBot _ (by rw [matrix_zero, LinearMap.range_zero]))

/-- A basis of second homology indexed by the two commutators. -/
def secondHomology :
    SingularHomology ℤ X 2 ≃ₗ[ℤ] (Fin 2 →₀ ℤ) :=
  (secondSpaceIso ℤ (regularUniversalCoverOfFiniteT0 x) e (presents pair)
    verified.independent).toLinearEquiv.trans
      ((LinearEquiv.ofEq _ ⊤ (by rw [matrix_zero, LinearMap.ker_zero])).trans Submodule.topEquiv)

include e

theorem higherHomology (n : ℕ) : Subsingleton (SingularHomology ℤ X (n + 3)) :=
  ModuleCat.isZero_iff_subsingleton.mp
    (higher_vanishes ℤ (regularUniversalCoverOfFiniteT0 x) e (presents pair)
      verified.independent n)

theorem not_trivialFirstHomology : ¬ TrivialFirstHomologySpace X := by
  intro h
  have := h.out
  exact not_subsingleton (Fin 3 →₀ ℤ) (firstHomology e).symm.injective.subsingleton

omit [Finite X] [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] e in
private theorem torsion_free {n d : ℕ}
    (f : SingularHomology ℤ X n ≃ₗ[ℤ] (Fin d →₀ ℤ)) (z : SingularHomology ℤ X n)
    (k : ℕ) (hk : k ≠ 0) (hz : k • z = 0) : z = 0 := by
  apply f.injective
  rw [map_zero]
  have hh : k • f z = 0 := by rw [← map_nsmul, hz, map_zero]
  exact (nsmul_eq_zero_iff_right hk).mp hh

theorem homology : TorsionFreeHomologySpace X := by
  refine ⟨fun n z k hk hz ↦ ?_⟩
  match n with
  | 0 => exact CWComplexes.singularHomology_zero_torsionFree z k hk hz
  | 1 => exact torsion_free (firstHomology e) z k hk hz
  | 2 => exact torsion_free (secondHomology e) z k hk hz
  | n + 3 => exact (higherHomology e n).elim _ _

end

end

/-! ## The full finite-space profiles of two 27-point orders

Both the original order and the order with four comparisons deleted
have the same 32 properties. We combine the finite tests, group
calculation and homology computations in one common criterion.
-/

section

open Function

open FinitePoset FiniteT0
open PresentationHomology.Identities.Tests (pair)

/-- The profile with positive positions 6, 7, 13, 20, 23, 26, 29 and 31
in the finite T₀ property list, starting at zero. -/
def profile : Profile
  | .rigid | .abelianHomeomorphismGroup | .connected | .homeomorphismFixedPointProperty
  | .aspherical | .torsionFreeFundamentalGroup | .torsionFreeHomology
  | .eulerCharacteristicZero => true
  | _ => false

theorem cheap : ∀ p b, code.cheapCheck p = some b → profile p = b := by
  intro p
  cases p <;> decide +kernel

theorem cheap_aux : ∀ p b, reduced.cheapCheck p = some b → profile p = b := by
  intro p
  cases p <;> decide +kernel

private theorem assemble {c : Code} [PathConnectedSpace c.Space] [AsphericalSpace c.Space]
    [RigidSpace c.Space] {x : c.Space} (e : FundamentalGroup c.Space x ≃* pair.Group)
    (hz : eulerNumber c.Space = 0) (hf : ¬ FixedPointProperty c.Space)
    (hc : ∀ p b, c.cheapCheck p = some b → profile p = b) : Realizes c.Space profile := by
  have he := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr hz
  have hr : ¬ RationallyAcyclicSpace c.Space :=
    fun _ ↦ CWComplexes.rationallyAcyclic_not_eulerCharacteristicZero he
  have ha : ¬ AcyclicSpace c.Space := fun _ ↦ hr CWComplexes.acyclic_rationallyAcyclic
  obtain ⟨ht, hi, hb, hs⟩ := verified.group_coordinates e
  have hh : ¬ AdmitsHSpaceStructure c.Space :=
    fun _ ↦ hb CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup
  refine ⟨inferInstance, inferInstance, fun p ↦ ?_⟩
  cases p <;> try exact Code.holds_iff_of_cheapCheck_agrees hc _ rfl
  case rigid => exact iff_of_true (show RigidSpace c.Space from inferInstance) rfl
  case abelianHomeomorphismGroup =>
    exact iff_of_true HomeoGroups.rigid_abelianHomeomorphismGroup rfl
  case fixedPointProperty => exact iff_of_false hf Bool.false_ne_true
  case homeomorphismFixedPointProperty => exact iff_of_true HomeoGroups.rigid_nonempty_hfpp rfl
  case hSpace => exact iff_of_false hh Bool.false_ne_true
  case simplyConnected => exact iff_of_false hs Bool.false_ne_true
  case aspherical => exact iff_of_true (show AsphericalSpace c.Space from inferInstance) rfl
  case abelianFundamentalGroup => exact iff_of_false hb Bool.false_ne_true
  case finiteFundamentalGroup => exact iff_of_false hi Bool.false_ne_true
  case torsionFreeFundamentalGroup => exact iff_of_true ht rfl
  case acyclic => exact iff_of_false ha Bool.false_ne_true
  case rationallyAcyclic => exact iff_of_false hr Bool.false_ne_true
  case torsionFreeHomology => exact iff_of_true (homology e) rfl
  case trivialFirstHomology => exact iff_of_false (not_trivialFirstHomology e) Bool.false_ne_true
  case eulerCharacteristicZero => exact iff_of_true he rfl

/-- The original 27-point order realizes the complete profile. -/
theorem realizes : Realizes code.Space profile := by
  have := pathConnected
  have := aspherical
  have := rigid
  exact assemble (fundamentalGroup (inclusion (q 4))) euler not_fpp cheap

/-- The 97-comparison order also realizes this complete profile. -/
theorem realizes_aux : Realizes Q profile := by
  have := pathConnected_aux
  have := aspherical_aux
  have := rigid_aux
  exact assemble fundamentalAux euler_aux not_fpp_aux cheap_aux

/-- Deleting the four pairs preserves each of the 32 predicates separately. -/
theorem same_properties (p : Property) : p.holds code.Space ↔ p.holds Q :=
  (realizes.2.2 p).trans (realizes_aux.2.2 p).symm

end

open FinitePoset

/-- The profile encodes the string 00000011000001000000100100100101
in the order of the coordinates. -/
theorem profile_bits : ∀ i : Fin 32, profile (coordinate i) = wordRow32 2760908992 i :=
  by decide +kernel

theorem row (i : Fin 32) :
    (coordinate i).holds code.Space ↔ wordRow32 2760908992 i = true := by
  rw [realizes.2.2, profile_bits]

theorem row_aux (i : Fin 32) : (coordinate i).holds Q ↔ wordRow32 2760908992 i = true := by
  rw [realizes_aux.2.2, profile_bits]

end TopologyByExample.PresentationModel.Case749cf4fa
