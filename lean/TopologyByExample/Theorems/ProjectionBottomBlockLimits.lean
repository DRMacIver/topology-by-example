/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottomBlock
import all TopologyByExample.Theorems.PiCharacterTransfers
import TopologyByExample.Spaces.OmegaOne

/-!
# Closure at the hub

On a countable set the neighbourhood filter needs only the common
height bound. A set accumulating at the hub without arbitrarily low
points must meet uncountably many arms of a single block. One point
per arm on an initial sequence of length ω₁ suffices for convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Block

open Space

private theorem negative_bound (m : ℝ) : ∃ n : ℕ, -(n : ℝ) < m := by
  obtain ⟨n, hn⟩ := exists_nat_gt (-m)
  exact ⟨n, by linarith⟩

theorem pi : CountablePiCharacter Space := by
  constructor
  intro z
  cases z with
  | arm i t =>
    exact CountablePiCharacter.push (CountablePiCharacter.of_first (X := ℝ))
      (arm_cont i) (arm_open i) t
  | hub =>
    let B (n : ℕ) := arm 0 '' Iio (-(n : ℝ))
    refine ⟨range B, ⟨?_, ?_⟩, countable_range B⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨arm_open _ _ isOpen_Iio, nonempty_Iio.image _⟩
    intro U hu hh
    obtain ⟨m, E, _, hs⟩ := hu.2 hh
    obtain ⟨n, hn⟩ := negative_bound m
    refine ⟨_, mem_range_self n, ?_⟩
    rintro _ ⟨t, ht, rfl⟩
    exact hs (Or.inr (lt_trans ht hn))

theorem countable_trace (z : Space) (A : Set Space) (ha : A.Countable) :
    (𝓝[A] z).IsCountablyGenerated := by
  cases z with
  | arm i t =>
    rw [nhdsWithin, ← (arm_embed i).map_nhds_eq]
    infer_instance
  | hub =>
    let label : Space → Index
      | hub => 0
      | arm i _ => i
    let E := label '' A
    have he : Thin E := fun b ↦ (ha.image label).preimage
      (show Function.Injective (Prod.mk b : ℝ → Index) from fun _ _ h ↦ congrArg Prod.snd h)
    let B (n : ℕ) := ball (-(n : ℝ)) E ∩ A
    suffices h : (𝓝[A] hub).HasBasis (fun _ : ℕ ↦ True) B from h.isCountablyGenerated
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
      obtain ⟨m, F, _, hf⟩ := at_hub hv
      obtain ⟨n, hn⟩ := negative_bound m
      refine ⟨n, trivial, fun x hx ↦ hs ⟨hf ?_, hx.2⟩⟩
      cases x with
      | hub => trivial
      | arm i t =>
        have hi : i ∈ E := mem_image_of_mem label hx.2
        have ht : i ∉ E ∨ t < -(n : ℝ) := hx.1
        exact Or.inr ((ht.resolve_left (not_not.mpr hi)).trans hn)
    rintro ⟨n, _, hs⟩
    exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
      ⟨_, (open_ball (-(n : ℝ)) he).mem_nhds trivial, hs⟩

open Cardinal in
private theorem inject_omega {A : Set ℝ} (ha : ¬ A.Countable) : Nonempty (OmegaOne ↪ A) := by
  have : Uncountable A := not_countable_iff.mp ha
  change #OmegaOne ≤ #A
  unfold OmegaOne
  rw [mk_toType, Ordinal.card_omega, aleph_one_le_iff]
  exact aleph0_lt_mk

theorem radial : RadialSpace Space := by
  constructor
  intro A z hz
  cases z with
  | arm i t =>
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp
      ((arm_open i).preimage_closure_subset_closure_preimage hz)
    exact exists_wellOrdered_subset_of_net (f := arm i ∘ u) hu (((arm_cont i).tendsto _).comp ht)
  | hub =>
    by_cases hh : hub ∈ A
    · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ hub) (fun _ ↦ hh)
        tendsto_const_nhds
    by_cases low : ∀ n : ℕ, ∃ i t, t < -(n : ℝ) ∧ arm i t ∈ A
    · choose i t ht ha using low
      apply exists_wellOrdered_subset_of_net ha
      refine tendsto_nhds.mpr fun U hu hh ↦ ?_
      obtain ⟨m, E, _, hs⟩ := hu.2 hh
      obtain ⟨n, hn⟩ := negative_bound m
      refine (eventually_ge_atTop n).mono fun k hk ↦ hs (Or.inr ?_)
      have : (n : ℝ) ≤ k := by exact_mod_cast hk
      linarith [ht k]
    obtain ⟨n, hn⟩ := not_forall.mp low
    let E := {i : Index | ∃ t, arm i t ∈ A}
    have he : ¬ Thin E := by
      intro h
      obtain ⟨x, hx, ha⟩ := mem_closure_iff.mp hz _ (open_ball (-(n : ℝ)) h) trivial
      cases x with
      | hub => exact hh ha
      | arm i t =>
        exact Or.elim hx (fun he ↦ he ⟨t, ha⟩) (fun ht ↦ hn ⟨i, t, ht, ha⟩)
    obtain ⟨b, hb⟩ := not_forall.mp he
    obtain ⟨e⟩ := inject_omega hb
    let j (a : OmegaOne) : ℝ := (e a).val
    have aux (a : OmegaOne) : ∃ t, arm (b, j a) t ∈ A := (e a).prop
    choose t ht using aux
    apply exists_wellOrdered_subset_of_net ht
    refine tendsto_nhds.mpr fun U hu hh ↦ ?_
    obtain ⟨m, F, hf, hs⟩ := hu.2 hh
    have hc := (hf b).preimage (Subtype.val_injective.comp e.injective)
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hc
    exact (eventually_gt_atTop a).mono fun c h ↦ hs (Or.inl (fun h' ↦ h.not_ge (ha h')))

end TopologyByExample.IndependentProjection.Block
