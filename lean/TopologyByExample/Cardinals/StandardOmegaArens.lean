/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardDominatingOne
public import TopologyByExample.Cardinals.StandardLimits
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces

/-!
# Arens–Fort at ω₁

A tail of the columns, with an individual ordinal cutoff inside each
column, forms a typical neighbourhood of the limit point. Refining such
neighbourhoods amounts to eventual domination on ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open OmegaOneArensFort Order Filter

private def block (i : OmegaOne) (f : OmegaOne → OmegaOne) : Set OmegaOneArensFort :=
  {pt} ∪ {x | ∃ a b, x = leaf a b ∧ i ≤ a ∧ f a ≤ b}

private theorem leaf_block {i a b : OmegaOne} {f : OmegaOne → OmegaOne} :
    leaf a b ∈ block i f ↔ i ≤ a ∧ f a ≤ b := by
  simp [block]

private theorem block_open (i : OmegaOne) (f : OmegaOne → OmegaOne) : IsOpen (block i f) := by
  intro _
  refine ⟨Iio i, OmegaOne.countable_Iio i, fun a ha ↦
    (OmegaOne.countable_Iio (f a)).mono ?_⟩
  exact fun b hb ↦ lt_of_not_ge fun h ↦ hb (leaf_block.mpr ⟨le_of_not_gt ha, h⟩)

private theorem block_subset {U : Set OmegaOneArensFort} (ho : IsOpen U) (hp : pt ∈ U) :
    ∃ (i : OmegaOne) (f : OmegaOne → OmegaOne), block i f ⊆ U := by
  obtain ⟨E, hc, h⟩ := ho hp
  obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable hc
  choose! f hf using fun a ha ↦ OmegaOne.bddAbove_of_countable (h a ha)
  refine ⟨succ i, fun a ↦ succ (f a), ?_⟩
  rintro _ (rfl | ⟨a, b, rfl, ha, hb⟩)
  · exact hp
  have hne : a ∉ E := fun he ↦ (lt_succ i).not_ge (ha.trans (hi he))
  exact by_contra fun hn ↦ (lt_succ (f a)).not_ge (hb.trans (hf a hne hn))

/-- Every nonempty open set contains an isolated leaf. -/
theorem omegaArens_leaf {U : Set OmegaOneArensFort} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b, leaf a b ∈ U := by
  obtain ⟨x, hx⟩ := hu
  cases x with
  | leaf a b => exact ⟨a, b, hx⟩
  | pt =>
    obtain ⟨i, f, hs⟩ := block_subset ho hx
    exact ⟨i, f i, hs (leaf_block.mpr ⟨le_rfl, le_rfl⟩)⟩

private theorem block_mono {i j : OmegaOne} {f g : OmegaOne → OmegaOne}
    (hs : block i f ⊆ block j g) : g ≤ᶠ[atTop] f :=
  (eventually_ge_atTop i).mono fun _ ha ↦
    (leaf_block.mp (hs (leaf_block.mpr ⟨ha, le_rfl⟩))).2

private theorem dominating_le : dominatingOne ≤ character OmegaOneArensFort := by
  obtain ⟨B, ho, hr, hb⟩ := (character_le_iff (X := OmegaOneArensFort)
    (aleph0_le_character _)).mp le_rfl pt
  choose i f hf using fun b : B ↦ block_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (DominatesOne.le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (block_open ⊥ g) (Or.inl rfl)
  exact ⟨_, mem_range_self ⟨b, hB⟩, block_mono ((hf ⟨b, hB⟩).trans hs)⟩

private theorem character_le : character OmegaOneArensFort ≤ dominatingOne := by
  have hk := (aleph.monotone (show (1 : Ordinal.{0}) ≤ 2 by norm_num)).trans
    aleph_two_le_dominatingOne
  have h0 := aleph0_lt_aleph_one.le.trans hk
  rw [character_le_iff h0]
  intro x
  cases x with
  | pt =>
    obtain ⟨F, hd, hm⟩ := exists_dominatingOne
    let b (p : OmegaOne × F) := block p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨block_open _ _, Or.inl rfl⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := block_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.1 h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      rcases hy with rfl | ⟨a, d, rfl, h₁, h₂⟩
      · exact Or.inl rfl
      exact leaf_block.mpr ⟨(le_max_left i j).trans h₁,
        (hj _ ((le_max_right i j).trans h₁)).trans h₂⟩
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, hm]
    exact (mul_le_mul' hk le_rfl).trans_eq (mul_eq_self h0)
  | leaf a b =>
    exact ⟨{{leaf a b}}, by simpa using isOpen_singleton_leaf a b,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans h0⟩

theorem omegaArens_character : character OmegaOneArensFort = dominatingOne :=
  le_antisymm character_le dominating_le

end TopologyByExample.Cardinals.Standard
