/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ArrayIso

/-!
# Paired masters and tag recovery

The label at the common height can be chosen in the first
model argument. Its trace requirements then transfer to
the second model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
variable {h l c d e v w γ L E F : ZFSet.{u}}

open Parts

namespace Kit

variable (B : Kit V)

variable (ht : t ∈ V)

/-- If the deck has an entry, its list space recovers the tag. -/
theorem recover (I : IsoPair V θ K L h) (hl : (B.deck ht).lists ∈ K)
    (hf : apply h (B.deck ht).lists = (B.deck ht).lists)
    (hx : x ∈ (B.deck ht).X) : t ∈ K ∧ apply h t = t := by
  have hn : ∃ a, a ∈ K := ⟨_, hl⟩
  have h' := (B.deck ht).insert_list (B.deck ht).nil_mem hx
    (fun a ha ↦ (ZFSet.notMem_empty a ha).elim)
  obtain ⟨p, hpk, hp, a, ha, _⟩ := pick_bounded I.model₁ hl
    (R := fun p ↦ ∃ a ∈ p, a = a) (by bdef hn)
    ⟨_, h', x, ZFSet.mem_insert _ _, rfl⟩
  have hak := Copies.subset_model I.model₁ hp hpk ha
  have ht' := B.to_tagged ((B.deck ht).entry hp ha)
  obtain ⟨hk, hk'⟩ := B.parts_model I.model₁ ht' hak
  have hp' : apply h p ∈ (B.deck ht).lists := hf ▸ (I.mem_iff hpk hl).mp hp
  have ha' := (B.deck ht).entry hp' ((I.mem_iff hak hpk).mp ha)
  have he := (B.read (B.to_tagged ha')).2
  have he' := (congrArg (apply h) (B.read ht').2).trans (I.map_pair hk hk')
  exact ⟨hk, (ZFSet.pair_inj.mp (he'.symm.trans he)).1⟩

/-- The two tokens obtained from a common label have the requisite
agreement, inclusion of children and action on lower entries. -/
theorem paired (I : IsoPair V θ K L h) (H : B.Aligned K h t)
    (hr : B.Ready K) (hr' : B.Ready L) (hc : B.Crown ht K l m) (hd : B.Crown ht L l n) :
    (B.copies ht).Pair K L h m n := by
  have hm := hc.represents I.model₁ hr
  have hn := hd.represents I.model₂ hr'
  refine ⟨hm, hn, ⟨hc.label.trans hd.label.symm, ?_, ?_⟩, ?_⟩
  · intro a ha
    obtain ⟨hx, hk⟩ := (hc.kids a).mp ha
    obtain ⟨hy, he⟩ := H.tagged I hk hx
    exact ⟨_, (hd.kids _).mpr ⟨hy, I.image hk⟩, hc.height.symm ▸ he⟩
  · intro a ha
    obtain ⟨hx, hk⟩ := (hd.kids a).mp ha
    obtain ⟨x, hxk, hx', he⟩ := H.pull I hk hx
    refine ⟨x, (hc.kids x).mpr ⟨hx', hxk⟩, ?_⟩
    rw [hd.height, ← I.height_eq]
    exact he
  intro a hk ha
  obtain ⟨hy, he⟩ := H.tagged I hk (B.to_tagged ha)
  have he' : (B.copies ht).same ((B.deck ht).ht m) a (apply h a) := by
    rw [hc.height]
    exact he
  exact ⟨((B.copies ht).admit ha hy (hm.height _ hk ha).2
    ((B.deck ht).countable _ hc.token) he').2, he'⟩

/-- Use a single master label in the two token constructions. -/
theorem shared (I : IsoPair V θ K L h) (H : B.Aligned K h t)
    (hr : B.Ready K) (hr' : B.Ready L) (ho : B.Offers K l) :
    ∃ m n, (B.copies ht).Pair K L h m n ∧ B.Crown ht K l m := by
  obtain ⟨m, hm⟩ := B.crown ht I.model₁ H.inside hr ho
  obtain ⟨n, hn⟩ := B.crown ht I.model₂ (H.tag ▸ I.image H.inside) hr' (H.offers I hr' ho)
  exact ⟨m, n, B.paired ht I H hr hr' hm hn, hm⟩

end Kit

end TopologyByExample.Forcing.LevelSelection
