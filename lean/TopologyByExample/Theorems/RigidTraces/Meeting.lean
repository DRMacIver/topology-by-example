/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen
public import Mathlib.Data.Set.Countable
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max

/-!
# Simultaneous clopen refinements of dense open sets

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X I : Type*} [TopologicalSpace X]

/-- In a space with a countable clopen π-base, the dense open sets
can simultaneously be shrunk to clopen sets inside a prescribed open
patch so that any n of the chosen sets still meet there. -/
theorem simultaneous {B : Type*} [Countable B] (b : B → Set X)
    (hb : ∀ i, IsClopen (b i) ∧ (b i).Nonempty)
    (hr : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ i, b i ⊆ U)
    {W : Set X} (ho : IsOpen W) (hn : W.Nonempty)
    (D : I → Set X) (hd : ∀ i, IsOpen (D i) ∧ Dense (D i)) (n : ℕ) :
    ∃ V : I → Set X, (∀ i, IsClopen (V i) ∧ V i ⊆ W ∩ D i) ∧
      ∀ s : Finset I, s.card ≤ n → ∃ x ∈ W, ∀ i ∈ s, x ∈ V i := by
  classical
  let C (m : Finset B) := ⋃ j ∈ m, b j
  have hC (m : Finset B) : IsClopen (C m) :=
    isClopen_biUnion_finset fun i _ ↦ (hb i).1
  suffices ∃ f : I → Finset B, (∀ i, C (f i) ⊆ W ∩ D i) ∧
      ∀ s : Finset I, s.card ≤ n → ∃ x ∈ W, ∀ i ∈ s, x ∈ C (f i) by
    obtain ⟨f, hf, hm⟩ := this
    exact ⟨C ∘ f, fun i ↦ ⟨hC _, hf i⟩, hm⟩
  obtain ⟨r, hi⟩ := Countable.exists_injective_nat (Finset B)
  let L (m : Finset B) := ((Finset.range (r m + 1)).finite_toSet.preimage hi.injOn).toFinset
  have hL (m j : Finset B) : j ∈ L m ↔ r j ≤ r m := by simp [L, Nat.lt_succ_iff]
  induction n with
  | zero =>
    refine ⟨fun _ ↦ ∅, by simp [C], fun s hs ↦ ?_⟩
    have h : s = ∅ := Finset.card_eq_zero.mp (by omega)
    exact ⟨hn.some, hn.some_mem, by simp [h]⟩
  | succ n ih =>
    obtain ⟨f, hf, hm⟩ := ih
    let H (t : Finset (Finset B)) := W ∩ ⋂ j ∈ t, C j
    have hH (t) : IsOpen (H t) :=
      ho.inter (isClopen_biInter_finset fun j _ ↦ hC j).isOpen
    have pick (i : I) (t : Finset (Finset B)) :
        ∃ j, b j ⊆ W ∩ D i ∧ ((H t).Nonempty → b j ⊆ H t) := by
      by_cases h : (H t).Nonempty
      · obtain ⟨j, hj⟩ := hr _ ((hH t).inter (hd i).1)
          ((hd i).2.inter_open_nonempty _ (hH t) h)
        exact ⟨j, fun _ hx ↦ ⟨(hj hx).1.1, (hj hx).2⟩, fun _ _ hx ↦ (hj hx).1⟩
      obtain ⟨j, hj⟩ := hr _ (ho.inter (hd i).1) ((hd i).2.inter_open_nonempty _ ho hn)
      exact ⟨j, hj, fun h' ↦ (h h').elim⟩
    choose p hp hs using pick
    let g (i : I) := f i ∪ (L (f i)).powerset.image (p i)
    refine ⟨g, ?_, ?_⟩
    · intro i x hx
      obtain ⟨j, hj, hmj⟩ := mem_iUnion₂.mp hx
      rcases Finset.mem_union.mp hj with h | h
      · exact hf i (mem_iUnion₂.mpr ⟨j, h, hmj⟩)
      obtain ⟨t, _, rfl⟩ := Finset.mem_image.mp h
      exact hp i t hmj
    intro s hc
    rcases s.eq_empty_or_nonempty with he | h
    · exact ⟨hn.some, hn.some_mem, by simp [he]⟩
    obtain ⟨i, hi, hmax⟩ := s.exists_max_image (fun j ↦ r (f j)) h
    let t := (s.erase i).image f
    have ht : t ∈ (L (f i)).powerset := by
      refine Finset.mem_powerset.mpr ?_
      intro m hmt
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hmt
      exact (hL _ _).mpr (hmax j (Finset.mem_of_mem_erase hj))
    have hh : (H t).Nonempty := by
      obtain ⟨x, hx, hx'⟩ := hm (s.erase i) (by rw [Finset.card_erase_of_mem hi]; omega)
      refine ⟨x, hx, mem_iInter₂.mpr ?_⟩
      intro m hmt
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hmt
      exact hx' _ hj
    obtain ⟨x, hx⟩ := (hb (p i t)).2
    have hx' := hs i t hh hx
    refine ⟨x, hx'.1, ?_⟩
    intro j hj
    by_cases he : j = i
    · subst j
      exact mem_iUnion₂.mpr ⟨_, Finset.mem_union_right _ (Finset.mem_image_of_mem _ ht), hx⟩
    have hmem : x ∈ C (f j) :=
      mem_iInter₂.mp hx'.2 _ (Finset.mem_image_of_mem _ (Finset.mem_erase.mpr ⟨he, hj⟩))
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hmem
    exact mem_iUnion₂.mpr ⟨a, Finset.mem_union_left _ ha, hxa⟩

end TopologyByExample.RigidTraces
