/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Read
public import TopologyByExample.Theorems.GraphApproxWalk

/-!
# Compressing expanded words back to edges

Give all old origins the same tag. An old outer endpoint gets its
uncompressed target vertex as tag. If the hub is unoccupied give it
the origin tag. Each word has just one change of tag, and collisions
after compression retain the precise position of every outer endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ} {G H : Diagram n} {δ : ℝ}

namespace Expansion

variable (D : Expansion G H) (F : H.Cover δ)

/-- Tags of the old vertices. The origin tag has no position. -/
def label (x : G.V) : Option (Vertex n) :=
  (G.colour x).map fun _ ↦ D.image F x

/-- A partial colouring of the target star recording only old vertices
and the hub. Internal visits to an unoccupied hub have the origin tag. -/
structure Paint extends Colouring n (Option (Vertex n)) where
  /-- The tag on an old vertex. -/
  known : ∀ x, tag (D.image F x) = some (D.label F x)
  /-- Interior marks encountered on a traversal have the origin tag. -/
  inside : ∀ e k, 0 < k → k < 2 * n + 2 → ∀ c, tag (D.walk F e k) = some c → c = none

/-- The radial argument ensures that the tags are well defined. -/
theorem paint (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ)) : Nonempty (D.Paint F) := by
  classical
  let t (v : Vertex n) := if h : ∃ x, D.image F x = v then some (D.label F h.choose)
    else if v = none then some none else none
  have root : ∃ c, t none = some c := by
    dsimp only [t]
    split
    · exact ⟨_, rfl⟩
    exact ⟨none, ite_eq_left rfl⟩
  obtain ⟨c, hc⟩ := root
  refine ⟨⟨⟨t, c, hc⟩, ?_, ?_⟩⟩
  · intro x
    have h : ∃ y, D.image F y = D.image F x := ⟨x, rfl⟩
    dsimp only [t]
    rw [dite_eq_left h]
    simp only [label, D.recover F hn hd h.choose_spec, h.choose_spec]
  intro e k hk hk' a ha
  have h : ¬∃ x, D.image F x = D.walk F e k := by
    rintro ⟨x, hx⟩
    exact D.internal F e hk hk' x hx.symm
  dsimp only [t] at ha
  rw [dite_eq_right h] at ha
  split at ha
  · exact (Option.some.inj ha).symm
  contradiction

namespace Paint

variable {D F} (P : D.Paint F)

/-- Vertex assignment after contraction of unmarked portions of the rays. -/
def pos (x : G.V) : Vertex n := P.compress (D.image F x)

private theorem lower (e : G.E) : P.tag (D.image F (G.lo e)) = some none := by
  simp [P.known, label, Diagram.colour, G.lower]

private theorem upper (e : G.E) :
    P.tag (D.image F (G.hi e)) = some (some (D.image F (G.hi e))) := by
  simp [P.known, label, Diagram.colour, G.upper]

/-- A traversal becomes one edge in the compressed star. -/
theorem edge (e : G.E) : Adj (P.pos (G.lo e)) (P.pos (G.hi e)) := by
  apply Colouring.Walk.adjacent _ (P.lower e) (P.upper e) (by simp)
  refine ⟨D.walk F e, 2 * n + 2, D.walk_start F e, D.walk_last F e,
    fun k hk ↦ Or.inr (F.adjacent _ _ (D.step e k hk)), ?_⟩
  intro k l hkl hl a b ha hb hne
  have h₀ : a = none := by
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [D.walk_start, P.lower] at ha
      exact (Option.some.inj ha).symm
    exact P.inside e k hk (by omega) a ha
  refine ⟨h₀, ?_⟩
  rcases hl.eq_or_lt with rfl | hl
  · rw [D.walk_last, P.upper] at hb
    exact (Option.some.inj hb).symm
  exact (hne (h₀.trans (P.inside e l (by omega) hl b hb).symm)).elim

/-- The vertex assignment respects undirected adjacency. -/
theorem adjacent {x y : G.V} (h : G.edge x y) : Adj (P.pos x) (P.pos y) := by
  obtain ⟨e, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ := h
  · exact P.edge e
  exact adj_symm (P.edge e)

/-- Two compressed outer vertices coincide only if their old positions coincide. -/
theorem outer {x y : G.V} (h : P.pos x = P.pos y) (hx : G.colour x ≠ none) :
    D.image F x = D.image F y := by
  have he := P.colour_eq (P.known x) (P.known y) h
  unfold label at he
  cases h₁ : G.colour x with
  | none => exact (hx h₁).elim
  | some i =>
    rw [h₁] at he
    cases h₂ : G.colour y with
    | none => simp [h₂] at he
    | some j => rw [h₂] at he; exact Option.some.inj he

/-- The compressed assignment respects the old colours. -/
theorem colours (hn : 2 ≤ n) (hd : δ ≤ 1 / (n : ℝ)) {x y : G.V}
    (he : P.pos x = P.pos y) : G.colour x = G.colour y := by
  by_cases hx : G.colour x = none
  · by_cases hy : G.colour y = none
    · exact hx.trans hy.symm
    exact D.recover F hn hd (P.outer he.symm hy).symm
  exact D.recover F hn hd (P.outer he hx)

end Paint
end Expansion

end TopologyByExample.OdExpansion
