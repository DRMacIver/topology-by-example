/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveLinearization

/-!
# Lifting directions by triangular elimination

A family of tangents each changing one parameter while fixing all
earlier ones gives a tangent with any prescribed parameter part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {T : Set E} {x v w : E}

theorem Tangent.zero (T : Set E) (x : E) : Tangent T x 0 :=
  fun _ _ _ ↦ map_zero _

theorem Tangent.adjust (hv : Tangent T x v) (hw : Tangent T x w) (c : ℝ) :
    Tangent T x (v + c • w) := by
  intro f ha hh
  rw [map_add, map_smul, hv _ ha hh, hw _ ha hh, smul_zero, add_zero]

variable {n : ℕ}

namespace Parameters

/-- Tangents which can change the given parameter, keeping the earlier ones fixed. -/
def Varies (S : Set (Vec n × Vec n)) (p : Vec n × Vec n) (i : Fin n) : Prop :=
  ∃ v, Tangent S p v ∧ (∀ j < i, v.2 j = 0) ∧ v.2 i ≠ 0

variable {S : Set (Vec n × Vec n)} {p : Vec n × Vec n}

private theorem through (h : ∀ i, Varies S p i) (u : Vec n) (k : ℕ) (hk : k ≤ n) :
    ∃ v, Tangent S p v ∧ ∀ j : Fin n, j.val < k → v.2 j = u j := by
  induction k with
  | zero => exact ⟨0, Tangent.zero _ _, fun j hj ↦ (Nat.not_lt_zero _ hj).elim⟩
  | succ k ih =>
    obtain ⟨v, hv, ht⟩ := ih (Nat.le_of_succ_le hk)
    let i : Fin n := ⟨k, hk⟩
    obtain ⟨w, hw, hz, hn⟩ := h i
    let c := (u i - v.2 i) / w.2 i
    refine ⟨v + c • w, hv.adjust hw c, fun j hj ↦ ?_⟩
    change v.2 j + c * w.2 j = u j
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hj) with h₁ | h₁
    · rw [hz j h₁, ht j h₁, mul_zero, add_zero]
    have he : j = i := Fin.ext h₁
    rw [he]
    dsimp [c]
    rw [div_mul_cancel₀ _ hn]
    ring

theorem lift (h : ∀ i, Varies S p i) (u : Vec n) : ∃ v, Tangent S p (v, u) := by
  obtain ⟨⟨v, w⟩, hv, he⟩ := through h u n le_rfl
  have : w = u := funext fun i ↦ he i i.isLt
  exact ⟨v, this ▸ hv⟩

end Parameters

end TopologyByExample.JonesAdditive
