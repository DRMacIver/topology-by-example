/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionSimulate
import all TopologyByExample.Theorems.PointGames

/-!
# Countable deletions of strongly Choquet spaces

The marked points always survive removal of the finite exception lists.
The simulated play therefore follows a winning strategy, and any point
in its intersection survives the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace Choquet

variable {X : Type} [TopologicalSpace X] {V : Strategy X}
  {p : ℕ → Move (CountableDeletion X)}
  (hp : ∀ n, (p n).2 ∈ 𝓝 (p n).1)
  (hr : ∀ n, (p (n + 1)).2 ⊆ reply V n (past p n) (p n))

include hp hr in
theorem descending : Antitone (fun n ↦ (p n).2) :=
  antitone_nat_of_succ_le fun n ↦ (hr n).trans (reply_legal V _ _ _ (hp n)).2

include hp hr in
theorem avoids (n : ℕ) : out (p n).1 ∉ excluded (past p n) := by
  intro h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact (ordinary (p i)).outside n _ hi (descending hp hr i.isLt.le (mem_of_mem_nhds (hp n)))

include hp hr in
theorem legal [T1Space X]
    (hv : ∀ n t q, q.2 ∈ 𝓝 q.1 → V n t q ∈ 𝓝 q.1 ∧ V n t q ⊆ q.2)
    (n : ℕ) : (play V p n).2 ∈ 𝓝 (play V p n).1 := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    rw [play_eq]
    refine inter_mem (((ordinary (p n)).isOpen.sdiff (excluded_finite _).isClosed).mem_nhds
      ⟨(ordinary (p n)).mem (hp n), avoids hp hr n⟩) ?_
    refine (isOpen_iInter_of_finite fun _ ↦ isOpen_interior).mem_nhds (mem_iInter.mpr ?_)
    intro i
    have hm := mem_interior_iff_mem_nhds.mpr
      (hv i (past (play V p) i) _ (ih i i.isLt)).1
    rw [play_point] at hm
    have h := hr i (descending hp hr i.isLt (mem_of_mem_nhds (hp n)))
    rw [reply_eq] at h
    exact refineMove_subset hm h

theorem nested (V : Strategy X) (p : ℕ → Move (CountableDeletion X)) (n : ℕ) :
    (play V p (n + 1)).2 ⊆ V n (past (play V p) n) (play V p n) := by
  intro x hx
  rw [play_eq] at hx
  exact interior_subset (mem_iInter.mp hx.2 ⟨n, Nat.lt_succ_self _⟩)

theorem survives (V : Strategy X) (p : ℕ → Move (CountableDeletion X))
    (x : X) (hx : ∀ n, x ∈ (play V p n).2) (i : ℕ) : mk x ∈ (p i).2 := by
  by_contra hm
  have hi := hx i
  rw [play_eq] at hi
  obtain ⟨n, hn, he⟩ := ((eventually_gt_atTop i).and
    ((ordinary (p i)).exhaustive x hi.1.1 hm)).exists
  have h := hx n
  rw [play_eq] at h
  exact h.1.2 (mem_iUnion.mpr ⟨⟨i, hn⟩, he⟩)

end Choquet

variable {X : Type} [TopologicalSpace X]

/-- Countable deletions preserve the strong Choquet property on T₁ spaces. -/
theorem strongly_choquet [T1Space X] [h : StronglyChoquetSpace X] :
    StronglyChoquetSpace (CountableDeletion X) := by
  obtain ⟨V, hv, hw⟩ := h.out
  refine ⟨Choquet.reply V, Choquet.reply_legal V, fun p hp hr ↦ ?_⟩
  obtain ⟨x, hx⟩ := hw _ (Choquet.legal hp hr hv) (Choquet.nested V p)
  exact ⟨mk x, Choquet.survives V p x hx⟩

theorem strongly_choquet_complete [IsCompletelyMetrizableSpace X] :
    StronglyChoquetSpace (CountableDeletion X) := by
  have : CechCompleteSpace X := CechCompleteSpace.of_completelyMetrizable
  have : StronglyChoquetSpace X := StronglyChoquetSpace.cech
  exact strongly_choquet

end TopologyByExample.CountableDeletion
