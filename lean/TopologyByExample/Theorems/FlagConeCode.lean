/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlagConeStar
public import TopologyByExample.Theorems.FlagConeReduction
public import TopologyByExample.Slices.FiniteT0.BundlePart01

/-!
# Open stars in a finite order given by downsets

Verify local Euclidean three-space charts in the realization of a finite
partial order. Each reduction is recorded with decimal vertex labels of
two digits. Reading a label always produces a vertex. Soundness uses
only the compatibility checks after decoding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.FlagCone

open FinitePoset

/-- A vertex, three pairs of opposite vertices, and inverse edge subdivisions.
Each pair is encoded as 100x + y and each step as 10000i + 100x + y. -/
structure Description where
  /-- The vertex whose link we simplify. -/
  center : ℕ
  /-- Opposite pairs after all simplifications. -/
  pairs : ℕ × ℕ × ℕ
  /-- The steps in order of deletion. -/
  moves : List ℕ

/-- Enumeration by the labels of the finite partial order. -/
def vertices (c : Code) : List c.Space :=
  (List.finRange c.n).map Code.equivFin.symm

theorem mem_vertices {c : Code} (a : c.Space) : a ∈ vertices c := by
  exact List.mem_map.mpr ⟨Code.equivFin a, List.mem_finRange _, rfl⟩

variable {c : Code}

/-- Read an index, defaulting to the centre outside the range of labels. -/
def read (p : c.Space) (k : ℕ) : c.Space := if h : k < c.n then ⟨k, h⟩ else p

/-- The signed coordinate labels left after the reductions. -/
def Description.signed (d : Description) (p : c.Space) (a : Fin 3 × Bool) : c.Space :=
  let n := if a.1 = 0 then d.pairs.1 else if a.1 = 1 then d.pairs.2.1 else d.pairs.2.2
  read p (if a.2 then n / 100 else n % 100)

/-- Vertices and endpoints of restored edges. -/
def Description.steps (d : Description) (p : c.Space) : List (c.Space × c.Space × c.Space) :=
  d.moves.map fun i ↦ (read p (i / 10000), read p (i / 100 % 100), read p (i % 100))

/-- Decide compatibility in a vertex link. -/
def linkTable (p a b : c.Space) : Bool :=
  (a != p && (decide (a ≤ p) || decide (p ≤ a))) &&
    (b != p && (decide (b ≤ p) || decide (p ≤ b))) &&
    (decide (a ≤ b) || decide (b ≤ a))

theorem rel_linkTable (p : c.Space) : rel (linkTable p) = link p := by
  funext a b
  simp only [rel, linkTable, link, neighbor, Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne,
    decide_eq_true_eq, and_assoc]

/-- Verify the centre and its description. -/
def Description.valid (c : Code) (d : Description) : Bool :=
  if h : d.center < c.n then
    let p : c.Space := ⟨d.center, h⟩
    check (vertices c) (d.signed p) (linkTable p) (d.steps p)
  else false

/-- An accepted description gives the required open star chart. -/
theorem Description.chart {d : Description} (hv : d.valid c = true) {p : c.Space}
    (hp : p.val = d.center) : Nonempty (star p ≃ₜ (Fin 3 → ℝ)) := by
  unfold valid at hv
  split at hv
  · rename_i h
    have he : (⟨d.center, h⟩ : c.Space) = p := Code.Space.ext hp.symm
    dsimp only at hv
    rw [he] at hv
    have hs : ∀ ⦃a b⦄, rel (linkTable p) a b → rel (linkTable p) b a := by
      rw [rel_linkTable]
      exact link_symm p
    obtain ⟨e⟩ := check_sound mem_vertices hs hv
    rw [rel_linkTable] at e
    exact ⟨(starHomeomorph p).trans e⟩
  · exact (Bool.false_ne_true hv).elim

end TopologyByExample.FlagCone
