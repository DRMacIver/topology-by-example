/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.ReverseNatExtensionBernstein
public import TopologyByExample.Spaces.ReverseNatExtensionCantor
public import TopologyByExample.Spaces.ReverseNatExtensionOmegaOne
public import TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
public import TopologyByExample.Spaces.SplitOriginHewittBernsteinTPD
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-!
# Cardinalities of natural number extensions and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.ExtensionCardinality

private theorem sum_nat {A : Type} (ha : #A = 𝔠) : #(A ⊕ ℕ) = 𝔠 := by
  rw [mk_sum, lift_id, lift_id, ha, mk_nat, Cardinal.add_eq_left aleph0_le_continuum
    aleph0_le_continuum]

private theorem double {A : Type} (ha : #A = 𝔠) : #(A × WithTopology Bool ⊤) = 𝔠 := by
  have hb : #(WithTopology Bool ⊤) = 2 := by
    rw [mk_congr (WithTopology.equiv _ _), mk_bool]
  rw [mk_prod, lift_id, lift_id, ha, hb,
    Cardinal.mul_eq_left aleph0_le_continuum (by
      simpa using (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum) two_ne_zero]

/-- The open-natural extension of the double Bernstein set has size continuum. -/
theorem open_bernstein : #OpenNatBernsteinIndiscrete = 𝔠 :=
  sum_nat (double BernsteinPlane.cardinal_carrier)

/-- The open-natural extension of the double Cantor space has size continuum. -/
theorem open_cantor : #OpenNatCantorIndiscrete = 𝔠 :=
  sum_nat (double (A := ℕ → Bool) (by simp))

/-- The reverse-natural extension of the Bernstein set has size continuum. -/
theorem reverse_bernstein : #ReverseNatExtensionBernstein = 𝔠 :=
  sum_nat BernsteinPlane.cardinal_carrier

/-- The reverse-natural extension of Cantor space has size continuum. -/
theorem reverse_cantor : #ReverseNatExtensionCantor = 𝔠 :=
  sum_nat (A := ℕ → Bool) (by simp)

/-- The reverse-natural extension contains all countable ordinals. -/
theorem reverse_ordinal : ¬ Countable ReverseNatExtensionOmegaOne := fun _ ↦
  not_countable (ReverseNatExtension.inl_injective.countable : Countable OmegaOne)

/-- Countable ordinals inject into the Khalimsky summand. -/
theorem open_khalimsky : ¬ Countable OpenNatKhalimskyOmegaOne := fun _ ↦
  not_countable ((OpenNatExtension.inl_injective.comp
    KhalimskyOmegaOne.ofOrd_injective).countable : Countable OmegaOne)

/-- A horizontal edge of the plank contains all countable ordinals. -/
theorem open_plank : ¬ Countable OpenNatTychonoffPlank := by
  intro h
  have hi : Function.Injective (fun x : OmegaOne ↦
      (OpenNatExtension.inl ((x : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) :
        OpenNatTychonoffPlank)) := by
    intro x y he
    exact OnePoint.coe_injective (congrArg Prod.fst (OpenNatExtension.inl_injective he))
  exact not_countable (hi.countable : Countable OmegaOne)

open HewittBernsteinTPD

/-- The modification leaves the ordinary points unchanged. -/
theorem modified : #KModifiedHewittBernsteinTPD.Space = 𝔠 := by
  let e : KModifiedHewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toBase.toPoint, fun x ↦ ⟨⟨x⟩⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (mk_congr e).trans cardinal_point

/-- Splitting the origin adds only one point to the ordinary point set. -/
theorem split : #SplitOriginHewittBernsteinTPD.Space = 𝔠 := by
  classical
  let e : SplitOriginHewittBernsteinTPD.Space ≃ Option HewittBernsteinTPD.Space := {
    toFun := fun
      | .old z => some z.val
      | .posOrigin => some ⟨basePt⟩
      | .negOrigin => none
    invFun := fun
      | none => .negOrigin
      | some z => if h : z = ⟨basePt⟩ then .posOrigin else .old ⟨z, h⟩
    left_inv := by
      rintro (z | _ | _)
      · simp [z.property]
      · simp
      · rfl
    right_inv := by
      rintro (_ | z)
      · rfl
      · by_cases h : z = ⟨basePt⟩ <;> simp [h]
  }
  let f : HewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toPoint, fun x ↦ ⟨x⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_congr f, cardinal_point]
  exact Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

open Spaces.RationalIntervalsUpperSetSpace

/-- Both endpoints are rational and determine the interval. -/
theorem rational_intervals : Countable Interval :=
  Function.Injective.countable (f := fun x : Interval ↦ (x.l, x.r))
    (fun _ _ he ↦ endpoints (congrArg Prod.fst he) (congrArg Prod.snd he))

end TopologyByExample.ExtensionCardinality
