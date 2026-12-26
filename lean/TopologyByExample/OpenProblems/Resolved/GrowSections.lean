/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.GrowBasic
import Mathlib.Tactic

/-!
# Sections of nowhere dense sets of tuples

A version of the Kuratowski-Ulam theorem for sets of tuples of truncated points: some coordinates of
the tuple are fixed, and the set is nowhere dense in the other ones. If one more coordinate is
fixed at a point which avoids countably many closed nowhere dense sets, then the section is still
nowhere dense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CpGrow

/-- The section of `E`, where the coordinates outside `J` are fixed at `v`, is nowhere dense. -/
def NwdJ {k : ℕ} (T : Set Q) (E : Set (Fin k → Q)) (J : Finset (Fin k)) (v : Fin k → Q) : Prop :=
  ∀ O : Fin k → Set Q, (∀ j ∈ J, IsOpen (O j) ∧ (T ∩ O j).Nonempty) →
    ∃ O' : Fin k → Set Q, (∀ j ∈ J, IsOpen (O' j) ∧ O' j ⊆ O j ∧ (T ∩ O' j).Nonempty) ∧
      ∀ u : Fin k → Q, (∀ j ∈ J, u j ∈ T ∩ O' j) → (∀ j ∉ J, u j = v j) → u ∉ E

/-- The points `w` for which the section of `E` at `w` contains a given box. -/
def Bad {k : ℕ} (T : Set Q) (E : Set (Fin k → Q)) (J : Finset (Fin k)) (j₀ : Fin k)
    (v : Fin k → Q) (O : Fin k → Set Q) : Set Q :=
  {w | ∀ u : Fin k → Q, (∀ j ∈ J, j ≠ j₀ → u j ∈ T ∩ O j) → (∀ j ∉ J, u j = v j) →
    update u j₀ w ∈ E}

theorem isClosed_bad {k : ℕ} {T : Set Q} {E : Set (Fin k → Q)} (hE : IsClosed E)
    (J : Finset (Fin k)) (j₀ : Fin k) (v : Fin k → Q) (O : Fin k → Set Q) :
    IsClosed (Bad T E J j₀ v O) := by
  simp only [Bad, ofPred_forall]
  exact isClosed_iInter fun u ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    hE.preimage (continuous_const.update j₀ continuous_id)

theorem nwd_bad {k : ℕ} {T : Set Q} {E : Set (Fin k → Q)} {J : Finset (Fin k)} {j₀ : Fin k}
    {v : Fin k → Q} {O : Fin k → Set Q} (h : NwdJ T E J v) (hj : j₀ ∈ J)
    (hO : ∀ j ∈ J, j ≠ j₀ → IsOpen (O j) ∧ (T ∩ O j).Nonempty) : Nwd T (Bad T E J j₀ v O) := by
  classical
  intro G hG hGT
  obtain ⟨O', h1, h2⟩ := h (update O j₀ G) fun j hjJ ↦ by
    rcases eq_or_ne j j₀ with rfl | hne
    · simpa only [update_self] using ⟨hG, hGT⟩
    · simpa only [update_of_ne hne] using hO j hjJ hne
  have h0 := h1 j₀ hj
  rw [update_self] at h0
  refine ⟨O' j₀, h0.1, h0.2.1, h0.2.2, fun w hw hb ↦ ?_⟩
  choose! x hx using fun j hj ↦ (h1 j hj).2.2
  let u : Fin k → Q := fun j ↦ if j ∈ J then x j else v j
  have hu1 : ∀ j ∈ J, u j = x j := fun j hj ↦ by simp [u, hj]
  have hu2 : ∀ j ∉ J, u j = v j := fun j hj ↦ by simp [u, hj]
  refine h2 (update u j₀ w) (fun j hjJ ↦ ?_) (fun j hjJ ↦ ?_) (hb u (fun j hjJ hne ↦ ?_) hu2)
  · rcases eq_or_ne j j₀ with rfl | hne
    · rwa [update_self]
    · rw [update_of_ne hne, hu1 j hjJ]; exact hx j hjJ
  · rw [update_of_ne (by rintro rfl; exact hjJ hj), hu2 j hjJ]
  · have := (h1 j hjJ).2.1
    rw [update_of_ne hne] at this
    rw [hu1 j hjJ]
    exact ⟨(hx j hjJ).1, this (hx j hjJ).2⟩

/-- If `w` avoids countably many bad sets, then the section at `w` is nowhere dense. -/
theorem nwdJ_erase {k : ℕ} {T : Set Q} {E : Set (Fin k → Q)} {J : Finset (Fin k)} {j₀ : Fin k}
    {v : Fin k → Q} {L : Set Ix} (hL : L.Countable) (hT : ∀ y ∈ T, tr L y = y) (hE : IsClosed E)
    {w : Q} (hw : ∀ n : Fin k → ℕ, (∀ j ∈ J, j ≠ j₀ → (T ∩ basL L (n j)).Nonempty) →
      w ∉ Bad T E J j₀ v fun j ↦ basL L (n j)) : NwdJ T E (J.erase j₀) (update v j₀ w) := by
  classical
  intro O hO
  have : ∀ j, ∃ n, j ∈ J.erase j₀ → (T ∩ basL L n).Nonempty ∧ T ∩ basL L n ⊆ O j := by
    intro j
    by_cases hj : j ∈ J.erase j₀
    · obtain ⟨x, hxT, hx⟩ := (hO j hj).2
      obtain ⟨n, h1, h2⟩ := exists_basL hL (hO j hj).1 (show tr L x ∈ O j by rwa [hT x hxT])
      exact ⟨n, fun _ ↦ ⟨⟨x, hxT, h1⟩, fun y hy ↦ hT y hy.1 ▸ h2 y hy.2⟩⟩
    · exact ⟨0, fun h ↦ absurd h hj⟩
  choose n hn using this
  have h1 := hw n fun j hj hne ↦ (hn j (Finset.mem_erase.2 ⟨hne, hj⟩)).1
  simp only [Bad, mem_ofPred_eq, not_forall] at h1
  obtain ⟨u, hu1, hu2, hu⟩ := h1
  obtain ⟨V, hV, hVs⟩ := isOpen_pi_iff'.1 hE.isOpen_compl _ hu
  refine ⟨fun j ↦ O j ∩ V j, fun j hj ↦ ⟨(hO j hj).1.inter (hV j).1, inter_subset_left, u j, ?_⟩,
    fun u' h1 h2 hE' ↦ hVs (fun j _ ↦ ?_) hE'⟩
  · obtain ⟨hne, hjJ⟩ := Finset.mem_erase.1 hj
    have h3 := (hV j).2
    rw [update_of_ne hne] at h3
    exact ⟨(hu1 j hjJ hne).1, (hn j hj).2 (hu1 j hjJ hne), h3⟩
  · by_cases hj : j ∈ J.erase j₀
    · exact (h1 j hj).2.2
    · have h3 := (hV j).2
      rw [h2 j hj]
      rcases eq_or_ne j j₀ with rfl | hne
      · rw [update_self] at h3 ⊢
        exact h3
      · rw [update_of_ne hne] at h3 ⊢
        rwa [← hu2 j fun h ↦ hj (Finset.mem_erase.2 ⟨hne, h⟩)]

theorem NwdJ.not_mem {k : ℕ} {T : Set Q} {E : Set (Fin k → Q)} {v : Fin k → Q}
    (h : NwdJ T E ∅ v) : v ∉ E := by
  obtain ⟨O', -, h2⟩ := h (fun _ ↦ univ) (by simp)
  exact h2 v (by simp) (by simp)

theorem NwdJ.congr {k : ℕ} {T : Set Q} {E : Set (Fin k → Q)} {J : Finset (Fin k)}
    {v v' : Fin k → Q} (h : NwdJ T E J v) (hv : ∀ j ∉ J, v j = v' j) : NwdJ T E J v' := by
  intro O hO
  obtain ⟨O', h1, h2⟩ := h O hO
  exact ⟨O', h1, fun u hu hu' ↦ h2 u hu fun j hj ↦ (hu' j hj).trans (hv j hj).symm⟩

end TopologyByExample.OpenProblems.Resolved.CpGrow
