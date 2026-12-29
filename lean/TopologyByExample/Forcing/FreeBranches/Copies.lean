/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Unions

/-!
# Copying branches

Two countable systems which differ only by the names of the active
indices have a common extension, provided the renaming fixes any index
active in both systems.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I W p q i j v w x : ZFSet.{u}}

/-- The order and coherence clauses in terms of marks. -/
theorem Coherent.atMarks (hp : Coherent p) (hv : ZFSet.pair i v ∈ p)
    (hw : ZFSet.pair j w ∈ p) :
    (i = j → snd v ∈ snd w → ord v ∈ ord w) ∧
    (snd v = snd w → v = w ∧ ∀ x, ZFSet.pair i x ∈ p → snd x ∈ snd v →
      ZFSet.pair j x ∈ p) := by
  have h := hp _ hv _ hw
  simp only [fst_pair, snd_pair] at h
  exact ⟨h.1, fun e ↦ ⟨(h.2 e).1, fun x hx hl ↦ by
    simpa only [snd_pair] using (h.2 e).2 _ hx fst_pair (by rwa [snd_pair])⟩⟩

theorem coherent_of_marks (hs : p ⊆ records I W)
    (h : ∀ ⦃i v j w⦄, ZFSet.pair i v ∈ p → ZFSet.pair j w ∈ p →
      (i = j → snd v ∈ snd w → ord v ∈ ord w) ∧
      (snd v = snd w → v = w ∧ ∀ x, ZFSet.pair i x ∈ p → snd x ∈ snd v →
        ZFSet.pair j x ∈ p)) : Coherent p := by
  intro a ha b hb
  have e := (parts (hs ha)).2.2.2
  have f := (parts (hs hb)).2.2.2
  have hc := h (e ▸ ha : ZFSet.pair (fst a) (snd a) ∈ p)
    (f ▸ hb : ZFSet.pair (fst b) (snd b) ∈ p)
  refine ⟨hc.1, fun h' ↦ ⟨(hc.2 h').1, fun c hx he ↦ (hc.2 h').2 _ ?_⟩⟩
  rwa [← he, ← (parts (hs hx)).2.2.2]

/-- Every nonempty list in the first system is a copy of one in the second.
Indices in use on both sides have the same list. -/
@[expose] def Copies (I p q : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, Active p i → ∃ j ∈ I, (Active q i → j = i) ∧
    ∀ v, ZFSet.pair i v ∈ p ↔ ZFSet.pair j v ∈ q

theorem active_of_pair (h : ZFSet.pair i v ∈ p) : Active p i := ⟨_, h, fst_pair⟩

theorem Copies.union (h : Copies I q p) : Copies I (p ∪ q) p := by
  intro i hi _
  by_cases hx : Active q i
  · obtain ⟨j, hj, he, hv⟩ := h i hi hx
    refine ⟨j, hj, he, fun v ↦ ?_⟩
    rw [ZFSet.mem_union, hv]
    exact or_iff_right_of_imp fun hm ↦ by rwa [he (active_of_pair hm)]
  exact ⟨i, hi, fun _ ↦ rfl, fun v ↦ by
    rw [ZFSet.mem_union, or_iff_left fun hv ↦ hx (active_of_pair hv)]⟩

theorem Copies.extends (h : Copies I q p) (hs : p ⊆ q) (hq : q ⊆ records I W) :
    Extends I q p := by
  refine ⟨hs, fun i hi ↦ ?_⟩
  by_cases ha : Active q i
  · obtain ⟨j, hj, he, hv⟩ := h i hi ha
    refine ⟨j, hj, he, fun a h₁ h₂ _ ↦ (hv _).mp ?_⟩
    rwa [← h₂, ← (parts (hq h₁)).2.2.2]
  exact ⟨i, hi, fun _ ↦ rfl, fun _ hb he ↦ (ha ⟨_, hb, he⟩).elim⟩

theorem Copies.coherent (h : Copies I q p) (hq : q ⊆ records I W) (hp : Coherent p) :
    Coherent q := by
  apply coherent_of_marks hq
  intro i v j w hv hw
  have hi := (pair_mem_records.mp (hq hv)).1
  have hj := (pair_mem_records.mp (hq hw)).1
  obtain ⟨a, -, -, ha⟩ := h i hi (active_of_pair hv)
  obtain ⟨b, -, -, hb⟩ := h j hj (active_of_pair hw)
  refine ⟨?_, fun e ↦ ?_⟩
  · rintro rfl
    exact (hp.atMarks ((ha _).mp hv) ((ha _).mp hw)).1 rfl
  · obtain ⟨he, hx⟩ := (hp.atMarks ((ha _).mp hv) ((hb _).mp hw)).2 e
    exact ⟨he, fun x h₁ h₂ ↦ (hb _).mpr (hx x ((ha _).mp h₁) h₂)⟩

/-- Amalgamate two copies by putting their lists together. -/
theorem compatible_of_copies {hI : I ∈ V} (hp : p ∈ (prep hI).P) (hq : q ∈ (prep hI).P)
    (h₁ : Copies I q p) (h₂ : Copies I p q) :
    (prep hI).Le (p ∪ q) p ∧ (prep hI).Le (p ∪ q) q := by
  obtain ⟨hm, hs, hc, hh⟩ := mem_prep.mp hp
  obtain ⟨hn, ht, hd, -⟩ := mem_prep.mp hq
  have hu : p ∪ q ⊆ records I (aleph1In V) :=
    fun _ ha ↦ (ZFSet.mem_union.mp ha).elim (fun h ↦ hs h) fun h ↦ ht h
  have hm' : p ∪ q ∈ (prep hI).P := mem_prep.mpr ⟨union_mem hm hn, hu,
    isCountableIn_union hm hn hc hd, h₁.union.coherent hu hh⟩
  have hv : Copies I (p ∪ q) q := by
    rw [show p ∪ q = q ∪ p from ZFSet.ext fun a ↦ by simp only [ZFSet.mem_union, or_comm]]
    exact h₂.union
  exact ⟨prep_le.mpr ⟨hm', hp, h₁.union.extends (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hu⟩,
    prep_le.mpr ⟨hm', hq, hv.extends (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hu⟩⟩

end TopologyByExample.Forcing.FreeBranches
