/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionLists
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Simulating a strong Choquet strategy

On a legal play the simulated original moves remain in every earlier
reply. The marked neighbourhoods in the refinement are then cut down
by pulling back the interiors of the replies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

namespace Choquet

/-- An unrestricted strong Choquet strategy. -/
abbrev Strategy (X : Type) := (n : ℕ) → (Fin n → Move X) → Move X → Set X

/-- The data needed to compute one simulated move. -/
abbrev Step (X : Type) (n : ℕ) :=
  (Fin n → Move (CountableDeletion X)) → Move (CountableDeletion X) → Move X

variable {X : Type} [TopologicalSpace X] {n : ℕ}

/-- The part of a finite history seen at round i. -/
def prior {A : Type} (t : Fin n → A) (i : Fin n) (j : Fin i.val) : A :=
  t ⟨j.val, j.isLt.trans i.isLt⟩

/-- After a finite history, avoid the listed exceptions from all its moves. -/
noncomputable def excluded (t : Fin n → Move (CountableDeletion X)) : Set X :=
  ⋃ i, (ordinary (t i)).omitAt n

theorem excluded_finite (t : Fin n → Move (CountableDeletion X)) : (excluded t).Finite :=
  finite_iUnion fun i ↦ (ordinary (t i)).finite n

/-- Extend a simulated history by one marked neighbourhood. -/
noncomputable def step (V : Strategy X) (n : ℕ)
    (pre : ∀ i, i < n → Step X i) : Step X n := fun t p ↦
  let q (i : Fin n) := pre i.val i.isLt (prior t i) (t i)
  (out p.1, ((ordinary p).carrier \ excluded t) ∩
    ⋂ i : Fin n, interior (V i (prior q i) (q i)))

/-- Compute the current simulated move using only the history so far. -/
noncomputable def simulate (V : Strategy X) : ∀ n, Step X n :=
  Nat.lt_wfRel.wf.fix (C := Step X) (step V)

/-- The moves seen by the original strategy during the actual play. -/
noncomputable def play (V : Strategy X) (p : ℕ → Move (CountableDeletion X)) (n : ℕ) :
    Move X := simulate V n (past p n) (p n)

theorem play_eq (V : Strategy X) (p : ℕ → Move (CountableDeletion X)) (n : ℕ) :
    play V p n = (out (p n).1, ((ordinary (p n)).carrier \ excluded (past p n)) ∩
      ⋂ i : Fin n, interior (V i (past (play V p) i) (play V p i))) := by
  exact congrArg (fun s : Step X n ↦ s (past p n) (p n))
    (WellFounded.fix_eq Nat.lt_wfRel.wf (C := Step X) (step V) n)

theorem play_point (V : Strategy X) (p : ℕ → Move (CountableDeletion X)) (n : ℕ) :
    (play V p n).1 = out (p n).1 := by rw [play_eq]

/-- Intersect with the original reply whenever it contains the marked point. -/
noncomputable def refineMove (U : Set X) (p : Move (CountableDeletion X)) :
    Set (CountableDeletion X) := by
  classical
  exact if out p.1 ∈ U then p.2 ∩ out ⁻¹' U else p.2

theorem refineMove_legal (U : Set X) (hu : IsOpen U)
    (p : Move (CountableDeletion X)) (hp : p.2 ∈ 𝓝 p.1) :
    refineMove U p ∈ 𝓝 p.1 ∧ refineMove U p ⊆ p.2 := by
  unfold refineMove
  split
  · rename_i hx
    exact ⟨inter_mem hp ((hu.preimage continuousOut).mem_nhds hx), inter_subset_left⟩
  exact ⟨hp, Subset.rfl⟩

omit [TopologicalSpace X] in
theorem refineMove_subset {U : Set X} {p : Move (CountableDeletion X)}
    (h : out p.1 ∈ U) : refineMove U p ⊆ out ⁻¹' U := by
  unfold refineMove
  rw [ite_eq_left h]
  exact inter_subset_right

/-- The strategy on the refined space. -/
noncomputable def reply (V : Strategy X) : Strategy (CountableDeletion X) := fun n t p ↦
  let q (i : Fin n) := simulate V i.val (prior t i) (t i)
  refineMove (interior (V n q (simulate V n t p))) p

theorem reply_legal (V : Strategy X) (n : ℕ) (t : Fin n → Move (CountableDeletion X))
    (p : Move (CountableDeletion X)) (hp : p.2 ∈ 𝓝 p.1) :
    reply V n t p ∈ 𝓝 p.1 ∧ reply V n t p ⊆ p.2 :=
  refineMove_legal _ isOpen_interior p hp

theorem reply_eq (V : Strategy X) (p : ℕ → Move (CountableDeletion X)) (n : ℕ) :
    reply V n (past p n) (p n) =
      refineMove (interior (V n (past (play V p) n) (play V p n))) (p n) := by
  exact congrArg (fun t ↦ refineMove (interior (V n t (play V p n))) (p n))
    (show (fun i : Fin n ↦ simulate V i (prior (past p n) i) ((past p n) i)) =
      past (play V p) n from funext fun _ ↦ rfl)

end Choquet

end TopologyByExample.CountableDeletion
