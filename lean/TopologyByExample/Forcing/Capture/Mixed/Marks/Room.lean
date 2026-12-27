/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Promise
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Protecting promises

A condition reserves room for a promise by keeping some finite set
of nodes free at a level above the marks. The choice of those nodes
may depend on the pattern generic. The condition is preserved when
the common level is raised.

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

/-- There are densely many witnesses to a free set at the specified level. -/
def Room (P : ForcingPoset V) (Z a α : ZFSet.{u}) :=
  ∀ p ∈ P.P, ∃ q ∈ P.P, P.Le q p ∧ ∃ s ∈ fins V, Gives Z q α s ∧ Free s a

/-- The promise ensures that some node in the specified tree will remain free. -/
def WatchesTree (P : ForcingPoset V) (Z c : ZFSet.{u}) :=
  ∀ p ∈ P.P, ∀ α ∈ aleph1In V, ∀ t ∈ fins V, Gives Z p α t → ∃ d ∈ t, SameTree c d

/-- The required relation between the marks and the promises. -/
structure Suitable (P : ForcingPoset V) (A a F : ZFSet.{u}) : Prop where
  /-- Only designated trees are marked. -/
  within : Within A a
  /-- Marks on each tree form an antichain. -/
  apart : Apart a
  /-- Every marked tree is watched. -/
  watches : ∀ c ∈ a, ∃ Z ∈ F, WatchesTree P Z c
  /-- Every promise has room at one common height. -/
  room : ∃ α ∈ aleph1In V, Bound a α ∧ ∀ Z ∈ F, Room P Z a α

/-- The promise room requirement is first-order. -/
theorem def_room (P : ForcingPoset V) : Definable3 V (Room P) := by
  have hf := fins_mem (V := V)
  have hp := P.P_mem
  unfold Room Gives
  zfdef [definable_le P, def_at, def_free]

/-- Two labels in the same tree can be compared in the model. -/
theorem def_sameTree : Definable2 V SameTree := (pureDelta0_sameTree 0 1).toDefinablePred

/-- The watch requirement is first-order. -/
theorem def_watches (P : ForcingPoset V) : Definable2 V (WatchesTree P) := by
  have hf := fins_mem (V := V)
  have hp := P.P_mem
  have hw := aleph1In_mem (M := V)
  unfold WatchesTree Gives
  zfdef [def_at, def_sameTree]

/-- The requirements on a pair of countable collections are first-order. -/
theorem def_suitable (P : ForcingPoset V) (ha : A ∈ V) : Definable2 V (Suitable P A) := by
  have hw := aleph1In_mem (M := V)
  have hd : Definable2 V fun a F ↦ Within A a ∧ Apart a ∧
      (∀ c ∈ a, ∃ Z ∈ F, WatchesTree P Z c) ∧
      ∃ α ∈ aleph1In V, Bound a α ∧ ∀ Z ∈ F, Room P Z a α := by
    zfdef [def_within, def_apart, def_watches P, def_bound, def_room P]
  exact hd.of_iff fun _ _ ↦ ⟨fun ⟨ha, hb, hc, hd⟩ ↦ ⟨ha, hb, hc, hd⟩,
    fun h ↦ ⟨h.within, h.apart, h.watches, h.room⟩⟩

/-- At each higher level the promise still has room. -/
theorem Room.raise (h : Room P Z a α) (hz : Promise P A Z)
    (ha : Bound a α) (hb : β ∈ aleph1In V) (hle : α ⊆ β) : Room P Z a β := by
  intro p hp
  obtain ⟨q, hq, hqp, s, hs, hs', hsa⟩ := h p hp
  obtain ⟨-, hα, -⟩ := hz.parts hs'
  obtain ⟨r, hr, hrq, t, ht, ht', hts⟩ := hz.prune _ hq _ hα _ hs hs' _ hb hle
  exact ⟨r, hr, hrq.trans hqp, t, ht, ht', hsa.above ha (hz.height hs') (mem_fins.mp ht).1 hts⟩

/-- Read a free witness at a level in any pattern generic. -/
theorem Room.read (h : Room P Z a α) (hz : Promise P A Z) (ha : a ∈ V)
    (hα : α ∈ aleph1In V) (hg : IsGeneric P G) :
    ∃ s ∈ fins V, ZFSet.pair α s ∈ eval (space V) Z G ∧ Free s a := by
  have hf := fins_mem (V := V)
  have hv := trans (aleph1In_mem (M := V)) hα
  have hd : Definable1 V fun q ↦ ∃ s ∈ fins V, Gives Z q α s ∧ Free s a := by
    zfdef [def_gives hz.mem, def_free]
  obtain ⟨q, hq, ⟨s, hs, hs', hsa⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem hd
    (fun p hp _ ↦ h p hp)
  exact ⟨s, hs, hz.toCode.eval_iff.mpr ⟨_, hq, hs'⟩, hsa⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Free witnesses in every pattern extension give the required density. -/
theorem room_of_read (hz : Promise P A Z)
    (h : ∀ G, IsGeneric P G → ∃ s, ZFSet.pair α s ∈ eval (space M.carrier) Z G ∧ Free s a) :
    Room P Z a α := by
  intro p hp
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp
  obtain ⟨s, hs, hsa⟩ := h _ hg
  obtain ⟨q, hq, hqp, hq'⟩ := hz.meet hg.toIsFilter hpg (hz.toCode.eval_iff.mp hs)
  exact ⟨_, hg.subset hq, hqp, _, (hz.parts hq').2.2, hq', hsa⟩

end TopologyByExample.Forcing.CaptureMarks
