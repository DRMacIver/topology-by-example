/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerTests
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.PairingNaturals
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Menger products from the three Miller principles

Assign to each sequence of approximations a family of at most ℵ₁ tests, one for
each pair of detection tests on the factors. The approximation principle gives a
single bound. For each point of the product, code the two coordinates by one set
of numbers. Some approximation agrees with the code far enough to pass a test
for that point, in a row where the test is below the single bound. Thus this bound
solves the Menger selection problem for the given sequence of covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel Cylinders

variable {M : Set ZFSet.{u}} [TransitiveModel M]
variable {X Y U e a x y : ZFSet.{u}}

/-- A family of at most ℵ₁ tests controls all pairs for this approximation sequence. -/
theorem exists_tests (hr : MillerReapingIn M) (hg : MillerGroupingIn M)
    (hX : X ∈ powersetIn M (cantorRealsIn M)) (hY : Y ∈ powersetIn M (cantorRealsIn M))
    (h : Menger M X) (h' : Menger M Y) (heM : e ∈ M)
    (he : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e)
    (hU : U ∈ M) (hc : CoversProduct X Y U) (ha : a ∈ M) :
    ∃ B ∈ powersetIn M (omegaFunsIn M), SmallIn M B ∧
      ∀ x ∈ X, ∀ y ∈ Y, ∃ b ∈ B, Tests U e a x y b := by
  have hXM := ((mem_powersetIn cantorRealsIn_mem).mp hX).1
  have hYM := ((mem_powersetIn cantorRealsIn_mem).mp hY).1
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨F, hF, hsmall, hdet⟩ := exists_detectors hr hg h hX heM ha (empty_mem M)
  obtain ⟨G, hG, hsmall', hdet'⟩ := exists_detectors hr hg h' hY heM ha
    (trans hw (zfNat_mem_omega 1))
  obtain ⟨hFM, hFω⟩ := (mem_powersetIn omegaFunsIn_mem).mp hF
  obtain ⟨hGM, hGω⟩ := (mem_powersetIn omegaFunsIn_mem).mp hG
  obtain ⟨T, hT, hTf, hT'⟩ := exists_selector_of_definable (prod_mem hFM hGM) omegaFunsIn_mem
    (P := fun p b ↦ ∃ f ∈ F, ∃ g ∈ G, p = ZFSet.pair f g ∧
      ∀ x ∈ X, ∀ y ∈ Y, Detects X e a ∅ x f → Detects Y e a (zfNat 1) y g →
        Tests U e a x y b)
    (by unfold Detects Realizes Tests Matches AgreesAt RectHit; zfdef) fun p hp ↦ by
      obtain ⟨f, hf, g, hg, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, htest⟩ := exists_test hX hY heM he hU hc ha (hFω hf) (hGω hg)
      exact ⟨b, hb, f, hf, g, hg, rfl, htest⟩
  refine ⟨_, (mem_powersetIn omegaFunsIn_mem).mpr ⟨ran_mem hT, ran_subset_of_isFunc hTf⟩,
    smallIn_ran (smallIn_prod hFM hGM hsmall hsmall') (prod_mem hFM hGM) hT hTf,
    fun x hx y hy ↦ ?_⟩
  obtain ⟨f, hf, hfx⟩ := hdet x hx
  obtain ⟨g, hg, hgy⟩ := hdet' y hy
  have hp := ZFSet.pair_mem_prod.mpr ⟨hf, hg⟩
  obtain ⟨f', -, g', -, heq, htest⟩ := hT' _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact ⟨_, apply_mem_ran_of_isFunc hTf hp, htest x hx y hy hfx hgy⟩

private theorem code_pair (hx : x ∈ M) (hy : y ∈ M) (heM : e ∈ M)
    (he : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega e) :
    ∃ z ∈ powersetIn M ZFSet.omega,
      (∀ i ∈ ZFSet.omega, apply x i = zfNat 1 ↔ apply e (ZFSet.pair ∅ i) ∈ z) ∧
      (∀ i ∈ ZFSet.omega, apply y i = zfNat 1 ↔ apply e (ZFSet.pair (zfNat 1) i) ∈ z) := by
  let z := ZFSet.sep (fun j ↦
    (∃ i ∈ ZFSet.omega, j = apply e (ZFSet.pair ∅ i) ∧ apply x i = zfNat 1) ∨
    (∃ i ∈ ZFSet.omega, j = apply e (ZFSet.pair (zfNat 1) i) ∧ apply y i = zfNat 1))
    ZFSet.omega
  have hz : z ∈ M := by unfold z; in_model
  have h0 (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hi⟩
  have h1 (i : ZFSet.{u}) (hi : i ∈ ZFSet.omega) :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, hi⟩
  have hne : (∅ : ZFSet.{u}) ≠ zfNat 1 :=
    fun he ↦ Nat.zero_ne_one (zfNat_injective (show zfNat.{u} 0 = zfNat 1 from he))
  refine ⟨z, (mem_powersetIn omega_mem).mpr ⟨hz, ZFSet.sep_subset⟩, fun i hi ↦ ⟨fun h ↦
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain he.1 (h0 i hi), .inl ⟨i, hi, rfl, h⟩⟩, ?_⟩,
    fun i hi ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain he.1 (h1 i hi), .inr ⟨i, hi, rfl, h⟩⟩, ?_⟩⟩
  · intro h
    rcases (ZFSet.mem_sep.mp h).2 with ⟨j, hj, h', hx'⟩ | ⟨j, hj, h', -⟩
    · exact (ZFSet.pair_inj.mp (he.apply_inj (h0 i hi) (h0 j hj) h')).2.symm ▸ hx'
    · exact (hne (ZFSet.pair_inj.mp (he.apply_inj (h0 i hi) (h1 j hj) h')).1).elim
  · intro h
    rcases (ZFSet.mem_sep.mp h).2 with ⟨j, hj, h', -⟩ | ⟨j, hj, h', hy'⟩
    · exact (hne (ZFSet.pair_inj.mp (he.apply_inj (h1 i hi) (h0 j hj) h')).1.symm).elim
    · exact (ZFSet.pair_inj.mp (he.apply_inj (h1 i hi) (h1 j hj) h')).2.symm ▸ hy'

/-- Menger productivity inside any model satisfying the three Miller principles. -/
theorem of_miller (hr : MillerReapingIn M) (hg : MillerGroupingIn M)
    (ha : MillerApproximationIn M) : Mp M := by
  apply iff_cylinders.mpr
  intro X hX Y hY h h' U hU hc
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hUM := ((mem_powersetIn (prod_mem hw (prod_mem hs hs))).mp hU).1
  have hXM := ((mem_powersetIn cantorRealsIn_mem).mp hX).1
  have hYM := ((mem_powersetIn cantorRealsIn_mem).mp hY).1
  obtain ⟨e, heM, he⟩ := hasInjectionIn_omega_prod_omega (M := M)
  have hA := funsIn_mem hw (powersetIn_mem hw)
  obtain ⟨F, hFM, hFf, hF⟩ := exists_selector_of_definable hA (powersetIn_mem omegaFunsIn_mem)
    (P := fun a B ↦ SmallIn M B ∧ ∀ x ∈ X, ∀ y ∈ Y, ∃ b ∈ B, Tests U e a x y b)
    (by unfold Tests Matches AgreesAt RectHit; zfdef [definable1_smallIn (M := M)])
    fun a ha ↦ exists_tests hr hg hX hY h h' heM he hUM hc (trans hA ha)
  obtain ⟨d, hd, hd'⟩ := ha F hFM hFf fun a ha ↦ (hF a ha).1
  refine ⟨d, hd, fun x hx y hy ↦ ?_⟩
  obtain ⟨z, hz, hzX, hzY⟩ := code_pair (trans hXM hx) (trans hYM hy) heM he
  obtain ⟨a, ha, hmatch⟩ := hd' z hz
  obtain ⟨b, hb, htest⟩ := (hF a ha).2 x hx y hy
  obtain ⟨n, hn, hlt, hbits⟩ := hmatch b hb
  obtain ⟨s, hs, t, ht, hp, hst, hsb, htb⟩ := htest n hn
    (fun i hi hbi ↦ (hzX i hi).trans (hbits _ hbi))
    (fun i hi hbi ↦ (hzY i hi).trans (hbits _ hbi))
  have hbd := (isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hd).2 hn)).isTransitive
    _ hlt
  exact ⟨n, hn, s, hs, t, ht, hp, hst, hsb.trans hbd, htb.trans hbd⟩

assert_standard_axioms of_miller

end TopologyByExample.Forcing.Internal.Mp
