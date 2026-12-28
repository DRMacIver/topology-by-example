/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Matches
public import TopologyByExample.Forcing.Capture.Iteration.Basic.ReflectQuotient

/-!
# Forcing at a guide in a dense presentation

A tag represents the same condition above every member of the
prefix generic. If all tags represent recognized conditions and
every recognized condition is represented, forcing at this guide
amounts to the existence of a matching witness in the full order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CaptureEvents CapturePatterns Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f k T E t p s : ZFSet.{u}} {J : C.Iter f (insert j j)}

namespace Plan

variable {n ξ : ZFSet.{u}}

/-- A last entry with the given number matches its prescribed coordinate. -/
theorem push_matches (hp : C.Valid j p) (hj : j ∈ C.κ) (hn : n ∈ C.indices)
    (hξ : ξ ∈ aleph1In M.carrier) (hs : ZFSet.pair j n ∈ s) :
    Matches j (insert j j) s (push j p (ZFSet.pair n ξ)) C.indices := by
  intro z hz
  obtain ⟨ha, k, hk, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hk, hkj⟩ := ZFSet.mem_sdiff.mp hk
  obtain rfl := (ZFSet.mem_insert_iff.mp hk).resolve_right hkj
  have he := mem_entries.mpr ⟨hn, hξ⟩
  obtain ⟨η, -, ht⟩ := ((hp.push hj he).guide_iff push_dom).mp ha
  rw [push_apply hp hj he] at ht
  rw [← (ZFSet.pair_inj.mp ht).1]
  exact hs

/-- Complete the last coordinate with the required pattern if it is not already present. -/
theorem Iter.push_matching (I : C.Iter f (insert j j)) (hp : C.Valid (insert j j) p)
    (hs : IsFunction s) (hn : n ∈ C.indices) (hsn : ZFSet.pair j n ∈ s)
    (hm : Matches j (insert j j) s p C.indices) :
    ∃ ξ ∈ aleph1In M.carrier, I.poset.Le (push j (restrict p j) (ZFSet.pair n ξ)) p := by
  by_cases h : j ∈ dom p
  · obtain ⟨m, -, ξ, hξ, hguide, he⟩ := hp.parts h
    have he' := hs.2 j m n (hm.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl j) hguide) hsn
    refine ⟨ξ, hξ, ?_⟩
    rw [← he', ← he, I.push_restrict hp h]
    exact .refl (I.mem_iff.mpr hp)
  have hξ : zfNat 0 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 0)
  have hu := hp.cut I.prev.mem
  exact ⟨_, hξ, (I.push_iff hu (mem_entries.mpr ⟨hn, hξ⟩) hp).mpr
    ⟨.refl (I.prev.mem_iff.mpr hu), fun h' ↦ (h h').elim⟩⟩

end Plan

/-- The conditions represented by the tags at one guide. -/
structure GuideTags (J : C.Iter f (insert j j)) (hg : IsGeneric J.prev.poset G)
    (Q : ForcingPoset (M.extend _ hg).carrier) (π : ZFSet.{u} → ZFSet.{u})
    (k : ZFSet.{u}) (R : ZFSet.{u} → Prop) : Prop where
  /-- Every entry denotes a condition recognized by this guide. -/
  valid : ∀ ξ ∈ aleph1In M.carrier, ∃ p ∈ Q.P, R p ∧
    ∀ u ∈ G, π (push j u (ZFSet.pair k ξ)) = p
  /-- Every recognized condition can be given a tag. -/
  tag : ∀ p ∈ Q.P, R p → ∃ ξ ∈ aleph1In M.carrier,
    ∀ u ∈ G, π (push j u (ZFSet.pair k ξ)) = p

/-- A name covering every recognized condition provides tags over
the entire prefix filter. -/
theorem Plan.LastMap.guideTags {hg : IsGeneric J.prev.poset G}
    {Q : ForcingPoset (M.extend _ hg).carrier} {A : ZFSet.{u}} (B : LastMap J A hg Q)
    {R : ZFSet.{u} → Prop} (hk : k ∈ C.indices)
    (hv : ∀ ξ ∈ aleph1In M.carrier, R (val G (apply A (ZFSet.pair k ξ))))
    (ht : ∀ p ∈ Q.P, R p → ∃ ξ ∈ aleph1In M.carrier, val G (apply A (ZFSet.pair k ξ)) = p) :
    GuideTags J hg Q B.read k R := by
  have eq (ξ) (hξ : ξ ∈ aleph1In M.carrier) (u) (hu : u ∈ G) :
      B.read (push j u (ZFSet.pair k ξ)) = val G (apply A (ZFSet.pair k ξ)) :=
    B.read_push (J.prev.mem_iff.mp (hg.subset hu)) (mem_entries.mpr ⟨hk, hξ⟩)
  refine ⟨fun ξ hξ ↦ ⟨_, B.condition (mem_entries.mpr ⟨hk, hξ⟩), hv _ hξ, eq _ hξ⟩, ?_⟩
  intro p hp hr
  obtain ⟨ξ, hξ, he⟩ := ht p hp hr
  exact ⟨_, hξ, fun _ hu ↦ (eq _ hξ _ hu).trans he⟩

namespace DenseMap

variable {hg : IsGeneric J.prev.poset G} {Q : ForcingPoset (M.extend _ hg).carrier}
  {π : ZFSet.{u} → ZFSet.{u}} {R : ZFSet.{u} → Prop} (d : DenseMap (J.quotient J.prev hg) Q π)

/-- A tag for a condition forcing a pulled event gives a matching witness. -/
theorem match_of_tag (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code J.poset T E)
    (hπ : ∃ ξ ∈ aleph1In M.carrier, ∀ u ∈ G, π (push j u (ZFSet.pair k ξ)) = p)
    (hf : CaptureEvents.Forces Q (d.pull T E) p t) :
    ∃ q ∈ J.poset.P, restrict q j ∈ G ∧ Matches j (insert j j) s q C.indices ∧
      CaptureEvents.Forces J.poset E q t := by
  obtain ⟨ξ, hξ, hπ⟩ := hπ
  have hent : ZFSet.pair k ξ ∈ entries M.carrier wide := mem_entries.mpr ⟨hk, hξ⟩
  obtain ⟨u, hu, hf'⟩ := (J.forces_push hg d hent hπ hT ht he).mp hf
  have hu' := J.prev.mem_iff.mp (hg.subset hu)
  exact ⟨_, J.mem_iff.mpr (hu'.push J.last_mem hent), by rwa [push_cut hu'],
    push_matches hu' J.last_mem hk hξ hsk, hf'⟩

/-- The recognized conditions give exactly the matching witnesses. -/
theorem value_iff (h : GuideTags J hg Q π k R) (hs : IsFunction s)
    (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code J.poset T E) :
    (∃ p ∈ Q.P, R p ∧ CaptureEvents.Forces Q (d.pull T E) p t) ↔
    ∃ q ∈ J.poset.P, restrict q j ∈ G ∧ Matches j (insert j j) s q C.indices ∧
      CaptureEvents.Forces J.poset E q t := by
  constructor
  · rintro ⟨p, hp, hr, hf⟩
    exact d.match_of_tag hk hsk hT ht he (h.tag _ hp hr) hf
  rintro ⟨q, hq, hu, hm, hf⟩
  obtain ⟨ξ, hξ, hl⟩ := J.push_matching (J.mem_iff.mp hq) hs hk hsk hm
  obtain ⟨p, hp, hr, hπ⟩ := h.valid _ hξ
  exact ⟨_, hp, hr, (J.forces_push hg d (mem_entries.mpr ⟨hk, hξ⟩) hπ hT ht he).mpr
    ⟨_, hu, hf.mono hl⟩⟩

end DenseMap

end TopologyByExample.Forcing.CaptureIteration
