/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Internal
public import TopologyByExample.Forcing.RankedSplitting.Colors
import TopologyByExample.Forcing.RankedSplitting.Overlap
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Sequence.BinaryAll

/-!
# Coloring the homogeneous test

Choose a finite approximation for the section of each witnessing condition, at a level
above the threshold of homogeneity. Two conditions with the same approximation cannot
prescribe any single later bit on their overlap. Thus the approximation level bounds
every level of a first difference between their two codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

open RandomColumns RandomPartition RandomAutomorphisms MeasureTheory

variable {M : CTM.{u}} {κ b f D A B j a m v : ZFSet.{u}} {x : ZFSet.{u} → Bool}
  {hκ : κ ∈ M.carrier} {hω : ZFSet.omega ⊆ κ}

private theorem exists_colors
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x))
    (hb : b ∈ M.carrier) (hbi : IsInjection ZFSet.omega κ b)
    (hpos : ∀ p ∈ pointFilter M hκ hω x, 0 < coinMeasure.real
      {z | merge (ran b) (x, z) ∈ randomSet p})
    (hm : m ∈ ZFSet.omega) (hf : f ∈ (model M hκ hω hx).carrier)
    (hfg : ∀ t ∈ κ, apply f t ∈ pointFilter M hκ hω x)
    {i : ZFSet.{u}} (hi : i ∈ (model M hκ hω hx).carrier)
    (hii : IsInjection (finSubsetsIn (model M hκ hω hx).carrier rndBinSeqs) ZFSet.omega i) :
    let V := (model M hκ hω hx).carrier
    ∃ K ∈ V, ∃ c ∈ V, ZFSet.IsFunc κ ZFSet.omega K ∧ ZFSet.IsFunc κ ZFSet.omega c ∧
      ∀ t ∈ κ, m ∈ apply K t ∧
        Color V (graph x κ) b i (apply f t) (apply K t) (apply c t) := by
  let V := (model M hκ hω hx).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hx.one_mem
  have hm' : m ∈ V := trans omega_mem hm
  have hcol := definable_color (graph_mem M hκ hω hx) (hsub hb) hi
  obtain ⟨K, hK, hKf, hKs⟩ := exists_selector_of_definable (hsub hκ) omega_mem
    (P := fun t k ↦ m ∈ k ∧ ∃ l ∈ ZFSet.omega, Color V (graph x κ) b i (apply f t) k l)
    (by zfdef [hcol]) fun t ht ↦ by
      have hp := hfg t ht
      obtain ⟨e, T, heq⟩ := exists_eq_cond hκ hω hp.1
      have hp' := hpos _ hp
      rw [heq] at hp hp' ⊢
      obtain ⟨he, hei, -, hT, ht', -⟩ := (cond_iff hκ hω).mp hp.1
      rw [← branches_fiber hbi hei ht'.1 x,
        coinMeasure_branches (place_injective hbi) (fiber_isTree ht'.1)] at hp'
      exact exists_color (hsub he) (hsub hT) ht'.1 hii hp' hm
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (hsub hκ) omega_mem
    (P := fun t l ↦ Color V (graph x κ) b i (apply f t) (apply K t) l)
    (by zfdef [hcol]) fun t ht ↦ (hKs t ht).2
  exact ⟨_, hK, _, hc, hKf, hcf, fun t ht ↦ ⟨(hKs _ ht).1, hcs _ ht⟩⟩

/-- Homogeneity of the bits on the intersections yields bounds. -/
theorem exists_bounds
    (hx : IsGeneric (randomPoset M.carrier κ hκ hω) (pointFilter M hκ hω x))
    (hb : b ∈ M.carrier) (hbi : IsInjection ZFSet.omega κ b)
    (hpos : ∀ p ∈ pointFilter M hκ hω x, 0 < coinMeasure.real
      {z | merge (ran b) (x, z) ∈ randomSet p})
    (hm : m ∈ ZFSet.omega) (hf : f ∈ (model M hκ hω hx).carrier)
    (hfg : ∀ t ∈ κ, apply f t ∈ pointFilter M hκ hω x)
    (hbit : ∀ t ∈ κ, ∀ u ∈ κ, ∀ n ∈ ZFSet.omega, At D A B j a t u n → m ∈ n →
      ∀ᵐ z ∂coinMeasure, merge (ran b) (x, z) ∈ randomSet (apply f t) →
        merge (ran b) (x, z) ∈ randomSet (apply f u) → (z (apply b n) = true ↔ m ∈ v)) :
    let V := (model M hκ hω hx).carrier
    ∃ K ∈ V, ∃ c ∈ V, Bounds ZFSet.omega κ D A B j a K c := by
  let V := (model M hκ hω hx).carrier
  obtain ⟨i, hi, hii⟩ := isCountableIn_finSubsetsIn (M := V) rndBinSeqs_mem
    isCountableIn_rndBinSeqs
  obtain ⟨K, hK, c, hc, hKf, hcf, hcol⟩ := exists_colors hx hb hbi hpos hm hf hfg hi hii
  refine ⟨_, hK, _, hc, hKf, hcf, ?_⟩
  intro t ht u hu n hn htu k hk l _ htk huk htl hul
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  rcases lt_trichotomy n k with h | h | h
  · exact .inl (zfNat_mem_iff.mpr h)
  · exact .inr (congrArg zfNat h)
  obtain ⟨hmk, ht'⟩ := hcol _ ht
  obtain ⟨-, hu'⟩ := hcol _ hu
  rw [(pair_mem_iff_apply_eq hKf ht).mp htk] at hmk ht'
  rw [(pair_mem_iff_apply_eq hKf hu).mp huk, (pair_mem_iff_apply_eq hcf hu).mp hul] at hu'
  rw [(pair_mem_iff_apply_eq hcf ht).mp htl] at ht'
  have hmn := (isOrdinal_of_omega (zfNat_mem_omega n)).isTransitive _ (zfNat_mem_iff.mpr h) hmk
  have hbits := hbit _ ht _ hu _ (zfNat_mem_omega n) htu hmn
  have hp := hfg _ ht
  have hq := hfg _ hu
  have hp' := hpos _ hp
  obtain ⟨e, T, heq⟩ := exists_eq_cond hκ hω hp.1
  obtain ⟨e', U, heq'⟩ := exists_eq_cond hκ hω hq.1
  rw [heq] at hp hp' ht' hbits
  rw [heq'] at hq hu' hbits
  obtain ⟨-, hei, -, -, hT, -⟩ := (cond_iff hκ hω).mp hp.1
  obtain ⟨-, hei', -, -, hU, -⟩ := (cond_iff hκ hω).mp hq.1
  rw [← branches_fiber hbi hei hT.1 x,
    coinMeasure_branches (place_injective hbi) (fiber_isTree hT.1)] at hp'
  exfalso
  refine not_constant (place_injective hbi) (fiber_isTree hT.1) (fiber_isTree hU.1)
    hp' h.le (color_eq hii ht' hu') (color_spec hii ht').1 (color_spec hii hu').1
    (P := m ∈ v) ?_
  rw [branches_fiber hbi hei hT.1, branches_fiber hbi hei' hU.1]
  exact hbits

end TopologyByExample.Forcing.SplittingCompacta.Ranked
