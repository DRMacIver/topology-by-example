/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Rows
public import TopologyByExample.Theorems.WeakPPoints.Realization

/-!
# A hereditary family imposing many simultaneous tests

A code records a choice of row and label maps and two finite tables.
The first table indicates which labels are read in a row, and the second
specifies its tag. A single hereditary family on the original label set
enforces all the requirements, uniformly in the choice of row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

namespace Rows

variable {κ : Cardinal.{0}} {I L C : Type}

/-- Two coordinates selecting the codes, followed by the incidence and colour tables. -/
abbrev Code (κ : Cardinal.{0}) (C : Type) :=
  Square κ × Finset (ℕ × ℕ) × Finset (ℕ × C)

/-- The ground for the combined patterns. -/
abbrev Points (κ : Cardinal.{0}) (C : Type) := Ground κ (Code κ C)

theorem mk_code_le (hκ : ℵ₀ ≤ κ) (hc : #C ≤ κ) : #(Code κ C) ≤ κ := by
  have hn := mk_nat.trans_le hκ
  exact mk_pairs_le hκ (mk_square hκ).le (mk_pairs_le hκ (mk_finsets_le hκ
    (mk_pairs_le hκ hn hn)) (mk_finsets_le hκ (mk_pairs_le hκ hn hc)))

theorem mk_points (hκ : ℵ₀ ≤ κ) (hc : #C ≤ κ) : #(Points κ C) = κ := by
  refine (mk_pairs_le hκ (mk_code_le hκ hc) (mk_square hκ).le).antisymm ?_
  obtain ⟨z⟩ := mk_ne_zero_iff.mp ((mk_square hκ).trans_ne (aleph0_pos.trans_le hκ).ne')
  let c : Code κ C := (z, ∅, ∅)
  exact (mk_square hκ).ge.trans (mk_le_of_injective (f := Prod.mk c)
    fun _ _ e ↦ congrArg Prod.snd e)

/-- The hereditary family at a code. Each subpattern visible in one row of
the incidence table must satisfy its colour restriction there. -/
def compatible (H : Hat L C) (g : Index κ → L → ℕ) (s : Code κ C) (p : Finset L) : Prop :=
  ∀ n : ℕ, ∀ q ⊆ p, q.Nonempty → (∀ a ∈ q, (n, g s.1.2 a) ∈ s.2.1) →
    H q ⊆ row s.2.2 n

theorem compatible_empty (H : Hat L C) (g : Index κ → L → ℕ) (s : Code κ C) :
    compatible H g s ∅ := by
  rintro n q h ⟨a, ha⟩
  exact (Finset.notMem_empty a (h ha)).elim

theorem compatible_mono (H : Hat L C) (g : Index κ → L → ℕ) (s : Code κ C)
    (p q : Finset L) (h : p ⊆ q) (hq : compatible H g s q) : compatible H g s p :=
  fun n _ ht ↦ hq n _ (ht.trans h)

/-- Read a code in a particular row. -/
def matrix (f : Index κ → I → ℕ) (g : Index κ → L → ℕ) (A : L → Set (Points κ C)) :
    Matrix I (Points κ C) L C where
  tag i x := row x.1.2.2 (f x.1.1.1 i)
  entry i a := {x ∈ A a | (f x.1.1.1 i, g x.1.1.2 a) ∈ x.1.2.1}

theorem small {H : Hat L C} (f : Index κ → I → ℕ) {g : Index κ → L → ℕ}
    {A : L → Set (Points κ C)} (ha : Realizes κ (compatible H g) A)
    (i : I) (p : Finset L) (hp : p.Nonempty) :
    Below κ {x | (∀ a ∈ p, x ∈ (matrix f g A).entry i a) ∧ ¬H p ⊆ (matrix f g A).tag i x} := by
  apply (ha.few p).mono
  rintro x ⟨hx, hn⟩
  exact ⟨fun a h ↦ (hx a h).1, fun h ↦ hn (h (f x.1.1.1 i) p le_rfl hp fun a h ↦
    (hx a h).2)⟩

end Rows

end TopologyByExample.WeakPPoints
