/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.PiBases

/-!
# A countable π-base for the countable star

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CWStar

/-- The countably many open spokes carry a π-base for the entire star. -/
theorem countablePiWeight {ι : Type*} [Countable ι] [Nonempty ι] :
    CountablePiWeight (CWStar ι) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := I)).out
  let D := {s : Set I | 0 ∉ s}
  let F (i : ι) (b : Set I) := retract i ⁻¹' b
  refine ⟨_, ⟨?_, ?_⟩, countable_iUnion (fun i : ι ↦
    (hn.mono (inter_subset_left (t := D))).image (F i))⟩
  · intro U hU
    obtain ⟨i, b, ⟨h, _⟩, rfl⟩ := mem_iUnion.mp hU
    obtain ⟨t, ht⟩ := (hb b h).2
    exact ⟨(hb b h).1.preimage (continuous_retract i),
      spoke i t, by simpa [F, retract_spoke_self] using ht⟩
  intro U hu hne
  have h : ∃ i : ι, (spoke i ⁻¹' U).Nonempty := by
    obtain ⟨x, hx⟩ := hne
    cases x with
    | center =>
      obtain ⟨i⟩ := ‹Nonempty ι›
      exact ⟨i, 0, by simpa [spoke_zero] using hx⟩
    | pt i r =>
      exact ⟨i, ⟨r.val, r.property.1.le, r.property.2⟩, by
        simpa [spoke, r.property.1.ne'] using hx⟩
  obtain ⟨i, hi⟩ := h
  have ho := hu.preimage (continuous_spoke i)
  have hd : (spoke i ⁻¹' U ∩ ({0} : Set I)ᶜ).Nonempty := by
    by_contra h
    have he : spoke i ⁻¹' U ⊆ ({0} : Set I) := fun t ht ↦ by
      by_contra ht'
      exact h ⟨t, ht, ht'⟩
    obtain ⟨t, ht⟩ := hi
    have e : t = 0 := he ht
    rw [subset_antisymm he (singleton_subset_iff.mpr (e ▸ ht))] at ho
    have hall := (show IsClopen ({0} : Set I) from ⟨isClosed_singleton, ho⟩).eq_univ
      (singleton_nonempty 0)
    exact one_ne_zero (show (1 : I) ∈ ({0} : Set I) by rw [hall]; trivial)
  obtain ⟨b, hbb, hs⟩ := hr _ (ho.inter isClosed_singleton.isOpen_compl) hd
  have hz : 0 ∉ b := fun h ↦ (hs h).2 rfl
  refine ⟨F i b, mem_iUnion.mpr ⟨i, b, ⟨hbb, hz⟩, rfl⟩, ?_⟩
  intro x hx
  have hm := (hs (show retract i x ∈ b from hx)).1
  change spoke i (retract i x) ∈ U at hm
  cases x with
  | center => exact (hz hx).elim
  | pt j r =>
    by_cases e : j = i
    · subst j
      simpa [retract, spoke, r.property.1.ne'] using hm
    · exact (hz (by simpa [F, retract, e] using hx)).elim

end TopologyByExample.CWStar
