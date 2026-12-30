/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Selecting one entry from each row of an uncountable array

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {I : Type u} [LinearOrder I] [WellFoundedLT I] {X : Type*}

/-- At each stage, avoid countably many forbidden values per earlier
stage. The size of a strict initial segment is all that matters. -/
theorem avoid (hu : ℵ₀ < #I) (ho : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop))
    (A : I → I → I → Set I) (hc : ∀ i j k, (A i j k).Countable) :
    ∃ f : I → I, ∀ i k, i < k → f k ∉ A i (f i) k := by
  classical
  have step (k : I) (g : ∀ i, i < k → I) : ∃ y, ∀ i (hi : i < k), y ∉ A i (g i hi) k := by
    let B := fun i : Iio k ↦ A i (g i i.property) k
    have hs : (⨆ i, #(B i)) ≤ ℵ₀ :=
      ciSup_le' fun i ↦ mk_le_aleph0_iff.mpr (hc _ _ _).to_subtype
    have hb := (mk_iUnion_le B).trans_lt (Cardinal.mul_lt_of_lt hu.le
      (mk_Iio_lt k ho) (hs.trans_lt hu))
    obtain ⟨y, hy⟩ := (ne_univ_iff_exists_notMem _).mp (show (⋃ i, B i) ≠ univ from
      fun he ↦ by rw [he, mk_univ] at hb; exact lt_irrefl _ hb)
    exact ⟨y, fun i hi h ↦ hy (mem_iUnion.mpr ⟨⟨i, hi⟩, h⟩)⟩
  choose next hnext using step
  let f := wellFounded_lt.fix next
  refine ⟨f, fun i k hik ↦ ?_⟩
  have he : f k = next k (fun j _ ↦ f j) := wellFounded_lt.fix_eq _ _
  rw [he]
  exact hnext k (fun j _ ↦ f j) i hik

/-- If each member of a point-countable family meets each row in at
most one entry, there is a transversal meeting every member in at most
one entry. -/
theorem transversal (hu : ℵ₀ < #I) (ho : (#I).ord = Ordinal.type ((· < ·) : I → I → Prop))
    (x : I → I → X) (V : Set (Set X)) (hc : ∀ z, {U ∈ V | z ∈ U}.Countable)
    (ht : ∀ U ∈ V, ∀ i, {j | x i j ∈ U}.Subsingleton) :
    ∃ f : I → I, ∀ U ∈ V, {i | x i (f i) ∈ U}.Subsingleton := by
  let A := fun i j k ↦ ⋃ U ∈ {U ∈ V | x i j ∈ U}, {z | x k z ∈ U}
  have ha (i j k) : (A i j k).Countable :=
    (hc _).biUnion fun U h ↦ (ht _ h.1 _).countable
  obtain ⟨f, hf⟩ := avoid hu ho A ha
  refine ⟨f, fun U h i hi k hk ↦ ?_⟩
  rcases lt_trichotomy i k with hl | he | hl
  · exact (hf i k hl (mem_iUnion₂.mpr ⟨U, ⟨h, hi⟩, hk⟩)).elim
  · exact he
  · exact (hf k i hl (mem_iUnion₂.mpr ⟨U, ⟨h, hk⟩, hi⟩)).elim

end TopologyByExample.ExtremalExtent
