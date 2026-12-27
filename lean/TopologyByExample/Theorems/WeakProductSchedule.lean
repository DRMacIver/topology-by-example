/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductBasic
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames

/-!
# Starting finitely many coordinate games on each round

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {A B I : Type}

/-- A countable set can be approached by finite sets. -/
theorem schedule {S : A → Set I} (h : ∀ x, (S x).Countable) :
    ∃ T : A → ℕ → Set I, (∀ x n, (T x n).Finite) ∧
      ∀ x i, i ∈ S x → ∀ᶠ n in atTop, i ∈ T x n := by
  have : ∀ x, Countable ↥(S x) := fun x ↦ (h x).to_subtype
  choose e he using fun x ↦ Countable.exists_injective_nat (S x)
  exact ⟨fun x n ↦ Subtype.val '' (e x ⁻¹' Iic n),
    fun x n ↦ ((finite_Iic n).preimage (he x).injOn).image _,
    fun x i hi ↦ (eventually_ge_atTop (e x ⟨i, hi⟩)).mono fun _ hn ↦ ⟨⟨i, hi⟩, hn, rfl⟩⟩

/-- A start time and a current round number summing to n. -/
abbrev Clock (n : ℕ) := {p : Fin (n + 1) × Fin (n + 1) // p.2.val + p.1.val = n}

variable (T : A → ℕ → Set I)
variable (Q : I → (n : ℕ) → (Fin n → A) → Set B)

/-- Coordinate games started after the given finite history. -/
def starts (k : ℕ) (s : Fin k → A) := ⋃ j, T (s j) k

/-- Intersect all moves of games started so far, each run on its own tail. -/
def move (n : ℕ) (t : Fin n → A) : Set B :=
  ⋂ p : Clock n, ⋂ i ∈ starts T p.val.1 (fun j ↦ t ⟨j, by omega⟩),
    Q i p.val.2 (fun j ↦ t ⟨j.val + p.val.1.val, by have := p.property; omega⟩)

theorem move_mem (h : ∀ x n, (T x n).Finite)
    {F : Filter B} (hq : ∀ i n t, Q i n t ∈ F) (n : ℕ) (t : Fin n → A) :
    move T Q n t ∈ F :=
  iInter_mem.mpr fun _ ↦ (biInter_mem (finite_iUnion fun _ ↦ h _ _)).mpr fun i _ ↦ hq i _ _

/-- A hit in any reply puts a full tail play on the schedule. -/
theorem tail_game {s : ℕ → A} {i : I} {m : ℕ}
    (hi : ∀ᶠ k in atTop, i ∈ T (s m) k) :
    ∃ k : ℕ, ∀ j, move T Q (j + k) (past s (j + k)) ⊆
      Q i j (past (fun a ↦ s (a + k)) j) := by
  obtain ⟨k, hk, hm⟩ := (hi.and (eventually_gt_atTop m)).exists
  refine ⟨k, fun j y hy ↦ ?_⟩
  let p : Clock (j + k) := ⟨(⟨k, by omega⟩, ⟨j, by omega⟩), rfl⟩
  exact mem_iInter₂.mp (mem_iInter.mp hy p) i (mem_iUnion.mpr ⟨⟨m, hm⟩, hk⟩)

end Games

end TopologyByExample.WeakProduct
