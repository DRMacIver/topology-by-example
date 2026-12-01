/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Spaces.FortissimoSierpinski
public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.FranklinRajagopalanInitial

/-!
# Further spaces of cardinality aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample.OrdinalCardinalityRemainder

private theorem optionOmegaOne : #(Option OmegaOne) = aleph 1 := by
  rw [mk_option, OrdinalCardinalities.omegaOne]
  exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

/-- Adding the two special Fortissimo–Sierpinski points preserves aleph-one size. -/
theorem fortissimoSierpinski : #FortissimoSierpinski = aleph 1 := by
  let f : FortissimoSierpinski → Option (Option OmegaOne)
    | .pt a => some (some a)
    | .p => some none
    | .q => none
  have hf : Function.Injective f := by intro x y h; cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · calc
      #FortissimoSierpinski ≤ #(Option (Option OmegaOne)) := mk_le_of_injective hf
      _ = aleph 1 := by
        rw [mk_option, optionOmegaOne]
        exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective (f := FortissimoSierpinski.pt) (by intro a b h; cases h; rfl)

/-- Vaughan's space has countably many points per countable ordinal, hence size aleph one. -/
theorem vaughan : #VaughanSpace = aleph 1 := by
  let f : VaughanSpace → OmegaOne × (ℕ ⊕ Option Bool)
    | .pt a n => (a, Sum.inl n)
    | .tip a _ => (a, Sum.inr none)
    | .top a _ b => (a, Sum.inr (some b))
  have hf : Function.Injective f := by intro x y h; cases x <;> cases y <;> simp_all [f]
  apply le_antisymm
  · calc
      #VaughanSpace ≤ #(OmegaOne × (ℕ ⊕ Option Bool)) := mk_le_of_injective hf
      _ ≤ aleph 1 * aleph0 := by
        rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
        exact mul_le_mul' le_rfl mk_le_aleph0
      _ = aleph 1 := mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective (f := fun a => VaughanSpace.pt a 0)
      (by intro a b h; cases h; rfl)

/-- Doubling the final point of omega one plus one leaves cardinality aleph one. -/
theorem doubledEndpoint : #OmegaOnePlusOneDoubledEndpoint = aleph 1 := by
  apply le_antisymm
  · have h := mk_le_of_surjective
      (Quotient.mk_surjective (s := WithOrigins.setoid (OnePoint OmegaOne) OnePoint.infty Bool))
    have he : #(Σ _ : Bool, OnePoint OmegaOne) = aleph 1 := by
      rw [mk_congr (Equiv.sigmaEquivProd Bool (OnePoint OmegaOne)), mk_prod, lift_id, lift_id]
      change #Bool * #(Option OmegaOne) = aleph 1
      rw [mk_bool, optionOmegaOne, mul_comm]
      exact mul_eq_left (aleph0_le_aleph _)
        ((natCast_le_aleph0 (n := 2)).trans (aleph0_le_aleph _)) (by norm_num)
    exact h.trans_eq he
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.injective

/-- The initial Franklin–Rajagopalan part has exactly aleph-one many points. -/
theorem franklinRajagopalanInitial : #FranklinRajagopalanInitial = aleph 1 := by
  let f : ℕ ⊕ OmegaOne → FranklinRajagopalanInitial :=
    Sum.elim FranklinRajagopalanInitial.natPoint FranklinRajagopalanInitial.indexPoint
  have hf : Function.Surjective f := by
    intro x
    rcases FranklinRajagopalanInitial.natPoint_or_indexPoint x with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact ⟨Sum.inl n, rfl⟩
    · exact ⟨Sum.inr a, rfl⟩
  apply le_antisymm
  · calc
      #FranklinRajagopalanInitial ≤ #(ℕ ⊕ OmegaOne) := mk_le_of_surjective hf
      _ = aleph 1 := by
        rw [mk_sum, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne, add_comm]
        exact add_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _)
  · rw [← OrdinalCardinalities.omegaOne]
    exact mk_le_of_injective FranklinRajagopalanInitial.isClosedEmbedding_indexPoint.injective

end TopologyByExample.OrdinalCardinalityRemainder
