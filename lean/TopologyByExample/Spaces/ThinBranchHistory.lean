/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchCapture
public import TopologyByExample.Theorems.MengerStabilityTree
import all TopologyByExample.Theorems.TelgarskyMenger

/-!
# Countable sets of continuations along finite prefixes

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open CoverGames MengerStability

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)}

/-- A closed test missing the compact kernel admits a countable menu
of continuations which between them miss each point passing the test. -/
theorem options [LindelofSpace (Space B)] (F : Response (Space B))
    (n : ℕ) (p : Run (Space B)) (t : Node I) :
    ∃ S : Set (Run (Space B)), S.Countable ∧
      (Disjoint (patch B t) (SatE.kset F p.val n) →
        ∀ x ∈ patch B t, ∃ q ∈ S, Avoids F x n p q) := by
  by_cases hd : Disjoint (patch B t) (SatE.kset F p.val n)
  · let A := {U : Set (Set (Space B)) // Legal .point U}
    let V (U : A) := (closure (SatE.resp F p.val n U.val))ᶜ
    have hcov : patch B t ⊆ ⋃ U, V U := by
      intro x hx
      have h := disjoint_left.mp hd hx
      rw [SatE.kset, mem_iInter, not_forall] at h
      exact mem_iUnion.mpr h
    obtain ⟨S, hs, ht⟩ := (closed_patch B t).isLindelof.elim_countable_subcover V
      (fun _ ↦ isClosed_closure.isOpen_compl) hcov
    let g (U : A) : Run (Space B) :=
      ⟨SatE.extend p.val n U.val, SatE.extend_legal (fun i _ ↦ p.property i) U.property⟩
    refine ⟨g '' S, hs.image _, fun _ x hx ↦ ?_⟩
    obtain ⟨U, hu, hm⟩ := mem_iUnion₂.mp (ht hx)
    exact ⟨g U, mem_image_of_mem _ hu, fun i hi ↦ SatE.extend_of_lt hi,
      fun h ↦ hm (subset_closure h)⟩
  exact ⟨∅, countable_empty, fun h ↦ (hd h).elim⟩

variable {D : Type}

/-- Reachable histories on an initial chain, using the current node
for the last choice. -/
def histories (d : D) (G : ℕ → D → Node I → Set D) : ℕ → Node I → Set D
  | 0, _ => {d}
  | n + 1, t => ⋃ u ∈ initial t, ⋃ p ∈ histories d G n u, G n p t

theorem histories_countable {G : ℕ → D → Node I → Set D}
    (h : ∀ n p t, (G n p t).Countable) (d : D) (n : ℕ) (t : Node I) :
    (histories d G n t).Countable := by
  induction n generalizing t with
  | zero => exact countable_singleton _
  | succ n ih =>
    rw [histories]
    exact (initial_finite t).countable.biUnion fun u _ ↦ (ih u).biUnion fun p _ ↦ h _ p _

theorem following {d : D} {G : ℕ → D → Node I → Set D} {x : ℕ → I} {P : ℕ → D → D → Prop}
    (h : ∀ n m p, p ∈ histories d G n (seg x m) →
      ∃ j ≥ m, ∃ q ∈ G n p (seg x j), P n p q) :
    ∃ u : ℕ → D, ∀ n, P n (u n) (u (n + 1)) := by
  let L (n : ℕ) := {p | ∃ m, p ∈ histories d G n (seg x m)}
  have step (n : ℕ) (p : L n) : ∃ q : L (n + 1), P n p.val q.val := by
    obtain ⟨m, hm⟩ := p.property
    obtain ⟨j, hj, q, hq, hp⟩ := h n m p.val hm
    exact ⟨⟨q, j, mem_iUnion₂.mpr ⟨_, longer x hj, mem_iUnion₂.mpr ⟨_, hm, hq⟩⟩⟩, hp⟩
  choose g hg using step
  let u : ∀ n, L n := fun n ↦ Nat.rec (motive := fun n ↦ L n) ⟨d, 0, rfl⟩ g n
  exact ⟨fun n ↦ (u n).val, fun n ↦ hg n (u n)⟩

end TopologyByExample.ThinBranch
