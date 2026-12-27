/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailSlim
public import TopologyByExample.Spaces.OrdinalTailLimit
public import TopologyByExample.Spaces.OrdinalTailCompletion

/-!
# Disjoint closures over the second uncountable ordinal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I] [Nonempty I] [WellFoundedLT I]

theorem Slim.common_cut (h : Slim I) (hl : Long I) {F H : Set (Space I)} {z : Ambient I}
    (hx : z ∈ closure (incl I '' F)) (hy : z ∈ closure (incl I '' H)) :
    ∃ c, cut c z ∈ closure F ∩ closure H := by
  have choose_bound (S : Set I) (hs : S.Countable) :
      ∃ b : I, (∃ x ∈ F, Agree x.val z.val (marked S) ∧ Settled x.val b) ∧
        (∃ y ∈ H, Agree y.val z.val (marked S) ∧ Settled y.val b) := by
    obtain ⟨x, hx', he⟩ := approximate hx hs
    obtain ⟨y, hy', hf⟩ := approximate hy hs
    obtain ⟨a, ha⟩ := settled x
    obtain ⟨b, hb⟩ := settled y
    exact ⟨max a b, ⟨x, hx', he, ha.mono (le_max_left _ _)⟩,
      ⟨y, hy', hf, hb.mono (le_max_right _ _)⟩⟩
  choose! f hf using choose_bound
  obtain ⟨c, hc⟩ := h.synchronise hl f
  have member (D : Set (Space I)) (hd : ∀ S : Set I, S.Countable →
      ∃ x ∈ D, Agree x.val z.val (marked S) ∧ Settled x.val (f S)) :
      cut c z ∈ closure D := by
    refine mem_closure_iff.mpr fun U hu hv ↦ ?_
    obtain ⟨K, hk, he⟩ := basic (hu.mem_nhds hv)
    obtain ⟨S, hs, ht, hu⟩ := hc _ (hk.preimage WithTop.coe_injective)
    obtain ⟨x, hx', ha, hb⟩ := hd S hs
    exact ⟨x, he (cut_agree ha (hb.mono hu) ht), hx'⟩
  exact ⟨c, member F (fun S hs ↦ (hf S hs).1), member H (fun S hs ↦ (hf S hs).2)⟩

theorem Slim.normal (h : Slim I) (hl : Long I) : NormalSpace (Space I) := by
  have := ambient_lindelof I
  constructor
  intro F H hf hh hd
  have he : Disjoint (closure (incl I '' F)) (closure (incl I '' H)) := by
    refine Set.disjoint_left.mpr fun z hx hy ↦ ?_
    obtain ⟨c, hc⟩ := h.common_cut hl hx hy
    exact Set.disjoint_left.mp hd (hf.closure_subset hc.1) (hh.closure_subset hc.2)
  obtain ⟨U, V, hu, hv, hl, hr, hd'⟩ := normal_separation isClosed_closure isClosed_closure he
  exact ⟨_, _, hu.preimage (continuous_incl I), hv.preimage (continuous_incl I),
    fun _ ha ↦ hl (subset_closure (mem_image_of_mem _ ha)),
    fun _ hb ↦ hr (subset_closure (mem_image_of_mem _ hb)), hd'.preimage _⟩

end TopologyByExample.OrdinalTail
