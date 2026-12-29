/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Uniform
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Watch

/-!
# Placing a new mark

At the common avoidance height choose an unmarked node from the
promise watching the target. Each promise still has room since it
can now be asked to avoid this one extra node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A F H T U Z : ZFSet.{u}} {a c d e h p q s u x α β : ZFSet.{u}}

/-- Avoiding one node at the common height leaves a free tuple. -/
theorem Loose.insert (h : Loose P T Z a α) (hz : Promise P A Z)
    (hx : x ∈ T) (hl : dom x = α) : Room P Z (insert (ZFSet.pair T x) a) α := by
  intro p hp
  obtain ⟨q, hq, hqp, s, hs, hs', ha, he⟩ := h _ hx _ hp
  refine ⟨_, hq, hqp, _, hs, hs', fun c hc e hm hec ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
  · have e := hec.eq ((mem_fins.mp hs).1 hc) (lev_pair.mpr hl) ((hz.height hs') _ hc).le
    exact he (e.symm ▸ hc)
  exact ha c hc e hm hec

/-- A watched target has a free node of the prescribed height. -/
theorem free_node (hz : Promise P A Z) (hw : WatchesTree P Z (ZFSet.pair T ∅))
    (h : Room P Z a α) :
    ∃ x ∈ T, dom x = α ∧ ∀ e ∈ a, ¬ NodeLe e (ZFSet.pair T x) := by
  obtain ⟨p, hp, -, s, hs, hs', ha⟩ := h _ P.one_mem_P
  obtain ⟨d, hd, htd⟩ := hw p hp _ (hz.parts hs').2.1 s hs hs'
  obtain ⟨U, -, x, hx, rfl⟩ := mem_nodes.mp ((mem_fins.mp hs).1 hd)
  obtain rfl := sameTree_pair.mp htd
  exact ⟨x, hx, lev_pair.mp ((hz.height hs') _ hd), ha _ hd⟩

/-- The marked antichain can be extended by a free node at the common
avoidance height. -/
theorem Condition.insert (h : Condition P A a F) (hα : α ∈ aleph1In V)
    (hb : Bound a α) (hr : ∀ Z ∈ F, Room P Z (insert d a) α) (hw : ∃ Z ∈ F, WatchesTree P Z d)
    (hd : d ∈ TreePoset.nodes V) (ht : Within A {d}) (hl : Lev d α) (hf : ∀ e ∈ a, ¬ NodeLe e d) :
    Condition P A (insert d a) F := by
  have hv := trans (nodes_mem (V := V)) hd
  refine ⟨⟨fun c hc ↦ ?_, fun c hc e he hce ↦ ?_, fun c hc ↦ ?_,
    α, hα, fun c hc ↦ ?_, hr⟩,
    insert_mem hv h.marks, fun c hc ↦ ?_, isCountableIn_insert hv h.marks h.small,
    h.family, h.promises, h.countable⟩
  · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    exacts [ht _ (ZFSet.mem_singleton.mpr rfl), h.within _ hc]
  · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc' <;>
      rcases ZFSet.mem_insert_iff.mp he with rfl | he'
    · rfl
    · exact hce.eq (h.nodes he') hl (hb _ he')
    · exact (hf _ hc' hce).elim
    exact h.apart _ hc' _ he' hce
  · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    exacts [hw, h.watches _ hc]
  · rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
    exacts [hl.le, hb _ hc]
  rcases ZFSet.mem_insert_iff.mp hc with rfl | hc
  exacts [hd, h.nodes hc]

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- It is dense to place a mark above any given bound on a tree that
acquires no cofinal branch in the pattern extension. -/
theorem mark (ha : A ∈ M.carrier) (hc : HasCCC M.carrier P) (hp : p ∈ (poset P ha).P)
    (ht : T ∈ A) (hs : T ∈ trees M.carrier) (hn : StaysBranchless P T)
    (hβ : β ∈ aleph1In M.carrier) :
    ∃ q, (poset P ha).Le q p ∧
      ∃ a F x, q = pack P A a F ∧ ZFSet.pair T x ∈ a ∧ β ⊆ dom x := by
  obtain ⟨a, F, rfl⟩ := unpack hp
  have h := (pack_mem ha).mp hp
  obtain ⟨H, hfh, h', Z, hz, hw⟩ := h.watch hs ht
  obtain ⟨α, hα, hβα, hb, hr⟩ := h'.loose hc hs hn hβ
  have hz' : Room P Z a α := by
    intro p hp
    obtain ⟨q, hq, hqp, s, hs, hs', hf, -⟩ :=
      hr _ hz _ (empty_mem_souslinTree (mem_trees.mp hs).2) _ hp
    exact ⟨_, hq, hqp, _, hs, hs', hf⟩
  obtain ⟨x, hx, hdx, hf⟩ := free_node (h'.promise hz) hw hz'
  have hT : Within A {ZFSet.pair T x} := fun c hc ↦ ⟨_, ht, _, hx, ZFSet.mem_singleton.mp hc⟩
  have hh := h'.insert hα hb (fun Y hy ↦ (hr _ hy).insert (h'.promise hy) hx hdx)
    ⟨_, hz, hw.change⟩ (pair_mem_nodes.mpr ⟨hs, hx⟩) hT (lev_pair.mpr hdx) hf
  exact ⟨_, pack_le.mpr ⟨hh, h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, hfh⟩,
    _, _, x, rfl, ZFSet.mem_insert _ _, hdx.symm ▸ hβα⟩

end TopologyByExample.Forcing.CaptureMarks
