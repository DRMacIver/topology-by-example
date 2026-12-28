/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Proposals
public import TopologyByExample.Forcing.Cichon.Category.Read

/-!
# From agreement on total functions to agreement on a partial domain

At each stage use at most one coordinate proposed by the predictor. When
the guessed batch was correct, its selected coordinate is fresh. Giving
each coordinate the first assignment made to it therefore preserves all
such successful guesses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory

open Point

/-- Coordinates used before stage n. -/
def used (g : ℕ → ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | n + 1 => insert (pick (used g n) (unpack Batch (g n))).1 (used g n)

/-- The coordinate and value selected at stage n. -/
def proposal (g : ℕ → ℕ) (n : ℕ) : ℕ × ℕ := pick (used g n) (unpack Batch (g n))

theorem used_succ (g : ℕ → ℕ) (n : ℕ) :
    used g (n + 1) = insert (proposal g n).1 (used g n) := by rw [used, proposal]

theorem used_card (g : ℕ → ℕ) (n : ℕ) : (used g n).card ≤ n := by
  induction n with
  | zero => simp only [used, Finset.card_empty, le_refl]
  | succ n ih =>
    rw [used_succ]
    exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ ih)

theorem proposal_used (g : ℕ → ℕ) {m n : ℕ} (h : m < n) :
    (proposal g m).1 ∈ used g n := by
  have hm : Monotone (used g) := monotone_nat_of_le_succ fun k =>
    by rw [used_succ]; exact Finset.subset_insert _ _
  apply hm (show m + 1 ≤ n from h)
  rw [used_succ]
  exact Finset.mem_insert_self _ _

/-- At each coordinate use its first proposed answer, if any. -/
def route (g : ℕ → ℕ) (k : ℕ) : ℕ :=
  (proposal g (first (fun m => (proposal g m).1 = k))).2

theorem route_at {g : ℕ → ℕ} {n : ℕ} (h : (proposal g n).1 ∉ used g n) :
    route g (proposal g n).1 = (proposal g n).2 := by
  let p (m : ℕ) := (proposal g m).1 = (proposal g n).1
  have hn : p n := rfl
  have he : first p = n := by
    refine le_antisymm (first_le hn) (le_of_not_gt fun hl => ?_)
    have hmem := proposal_used g hl
    exact h ((show (proposal g (first p)).1 = _ from first_spec (p := p) ⟨_, hn⟩) ▸ hmem)
  exact congrArg (fun k => (proposal g k).2) he

theorem successful {r : ℕ → ℕ → Prop} {g : ℕ → ℕ} (hr : ∀ N, ∃ k ≥ N, ∃ v, r k v)
    (hg : Agrees g (request r)) : ∀ N, ∃ k ≥ N, r k (route g k) := by
  intro N
  obtain ⟨n, hn, he⟩ := hg N
  have hready : Ready r n (unpack Batch (g n)) := by
    rw [he, request, unpack_pack]
    exact select_spec (ready_exists hr n)
  have hp : (proposal g n).1 ∉ used g n ∧ n ≤ (proposal g n).1 ∧
      r (proposal g n).1 (proposal g n).2 := pick_correct (used_card g n) hready
  exact ⟨_, hn.trans hp.2.1, by rw [route_at hp.1]; exact hp.2.2⟩

variable {B : Type u} [CompleteBooleanAlgebra B] {g : Point B → ℕ → ℕ}

theorem readable_proposal (h : ∀ n, Readable fun w => g w n) (n : ℕ) :
    Readable (fun w => proposal (g w) n) := by
  have hu (m : ℕ) : Readable (fun w => used (g w) m) := by
    induction m with
    | zero => simp only [used]; exact Readable.const _
    | succ m ih =>
      simp only [used]
      exact ih.map₂ (h m) fun u k => insert (pick u (unpack Batch k)).1 u
  exact (hu n).map₂ (h n) fun u k => pick u (unpack Batch k)

theorem readable_route (h : ∀ n, Readable fun w => g w n) (k : ℕ) :
    Readable (fun w => route (g w) k) := by
  have hi : Readable (fun w => first (fun m => (proposal (g w) m).1 = k)) :=
    Readable.first fun m => (readable_proposal h m).test (fun p => p.1 = k)
  exact hi.bind (fun i w => (proposal (g w) i).2)
    (fun i => (readable_proposal h i).map Prod.snd)

end TopologyByExample.Forcing.BooleanCategory
