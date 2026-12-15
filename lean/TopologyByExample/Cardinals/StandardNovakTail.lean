/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardNovakDouble
public import TopologyByExample.Cardinals.StandardTailExamples
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Ordinal tails on Novák's space

Both spaces contain the original Novák space. In the second example the
indiscrete factor and a single isolated summand preserve countable π-weight.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

open NovakSpace

private abbrev I := WithTopology Bool ⊤

private abbrev Y := (Carrier × I) ⊕ Unit

private theorem tail_size {X : Type} (h : #X = 2 ^ 𝔠) :
    #(RightOrderOmegaOneTail X) = 2 ^ 𝔠 := by
  change #(X ⊕ OmegaOne) = _
  rw [mk_sum, lift_id, lift_id, mk_omegaOne, h]
  exact add_eq_left (aleph0_le_continuum.trans (cantor _).le)
    (aleph_one_le_continuum.trans (cantor _).le)

theorem tailNovak_size : #OmegaOneTailNovak = 2 ^ 𝔠 := tail_size cardinal_carrier

theorem tailNovak_weight : weight OmegaOneTailNovak ≤ 𝔠 :=
  weight_tail_le novak_weight aleph_one_le_continuum

theorem tailNovak_piCharacter : piCharacter OmegaOneTailNovak ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans novak_piWeight)

theorem tailNovak_spread : 𝔠 ≤ spread OmegaOneTailNovak :=
  novak_spread.trans
    (spread_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

theorem tailNovak_tightness : 𝔠 ≤ tightness OmegaOneTailNovak :=
  novak_tightness.trans
    (tightness_le_of_isEmbedding RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding)

private theorem emb : ∃ f : Carrier → OmegaOneTailNovakIndiscrete, IsEmbedding f :=
  ⟨_, RightOrderOmegaOneTail.isOpenEmbedding_inl.isEmbedding.comp
    (IsEmbedding.inl.comp (isEmbedding_prodMkLeft (WithTopology.toTopology ⊤ false)))⟩

theorem tailNovakIndiscrete_size : #OmegaOneTailNovakIndiscrete = 2 ^ 𝔠 := by
  apply tail_size
  have hk := aleph0_le_continuum.trans (cantor (𝔠 : Cardinal.{0})).le
  rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, cardinal_carrier,
    mk_congr (WithTopology.equiv Bool ⊤), mk_bool, mk_unit]
  have h2 : (2 : Cardinal.{0}) ≤ ℵ₀ := by exact_mod_cast (natCast_lt_aleph0 (n := 2)).le
  rw [NovakAccumulation.κ, Cardinal.mul_eq_left hk (h2.trans hk) (by norm_num)]
  exact add_eq_left hk (one_lt_aleph0.le.trans hk)

theorem tailNovakIndiscrete_weight : weight OmegaOneTailNovakIndiscrete ≤ 𝔠 := by
  have : Nonempty Carrier := ⟨novakNat 0⟩
  apply weight_tail_le _ aleph_one_le_continuum
  rw [weight_sum, weight_prod]
  exact max_le (max_le novak_weight
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum))
    ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_le_continuum)

private theorem piWeight_Y : piWeight Y ≤ ℵ₀ := by
  let V (n : ℕ) : Set Y := Sum.inl '' ({novakNat n} ×ˢ (Set.univ : Set I))
  let W : Set Y := range Sum.inr
  have hc : (insert W (range V)).Countable := (countable_range _).insert _
  refine (piWeight_le_iff le_rfl).mpr ⟨_, ⟨?_, ?_⟩, le_aleph0_iff_set_countable.mpr hc⟩
  · rintro _ (rfl | ⟨n, rfl⟩)
    · exact ⟨IsOpenEmbedding.inr.isOpen_range, range_nonempty _⟩
    · exact ⟨IsOpenEmbedding.inl.isOpenMap _ ((novakNat_open n).prod isOpen_univ),
        ((singleton_nonempty _).prod univ_nonempty).image _⟩
  intro U hu hn
  obtain ⟨⟨x, i⟩ | ⟨⟩, hx⟩ := hn
  · obtain ⟨A, B, ha, hb, hxA, hiB, hs⟩ := isOpen_prod_iff.mp
      (hu.preimage continuous_inl) x i hx
    obtain ⟨_, hm, n, rfl⟩ := dense_iff_inter_open.mp novakNat_dense _ ha ⟨x, hxA⟩
    have he := ((IndiscreteTopology.isOpen_iff _).mp hb).resolve_left (nonempty_of_mem hiB).ne_empty
    exact ⟨_, mem_insert_of_mem _ (mem_range_self n), image_subset_iff.mpr
      ((prod_mono (singleton_subset_iff.mpr hm) he.ge).trans hs)⟩
  · refine ⟨W, mem_insert _ _, ?_⟩
    rintro _ ⟨⟨⟩, rfl⟩
    exact hx

theorem tailNovakIndiscrete_piCharacter : piCharacter OmegaOneTailNovakIndiscrete ≤ ℵ₀ :=
  piCharacter_tail_le.trans ((piCharacter_le_piWeight _).trans piWeight_Y)

theorem tailNovakIndiscrete_spread : 𝔠 ≤ spread OmegaOneTailNovakIndiscrete :=
  novak_spread.trans (spread_le_of_isEmbedding emb.choose_spec)

theorem tailNovakIndiscrete_tightness : 𝔠 ≤ tightness OmegaOneTailNovakIndiscrete :=
  novak_tightness.trans (tightness_le_of_isEmbedding emb.choose_spec)

assert_standard_axioms tailNovakIndiscrete_piCharacter
assert_standard_axioms tailNovakIndiscrete_weight
assert_standard_axioms tailNovakIndiscrete_spread

end TopologyByExample.Cardinals.Standard
