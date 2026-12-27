/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerStabilityMisses
public import TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.TelgarskyMenger
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A bounded set of continuations in the Menger game

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MengerStability

open CoverGames SatE Cardinals

/-- A history is represented by a legal play with arbitrary future moves. -/
abbrev Run (X : Type) [TopologicalSpace X] :=
  {p : ℕ → Set (Set X) // ∀ n, Legal .point (p n)}

/-- A Menger strategy as a function of plays and inning numbers. -/
abbrev Response (X : Type) := (ℕ → Set (Set X)) → ℕ → Set (Set X)

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
  {κ : Cardinal.{0}} {f : X → Z} {F : Response X}

/-- Extend the current history by a move whose response misses the point. -/
def Avoids (F : Response X) (x : X) (n : ℕ) (p q : Run X) : Prop :=
  (∀ i < n, q.val i = p.val i) ∧ x ∉ ⋃₀ F q.val n

theorem continuations [LindelofSpace X] [T2Space Z]
    (hk : ℵ₀ ≤ κ) (hz : networkWeight Z ≤ κ) (hf : Continuous f)
    (n : ℕ) (p : Run X) (hc : IsCompact (kset F p.val n)) :
    ∃ S : Set (Run X), #S ≤ κ ∧ ∀ x, f x ∉ f '' kset F p.val n →
      ∃ q ∈ S, Avoids F x n p q := by
  let A := {U : Set (Set X) // Legal .point U}
  let V (U : A) := (closure (resp F p.val n U.val))ᶜ
  have hcov : (kset F p.val n)ᶜ ⊆ ⋃ U, V U := by
    intro x hx
    rw [mem_compl_iff, kset, mem_iInter, not_forall] at hx
    exact mem_iUnion.mpr hx
  obtain ⟨S, hs, ht⟩ := misses hk hz hf hc V (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  let g (U : A) : Run X :=
    ⟨extend p.val n U.val, extend_legal (fun i _ ↦ p.property i) U.property⟩
  refine ⟨g '' S, mk_image_le.trans hs, fun x hx ↦ ?_⟩
  obtain ⟨U, hu, hm⟩ := ht x hx
  exact ⟨g U, mem_image_of_mem _ hu, fun i hi ↦ extend_of_lt hi,
    fun h ↦ hm (subset_closure h)⟩

/-- Along coherent histories the diagonal play has the same past at each step. -/
theorem diagonal {x : X} {u : ℕ → Run X} (h : ∀ n, Avoids F x n (u n) (u (n + 1)))
    (n i : ℕ) (hi : i ≤ n) : (u (i + 1)).val i = (u (n + 1)).val i := by
  induction n, hi using Nat.le_induction with
  | base => rfl
  | succ n hi ih => exact ih.trans ((h (n + 1)).1 i (Nat.lt_succ_of_le hi)).symm

end TopologyByExample.MengerStability
