/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialB.LabelledCrossing
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Bases
import Mathlib.Tactic.Lemma

/-!
# Open graphs from labelled crossing

Write an open graph as a countable union of basic rectangles. A separator
for the sets of left and right indices gives an independent set. The labels
let us add the countably many missed vertices to the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.LabelledCrossing

open Set Topology TopologicalSpace Cardinal Function

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X]

private lemma exists_labels (X : Type) [TopologicalSpace X] [SecondCountableTopology X]
    [T0Space X] : ∃ p : X → Set ℕ, Injective p := by
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp (countable_countableBasis X)
  let p := fun x : X ↦ e '' {U : countableBasis X | x ∈ U.val}
  have hp (x : X) (U : countableBasis X) : e U ∈ p x ↔ x ∈ U.val :=
    he.mem_set_image
  refine ⟨p, fun x y h ↦ (isBasis_countableBasis X).eq_iff.mpr fun U hU ↦ ?_⟩
  exact (hp x ⟨U, hU⟩).symm.trans (h ▸ hp y ⟨U, hU⟩)

private lemma exists_codes {V : Set (X × X)} (ho : IsOpen V) :
    ∃ a b : X → Set ℕ, ∀ x y, (x, y) ∈ V ↔ (a x ∩ b y).Nonempty := by
  let R := {r ∈ countableBasis X ×ˢ countableBasis X | r.1 ×ˢ r.2 ⊆ V}
  have hR : R.Countable :=
    ((countable_countableBasis X).prod (countable_countableBasis X)).mono fun _ h ↦ h.1
  obtain ⟨e, he⟩ := Set.countable_iff_exists_injective.mp hR
  refine ⟨fun x ↦ e '' {r : R | x ∈ r.val.1}, fun y ↦ e '' {r : R | y ∈ r.val.2},
    fun x y ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hu, W, hw, hs⟩ := mem_nhds_prod_iff.mp (ho.mem_nhds h)
    obtain ⟨L, hl, hx, hlu⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp hu
    obtain ⟨K, hk, hy, hkw⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp hw
    let r : R := ⟨(L, K), ⟨hl, hk⟩, (Set.prod_mono hlu hkw).trans hs⟩
    exact ⟨e r, ⟨r, hx, rfl⟩, ⟨r, hy, rfl⟩⟩
  · rintro ⟨_, ⟨r, hx, rfl⟩, s, hy, h⟩
    obtain rfl := he h
    exact s.property.2 ⟨hx, hy⟩

/-- The open graph dichotomy with at most ℵ₁ independent pieces. -/
theorem cover_or_clique (h : LabelledCrossing) [T0Space X] {V : Set (X × X)}
    (ho : IsOpen V) (hs : ∀ x y, (x, y) ∈ V → (y, x) ∈ V) (hi : ∀ x, (x, x) ∉ V) :
    (∃ (ι : Type) (_ : #ι ≤ ℵ₁) (C : ι → Set X), (⋃ i, C i) = Set.univ ∧
      ∀ i, ∀ x ∈ C i, ∀ y ∈ C i, (x, y) ∉ V) ∨
    (∃ H : Set X, ¬ H.Countable ∧ ∀ x ∈ H, ∀ y ∈ H, x ≠ y → (x, y) ∈ V) := by
  obtain ⟨p, hp⟩ := exists_labels X
  obtain ⟨a, b, hab⟩ := exists_codes ho
  have hd : ∀ x, Disjoint (a x) (b x) :=
    fun x ↦ disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp
      fun hxy ↦ hi x ((hab x x).mpr hxy))
  let E := fun w : Set ℕ ↦ {x | a x ⊆ w ∧ Disjoint (b x) w}
  let missed := fun W : Set (Set ℕ) ↦ {x | ∀ w ∈ W, x ∉ E w}
  by_cases hc : ∃ W : Set (Set ℕ), #W ≤ ℵ₁ ∧ (missed W).Countable
  · obtain ⟨W, hw, hm⟩ := hc
    let S := W ∪ a '' missed W
    have hS : #S ≤ ℵ₁ := (mk_union_le _ _).trans (Cardinal.add_le_of_le
      (aleph0_le_aleph 1) hw ((mk_le_aleph0_iff.mpr (hm.image _)).trans (aleph0_le_aleph 1)))
    refine Or.inl ⟨S, hS, fun w ↦ E w, eq_univ_of_forall fun x ↦ ?_, ?_⟩
    · by_cases hx : x ∈ missed W
      · exact mem_iUnion.mpr ⟨⟨a x, Or.inr (mem_image_of_mem a hx)⟩, subset_rfl, (hd x).symm⟩
      · simp only [missed, mem_ofPred_eq, not_forall, not_not] at hx
        obtain ⟨w, hw, hx⟩ := hx
        exact mem_iUnion.mpr ⟨⟨w, Or.inl hw⟩, hx⟩
    · intro w x hx y hy hxy
      obtain ⟨n, hn, hn'⟩ := (hab x y).mp hxy
      exact disjoint_left.mp hy.2 hn' (hx.1 hn)
  · have hmiss (W : Set (Set ℕ)) (hw : #W ≤ ℵ₁) : ¬ (missed W).Countable :=
      fun hm ↦ hc ⟨W, hw, hm⟩
    obtain ⟨H, hH, hh⟩ := h p a b hd fun W hw ↦
      ⟨missed W, hmiss W hw, hp.injOn, fun _ hx ↦ hx⟩
    refine Or.inr ⟨H, hH, fun x hx y hy hxy ↦ ?_⟩
    obtain ⟨n, hn | hn⟩ := (hh x hx y hy hxy).2
    · exact (hab x y).mpr ⟨n, hn⟩
    · exact hs y x ((hab y x).mpr ⟨n, hn⟩)

end TopologyByExample.LabelledCrossing
