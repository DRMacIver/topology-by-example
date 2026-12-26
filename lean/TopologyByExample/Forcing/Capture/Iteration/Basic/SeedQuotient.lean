/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.SeedOrder
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Quotient
public import TopologyByExample.Forcing.Boolean.ChainCondition

/-!
# Ground coordinates over a generic prefix

The remaining forcing at a ground row has a dense map to the original
ground order. Its compatibility reflects because a common extension
of the two readings can be refined to a letter and attached to a
common prefix inside the given generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Seed

open TransitiveModel CapturePatterns

variable {wide : Bool} {f j : ZFSet.{u}}

variable {M : CTM.{u}} {C : Plan M.carrier wide} {P : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} (S : Seed P wide) (I : C.Iter f (insert j j))
  (hf : apply f j = S.row C j) (hg : IsGeneric I.prev.poset G)

include hf in
/-- The quotient over the preceding cut presents the ground forcing. -/
theorem quotient : CompleteEmbedding.DenseMap (I.quotient I.prev hg)
    (P.lift (subset_genericExtension _ hg.one_mem)) (S.read j) where
  definable := S.read_def_of_subset (subset_genericExtension _ hg.one_mem) I.prev.mem
  maps := fun _ hp ↦ S.read_mem ((I.mem_quotient I.prev hg).mp hp).1
  one := S.read_empty _
  mono := by
    intro p q h
    have hl := ((I.quotient_le I.prev hg).mp h).2.2
    exact ((S.last_iff I hf hl.mem_left hl.mem_right).mp hl).2.2
  compatible := by
    rintro p hp q hq ⟨t, ht, htp, htq⟩
    obtain ⟨hv, hpg⟩ := (I.mem_quotient I.prev hg).mp hp
    obtain ⟨hw, hqg⟩ := (I.mem_quotient I.prev hg).mp hq
    obtain ⟨u, hu, hup, huq⟩ := hg.directed hpg hqg
    obtain ⟨n, hn, hl⟩ := S.dense _ ht
    obtain ⟨r, hr, he, hj, he'⟩ := S.attach I (hg.subset hu) hn
    have hr' := (I.mem_quotient I.prev hg).mpr ⟨I.mem_iff.mp hr, he.symm ▸ hu⟩
    have hl' : P.Le (S.read j r) t := he'.symm ▸ hl
    refine ⟨_, hr', (I.quotient_le I.prev hg).mpr ⟨hr', hp,
      (S.last_iff I hf hr (I.mem_iff.mpr hv)).mpr ?_⟩,
      (I.quotient_le I.prev hg).mpr ⟨hr', hq,
      (S.last_iff I hf hr (I.mem_iff.mpr hw)).mpr ?_⟩⟩
    · exact ⟨he.symm ▸ hup, fun _ ↦ hj, hl'.trans htp⟩
    exact ⟨he.symm ▸ huq, fun _ ↦ hj, hl'.trans htq⟩
  dense := by
    intro p hp
    obtain ⟨n, hn, hl⟩ := S.dense _ hp
    obtain ⟨r, hr, he, -, he'⟩ := S.attach I I.prev.poset.one_mem_P hn
    exact ⟨_, (I.mem_quotient I.prev hg).mpr ⟨I.mem_iff.mp hr, he.symm ▸ hg.one_mem⟩,
      he'.symm ▸ hl⟩

include hf in
/-- Countability of the ground order suffices for ccc of every quotient. -/
theorem quotient_ccc (hc : IsCountableIn M.carrier P.P) :
    HasCCC (M.extend _ hg).carrier (I.quotient I.prev hg) := by
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨a, ha, hi⟩ := hc
  exact (S.quotient I hf hg).embedding.hasCCC fun _ hb ht ↦
    isCountableIn_of_subset hb (hv P.P_mem) ht.1 ⟨a, hv ha, hi⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.Seed
