/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fintype.Card
import Mathlib.Tactic

/-!
# The star obstruction for combinatorial n-od covers

In the initial marked star of Hoehn and Maldonado-Garcia, *Combinatorial n-od covers
of graphs*, Lemma 7.4, distinct endpoints have different leg labels. An admissible cover
must send them to distinct neighbors of the image of the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Function
namespace TopologyByExample.OpenProblems.Solutions.IngramStar

/-- The hub and the vertices at successive positive distances along each ray. -/
abbrev Vertex (n : ℕ) := Option (Fin n × ℕ)

/-- Edges of the combinatorial n-od with infinitely subdivided rays. -/
def Adj {n : ℕ} : Vertex n → Vertex n → Prop
  | none, none => False
  | none, some (_, k) | some (_, k), none => k = 0
  | some (i, k), some (j, l) => i = j ∧ (k + 1 = l ∨ l + 1 = k)

/-- Enumerate the neighbors with possible repetitions at vertices of degree two. -/
private def neighbor {n : ℕ} (v : Vertex n) (a : Fin n) : Vertex n :=
  match v with
  | none => some (a, 0)
  | some (j, k) =>
    if a.val = 0 then some (j, k + 1) else
      match k with
      | 0 => none
      | k + 1 => some (j, k)

private theorem exists_neighbor {n : ℕ} (hn : 2 ≤ n) (v w : Vertex n) (hw : Adj v w) :
    ∃ a, neighbor v a = w := by
  cases v with
  | none =>
    cases w with
    | none => exact False.elim hw
    | some w =>
      obtain ⟨i, l⟩ := w
      exact ⟨i, by simpa [neighbor] using (show 0 = l from hw.symm)⟩
  | some v =>
    obtain ⟨j, k⟩ := v
    cases w with
    | none =>
      have hk : k = 0 := hw
      exact ⟨⟨1, by omega⟩, by simp [neighbor, hk]⟩
    | some w =>
      obtain ⟨i, l⟩ := w
      obtain ⟨rfl, h | h⟩ := hw
      · exact ⟨⟨0, by omega⟩, by simp [neighbor, h]⟩
      · exact ⟨⟨1, by omega⟩, by simp [neighbor, ← h]⟩

/-- The differently marked endpoints of an (n + 1)-star cannot all map to distinct neighbors
of the image of its hub in the n-od. This is the initial obstruction in Lemma 7.4. -/
theorem no_star_cover {n : ℕ} (hn : 2 ≤ n) (hub : Vertex n) (ends : Fin (n + 1) → Vertex n)
    (edges : ∀ i, Adj hub (ends i)) : ¬ Injective ends := by
  classical
  intro hinj
  choose slot h using fun i ↦ exists_neighbor hn hub (ends i) (edges i)
  have hi : Injective slot := fun i j he ↦ hinj ((h i).symm.trans ((congrArg _ he).trans (h j)))
  have hcard := Fintype.card_le_of_injective _ hi
  simp at hcard

end TopologyByExample.OpenProblems.Solutions.IngramStar
