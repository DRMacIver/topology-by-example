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
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- Avoiding one node at the common height leaves a free tuple. -/
theorem Loose.insert (h : Loose P Z a α) (hz : Promise P A Z)
    (hd : d ∈ TreePoset.nodes V) (hl : Lev d α) : Room P Z (insert d a) α := by
  have hE : ({d} : ZFSet.{u}) ∈ fins V := mem_fins.mpr
    ⟨fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hd,
      (Set.finite_singleton d).subset fun _ h ↦ ZFSet.mem_singleton.mp h⟩
  intro p hp
  obtain ⟨q, hq, hqp, s, hs, hs', ha, he⟩ := h _ hE _ hp
  refine ⟨_, hq, hqp, _, hs, hs', fun c hc e hm hec ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hm with rfl | hm
  · exact he c hc (ZFSet.mem_singleton.mpr
      (hec.eq ((mem_fins.mp hs).1 hc) hl ((hz.height hs') _ hc).le).symm)
  exact ha c hc e hm hec

/-- A watched target has a free node of the prescribed height. -/
theorem free_node (hz : Promise P A Z) (hw : WatchesTree P Z (ZFSet.pair T ∅))
    (h : Loose P Z a α) :
    ∃ x ∈ T, dom x = α ∧ ∀ e ∈ a, ¬ NodeLe e (ZFSet.pair T x) := by
  obtain ⟨p, hp, -, s, hs, hs', ha, -⟩ := h _ empty_mem_fins _ P.one_mem_P
  obtain ⟨d, hd, htd⟩ := hw p hp _ (hz.parts hs').2.1 s hs hs'
  obtain ⟨U, -, x, hx, rfl⟩ := mem_nodes.mp ((mem_fins.mp hs).1 hd)
  obtain rfl := sameTree_pair.mp htd
  exact ⟨x, hx, lev_pair.mp ((hz.height hs') _ hd), ha _ hd⟩

/-- The marked antichain can be extended by a free node at the common
avoidance height. -/
theorem Condition.insert (h : Condition P A a F) (hα : α ∈ aleph1In V)
    (hb : Bound a α) (hr : ∀ Z ∈ F, Loose P Z a α) (hw : ∃ Z ∈ F, WatchesTree P Z d)
    (hd : d ∈ TreePoset.nodes V) (ht : Within A {d}) (hl : Lev d α) (hf : ∀ e ∈ a, ¬ NodeLe e d) :
    Condition P A (insert d a) F := by
  have hv := trans (nodes_mem (V := V)) hd
  refine ⟨⟨fun c hc ↦ ?_, fun c hc e he hce ↦ ?_, fun c hc ↦ ?_,
    α, hα, fun c hc ↦ ?_, fun Z hz ↦ (hr _ hz).insert (h.promise hz) hd hl⟩,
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

/-- It is dense to place a mark above any given bound in any target. -/
theorem Sound.mark (hs : Sound P A) (hp : p ∈ (poset P hs.mem).P)
    (ht : T ∈ A) (hβ : β ∈ aleph1In M.carrier) :
    ∃ q, (poset P hs.mem).Le q p ∧
      ∃ a F x, q = pack P A a F ∧ ZFSet.pair T x ∈ a ∧ β ⊆ dom x := by
  obtain ⟨a, F, rfl⟩ := unpack hp
  have h := (pack_mem hs.mem).mp hp
  obtain ⟨H, hfh, h', Z, hz, hw⟩ := h.watch (hs.trees ht) ht
  obtain ⟨α, hα, hβα, hb, hr⟩ := h'.loose hs hβ
  obtain ⟨x, hx, hdx, hf⟩ := free_node (h'.promise hz) hw (hr _ hz)
  have hT : Within A {ZFSet.pair T x} := fun c hc ↦ ⟨_, ht, _, hx, ZFSet.mem_singleton.mp hc⟩
  have hh := h'.insert hα hb hr ⟨_, hz, hw.change⟩ (pair_mem_nodes.mpr ⟨hs.trees ht, hx⟩)
    hT (lev_pair.mpr hdx) hf
  exact ⟨_, pack_le.mpr ⟨hh, h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, hfh⟩,
    _, _, x, rfl, ZFSet.mem_insert _ _, hdx.symm ▸ hβα⟩

end TopologyByExample.Forcing.CaptureMarks
