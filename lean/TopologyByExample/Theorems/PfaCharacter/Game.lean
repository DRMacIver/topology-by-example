/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Responses
public import TopologyByExample.Theorems.PfaCharacter.Merge

/-!
# The game for finite chains of marked points

The distinguished mark carries precisely the data seen along the play. Any cofinal
challenge can be answered by replaying the upper part of a chain in its record.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PfaCharacter

open Set Topology TopologicalSpace OrdinalCombinatorics CompactHausdorff

variable {X : Type} [TopologicalSpace X]

open Position SetTheory Order

variable [CompactSpace X] [T2Space X] [Nonempty X]

/-- Include a region even if the initial chain is empty. -/
def initial (hx : NoSingleton X) (p : Position X) : Record X :=
  insert (pt (hx.label Region.whole (Classical.arbitrary _)).choose) p.parameters

theorem initial_small (hx : NoSingleton X) (p : Position X) :
    (initial hx p).Countable := p.count_parameters.insert _

variable [CountablyTightSpace X]

theorem master (hx : NoSingleton X) (p : Position X) (D : ℕ → Set (Position X))
    (i : OrdinalCombinatorics.OmegaOne) :
    ∃ q ≥ p, ∃ b ∈ q.marks, b.data = total hx (initial hx p) D ∧ i < b.y.index := by
  let A := total hx (initial hx p) D
  let y := (hx.label Region.whole (Classical.arbitrary _)).choose
  have hs : initial hx p ⊆ A := init_sub hx _ D
  have hy : y ∈ labels A := hs (mem_insert _ _)
  have ht : p.parameters ⊆ A := (subset_insert _ _).trans hs
  obtain ⟨E, he, hf⟩ := p.region_under ht (Or.inl (mem_image_of_mem _ hy))
  obtain ⟨b, hb, hbe, hi⟩ := Mark.fresh hx A (total_small hx _ D (initial_small hx p))
    (support_total hx _ D) he i
  have hbefore (m) (hm : m ∈ p.marks) : m.Before b := by
    refine ⟨?_, hbe.trans (hf m hm)⟩
    rw [hb]
    exact fun _ hz ↦ ht (mem_iUnion₂.mpr ⟨m, hm, hz⟩)
  obtain ⟨q, hq, hm⟩ := p.insert_top b hbefore
  exact ⟨q, hq, b, hm, hb, hi⟩

theorem proper (hx : NoSingleton X) : IsProper (Position X) := by
  intro p
  refine ⟨reply hx (initial hx p), reply_small hx _ (initial_small hx p), ?_⟩
  intro D hd
  obtain ⟨q, hq, b, hqb, he, -⟩ := master hx p D (Classical.arbitrary _)
  refine ⟨q, hq, ?_⟩
  intro i r hr
  obtain ⟨t, ht, hrt⟩ := hd i r
  have hb : b ∈ t.marks := hrt.1 (hr.1 hqb)
  have hk := (lower t b).keys_sub.trans (lower_parameters hb)
  rw [he] at hk
  have ho := option_total hk i
  rw [← he] at ho
  obtain ⟨n, hn⟩ := Mark.large_of_chain t b hb _ ho (lower_options ht b)
  obtain ⟨l, hl, hy⟩ := b.read _ (common_open t b) (common_mem t b) ho hn
  obtain ⟨hs, hc⟩ := witness_spec hl
  have hsub := witness_total hk i (l := l) (fun y h ↦ he ▸ (hy y h).1)
  refine ⟨_, ⟨hs, in_reply hsub⟩, Compatible.of_le_left hrt ?_⟩
  rw [← he] at hsub
  exact merge hb hc hsub (fun y h ↦ (hy y h).2)

end TopologyByExample.PfaCharacter
