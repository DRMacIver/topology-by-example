/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardStoneTips
public import TopologyByExample.Spaces.WilanskyUltrafilterSpace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Strong and Wilansky ultrafilter spaces

In both spaces a closed discrete family of size 2^𝔠 is attached to
a countable isolated core. Every free ultrafilter occurs as a trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Filter

section Strong

open StrongUltrafilter

private def strong_tips : Tips StrongUltrafilter Free where
  n := nat
  t := free
  F u := u.val.toFilter
  n_inj := nat_injective
  t_inj := free_injective
  ne := nat_ne_free
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := isOpen_iff

theorem strong_extent : 2 ^ 𝔠 ≤ extent StrongUltrafilter := mk_free.ge.trans strong_tips.extent

theorem strong_character : character StrongUltrafilter = 𝔠 :=
  strong_tips.character fun p ↦ ⟨p, rfl⟩

end Strong

open Spaces.WilanskyUltrafilterSpace

/-- The isolated points and ultrafilter tips of Wilansky’s space. -/
def wilanskyTips : Tips Space Label where
  n := nat
  t := tip
  F := traceFilter
  n_inj := Sum.inl_injective
  t_inj := Sum.inr_injective
  ne := fun _ _ ↦ Sum.inl_ne_inr
  cover := by rintro (i | u); exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨u, rfl⟩]
  opens _ := Iff.rfl

private theorem power_inf : ℵ₀ ≤ (2 ^ 𝔠 : Cardinal.{0}) := aleph0_le_continuum.trans (cantor _).le

private theorem mk_label : #Label = 2 ^ 𝔠 := by
  rw [mk_option, mk_prod, lift_id, lift_id, mk_free, mk_nat, mul_aleph0_eq power_inf,
    add_one_eq power_inf]

theorem wilansky_size : #Space = 2 ^ 𝔠 := by
  rw [mk_sum, lift_id, lift_id, mk_nat, mk_label, add_comm, add_eq_left power_inf power_inf]

theorem wilansky_extent : 2 ^ 𝔠 ≤ extent Space := mk_label.ge.trans wilanskyTips.extent

theorem wilansky_character : character Space = 𝔠 :=
  wilanskyTips.character fun p ↦ ⟨some (p, 0), rfl⟩

theorem wilansky_pseudocharacter : pseudocharacter Space ≤ ℵ₀ := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  have : T1Space Space := t1Space_of_uniqueSequentialLimitsSpace
  exact pseudocharacter_le_of_countable_neighbourhoods wilanskyTips.neighbourhoods

theorem opcWilansky_size : #(OnePoint Space) = 2 ^ 𝔠 := by
  change #(Option Space) = _
  rw [mk_option, wilansky_size, add_one_eq power_inf]

theorem opcWilansky_spread : 2 ^ 𝔠 ≤ spread (OnePoint Space) :=
  wilansky_extent.trans ((extent_le_spread _).trans
    (spread_le_of_isEmbedding OnePoint.isOpenEmbedding_coe.isEmbedding))

open _root_.OnePoint

private theorem compact_finite {K : Set Space} (hc : IsClosed K) (hk : IsCompact K) :
    K.Finite := by
  have hf := (hk.inter_right wilanskyTips.closed).finite
    (wilanskyTips.discrete.mono inter_subset_right)
  apply (((finite_trace hc hk).image nat).union hf).subset
  intro x hx
  rcases wilanskyTips.cover x with ⟨n, rfl⟩ | ⟨a, rfl⟩
  · exact Or.inl ⟨n, hx, rfl⟩
  exact Or.inr ⟨hx, mem_range_self a⟩

private theorem finite_compl (U : Set (OnePoint Space)) (ho : IsOpen U) (hx : ∞ ∈ U) :
    Uᶜ.Finite := by
  obtain ⟨hc, hk⟩ := (OnePoint.isOpen_iff_of_mem hx).mp ho
  apply ((compact_finite hc hk).image OnePoint.some).subset
  intro y hy
  cases y with
  | infty => exact (hy hx).elim
  | coe x => exact ⟨x, hy, rfl⟩

instance wilansky_t1 : T1Space Space := by
  have : UniqueSequentialLimitsSpace Space := Spaces.WilanskyUltrafilterSpace.unique
  exact t1Space_of_uniqueSequentialLimitsSpace

theorem opcWilansky_pseudocharacter :
    2 ^ 𝔠 ≤ pseudocharacter (OnePoint Space) := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  exact mk_le_pseudocharacter ∞ fun U ho hx ↦ (finite_compl U ho hx).countable

theorem opcWilansky_character : character (OnePoint Space) ≤ 2 ^ 𝔠 := by
  rw [← opcWilansky_size]
  have := wilansky_t1
  have hk := power_inf.trans_eq opcWilansky_size.symm
  rw [character_le_iff hk]
  intro x
  cases x with
  | coe x =>
    have hle := wilansky_character.trans_le ((cantor 𝔠).le.trans_eq opcWilansky_size.symm)
    obtain ⟨B, ho, hr, hb⟩ := (character_le_iff hk).mp hle x
    refine ⟨Set.image OnePoint.some '' B, ?_, ?_, mk_image_le.trans hb⟩
    · rintro _ ⟨b, hB, rfl⟩
      exact ⟨OnePoint.isOpen_image_coe.mpr (ho _ hB).1, mem_image_of_mem _ (ho _ hB).2⟩
    intro U hu hx
    obtain ⟨b, hB, hs⟩ := hr _ (hu.preimage OnePoint.continuous_coe) hx
    exact ⟨_, mem_image_of_mem _ hB, image_subset_iff.mpr hs⟩
  | infty =>
    have : Infinite (OnePoint Space) := aleph0_le_mk_iff.mp hk
    let f (s : Finset (OnePoint Space)) := (s : Set (OnePoint Space))ᶜ
    refine ⟨f '' {s : Finset (OnePoint Space) | ∞ ∉ s}, ?_, ?_,
      mk_image_le.trans ((mk_set_le _).trans_eq (mk_finset_of_infinite _))⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨s.finite_toSet.isClosed.isOpen_compl, hs⟩
    intro U ho hu
    have hf := finite_compl U ho hu
    refine ⟨f hf.toFinset, mem_image_of_mem f ?_, ?_⟩
    · simpa using hu
    simp [f]

theorem opcWilansky_tightness : tightness (OnePoint Space) ≤ ℵ₀ := by
  rw [tightness_le_iff le_rfl]
  intro A x hx
  cases x with
  | coe x =>
    obtain ⟨V, ho, hxV, hc⟩ := wilanskyTips.neighbourhoods x
    let W := OnePoint.some '' V
    refine ⟨W ∩ A, inter_subset_right,
      le_aleph0_iff_set_countable.mpr ((hc.image _).mono inter_subset_left),
      mem_closure_iff.mpr ?_⟩
    intro U hU hxU
    obtain ⟨y, ⟨hyU, hyV⟩, hy⟩ := mem_closure_iff.mp hx _
      (hU.inter (OnePoint.isOpen_image_coe.mpr ho)) ⟨hxU, mem_image_of_mem _ hxV⟩
    exact ⟨y, hyU, hyV, hy⟩
  | infty =>
    by_cases hf : A.Finite
    · exact ⟨A, Subset.rfl, le_aleph0_iff_set_countable.mpr hf.countable, hx⟩
    obtain ⟨B, hs, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hf
    refine ⟨B, hs, le_aleph0_iff_set_countable.mpr hc, mem_closure_iff.mpr ?_⟩
    intro U ho hu
    by_contra hn
    exact hi ((finite_compl U ho hu).subset fun y hy h ↦ hn ⟨y, h, hy⟩)

assert_standard_axioms opcWilansky_tightness
assert_standard_axioms opcWilansky_character
assert_standard_axioms strong_character
assert_standard_axioms wilansky_character
assert_standard_axioms opcWilansky_spread

end TopologyByExample.Cardinals.Standard
