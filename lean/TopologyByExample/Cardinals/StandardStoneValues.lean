/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardStoneBeta
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Stone–Čech compactifications of ℕ, ω₁ and the discrete reals

The natural number remainder has strictly larger cellularity than βℕ
and contains a copy of it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open StoneCechRemainder StoneCechNaturals

theorem beta_nat_spread : 𝔠 ≤ spread (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_spread_ultrafilter ℕ

theorem beta_nat_tightness : 𝔠 ≤ tightness (Ultrafilter ℕ) := by
  simpa only [mk_nat, two_power_aleph0] using power_le_tightness_ultrafilter ℕ

theorem beta_one_size : #StoneCechOmegaOne.Space = 2 ^ (2 ^ ℵ₁ : Cardinal.{0}) := by
  simpa only [mk_omegaOne] using (mk_ultrafilter_of_infinite (α := OmegaOne))

theorem beta_one_piWeight : piWeight StoneCechOmegaOne.Space ≤ ℵ₁ := by
  simpa only [mk_omegaOne] using piWeight_ultrafilter_le OmegaOne

theorem beta_one_piCharacter : ℵ₁ ≤ piCharacter StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using mk_le_piCharacter_ultrafilter OmegaOne

theorem beta_one_spread : 2 ^ ℵ₁ ≤ spread StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_spread_ultrafilter OmegaOne

theorem beta_one_weight : weight StoneCechOmegaOne.Space ≤ 2 ^ ℵ₁ := by
  simpa only [mk_omegaOne] using weight_ultrafilter_le OmegaOne

theorem beta_one_tightness : 2 ^ ℵ₁ ≤ tightness StoneCechOmegaOne.Space := by
  simpa only [mk_omegaOne] using power_le_tightness_ultrafilter OmegaOne

theorem beta_real_size : #StoneCechUncountable.Space = 2 ^ (2 ^ 𝔠 : Cardinal.{0}) := by
  simpa only [mk_real] using (mk_ultrafilter_of_infinite (α := ℝ))

theorem beta_real_cellularity : 𝔠 ≤ cellularity StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_cellularity_ultrafilter ℝ

theorem beta_real_piWeight : piWeight StoneCechUncountable.Space ≤ 𝔠 := by
  simpa only [mk_real] using piWeight_ultrafilter_le ℝ

theorem beta_real_piCharacter : 𝔠 ≤ piCharacter StoneCechUncountable.Space := by
  simpa only [mk_real] using mk_le_piCharacter_ultrafilter ℝ

theorem beta_real_spread : 2 ^ 𝔠 ≤ spread StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_spread_ultrafilter ℝ

theorem beta_real_weight : weight StoneCechUncountable.Space ≤ 2 ^ 𝔠 := by
  simpa only [mk_real] using weight_ultrafilter_le ℝ

theorem beta_real_tightness : 2 ^ 𝔠 ≤ tightness StoneCechUncountable.Space := by
  simpa only [mk_real] using power_le_tightness_ultrafilter ℝ

/-- The almost disjoint family of branches provides continuum many
pairwise disjoint nonempty opens in the remainder. -/
theorem remainder_cellularity : 𝔠 ≤ cellularity StoneCechRemainder := by
  let U := fun f : ℕ → Bool ↦ basicSet (range (branchCode f))
  have hne (f : ℕ → Bool) : (U f).Nonempty :=
    ⟨branchPoint f, range_branchCode_mem f⟩
  have hi : Function.Injective U := by
    intro f g h
    by_contra hfg
    have hd : Disjoint (U f) (U g) := pairwise_disjoint_branch_basic hfg
    rw [h] at hd
    exact (hne g).ne_empty (disjoint_self.mp hd)
  have hc : 𝔠 = #(range U) := by
    rw [mk_range_eq U hi, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0]
  rw [hc]
  apply mk_le_cellularity
  · rintro _ ⟨f, rfl⟩
    exact ⟨(isClopen_basicSet _).isOpen, hne f⟩
  · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ h
    exact pairwise_disjoint_branch_basic (fun he ↦ h (congrArg U he))

/-- The closed copy of βℕ in the remainder already has full tightness. -/
theorem remainder_tightness : 𝔠 ≤ tightness StoneCechRemainder :=
  beta_nat_tightness.trans (tightness_le_of_isEmbedding
    isClosedEmbedding_betaEmbedding.isEmbedding)

assert_standard_axioms remainder_cellularity
assert_standard_axioms remainder_tightness
assert_standard_axioms beta_one_size
assert_standard_axioms beta_real_size

end TopologyByExample.Cardinals.Standard
