/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart01
public import TopologyByExample.Theorems.StrongFrechetUrysohn
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Strict Fréchet selection for the compactification of Good's ordinal space

A simultaneous guessing stage at level zero lets us make all selections
inside one countable initial segment together with infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint Order

namespace TopologyByExample.GoodDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

private theorem common_stage (G : ClubGuessingStarSequence) (A : ℕ → Set OmegaOne) :
    ∃ a, stationaryLevels.level a = 0 ∧
      ∀ n, A n ⊆ Iic a ∨ ∃ L : Ladder a, L.HitsCofinally (A n) := by
  have hex (n : ℕ) : ∃ C, IsClub C ∧
      ∀ a ∈ C, A n ⊆ Iic a ∨ ∃ L : Ladder a, L.HitsCofinally (A n) := by
    by_cases h : (A n).Countable
    · obtain ⟨b, hb⟩ := exists_bound_of_countable h
      exact ⟨_, isClub_Ioi b, fun a ha ↦ Or.inl fun x hx ↦
        (show x < b from hb hx).le.trans (show b < a from ha).le⟩
    obtain ⟨C, hc, hC⟩ := G.guesses _ h
    refine ⟨C, hc, fun a ha ↦ Or.inr ?_⟩
    obtain ⟨hl, hh⟩ := hC a ha
    exact ⟨G.ladder ⟨a, hl⟩, hh⟩
  choose C hc hh using hex
  obtain ⟨a, ha, ham⟩ := stationaryLevels.stationary 0
    (IsClub.iInter_of_countable omegaOne_cof_ne_aleph0 hc)
  exact ⟨a, ha, fun n ↦ hh n a (mem_iInter.mp ham n)⟩

private theorem ladder_avoids (G : ClubGuessingStarSequence) {a : OmegaOne}
    (ha : stationaryLevels.level a = 0) (L : Ladder a) (b : Initial G stationaryLevels.level a) :
    ∀ᶠ j in atTop, L.point j ∉ basicSet G stationaryLevels.level b 0 := by
  rcases (show (b.val : OmegaOne) ≤ a from b.property).eq_or_lt with he | hl
  · refine Eventually.of_forall fun j h ↦ ?_
    rcases eq_or_level_lt_of_mem_basic G stationaryLevels.level h with heq | lt
    · exact (L.below j).ne (heq.trans he)
    rw [he, ha] at lt
    exact (Nat.not_lt_zero _ lt)
  obtain ⟨k, hk⟩ := L.cofinal _ hl
  filter_upwards [eventually_ge_atTop k] with j hj h
  exact (hk.trans_le (L.strictMono.monotone hj)).not_ge (basic_le _ _ h)

private theorem select_infty (G : ClubGuessingStarSequence)
    (A : ℕ → Set (OnePoint (OrdinalSpace G))) (hA : ∀ n, ∞ ∈ closure (A n)) :
    ∃ u : ℕ → OnePoint (OrdinalSpace G), (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 ∞) := by
  let S (n : ℕ) : Set OmegaOne := OnePoint.some ⁻¹' A n
  obtain ⟨a, ha, hh⟩ := common_stage G S
  let I : Set (OrdinalSpace G) := {x | (x : OmegaOne) ≤ a}
  have : Countable I := countable_initial G stationaryLevels.level a
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  let U (b : I) := basicSet G stationaryLevels.level b 0
  let F (n : ℕ) := e ⁻¹' Iic n
  have hf (n : ℕ) : (F n).Finite := (finite_Iic _).preimage he.injOn
  let K (n : ℕ) := ⋃ b ∈ F n, U b
  have hk (n : ℕ) : IsCompact (K n) :=
    (hf n).isCompact_biUnion fun _ _ ↦ isCompact_basicSet _ _ _ _
  have hsel (n : ℕ) : ∃ p ∈ A n, p ∈ OnePoint.some '' I ∪ {∞} ∧ p ∉ OnePoint.some '' K n := by
    rcases hh n with hsub | ⟨L, hl⟩
    · have ho := isOpen_compl_image_coe.mpr ⟨(hk n).isClosed, hk n⟩
      obtain ⟨p, hp, hpn⟩ := mem_closure_iff.mp (hA n) _ ho infty_notMem_image_coe
      refine ⟨p, hpn, ?_, hp⟩
      cases p using OnePoint.rec with
      | infty => exact Or.inr rfl
      | coe x => exact Or.inl ⟨x, hsub hpn, rfl⟩
    have hev : ∀ᶠ j in atTop, ∀ b ∈ F n, L.point j ∉ U b :=
      (eventually_all_finite (hf n)).mpr fun b _ ↦ ladder_avoids G ha L b
    obtain ⟨k, h⟩ := eventually_atTop.mp hev
    obtain ⟨j, hj, hjn⟩ := hl.exists_ge k
    refine ⟨OnePoint.some (L.point j : OrdinalSpace G), hjn,
      Or.inl ⟨_, (L.below j).le, rfl⟩, ?_⟩
    rintro ⟨x, hx, heq⟩
    obtain rfl := OnePoint.coe_injective heq
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx
    exact h j hj b hb hxb
  choose u hu hi hexc using hsel
  refine ⟨u, hu, hasBasis_nhds_infty.tendsto_right_iff.mpr fun C hC ↦ ?_⟩
  have hc := hC.2.inter_right (isClopen_initial G stationaryLevels.level a).isClosed
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover U (fun _ ↦ isOpen_basicSet _ _ _ _)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx.2⟩, mem_basic _ _ _ _⟩)
  have hev : ∀ᶠ n in atTop, ∀ b ∈ s, b ∈ F n :=
    (eventually_all_finite s.finite_toSet).mpr fun b _ ↦ eventually_ge_atTop (e b)
  filter_upwards [hev] with n hn
  rcases hi n with ⟨x, hx, heq⟩ | hinf
  · refine Or.inl ⟨x, fun h ↦ ?_, heq⟩
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (hs ⟨h, hx⟩)
    exact hexc n ⟨x, mem_iUnion₂.mpr ⟨b, hn b hb, hxb⟩, heq⟩
  exact Or.inr hinf

/-- Strict selection holds even at the extra point of Good's compactification. -/
theorem ordinal_compact_strictlyFrechet (h : ClubGuessingStar) :
    StrictlyFrechetUrysohn (OnePoint (OrdinalDowker h)) := by
  intro A p hp
  induction p using OnePoint.rec with
  | infty => exact select_infty _ A hp
  | coe x =>
    exact StrictlyFrechetUrysohn.of_firstCountable.at_open_image
      continuous_coe isOpenMap_coe A x hp

end TopologyByExample.GoodDowker
