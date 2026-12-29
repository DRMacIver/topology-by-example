/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Parts

/-!
# Adding a countable block of fresh entries

Reindex a countable graph of bits along an injection into previously
unused positions. Row and column extensions use different injections
and must separately verify the promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B t D G : ZFSet.{u}} {j : ZFSet.{u} → ZFSet.{u}}

/-- Reindexing the keys in a graph. -/
def move (j : ZFSet.{u} → ZFSet.{u}) (w : ZFSet.{u}) :=
  ZFSet.pair (j (fst w)) (snd w)

theorem move_pair (j : ZFSet.{u} → ZFSet.{u}) (x y : ZFSet.{u}) :
    move j (ZFSet.pair x y) = ZFSet.pair (j x) y := by
  rw [move, fst_pair, snd_pair]

/-- Result of adding the relocated graph to the old graph. -/
def Writes (F G t : ZFSet.{u}) (j : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∀ z, z ∈ G ↔ z ∈ F ∨ ∃ w ∈ t, z = move j w

theorem Writes.sub (h : Writes F G t j) : F ⊆ G :=
  fun _ hz ↦ (h _).mpr (Or.inl hz)

theorem Writes.put (h : Writes F G t j) {w : ZFSet.{u}} (hw : w ∈ t) : move j w ∈ G :=
  (h _).mpr (Or.inr ⟨_, hw, rfl⟩)

theorem Writes.at_key (h : Writes F G t j) (hf : IsFunction t) {x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ G ↔ ZFSet.pair x y ∈ F ∨ ∃ a, ZFSet.pair a y ∈ t ∧ x = j a := by
  rw [h]
  apply or_congr_right
  constructor
  · rintro ⟨w, hw, he⟩
    obtain ⟨a, b, rfl⟩ := hf.1 w hw
    rw [move_pair] at he
    obtain ⟨hj, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨a, hw, hj⟩
  rintro ⟨a, ha, rfl⟩
  exact ⟨_, ha, (move_pair _ _ _).symm⟩

theorem Writes.function (h : Writes F G t j) (hf : IsFunction t) (hF : IsFunction F)
    (hi : ∀ x ∈ dom t, ∀ y ∈ dom t, j x = j y → x = y)
    (ho : ∀ x ∈ dom t, j x ∉ dom F) : IsFunction G := by
  refine ⟨fun z hz ↦ ?_, fun x y y' h₁ h₂ ↦ ?_⟩
  · rcases (h z).mp hz with he | ⟨w, -, rfl⟩
    · exact hF.1 _ he
    exact ⟨_, _, rfl⟩
  rw [h.at_key hf] at h₁ h₂
  rcases h₁ with h₁ | ⟨a, ha, rfl⟩
  · rcases h₂ with h₂ | ⟨a, ha, rfl⟩
    · exact hF.2 _ _ _ h₁ h₂
    exact (ho _ (mem_dom.mpr ⟨_, ha⟩) (mem_dom.mpr ⟨_, h₁⟩)).elim
  rcases h₂ with h₂ | ⟨b, hb, he⟩
  · exact (ho _ (mem_dom.mpr ⟨_, ha⟩) (mem_dom.mpr ⟨_, h₂⟩)).elim
  obtain rfl := hi _ (mem_dom.mpr ⟨_, ha⟩) _ (mem_dom.mpr ⟨_, hb⟩) he
  exact hf.2 _ _ _ ha hb

theorem Good.write (h : Good V Y F B) (hm : t ∈ V) (hc : IsCountableIn V t)
    (hs : t ⊆ ZFSet.prod D (zfNat 2)) (hf : IsFunction t)
    (hd : Definable2 V (fun x y ↦ y = move j x))
    (hj : ∀ x ∈ dom t, j x ∈ ZFSet.prod (aleph1In V) Y)
    (hi : ∀ x ∈ dom t, ∀ y ∈ dom t, j x = j y → x = y)
    (ho : ∀ x ∈ dom t, j x ∉ dom F) (hy : Y ∈ V) :
    ∃ G, Writes F G t j ∧ (Valid (assignments V Y) G B → Good V Y G B) := by
  have hsub (w) (hw : w ∈ t) :
      move j w ∈ ZFSet.prod (ZFSet.prod (aleph1In V) Y) (zfNat 2) := by
    obtain ⟨a, -, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hw)
    rw [move_pair]
    exact ZFSet.pair_mem_prod.mpr ⟨hj _ (mem_dom.mpr ⟨_, hw⟩), hb⟩
  have hmv (w) (hw : w ∈ t) :=
    trans (prod_mem (prod_mem aleph1In_mem hy) two_mem) (hsub w hw)
  obtain ⟨Z, hz, hZ⟩ := replacement_of_definable hd hm fun w hw ↦
    ⟨_, ⟨hmv w hw, rfl⟩, fun _ hb ↦ hb.2⟩
  have hzc : IsCountableIn V Z := by
    refine isCountableIn_of_hasInjectionIn hz hm (hasInjectionIn_of_selector
      (P := fun z w ↦ z = move j w) hz hm ?_ (fun z hw ↦ ((hZ z).mp hw).2)
      (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)) hc
    exact DefinablePred.reindex hd (fun | 0 => 1 | 1 => 0 | n => n)
  have hw : Writes F (F ∪ Z) t j := by
    intro z
    rw [ZFSet.mem_union, hZ]
    exact or_congr Iff.rfl ⟨And.right, fun ⟨w, hw, he⟩ ↦
      ⟨he.symm ▸ hmv _ hw, w, hw, he⟩⟩
  refine ⟨_, hw, fun hv ↦ ⟨union_mem h.fm hz, fun z hz ↦ ?_, hw.function hf h.fn hi ho,
    dom_countable (union_mem h.fm hz) (isCountableIn_union h.fm hz h.countable hzc),
    h.bm, h.bp, h.bc, hv⟩⟩
  rcases (hw z).mp hz with h₁ | ⟨w, h₂, rfl⟩
  · exact h.sub h₁
  exact hsub w h₂

end TopologyByExample.Forcing.FinalRows
