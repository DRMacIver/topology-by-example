/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovakCofinite
public import TopologyByExample.Cardinals.StandardPlank
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Squares and countable powers of the two Novák constructions

Projections transfer Lindelöf degree and π-character. Fixed slices or
constant functions witness the lower bounds for the subspace invariants.
In both cases the cofinite extension leaves the extent unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open NovakSpace Spaces.NovakCofiniteExtension CorePowerTransfers

/-- Push a local π-base through an open continuous surjection. -/
theorem piCharacter_le_openSurjection {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f) (hs : Function.Surjective f) :
    piCharacter Y ≤ piCharacter X := by
  have hk := aleph0_le_piCharacter X
  rw [piCharacter_le_iff hk]
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨B, ⟨hb, hr⟩, hcnt⟩ := (piCharacter_le_iff hk).mp le_rfl x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcnt⟩
  · rintro _ ⟨b, h, rfl⟩
    exact ⟨ho _ (hb _ h).1, (hb _ h).2.image _⟩
  intro U hu hx
  obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage hf) hx
  exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩

private theorem power_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(ℕ → X) = 2 ^ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_nat, hx, ← power_mul, continuum_mul_aleph0]

private theorem square_size {X : Type} (hx : #X = 2 ^ 𝔠) : #(X × X) = 2 ^ 𝔠 := by
  rw [mk_prod, lift_id, hx]
  exact mul_eq_self (aleph0_le_continuum.trans (cantor _).le)

theorem novakSquare_tightness : 𝔠 ≤ tightness (Carrier × Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_spread : 𝔠 ≤ spread (Carrier × Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (novakNat 0)))

theorem novakSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Carrier × Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (novakNat 0)).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Carrier × Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakSquare_piCharacter : piCharacter (Carrier × Carrier) ≤ ℵ₀ :=
  piCharacter_prod_le ((piCharacter_le_piWeight _).trans novak_piWeight)
    ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem novakPower_size : #(ℕ → Carrier) = 2 ^ 𝔠 := power_size cardinal_carrier

theorem novakPower_tightness : 𝔠 ≤ tightness (ℕ → Carrier) :=
  novak_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_spread : 𝔠 ≤ spread (ℕ → Carrier) :=
  novak_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakPower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Carrier) :=
  novak_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakPower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Carrier) :=
  novak_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective (continuous_apply 0)
    fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakPower_piWeight : piWeight (ℕ → Carrier) ≤ ℵ₀ := by
  refine piWeight_power_of_isolated novakNat_dense ?_ le_rfl (mk_range_le.trans_eq mk_nat)
  rintro _ ⟨n, rfl⟩
  exact novakNat_open n

theorem novakCofiniteSquare_size : #(Space × Space) = 2 ^ 𝔠 := square_size novakCofinite_size

theorem novakCofiniteSquare_weight : weight (Space × Space) ≤ 𝔠 := by
  rw [weight_prod, max_self]
  exact novakCofinite_weight

theorem novakCofiniteSquare_tightness : 𝔠 ≤ tightness (Space × Space) :=
  novakCofinite_tightness.trans
    (tightness_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_spread : 𝔠 ≤ spread (Space × Space) :=
  novakCofinite_spread.trans
    (spread_le_of_isEmbedding (isEmbedding_prodMkLeft (base (novakNat 0))))

theorem novakCofiniteSquare_pseudocharacter : 𝔠 ≤ pseudocharacter (Space × Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    (isEmbedding_prodMkLeft (base (novakNat 0))).continuous (isEmbedding_prodMkLeft _).injective)

theorem novakCofiniteSquare_lindelofDegree : 𝔠 ≤ lindelofDegree (Space × Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective continuous_fst
    fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofiniteSquare_piCharacter : 𝔠 ≤ piCharacter (Space × Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection continuous_fst
    isOpenMap_fst fun x ↦ ⟨(x, x), rfl⟩)

theorem novakCofinitePower_size : #(ℕ → Space) = 2 ^ 𝔠 := power_size novakCofinite_size

theorem novakCofinitePower_weight : weight (ℕ → Space) ≤ 𝔠 :=
  weight_power_le (mk_nat.trans_le aleph0_le_continuum) novakCofinite_weight

theorem novakCofinitePower_tightness : 𝔠 ≤ tightness (ℕ → Space) :=
  novakCofinite_tightness.trans (tightness_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_spread : 𝔠 ≤ spread (ℕ → Space) :=
  novakCofinite_spread.trans (spread_le_of_isEmbedding isEmbedding_const_nat)

theorem novakCofinitePower_pseudocharacter : 𝔠 ≤ pseudocharacter (ℕ → Space) :=
  novakCofinite_pseudocharacter.trans (pseudocharacter_le_of_injective
    isEmbedding_const_nat.continuous isEmbedding_const_nat.injective)

theorem novakCofinitePower_lindelofDegree : 𝔠 ≤ lindelofDegree (ℕ → Space) :=
  novakCofinite_lindelofDegree.trans (lindelofDegree_le_of_continuous_surjective
    (continuous_apply 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofinitePower_piCharacter : 𝔠 ≤ piCharacter (ℕ → Space) :=
  novakCofinite_piCharacter.trans (piCharacter_le_openSurjection (continuous_apply 0)
    (isOpenMap_eval 0) fun x ↦ ⟨fun _ ↦ x, rfl⟩)

theorem novakCofiniteSquare_extent :
    extent (Space × Space) = extent (Carrier × Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_square

theorem novakCofinitePower_extent : extent (ℕ → Space) = extent (ℕ → Carrier) :=
  have : Nonempty Carrier := ⟨novakNat 0⟩
  cofiniteExtension_extent_power _

assert_standard_axioms novakPower_piWeight
assert_standard_axioms novakCofiniteSquare_piCharacter
assert_standard_axioms novakCofinitePower_weight
assert_standard_axioms novakCofinitePower_extent

end TopologyByExample.Cardinals.Standard
