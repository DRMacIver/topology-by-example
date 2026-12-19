/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRationalRay
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Homeomorphisms of the long rational ray have fixed points

The ray is nonseparable, and a clopen basis follows from a general
criterion for locally countable spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Prod.Lex

namespace TopologyByExample

/-- Closed countable neighbourhoods in completely regular spaces have clopen bases. -/
theorem zeroDimensional_of_locallyCountable_completelyRegular {X : Type*} [TopologicalSpace X]
    [LocallyCountableSpace X] [CompletelyRegularSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
    (fun x U hx hU ↦ ?_)
  obtain ⟨D, hD, hc⟩ := LocallyCountableSpace.out x
  obtain ⟨K, hk, hK, hsub⟩ :=
    exists_mem_nhds_isClosed_subset (inter_mem hD (hU.mem_nhds hx))
  have : ZeroDimensionalSpace K := (hc.mono (hsub.trans inter_subset_left)).zeroDimensionalSpace
  let x' : K := ⟨x, mem_of_mem_nhds hk⟩
  obtain ⟨B, hB, hxb, hbk⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_interior.preimage (continuous_subtypeVal (p := (· ∈ K))))
    (show x' ∈ Subtype.val ⁻¹' interior K from mem_interior_iff_mem_nhds.mpr hk)
  refine ⟨Subtype.val '' B, ⟨hK.isClosedEmbedding_subtypeVal.isClosedMap _ hB.isClosed, ?_⟩,
    ⟨x', hxb, rfl⟩, ?_⟩
  · obtain ⟨V, hv, h⟩ := isOpen_induced_iff.mp hB.isOpen
    have he : Subtype.val '' B = interior K ∩ V := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact ⟨hbk hz, show z ∈ Subtype.val ⁻¹' V from h.symm ▸ hz⟩
      · rintro ⟨hy, hy'⟩
        exact ⟨⟨y, interior_subset hy⟩, h ▸ hy', rfl⟩
    rw [he]
    exact isOpen_interior.inter hv
  · rintro _ ⟨z, _, rfl⟩
    exact (hsub z.property).2

namespace LongRationalRay

private theorem countable_below {s : Set LongRationalRay} (hs : s.Countable) :
    ∃ α, ∀ x ∈ s, x < embOmegaOne α := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (hs.image fun x : LongRationalRay ↦ (ofLex x).1)
  refine ⟨Order.succ β, fun x hx ↦ ?_⟩
  obtain ⟨⟨α, q⟩, rfl⟩ := toLex.surjective x
  exact toLex_lt_toLex.2 (.inl ((hβ (mem_image_of_mem _ hx)).trans_lt (Order.lt_succ β)))

/-- Every countable set misses a nonempty open final ray. -/
theorem not_separableSpace : ¬SeparableSpace LongRationalRay := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense LongRationalRay
  obtain ⟨α, ha⟩ := countable_below hc
  obtain ⟨x, hx, hlt⟩ := hd.exists_mem_open isOpen_Ioi
    ⟨_, embOmegaOne_strictMono (Order.lt_succ α)⟩
  exact (ha x hx).not_ge (le_of_lt hlt)

/-- Every homeomorphism fixes the top of an increasing sequence of initial rays
sent into one another by the map and its inverse. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty LongRationalRay := by
  refine ⟨fun h ↦ ?_⟩
  have step (α : OmegaOne) : ∃ β, α < β ∧ ∀ z < embOmegaOne α,
      h z < embOmegaOne β ∧ h.symm z < embOmegaOne β := by
    have hc := countable_Iio (embOmegaOne α)
    obtain ⟨β, hb⟩ := countable_below (((hc.image h).union (hc.image h.symm)).insert
      (embOmegaOne α))
    refine ⟨β, embOmegaOne_strictMono.lt_iff_lt.mp (hb _ (mem_insert _ _)), fun z hz ↦ ?_⟩
    exact ⟨hb _ (mem_insert_of_mem _ (.inl (mem_image_of_mem _ hz))),
      hb _ (mem_insert_of_mem _ (.inr (mem_image_of_mem _ hz)))⟩
  choose f hf hg using step
  let a : ℕ → OmegaOne := fun n ↦ Nat.rec ⊥ (fun _ d ↦ f d) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hf (a n)
  have hb := OmegaOne.bddAbove_of_countable (countable_range a)
  let p := embOmegaOne (⨆ n, a n)
  have ht : Tendsto (fun n ↦ embOmegaOne (a n)) atTop (𝓝 p) :=
    isEmbedding_embOmegaOne.continuous.continuousAt.tendsto.comp
      (tendsto_atTop_ciSup ha.monotone hb)
  have hlt (n : ℕ) : embOmegaOne (a n) < p :=
    embOmegaOne_strictMono ((hf (a n)).trans_le (le_ciSup hb (n + 1)))
  have hpres (z : LongRationalRay) (hz : z < p) : h z < p ∧ h.symm z < p := by
    obtain ⟨n, hn⟩ := (ht.eventually (Ioi_mem_nhds hz)).exists
    obtain ⟨h₁, h₂⟩ := hg (a n) z hn
    exact ⟨h₁.trans (hlt (n + 1)), h₂.trans (hlt (n + 1))⟩
  have hp : h p ≤ p := le_of_tendsto (h.continuous.continuousAt.tendsto.comp ht)
    (.of_forall fun n ↦ (hpres _ (hlt n)).1.le)
  refine ⟨p, hp.eq_or_lt.resolve_right fun hne ↦ ?_⟩
  simpa using (hpres _ hne).2

end LongRationalRay
end TopologyByExample
