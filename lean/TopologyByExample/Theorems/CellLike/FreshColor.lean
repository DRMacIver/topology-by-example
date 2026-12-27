/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ShadeMap

/-!
# Adding a final colour

Append a vertex to an increasing list whenever it is larger
than all existing entries. Extend the ordinal maps witnessing
face inclusions by taking final vertex to final vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Shade

variable {n m : ℕ} {P : Type} [PartialOrder P]

theorem strict_snoc {f : Fin n → P} {p : P} (h : StrictMono f) (hp : ∀ i, f i < p) :
    StrictMono (Fin.snoc f p : Fin (n + 1) → P) := by
  intro i j hij
  cases i using Fin.lastCases with
  | last => exact (not_lt.mpr (Fin.le_last j) hij).elim
  | cast i =>
    cases j using Fin.lastCases with
    | last => simpa only [Fin.snoc_castSucc, Fin.snoc_last] using hp i
    | cast j =>
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
      exact h (Fin.castSucc_lt_castSucc_iff.mp hij)

theorem mono_snoc {f : Fin n → P} {p : P} (h : Monotone f) (hp : ∀ i, f i ≤ p) :
    Monotone (Fin.snoc f p : Fin (n + 1) → P) := by
  intro i j hij
  rcases hij.eq_or_lt with rfl | hij
  · exact le_rfl
  cases i using Fin.lastCases with
  | last => exact (not_lt.mpr (Fin.le_last j) hij).elim
  | cast i =>
    cases j using Fin.lastCases with
    | last => simpa only [Fin.snoc_castSucc, Fin.snoc_last] using hp i
    | cast j =>
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
      exact h (Fin.castSucc_le_castSucc_iff.mp hij.le)

/-- Include a list in a list with one extra entry. -/
def initial (n : ℕ) : ⦋n⦌ ⟶ ⦋n + 1⦌ :=
  SimplexCategory.mkHom ⟨Fin.castSucc, fun _ _ h ↦ Fin.castSucc_le_castSucc_iff.mpr h⟩

/-- The monotone extension of an ordinal map preserving the added entry. -/
def extendIndex (f : ⦋n⦌ ⟶ ⦋m⦌) : ⦋n + 1⦌ ⟶ ⦋m + 1⦌ :=
  SimplexCategory.mkHom
    ⟨Fin.snoc (fun i ↦ (f.toOrderHom i).castSucc) (Fin.last _),
      mono_snoc (fun _ _ h ↦ Fin.castSucc_le_castSucc_iff.mpr (f.toOrderHom.monotone h))
        (fun _ ↦ Fin.le_last _)⟩

theorem extendIndex_castSucc (f : ⦋n⦌ ⟶ ⦋m⦌) (i : Fin (n + 1)) :
    (extendIndex f).toOrderHom i.castSucc = (f.toOrderHom i).castSucc :=
  Fin.snoc_castSucc (n := n + 1) (α := fun _ ↦ Fin (m + 2)) (Fin.last _)
    (fun i ↦ (f.toOrderHom i).castSucc) i

theorem extendIndex_last (f : ⦋n⦌ ⟶ ⦋m⦌) :
    (extendIndex f).toOrderHom (Fin.last _) = Fin.last _ :=
  Fin.snoc_last (n := n + 1) (α := fun _ ↦ Fin (m + 2)) (Fin.last _)
    (fun i ↦ (f.toOrderHom i).castSucc)

end Shade

end TopologyByExample.CellLike
