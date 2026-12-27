/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductPointedStrategy
import all TopologyByExample.Theorems.PointGames

/-!
# Recovering limits with small support from the scheduled plays

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]
variable {b : ∀ i, X i} {A : Set (∀ i, X i)}
variable (D : ∀ i, (n : ℕ) → (Fin n → X i) → Set (X i × X i))

/-- The coordinate entourage viewed on the whole subspace. -/
def localMove (i : I) (n : ℕ) (s : Fin n → A) : Set (A × A) :=
  {q | (q.1.val i, q.2.val i) ∈ D i n (fun j ↦ (s j).val i)}

theorem limit_at (hp : ∀ i, Preserves (b i) (D i)) (T : A → ℕ → Set I)
    (hh : ∀ x i, x.val i ≠ b i → ∀ᶠ n in atTop, i ∈ T x n)
    (s : ℕ → A) (z : A)
    (hs : ∀ n, (s n, s (n + 1)) ∈ move T (localMove D) n (past s n))
    (hz : ∀ n, (s n, z) ∈ move T (localMove D) n (past s n)) (i : I) :
    ∃ y, Tendsto (fun n ↦ (s n).val i) atTop (𝓝 y) ∧ (z.val i = b i → y = b i) := by
  by_cases he : ∀ m, (s m).val i = b i
  · exact ⟨b i, tendsto_const_nhds.congr fun n ↦ (he n).symm, fun _ ↦ rfl⟩
  obtain ⟨m, hm⟩ := not_forall.mp he
  obtain ⟨k, hk⟩ := tail_game T (localMove D) (s := s) (m := m) (hh _ i hm)
  let r (n : ℕ) := (s (n + k)).val i
  have hr (n) : (r n, r (n + 1)) ∈ D i n (past r n) := by
    unfold r
    rw [show n + 1 + k = n + k + 1 by omega]
    exact hk n (hs _)
  obtain ⟨y, hy, he⟩ := hp i r hr (z.val i) (fun n ↦ hk n (hz _))
  exact ⟨y, (tendsto_add_atTop_iff_nat k).mp hy, he⟩

end Games

end TopologyByExample.WeakProduct
