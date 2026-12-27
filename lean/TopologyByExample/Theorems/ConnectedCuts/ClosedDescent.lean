/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5ClosedCoreObstruction

/-!
# Closed countable deletions along a decreasing sequence

When all nontrivial connected subsets surviving the deletion at a
stage pass to the next stage, the union of the deletion sets disperses
the complement of the intersection. That union is relatively closed
there because the closed stages contain all later deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Kernels

open Conj5Restoration Conj5ClosedCoreObstruction

variable {X : Type*} [TopologicalSpace X]

/-- A decreasing sequence with controlled closed countable deletions. -/
structure Deletions (C R : ℕ → Set X) : Prop where
  initial : C 0 = univ
  anti : Antitone C
  closed : ∀ n, IsClosed (C n)
  within : ∀ n, R n ⊆ C n
  countable : ∀ n, (R n).Countable
  closed_remove : ∀ n, IsClosed (R n)
  passes : ∀ n E, E ⊆ C n \ R n → IsPreconnected E → E.Nontrivial → E ⊆ C (n + 1)

variable {C R : ℕ → Set X}

theorem Deletions.open_remainder (h : Deletions C R) :
    IsOpen ((⋂ n, C n)ᶜ \ ⋃ n, R n) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨hx, hr⟩
  obtain ⟨n, hn⟩ : ∃ n, x ∉ C n := by
    by_contra! he
    exact hx (mem_iInter.mpr he)
  let A := C n ∪ ⋃ i < n, R i
  have hc : IsClosed A :=
    (h.closed n).union ((finite_lt_nat n).isClosed_biUnion fun i _ ↦ h.closed_remove i)
  refine ⟨Aᶜ, ?_, hc.isOpen_compl, ?_⟩
  · intro z hz
    refine ⟨fun he ↦ hz (.inl (mem_iInter.mp he n)), fun he ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp he
    rcases lt_or_ge i n with he | he
    · exact hz (.inr (mem_iUnion₂.mpr ⟨i, he, hi⟩))
    exact hz (.inl (h.anti he (h.within i hi)))
  rintro (hm | hm)
  · exact hn hm
  obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hm
  exact hr (mem_iUnion.mpr ⟨i, hi⟩)

theorem Deletions.dispersion (h : Deletions C R) :
    IsTotallyDisconnected ((⋂ n, C n)ᶜ \ ⋃ n, R n) := by
  intro E he hc
  by_contra hn
  have hne := not_subsingleton_iff.mp hn
  have hs (n : ℕ) : E ⊆ C n := by
    induction n with
    | zero => rw [h.initial]; exact subset_univ _
    | succ n ih =>
      exact h.passes n E (fun _ hx ↦ ⟨ih hx, fun hr ↦
        (he hx).2 (mem_iUnion.mpr ⟨n, hr⟩)⟩) hc hne
  obtain ⟨x, hx⟩ := hne.nonempty
  exact (he hx).1 (mem_iInter.mpr fun n ↦ hs n hx)

theorem Deletions.closed_core (h : Deletions C R) :
    HasClosedCountableCore (⋂ n, C n)ᶜ := by
  let Y := (⋂ n, C n)ᶜ
  let D := ⋃ n, R n
  refine ⟨Y ∩ D, inter_subset_left, ?_, (countable_iUnion h.countable).mono inter_subset_right,
    totallyDisconnected_mono h.dispersion fun _ hz ↦
      ⟨hz.1, fun hd ↦ hz.2 ⟨hz.1, hd⟩⟩⟩
  have he : (Subtype.val ⁻¹' (Y ∩ D) : Set Y) = (Subtype.val ⁻¹' (Y \ D))ᶜ := by
    ext z
    simp
  rw [he]
  exact (h.open_remainder.preimage continuous_subtypeVal).isClosed_compl

theorem Deletions.empty_limit (h : Deletions C R) (he : (⋂ n, C n) = ∅) :
    ∃ D : Set X, IsClosed D ∧ D.Countable ∧ IsTotallyDisconnected Dᶜ := by
  have ho := h.open_remainder
  have ht := h.dispersion
  rw [he, compl_empty, ← compl_eq_univ_sdiff] at ho ht
  exact ⟨_, isOpen_compl_iff.mp ho, countable_iUnion h.countable, ht⟩

end Kernels

end TopologyByExample.ConnectedCuts
