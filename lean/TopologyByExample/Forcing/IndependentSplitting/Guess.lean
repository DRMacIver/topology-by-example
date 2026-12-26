/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.NewData
public import TopologyByExample.Forcing.IndependentSplitting.Limits
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Guessing sequences with generic bits

Assume the diamond principle in the smaller model. In the extension by the finite partial functions
from `ω₁` to `2` there is a guessing sequence for the subsets of `ω₁` of the extension, and the
new bits differ from the values of any given set of the smaller model at stationarily many places
where the guess is correct. The sequence guesses tables of the sets in the smaller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber
open TopologyByExample.Forcing (mem_aleph1In_trans)

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {d : ZFSet.{u}}
  {H : Set ZFSet.{u}}

theorem slots_mem_aleph1 (N : Set ZFSet.{u}) [TransitiveModel N] : slots ∈ aleph1In N :=
  succ_mem_aleph1 (succ_mem_aleph1 omega_mem_aleph1In)

theorem slots_subset (N : Set ZFSet.{u}) [TransitiveModel N] : slots ⊆ aleph1In N :=
  fun _ h ↦ mem_aleph1_trans h (slots_mem_aleph1 N)

/-- The triples of a condition, an index and a countable ordinal can be numbered by countable
ordinals. -/
private theorem exists_code (N : Set ZFSet.{u}) [TransitiveModel N] : ∃ b ∈ N,
    ZFSet.IsFunc (ZFSet.prod (cohen N) (ZFSet.prod slots (aleph1In N))) (aleph1In N) b ∧
      ∀ x y ξ, ZFSet.pair x ξ ∈ b → ZFSet.pair y ξ ∈ b → x = y := by
  have hO := aleph1In_mem (M := N)
  have hsl := slots_mem N
  have hcard := isCardinalIn_aleph1In (M := N)
  have hω := omega_subset_aleph1In (M := N)
  have htwo : HasInjectionIn N two (aleph1In N) := by
    refine hasInjectionIn_of_subset (two_mem N) fun x hx ↦ ?_
    rcases mem_two.mp hx with rfl | rfl
    · exact zero_mem_aleph1
    · have h : (insert ∅ ∅ : ZFSet.{u}) = {∅} := by
        ext z
        simp
      exact h ▸ succ_mem_aleph1 zero_mem_aleph1
  have hp := hasInjectionIn_prod_of_bounds hO hcard hω hO (two_mem N) (hasInjectionIn_refl hO) htwo
  have hc : HasInjectionIn N (cohen N) (aleph1In N) :=
    hasInjectionIn_trans cohen_mem (b3FinSubsetsIn_mem prod_two_mem) hO
      (hasInjectionIn_of_subset cohen_mem ZFSet.sep_subset)
      (b3_hasInjectionIn_finSubsetsIn prod_two_mem hO hcard hω hp)
  obtain ⟨b, hb, hbf, hbi⟩ := hasInjectionIn_prod_of_bounds hO hcard hω cohen_mem
    (prod_mem hsl hO) hc (hasInjectionIn_prod_of_bounds hO hcard hω hsl hO
      (hasInjectionIn_of_subset hsl (slots_subset N)) (hasInjectionIn_refl hO))
  refine ⟨b, hb, hbf, fun x y ξ h1 h2 ↦ ?_⟩
  have h3 := ZFSet.pair_mem_prod.mp (hbf.1 h1)
  exact hbi x h3.1 y (ZFSet.pair_mem_prod.mp (hbf.1 h2)).1 ξ h3.2 h1 h2

/-- The diamond principle of the smaller model gives a guessing sequence in the extension, where
the new bits differ from the values of any given set of the smaller model. -/
theorem IsGenExt.exists_coinGuess (hX : IsGenExt N N' (cohen N) (cohenLe N) H)
    (hH : ∃ G ∈ N', ∀ p, p ∈ G ↔ p ∈ H)
    (hclub : ∀ C ∈ N', IsClubIn N' C → ∃ C₀ ∈ N, IsClubIn N C₀ ∧ C₀ ⊆ C) (hdia : DiamondIn N)
    (hd : IsBlocks N d) : ∃ A ∈ N', ∃ c ∈ N', CoinGuess N' N A c := by
  obtain ⟨G, hG, hGm⟩ := hH
  obtain ⟨D, hD, hDf, -, hDs⟩ := hdia
  obtain ⟨b, hb, hbf, hbi⟩ := exists_code N
  have hN := hX.subset_model
  have h1 := hX.aleph1_eq
  have hO := aleph1In_mem (M := N)
  have hO' := hN hO
  have hw := omega_mem (M := N')
  have hP := cohen_mem (N := N)
  have hP' := hN hP
  have hPw := powersetIn_mem hO
  have hPw' := hN hPw
  have hsl := slots_mem N
  have hsl' := slots_mem N'
  have hdN := hd.mem
  have hd' := hN hdN
  have hb' := hN hb
  have hD' := hN hD
  have h0N := empty_mem N
  have h1N := one_mem N
  have h1N' := one_mem N'
  have hwN := omega_mem (M := N)
  have hDF := isFunction_of_isFunc hDf
  have hDp {δ B : ZFSet.{u}} (hδ : δ ∈ aleph1In N) : ZFSet.pair δ B ∈ D ↔ B = apply D δ :=
    ⟨fun h ↦ (apply_eq_of_mem hDF h).symm, fun h ↦ h ▸ pair_apply_mem hDF
      ((dom_eq_of_isFunc hDf).symm ▸ hδ)⟩
  let A := ZFSet.pairSep (fun δ z ↦ ∃ p ∈ G, ∃ ξ ∈ δ, ZFSet.pair (ZFSet.pair p z) ξ ∈ b ∧
    ∃ B ∈ powersetIn N (aleph1In N), ZFSet.pair δ B ∈ D ∧ ξ ∈ B) (aleph1In N)
      (ZFSet.prod slots (aleph1In N))
  let c := ZFSet.sep (fun δ ↦ ∃ p ∈ G, ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair δ ZFSet.omega) ξ ∈ d ∧ ZFSet.pair ξ {∅} ∈ p) (aleph1In N)
  have hwm : ZFSet.omega ∈ (insert ZFSet.omega ZFSet.omega : ZFSet.{u}) := ZFSet.mem_insert _ _
  have hcm {δ : ZFSet.{u}} (hδ : δ ∈ aleph1In N) :
      δ ∈ c ↔ Bit H (place d δ ZFSet.omega) {∅} := by
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, p, hp, ξ, _, h, h2⟩ ↦ ?_, fun ⟨p, hp, h⟩ ↦
      ⟨hδ, p, (hGm p).mpr hp, _, hd.place_mem hδ hwm, (hd.pair_iff hδ hwm).mpr rfl, h⟩⟩
    exact ⟨p, (hGm p).mp hp, (hd.pair_iff hδ hwm).mp h ▸ h2⟩
  refine ⟨A, pairSep_mem (by tvdef) hO' (prod_mem hsl' hO'), c, sep_mem_of_definable (by tvdef) hO',
    fun V hV s hs C hC hCc ↦ ?_⟩
  obtain ⟨Y, hY, hT⟩ := hX.exists_table_of_injection (prod_mem hsl hO)
    (hasInjectionIn_prod_of_bounds hO isCardinalIn_aleph1In omega_subset_aleph1In hsl hO
      (hasInjectionIn_of_subset hsl (slots_subset N)) (hasInjectionIn_refl hO)) hV
  have hY' := hN hY
  let Z := ZFSet.sep (fun ξ ↦ ∃ z ∈ ZFSet.prod (cohen N) (ZFSet.prod slots (aleph1In N)),
    ZFSet.pair z ξ ∈ b ∧ z ∈ Y) (aleph1In N)
  have hZ : Z ∈ N := by
    have := prod_mem hP (prod_mem hsl hO)
    exact sep_mem_of_definable (by tvdef) hO
  have hbp {p z : ZFSet.{u}} (hp : p ∈ cohen N) (hz : z ∈ ZFSet.prod slots (aleph1In N)) :
      ∃ ξ ∈ aleph1In N, ZFSet.pair (ZFSet.pair p z) ξ ∈ b := by
    obtain ⟨ξ, h, -⟩ := hbf.2 _ (ZFSet.pair_mem_prod.mpr ⟨hp, hz⟩)
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hbf.1 h)).2, h⟩
  have hbu {x ξ ζ : ZFSet.{u}} (h : ZFSet.pair x ξ ∈ b) (h' : ZFSet.pair x ζ ∈ b) : ξ = ζ :=
    (isFunction_of_isFunc hbf).2 _ _ _ h h'
  -- almost all places are closed under numbers of conditions for elements of `V`
  obtain ⟨E, hE, hEc, hEm⟩ := exists_club_closed (M := N') (R := fun η β ↦ ∀ i ∈ slots,
    ZFSet.pair i η ∈ V → ∃ p ∈ G, ZFSet.pair p (ZFSet.pair i η) ∈ Y ∧ ∃ ξ ∈ β,
      ZFSet.pair (ZFSet.pair p (ZFSet.pair i η)) ξ ∈ b) (by tvdef) fun η hη ↦ by
    have hη' := trans aleph1In_mem hη
    obtain ⟨α, hα, h2⟩ := Forcing.exists_countable_bound hsl'
      (isCountableIn_of_mem_aleph1In (slots_mem_aleph1 N')) (R := fun i ξ ↦
        ZFSet.pair i η ∈ V → ∃ p ∈ G, ZFSet.pair p (ZFSet.pair i η) ∈ Y ∧
          ZFSet.pair (ZFSet.pair p (ZFSet.pair i η)) ξ ∈ b) (by tvdef) fun i hi ↦ by
        by_cases h : ZFSet.pair i η ∈ V
        · have hz := ZFSet.pair_mem_prod.mpr ⟨hi, h1 ▸ hη⟩
          obtain ⟨p, hp, hpY⟩ := (hT.mem_iff _ hz).mp h
          obtain ⟨ξ, hξ, h3⟩ := hbp (hX.subset p hp) hz
          exact ⟨ξ, h1.symm ▸ hξ, fun _ ↦ ⟨p, (hGm p).mpr hp, hpY, h3⟩⟩
        · exact ⟨∅, zero_mem_aleph1, fun h' ↦ (h h').elim⟩
    refine ⟨α, hα, fun i hi h ↦ ?_⟩
    obtain ⟨ξ, hξ, h3⟩ := h2 i hi
    obtain ⟨p, hp, h4, h5⟩ := h3 h
    exact ⟨p, hp, h4, ξ, hξ, h5⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀s⟩ := hclub _ (inter_mem hC hE) (isClubIn_inter hC hE hCc hEc)
  let S := ZFSet.sep (fun α ↦ apply D α = Z ∩ α) (aleph1In N) ∩ C₀
  have hS1 := hDs Z ((mem_powersetIn hO).mpr ⟨hZ, ZFSet.sep_subset⟩)
  have hSs : IsStationaryIn N S := hS1.inter_club hC₀ hC₀c
  have hSg {δ : ZFSet.{u}} (hδ : δ ∈ S) : δ ∈ aleph1In N ∧ δ ∈ C ∧ Guesses A V δ := by
    obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hδ
    obtain ⟨hδ1, h2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨h4, h5⟩ := ZFSet.mem_inter.mp (hC₀s h3)
    refine ⟨hδ1, h4, fun i hi η hη ↦ Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩⟩
    · rintro ⟨-, hz, p, hp, ξ, hξ, h6, B, -, h7, h8⟩
      obtain rfl := (hDp hδ1).mp h7
      rw [h2] at h8
      obtain ⟨-, z, -, h9, h10⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp h8).1
      obtain rfl := hbi _ _ _ h9 h6
      exact (hT.mem_iff _ hz).mpr ⟨p, (hGm p).mp hp, h10⟩
    · have hz := ZFSet.pair_mem_prod.mpr ⟨hi, mem_aleph1_trans hη hδ1⟩
      obtain ⟨β, hβ, -, β', hβ', h6⟩ := (hEm δ h5).2 η hη
      obtain ⟨p, hp, h7, ξ, hξ, h8⟩ := h6 i hi h
      have hξδ := mem_aleph1In_trans hδ1 hξ (mem_aleph1In_trans hδ1 hβ' hβ)
      have hB := apply_mem_codomain hDf hδ1
      refine ⟨hδ1, hz, p, hp, ξ, hξδ, h8, _, hB, (hDp hδ1).mpr rfl, ?_⟩
      rw [h2]
      exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨mem_aleph1_trans hξδ hδ1, _,
        ZFSet.pair_mem_prod.mpr ⟨hX.subset p ((hGm p).mp hp), hz⟩, h8, h7⟩, hξδ⟩
  have hSM : S ∈ N := by
    refine inter_mem ?_ hC₀
    have he : ZFSet.sep (fun α ↦ apply D α = Z ∩ α) (aleph1In N) = ZFSet.sep (fun α ↦
        ∃ B ∈ powersetIn N (aleph1In N), ZFSet.pair α B ∈ D ∧ B ⊆ α ∧
          ∀ x ∈ α, x ∈ B ↔ x ∈ Z) (aleph1In N) := by
      ext α
      refine ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
      refine and_congr_right fun hα ↦ ⟨fun h ↦ ⟨_, apply_mem_codomain hDf hα, (hDp hα).mpr rfl,
        fun x hx ↦ (ZFSet.mem_inter.mp (h ▸ hx)).2, fun x hx ↦ by
          rw [h, ZFSet.mem_inter, and_iff_left hx]⟩, ?_⟩
      rintro ⟨B, -, h2, h3, h4⟩
      obtain rfl := (hDp hα).mp h2
      ext x
      exact ⟨fun hx ↦ ZFSet.mem_inter.mpr ⟨(h4 x (h3 hx)).mp hx, h3 hx⟩, fun hx ↦
        (h4 x (ZFSet.mem_inter.mp hx).2).mpr (ZFSet.mem_inter.mp hx).1⟩
    exact he ▸ sep_mem_of_definable (by tvdef) hO
  -- the bit is generic
  obtain ⟨q, hq, δ, hδ, ξ, -, hξ, h2⟩ := hX.meets_dense (Φ := fun q ↦ ∃ δ ∈ S, ∃ ξ ∈ aleph1In N,
    ZFSet.pair (ZFSet.pair δ ZFSet.omega) ξ ∈ d ∧
      ((δ ∈ s ∧ ZFSet.pair ξ ∅ ∈ q) ∨ (δ ∉ s ∧ ZFSet.pair ξ {∅} ∈ q))) (by tvdef) fun q hq ↦ by
    have hfin : {δ | δ ∈ aleph1In N ∧ ∃ i, ZFSet.pair (place d δ ZFSet.omega) i ∈ q}.Finite := by
      refine Set.Finite.of_finite_image (f := fun δ ↦ place d δ ZFSet.omega)
        ((finite_dom_cohen hq).subset ?_) fun a ha b hb hab ↦
          (hd.place_inj ha.1 hb.1 hwm hwm hab).1
      rintro _ ⟨η, ⟨-, h⟩, rfl⟩
      exact h
    obtain ⟨α, hα, hαb⟩ := exists_finite_bound hfin fun x hx ↦ hx.1
    obtain ⟨δ, hδ, hαδ⟩ := hSs.2 _ (isClubIn_above hα).1 (isClubIn_above hα).2
    have hαδ := (ZFSet.mem_sep.mp hαδ).2
    have hδ1 := hSs.1 hδ
    obtain ⟨v, hv, hv'⟩ : ∃ v ∈ two, (δ ∈ s ∧ v = ∅) ∨ (δ ∉ s ∧ v = {∅}) := by
      by_cases h : δ ∈ s
      exacts [⟨∅, mem_two.mpr (.inl rfl), .inl ⟨h, rfl⟩⟩,
        ⟨_, mem_two.mpr (.inr rfl), .inr ⟨h, rfl⟩⟩]
    obtain ⟨q', hq', h3, h4⟩ := exists_cohen_extend hq hv (Set.finite_singleton
      (place d δ ZFSet.omega)) (fun x hx ↦ hx ▸ hd.place_mem hδ1 hwm) fun x hx j hj ↦ by
        obtain rfl := Set.mem_singleton_iff.mp hx
        exact ZFSet.mem_asymm hαδ (hαb δ ⟨hδ1, j, hj⟩)
    have h4 := h4 _ rfl
    refine ⟨q', hq', pair_mem_cohenLe.mpr ⟨hq', hq, h3⟩, δ, hδ, _, hd.place_mem hδ1 hwm,
      (hd.pair_iff hδ1 hwm).mpr rfl, ?_⟩
    rcases hv' with ⟨h5, rfl⟩ | ⟨h5, rfl⟩
    exacts [.inl ⟨h5, h4⟩, .inr ⟨h5, h4⟩]
  obtain ⟨hδ1, hδC, hδG⟩ := hSg hδ
  obtain rfl := (hd.pair_iff hδ1 hwm).mp hξ
  refine ⟨δ, hδC, hδG, (hcm hδ1).trans ?_⟩
  rcases h2 with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · exact iff_of_false (fun h ↦ zero_ne_one (Bit.unique hX ⟨q, hq, h4⟩ h)) (not_not.mpr h3)
  · exact iff_of_true ⟨q, hq, h4⟩ h3

end TopologyByExample.IndependentSplitting
