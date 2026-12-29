/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Iterand
public import TopologyByExample.Forcing.MarkedTree.Stages
public import TopologyByExample.Forcing.CompactPoints.Books
public import TopologyByExample.Forcing.TowerPoints.Reflect

/-!
# Clubs for every final subset of the first uncountable ordinal

In a small name for a subset, every entry is a pair. This leaves the
empty set available as a tag for other tasks. No bounded-stage
assumption is necessary on the subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open ProperIteration StageReflect PartitionForcing CompactPoints

namespace Club

variable {M : CTM.{u}} {T b : ZFSet.{u}} (hT : T ∈ M.carrier) (hb : b ∈ M.carrier)

/-- The names in the club iterand are small. -/
theorem small_names : Iterand.HasSmallNames ((described hT).spec hb) := by
  intro _ _ hcc hs
  have h1 := aleph1In_mem (M := M.carrier)
  have h := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  refine (described hT).names_small hcc hs ?_
    (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In
      h1 h1 (hasInjectionIn_refl h1) (hasInjectionIn_refl h1))
  intro z hz
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hz
  exact small_pair (small_trans h hi) (small_trans h hj)

/-- A club step at each late untagged entry gives all the required clubs. -/
theorem marked {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
    (ht : Labels (aleph1In M.carrier) T) (hB : IsPointBook M b) (hS : Bounds S)
    (hs : (full S).P ⊆ Small M.carrier)
    (hC : ∀ β ∈ aleph2In M.carrier, IsFree M β → ∅ ∉ entry b β →
      SameStage S ((described hT).spec hb) β) (hG : IsGeneric (full S) G) :
    MarkedTreeIn (finalModel hG).carrier := by
  have h1 : aleph1In (finalModel hG).carrier = aleph1In M.carrier := hS.preserves hG
  refine ⟨T, ground_subset hG hT, h1.symm ▸ ht, fun A hA ha ↦ ?_⟩
  rw [h1] at ha
  have hw := aleph1In_mem (M := M.carrier)
  have h := aleph1In_mem_heredCardLtIn (aleph2In_mem (M := M.carrier)) isCardinalIn_aleph2In
    aleph1In_mem_aleph2In
  obtain ⟨c, hc, ⟨h0, -⟩, α, hα, he⟩ := exists_smallName_of_small hS.cc hs hG hw
    (fun _ hx ↦ small_trans h hx) (hasInjectionIn_refl hw) hA
  obtain ⟨β, hβ, hαβ, hf, hbc⟩ := hB.late c hc α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hB.func) hbc
  have hK := generic_upTo hG hβ
  have hm : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hs' := exists_step hG hβ
  rw [(described hT).eval_of_sameStage hb (hC _ hβ hf h0) hβ hK] at hs'
  obtain ⟨H, hH, hsub⟩ := hs'
  obtain ⟨D, hD, hd, hcov⟩ := exists_club hT ht hm (hS.stage hβ hK)
    (hm (entry_mem hb (trans aleph2In_mem hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter)
    H hH
  refine ⟨_, hsub hD, ?_, ?_⟩
  · unfold IsClubIn
    rwa [h1]
  · have hA' : A = ZFSet.sep (fun i ↦
        ∃ p ∈ genericSet (StageReflect.poset (S := S) hβ) (upTo (S := S) β G),
        ZFSet.pair p i ∈ entry b β) (aleph1In M.carrier) := by
      refine ZFSet.ext fun i ↦ ⟨fun hi ↦ ZFSet.mem_sep.mpr ⟨ha hi, ?_⟩, fun hi ↦ ?_⟩
      · obtain ⟨p, hp, hpi⟩ := (he β hβ hαβ i (ha hi)).mp hi
        exact ⟨p, (mem_genericSet hK.subset).mpr hp, hpi⟩
      · obtain ⟨hi, p, hp, hpi⟩ := ZFSet.mem_sep.mp hi
        exact (he β hβ hαβ i hi).mpr ⟨p, (mem_genericSet hK.subset).mp hp, hpi⟩
    rwa [hA']

end Club

end TopologyByExample.Forcing.MarkedTree
