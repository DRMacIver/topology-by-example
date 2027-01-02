/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Disjoint tests at a prescribed point

All five α-properties can be tested on disjoint matrices. The candidate
can be any convergent set. It need not be countable or lie on the matrix.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {k : Kind} {s : ℕ → Set X}

/-- Disjoint subrows can be taken even when original rows repeat. -/
theorem Rows.split (hs : Rows x s) :
    ∃ t, Rows x t ∧ Pairwise (Disjoint on t) ∧ ∀ i, t i ⊆ s i :=
  splitRows hs

/-- A single disjoint matrix obstructing the indicated property. -/
theorem disjoint_failure (hn : ¬ Space k X) :
    ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ Pairwise (Disjoint on s) ∧
      ∀ A, Converges x A → ¬ Captures s A k := by
  by_cases hk : k = .one
  · subst k
    by_cases hh : Space .half X
    · obtain ⟨x, s, hs, hd, hb, -⟩ := half_not_one hh hn
      refine ⟨x, s, hs, hd, fun A ha hc ↦ ?_⟩
      obtain ⟨i, hi⟩ := (hb A ha).nonempty
      exact hi (hc i)
    obtain ⟨x, s, hs, hd, hb⟩ := failure hh
    exact ⟨x, s, hs, hd rfl, fun A ha hc ↦ hb A ha (all_infinite hc)⟩
  obtain ⟨x, s, hs, hd, hb⟩ := failure hn
  by_cases hh : k = .half
  · exact ⟨x, s, hs, hd hh, hb⟩
  obtain ⟨t, ht, hdis, hsub⟩ := hs.split
  refine ⟨x, t, ht, hdis, fun A ha hc ↦ hb A ha ?_⟩
  have sub (i) : t i ∩ A ⊆ s i ∩ A := inter_subset_inter (hsub i) Subset.rfl
  cases k <;> simp only [Captures] at hc ⊢
  · exact (hk rfl).elim
  · exact (hh rfl).elim
  · exact fun i ↦ (hc i).mono (sub i)
  · exact hc.mono fun i hi ↦ Set.Infinite.mono (sub i) hi
  · exact hc.mono fun i hi ↦ Set.Nonempty.mono (sub i) hi

/-- Any of the five local problems is equivalent to the version with
disjoint inputs and unrestricted convergent outputs. -/
theorem selects_iff_disjoint :
    Selects k x ↔ ∀ s : ℕ → Set X, Rows x s → Pairwise (Disjoint on s) →
      ∃ A, Converges x A ∧ Captures s A k := by
  constructor
  · intro h s hs hd
    obtain ⟨A, -, -, -, ha, hc⟩ := h s hs fun _ ↦ hd
    exact ⟨A, ha, hc⟩
  intro h
  by_contra hn
  obtain ⟨u, a, f, -, -, ho, -, hf, -, hl, he⟩ := point_model_of_failure hn
  let : TopologicalSpace ℕ := u
  obtain ⟨b, t, ht, hd, hb⟩ := @disjoint_failure ℕ u k (mt (he k).mp hn)
  have hab : b = a := by
    by_contra hm
    exact (ht 0).2.1 (((ht 0).2.2 _ ((ho b hm).mem_nhds rfl)).of_sdiff
      (finite_singleton b))
  subst b
  obtain ⟨A, ha, hc⟩ := h (fun i ↦ f '' t i)
    (fun i ↦ ⟨(ht i).1.image f, (ht i).2.1.image hf.injOn, (hl _).mp (ht i).2.2⟩)
    (fun _ _ hij ↦ disjoint_image_of_injective hf (hd hij))
  apply hb (f ⁻¹' A) ((hl _).mpr fun U hu ↦ (ha U hu).subset
    (sdiff_subset_sdiff (image_preimage_subset _ _) Subset.rfl))
  cases k <;> simpa only [Captures, ← image_sdiff_preimage, ← image_inter_preimage,
    finite_image_iff hf.injOn, infinite_image_iff hf.injOn, image_nonempty] using hc

end TopologyByExample.Alpha
