/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Markers

/-!
# Membership in sets represented at the current level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Forcing Record

variable {L A : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {a : A → L}
    {v p : List (A → Record L)} {x z : A → Record L} {k : Tag}

theorem mem_meaning_iff {a : L} {k : Tag} {l : List L} {y : ZFSet.{0}}
    (hy : y ∈ lStage (number a)) (hk : k ≠ firstTag) :
    y ∈ meaning f a k l ↔ ∃ w, Chosen (prior f a) k l w ∧
      Realize {z | z ∈ lStage (number a)} (instruction k).2.1
        (envCons y (envOfList (w.map fun t ↦ (f t).value))) := by
  constructor
  · intro hm
    by_cases h : ∃ w, Chosen (prior f a) k l w
    · obtain ⟨w, hw⟩ := h
      rw [meaning_of_chosen hk hw, mem_subsetBy hy] at hm
      exact ⟨w, hw, hm⟩
    rw [meaning_none hk h] at hm
    exact (ZFSet.notMem_empty _ hm).elim
  · rintro ⟨w, hw, h⟩
    rwa [meaning_of_chosen hk hw, mem_subsetBy hy]

theorem read_interpretation (hf : Complete f) (hz : z ∈ v) (hp : p ⊆ v)
    (hd : AtLevel a k p x) :
    Reads (Before f a) v (fun i ↦ ∃ w, Chosen (prior f (a i)) k (x i).args w ∧
      Realize {t | t ∈ lStage (number (a i))} (instruction k).2.1
        (envCons (f (z i)).value (envOfList (w.map fun t ↦ (f t).value)))) := by
  let R (i : A) (w : List (Record L)) := Chosen (prior f (a i)) k (x i).args w ∧
    Realize {t | t ∈ lStage (number (a i))} (instruction k).2.1
      (envCons (f (z i)).value (envOfList (w.map fun t ↦ (f t).value)))
  let n := (instruction k).2.2
  have hr : Reads (Before f a) v (fun i ↦ ∃ w : List (Record L),
      w.length = n ∧ Inside (Iio (mark (a i))) w ∧ R i w) := by
    apply read_exs n (R := R)
    intro B g u w e hw _ hi
    have hc := read_chosen (f := f) (a := a ∘ g) k (e.sub hp) (hd.reindex g).args hw hi
    have hu : z ∘ g :: w ⊆ u := List.cons_subset.mpr ⟨e.mem hz, hw⟩
    exact hc.and ((read_formula hf (instruction k).2.1 hu).congr fun _ ↦ by
      simp [Function.comp_def])
  apply hr.congr
  intro i
  exact ⟨fun ⟨w, _, _, h⟩ ↦ ⟨w, h⟩, fun ⟨w, h, he⟩ ↦ ⟨w, h.1.1, h.1.2.2.1, h, he⟩⟩

theorem Described.lower_mem (h : Described a v x) (hf : Complete f)
    (hz : z ∈ v) (hl : ∀ i, z i < mark (a i)) :
    Reads (Before f a) v (fun i ↦ Staged (z i) ∧ (f (z i)).value ∈ (f (x i)).value) := by
  cases h with
  | earlier hx _ => exact (read_staged hz).and (read_mem_val hz hx)
  | @top k p hp hd =>
    by_cases hk : k = firstTag
    · apply ((read_staged hz).and (read_ordinal_mem (a := a) hf hz)).congr
      intro i
      rw [hd.value hf i, meaning, ite_eq_left hk]
    apply ((read_staged hz).and (read_interpretation hf hz hp hd)).congr
    intro i
    apply and_congr_right
    intro hs
    rw [hd.value hf i, mem_meaning_iff (hf.earlier (hl i) hs) hk]

end TopologyByExample.Approachability
