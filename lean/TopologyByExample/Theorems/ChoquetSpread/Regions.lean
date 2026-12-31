/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
import Mathlib.Tactic.TypeStar

/-!
# Splitting countably many open sets

Consider countable families that refine the closures of all nonempty open
sets. If no such family exists in a space of countable spread, then in some
open region every countable family of nonempty open sets can be met by
two disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

/-- Refinement of the closures of the nonempty opens in a fixed region. -/
def Small (O : Set X) : Prop :=
  ∃ D : Set (Set X), D.Countable ∧ (∀ U ∈ D, IsOpen U ∧ U.Nonempty) ∧
    ∀ U : Set X, IsOpen U → U.Nonempty → U ⊆ O → ∃ A ∈ D, A ⊆ closure U

/-- Failure of countable refinement reflects to every subregion of some
nonempty open set. -/
theorem exists_large [CountableSpread X] (h : ¬Small (univ : Set X)) :
    ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧
      ∀ W : Set X, IsOpen W → W.Nonempty → W ⊆ O → ¬Small W := by
  classical
  let F := {U : Set X | IsOpen U ∧ U.Nonempty ∧ Small U}
  obtain ⟨M, ⟨hm, hd⟩, hx⟩ := zorn_subset {M : Set (Set X) | M ⊆ F ∧ M.PairwiseDisjoint id}
    fun c hc ht ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun a ha ↦ (hc ha).1, ?_⟩,
        fun a ha ↦ subset_sUnion_of_mem ha⟩
      intro U hu V hv hne
      obtain ⟨a, ha, hua⟩ := mem_sUnion.mp hu
      obtain ⟨b, hb, hvb⟩ := mem_sUnion.mp hv
      rcases ht.total ha hb with h | h
      · exact (hc hb).2 (h hua) hvb hne
      exact (hc ha).2 hua (h hvb) hne
  have hc := ccc_of_countableSpread M (fun _ hu ↦ ⟨(hm hu).1, (hm hu).2.1⟩) hd
  have : Countable M := hc.to_subtype
  choose D hD ho he using fun W : M ↦ (hm W.property).2.2
  by_contra! hn
  refine h ⟨⋃ W, D W, countable_iUnion hD, ?_, ?_⟩
  · intro U hu
    obtain ⟨W, hw⟩ := mem_iUnion.mp hu
    exact ho _ _ hw
  intro U hu hun _
  have hi : ∃ W ∈ M, (U ∩ W).Nonempty := by
    by_contra hn'
    have hi (A : Set X) (hA : A ∈ M) : ¬ (U ∩ A).Nonempty := fun he ↦ hn' ⟨A, hA, he⟩
    obtain ⟨V, hv, hvn, hs, hh⟩ := hn U hu hun
    have hvm : V ∈ M := by
      apply hx (y := insert V M) ?_ (subset_insert ..) (mem_insert ..)
      refine ⟨insert_subset ⟨hv, hvn, hh⟩ hm, ?_⟩
      intro A ha B hb hab
      rcases mem_insert_iff.mp ha with ea | ha'
      · subst A
        rcases mem_insert_iff.mp hb with eb | hb'
        · exact (hab eb.symm).elim
        exact disjoint_left.mpr fun _ hx hy ↦ hi _ hb' ⟨_, hs hx, hy⟩
      rcases mem_insert_iff.mp hb with eb | hb'
      · subst B
        exact disjoint_left.mpr fun _ hx hy ↦ hi _ ha' ⟨_, hs hy, hx⟩
      exact hd ha' hb' hab
    obtain ⟨x, hx⟩ := hvn
    exact hi _ hvm ⟨_, hs hx, hx⟩
  obtain ⟨W, hw, hi⟩ := hi
  obtain ⟨A, ha, hs⟩ := he ⟨W, hw⟩ _ (hu.inter (hm hw).1) hi inter_subset_right
  exact ⟨A, mem_iUnion.mpr ⟨_, ha⟩, hs.trans (closure_mono inter_subset_left)⟩

/-- Outside the small regions, two disjoint open sets can meet all the
members of any given nonempty countable family at the same time. -/
theorem split {O : Set X} (ho : IsOpen O)
    (h : ∀ W : Set X, IsOpen W → W.Nonempty → W ⊆ O → ¬Small W)
    (D : Set (Set X)) (hd : D.Countable) (hne : D.Nonempty)
    (hw : ∀ A ∈ D, IsOpen A ∧ A.Nonempty ∧ A ⊆ O) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U ⊆ O ∧ V ⊆ O ∧ Disjoint U V ∧
      ∀ A ∈ D, (A ∩ U).Nonempty ∧ (A ∩ V).Nonempty := by
  classical
  let R := {B : Set X | IsOpen B ∧ B ⊆ O ∧ ∀ A ∈ D, (A ∩ B).Nonempty}
  let init : R := ⟨O, ho, Subset.rfl, fun A ha ↦
    (hw _ ha).2.1.mono fun _ hx ↦ ⟨hx, (hw _ ha).2.2 hx⟩⟩
  have step (B : R) (A : D) : ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      U ⊆ A.val ∩ B.val ∧ (B.val \ closure U) ∈ R := by
    have h' := h _ ((hw _ A.property).1.inter B.property.1)
      (B.property.2.2 _ A.property) (inter_subset_right.trans B.property.2.1)
    by_contra! hs
    refine h' ⟨(fun W ↦ W ∩ B.val) '' D, hd.image _, ?_, ?_⟩
    · rintro _ ⟨W, hW, rfl⟩
      exact ⟨(hw _ hW).1.inter B.property.1, B.property.2.2 _ hW⟩
    intro U hu hun hus
    by_contra! hn
    refine hs _ hu hun hus ⟨B.property.1.sdiff isClosed_closure,
      sdiff_subset.trans B.property.2.1, fun W hW ↦ ?_⟩
    obtain ⟨x, hx, hy⟩ := not_subset.mp (hn _ (mem_image_of_mem _ hW))
    exact ⟨x, hx.1, hx.2, hy⟩
  choose U hu hue hus hnext using step
  obtain ⟨t, ht⟩ := hd.exists_eq_range hne
  let T (n : ℕ) : D := ⟨t (n / 2), by rw [ht]; exact mem_range_self _⟩
  let B : ℕ → R := Nat.rec init fun n b ↦ ⟨_, hnext b (T n)⟩
  let W (n : ℕ) := U (B n) (T n)
  have hm : Antitone (fun n ↦ (B n).val) := antitone_nat_of_succ_le fun _ ↦ sdiff_subset
  have hs (n) : W n ⊆ (B n).val := (hus _ _).trans inter_subset_right
  have hdis {m n : ℕ} (h : m < n) : Disjoint (W m) (W n) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    have hh : x ∈ (B (m + 1)).val := hm h (hs n hy)
    exact hh.2 (subset_closure hx)
  refine ⟨⋃ n, W (2 * n), ⋃ n, W (2 * n + 1),
    isOpen_iUnion fun _ ↦ hu _ _, isOpen_iUnion fun _ ↦ hu _ _,
    iUnion_subset fun n ↦ (hs (2 * n)).trans (B (2 * n)).property.2.1,
    iUnion_subset fun n ↦ (hs (2 * n + 1)).trans (B (2 * n + 1)).property.2.1, ?_, ?_⟩
  · refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    rcases lt_or_gt_of_ne (show 2 * i ≠ 2 * j + 1 by omega) with hl | hl
    · exact disjoint_left.mp (hdis hl) hi hj
    exact disjoint_left.mp (hdis hl) hj hi
  intro A ha
  obtain ⟨i, rfl⟩ := show A ∈ range t by rwa [← ht]
  have he : (T (2 * i)).val = t i := congrArg t (show 2 * i / 2 = i by omega)
  have hf : (T (2 * i + 1)).val = t i := congrArg t (show (2 * i + 1) / 2 = i by omega)
  constructor
  · obtain ⟨x, hx⟩ := hue (B (2 * i)) (T (2 * i))
    exact ⟨x, he ▸ (hus _ _ hx).1, mem_iUnion.mpr ⟨i, hx⟩⟩
  obtain ⟨x, hx⟩ := hue (B (2 * i + 1)) (T (2 * i + 1))
  exact ⟨x, hf ▸ (hus _ _ hx).1, mem_iUnion.mpr ⟨i, hx⟩⟩

end TopologyByExample.ChoquetSpread
