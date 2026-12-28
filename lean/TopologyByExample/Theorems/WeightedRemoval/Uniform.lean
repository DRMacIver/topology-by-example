/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Labels
public import TopologyByExample.Theorems.WeightedRemoval.Survival

/-!
# Simultaneous preservation of candidates with partially shared labels

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set
open TopologicalSpace Conj5Restoration

variable {X L ι : Type*} [TopologicalSpace X]

/-- Require either that the whole remainder be a candidate or that
it contain a candidate. -/
def Retains (whole : Bool) (Y : Set X) : Prop :=
  if whole then Good Y else Survives Y

variable [PolishSpace X] [BiconnectedSpace X]

/-- Restoring points and deleting finitely many more preserves the
chosen requirement on countable deletions. -/
theorem Retains.restore {whole : Bool} {C B : Set X} (h : Retains whole Cᶜ)
    (hc : C.Countable) (hb : B.Countable) (hf : (B \ C).Finite) : Retains whole Bᶜ := by
  have hsub : Cᶜ \ (B \ C) ⊆ Bᶜ := by grind
  cases whole
  · obtain ⟨K, hk, hg⟩ : Survives Cᶜ := h
    exact (show Survives Bᶜ from
      ⟨_, (sdiff_subset_sdiff_left hk).trans hsub, hg.diff_finite hf⟩)
  · have hg := (show Good Cᶜ from h).diff_finite hf
    obtain ⟨x, _, y, _, hxy⟩ := hg.nontrivial
    let : Nontrivial X := ⟨x, y, hxy⟩
    have hd : Dense (Cᶜ \ (B \ C)) := by
      rw [show Cᶜ \ (B \ C) = (C ∪ B)ᶜ by grind]
      exact Conj5ClosedCoreObstruction.dense_compl_of_countable (hc.union hb)
    exact (show Good Bᶜ from ⟨hb.isGδ_compl, hg.2.1.subset_closure hsub (fun x _ ↦ hd x),
      fun hs ↦ hg.2.2 (hs.mono hsub)⟩)

/-- Both candidate theorems in a common form for a labelled family. -/
theorem Ideal.exists_retains (I : Ideal X) {A : Set X} (ha : A.Countable) (hi : ¬I.small A)
    {whole : Bool} (h : ∀ D ⊆ A, I.small D → Retains whole Dᶜ) :
    ∃ B ⊆ A, ¬I.small B ∧ Retains whole Bᶜ := by
  simp only [compl_eq_univ_sdiff] at h ⊢
  cases whole
  · exact I.exists_survives isOpen_univ.isGδ ha hi h
  · obtain ⟨B, hb, _, hp, hg⟩ := I.exists_good (subset_univ A) hi h
    exact ⟨B, hb, hp, hg⟩

/-- In one space either the absent labels already suffice, or we can
work with the transferred ideal on the points themselves. -/
theorem Labelling.select (f : Labelling L X) (I : Ideal L) {A : Set L}
    (ha : A.Countable) (hi : ¬I.small A) {whole : Bool}
    (h : ∀ D ⊆ A, I.small D → Retains whole (f.marked D)ᶜ) :
    ∃ B ⊆ A, ¬I.small B ∧ Retains whole (f.marked B)ᶜ := by
  by_cases hm : I.small (A \ f.domain)
  · have hp : ¬(f.onPoints I).small (f.marked A) := by
      change ¬I.small (f.labels (f.marked A))
      rw [f.labels_marked]
      simpa using I.positive_sdiff hi hm
    have hh (D : Set X) (hd : D ⊆ f.marked A) (hs : (f.onPoints I).small D) :
        Retains whole Dᶜ := by
      obtain ⟨hl, he⟩ := f.lift hd
      simpa only [he] using h _ hl hs
    obtain ⟨B, hb, hbi, hg⟩ := (f.onPoints I).exists_retains (f.countable ha) hp hh
    obtain ⟨hl, he⟩ := f.lift hb
    exact ⟨_, hl, hbi, by rwa [he]⟩
  · have he : f.marked (A \ f.domain) = f.marked ∅ := by
      rw [marked, marked, preimage_empty]
      congr 1
      exact eq_empty_of_forall_notMem fun x hx ↦ hx.2 x.property
    refine ⟨_, sdiff_subset, hm, ?_⟩
    rw [he]
    exact h _ (empty_subset _) (I.finite finite_empty)

/-- A common positive deletion for a countable family. Each space may
require the whole complement, or only a surviving subcandidate. -/
theorem Ideal.simultaneous_retains (I : Ideal L) [Countable ι] {A : Set L}
    (ha : A.Countable) (hi : ¬I.small A)
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, PolishSpace (Y i)]
    [∀ i, BiconnectedSpace (Y i)] (f : ∀ i, Labelling L (Y i)) (whole : ι → Bool)
    (h : ∀ i, ∀ D ⊆ A, I.small D → Retains (whole i) ((f i).marked D)ᶜ) :
    ∃ B ⊆ A, ¬I.small B ∧ ∀ i, Retains (whole i) ((f i).marked B)ᶜ := by
  obtain ⟨B, hb, _, hp, hg⟩ := I.simultaneous hi
    (fun i D ↦ Retains (whole i) ((f i).marked D)ᶜ)
    (fun i C hc hci ↦ (f i).select I (ha.mono hc) hci fun D hd ↦ h i D (hd.trans hc))
    (fun i C hc B hb hf hg ↦ hg.restore ((f i).countable (ha.mono hc))
      ((f i).countable (ha.mono hb)) ((f i).finite_extra hf))
  exact ⟨B, hb, hp, hg⟩

end TopologyByExample.WeightedRemoval
