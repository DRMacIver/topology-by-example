/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OdExpansion.Subdivision
public import TopologyByExample.Theorems.OdExpansion.Contract

/-!
# An obstruction at every subdivision depth

With one edge per arm the initial obstruction is the pigeonhole principle.
Descending one subdivision at a time gives the same obstruction at every
finite depth, with no loss in its radial parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

namespace Diagram

variable {n : ℕ}

/-- Every vertex occurs on an edge. -/
def Supported (G : Diagram n) : Prop :=
  ∀ x, ∃ e, x = G.lo e ∨ x = G.hi e

/-- Subdivision adds no isolated vertices. -/
theorem Supported.subdivide {G : Diagram n} (h : G.Supported) :
    G.subdivide.Supported := by
  have use (e : G.E) (k : ℕ) (hk : k ≤ 2 * n + 2) :
      ∃ d, G.node e k = G.subdivide.lo d ∨ G.node e k = G.subdivide.hi d := by
    rcases hk.eq_or_lt with rfl | hk
    · exact ⟨(e, Segment.last), Or.inr rfl⟩
    obtain ⟨d, hd⟩ := G.link_step e k hk
    exact ⟨d, hd.imp And.left And.right⟩
  rintro (x | ⟨e, k, hk⟩)
  · obtain ⟨e, rfl | rfl⟩ := h x
    · rw [← G.node_zero e]
      exact use e 0 (by omega)
    rw [← G.node_last e]
    exact use e _ le_rfl
  rw [← G.node_inside e hk]
  exact use e k hk.2.le

/-- A single origin and a terminal mark of parameter one on each arm. -/
def initial (n : ℕ) : Diagram n where
  V := Option (Fin (n + 1))
  E := Fin (n + 1)
  lo _ := none
  hi i := some i
  mark x := x.map fun i ↦ (i.val, 1)
  arm i := i
  radius _ := 1
  lower _ := rfl
  upper _ := rfl
  valid x i t h := by
    cases x with
    | none => contradiction
    | some j =>
      rw [← (Prod.mk.inj (Option.some.inj h)).2]
      exact ⟨zero_le_one, le_rfl⟩
  connected g h x y := by
    have eq (z) : g none = g z := by
      cases z with
      | none => rfl
      | some j => exact h j
    exact (eq x).symm.trans (eq y)

/-- Expand every edge k times. -/
def iter (n : ℕ) : ℕ → Diagram n
  | 0 => initial n
  | k + 1 => (iter n k).subdivide

/-- At every depth the word traversals account for every vertex. -/
theorem supported (n k : ℕ) : (iter n k).Supported := by
  induction k with
  | zero =>
    rintro (_ | i)
    · exact ⟨(0 : Fin (n + 1)), Or.inl rfl⟩
    exact ⟨i, Or.inr rfl⟩
  | succ k ih => exact ih.subdivide

/-- The initial star has no combinatorial cover by a star of one lower order. -/
theorem no_initial (hn : 2 ≤ n) {δ : ℝ} : ¬ Nonempty ((initial n).Cover δ) := by
  rintro ⟨F⟩
  let G := initial n
  apply no_star_cover hn (F.vertex (G.lo (0 : Fin (n + 1)))) (fun i ↦ F.vertex (G.hi i))
    (fun i ↦ F.adjacent _ _ (G.adjacent i))
  intro i j h
  have he := F.color_eq (G.hi i) (G.hi j) h
  change (some i.val : Option ℕ) = some j.val at he
  exact Fin.ext (Option.some.inj he)

/-- Iterated Ingram words admit no combinatorial n-od cover at resolution 1/n. -/
theorem obstruction (hn : 2 ≤ n) {δ : ℝ} (hd : δ ≤ 1 / (n : ℝ)) (k : ℕ) :
    ¬ Nonempty ((iter n k).Cover δ) := by
  induction k with
  | zero => exact no_initial hn
  | succ k ih =>
    rintro ⟨F⟩
    exact ih ((iter n k).expansion.contract hn hd F)

end Diagram

end TopologyByExample.OdExpansion
