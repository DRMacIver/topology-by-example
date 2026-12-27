/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPTree
public import TopologyByExample.Spaces.NarrowPSplit
import all TopologyByExample.Theorems.PointGames

/-!
# A binary tree of games separating the branch images

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {X G : Type} [TopologicalSpace X] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [T2Space G]

/-- All splits are at marked neighbourhoods in the chosen subset. The branch
points themselves need not lie in that subset. -/
theorem separated_plays [h : StronglyChoquetSpace X] {e : X → G}
    (hc : Continuous e) {s : Set X} (hs : s.Nonempty)
    (hn : ∀ x ∈ s, ∀ V ∈ 𝓝 x, ¬V ∩ s ⊆ e ⁻¹' {e x}) :
    ∃ (f : Choices (X × Set X)) (U : (n : ℕ) → (Fin n → X × Set X) → Set G)
      (x : (ℕ → Bool) → X),
      (∀ n t, IsOpen (U n t) ∧ (1 : G) ∈ U n t) ∧
      ∀ c d, c ≠ d → ∃ n, (e (x c))⁻¹ * e (x d) ∉ U n (past (play f c) n) := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let B (n : ℕ) (t : Fin n → X × Set X) : Set X :=
    match n with
    | 0 => univ
    | n + 1 => if (t (Fin.last n)).2 ∈ 𝓝 (t (Fin.last n)).1 ∧ (t (Fin.last n)).1 ∈ s
        then V n (t ∘ Fin.castSucc) (t (Fin.last n)) else univ
  have hb (n : ℕ) (t : Fin n → X × Set X) : ∃ x ∈ s, B n t ∈ 𝓝 x := by
    obtain ⟨x, hx⟩ := hs
    cases n with
    | zero => exact ⟨x, hx, univ_mem⟩
    | succ n =>
      simp only [B]
      split
      · rename_i hp
        exact ⟨_, hp.2, (hv _ _ _ hp.1).1⟩
      exact ⟨x, hx, univ_mem⟩
  choose f U hsplit using fun n t ↦ split_of_map hc hn (hb n t)
  have hm (c : ℕ → Bool) (n : ℕ) :
      (play f c n).2 ∈ 𝓝 (play f c n).1 ∧ (play f c n).1 ∈ s ∧
        (play f c n).2 ⊆ B n (past (play f c) n) := by
    rw [play_eq f c n]
    exact (hsplit n _).1 _
  have hplay (c : ℕ → Bool) : ∃ x, ∀ n, x ∈ (play f c n).2 := by
    apply hw _ (fun n ↦ (hm c n).1)
    intro n
    have hmem := (hm c (n + 1)).2.2
    simp only [B, past, Fin.val_last, (hm c n).1, (hm c n).2.1, and_self, ite_true] at hmem
    exact hmem
  choose x hx using hplay
  refine ⟨f, U, x, fun n t ↦ ⟨(hsplit n t).2.1, (hsplit n t).2.2.1⟩, fun c d hcd ↦ ?_⟩
  obtain ⟨n, he, ht⟩ := first_split f hcd
  have hxc := hx c n
  have hxd := hx d n
  rw [play_eq f c n] at hxc
  rw [play_eq f d n, ← ht] at hxd
  exact ⟨n, (hsplit n _).2.2.2 _ _ he _ hxc _ hxd⟩

end TopologyByExample.NarrowP
