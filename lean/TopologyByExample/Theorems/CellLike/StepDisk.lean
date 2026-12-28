/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TriangleExistence
public import TopologyByExample.Theorems.CellLike.TriangleFaces
import Mathlib.Tactic.FinCases

/-!
# From integral assignments to geometric triangle maps

Choose a geometric realization for every ordered triangle
in one step of the simplicial construction. These maps
restrict to the same specified paths on common edges.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] (D : TriangleStep P Q)

theorem below {n : ℕ} (x : Fin (n + 1) →o Q) (i : Fin (n + 1)) :
    D.map (x i) ∈ D.carrier (x (Fin.last _)) :=
  D.mem_of_le (x.monotone (Fin.le_last _))

theorem exists_disk (x : Fin 3 →o Q) :
    ∃ f, TriangleDisk (D.carrier (x 2)) (D.map (x 0)) (D.map (x 1)) (D.map (x 2))
      (D.weight x) f :=
  TriangleDisk.exists_disk (D.below x 0) (D.below x 1) (D.mem _) (D.weight_within x)
    (D.boundary_weight x)

/-- The chosen disk on a triangle. -/
def disk (x : Fin 3 →o Q) : Geo 3 → Weights P := (D.exists_disk x).choose

theorem disk_spec (x : Fin 3 →o Q) :
    TriangleDisk (D.carrier (x 2)) (D.map (x 0)) (D.map (x 1)) (D.map (x 2))
      (D.weight x) (D.disk x) := (D.exists_disk x).choose_spec

theorem disk_on (x : Fin 3 →o Q) {q : Q} (hx : x 2 ≤ q) :
    TriangleDisk (D.carrier q) (D.map (x 0)) (D.map (x 1)) (D.map (x 2))
      (D.weight x) (D.disk x) := (D.disk_spec x).mono (D.carrier.monotone hx)

theorem disk_edge (x : Fin 3 →o Q) (i : Fin 3) (t : I) :
    D.disk x (Geo.face i (Geo.edge t)) =
      delayed (D.map (omitVertex x i 0)) (D.map (omitVertex x i 1)) t := by
  fin_cases i
  · exact (D.disk_spec x).edge₀ t
  · exact (D.disk_spec x).edge₁ t
  · exact (D.disk_spec x).edge₂ t

theorem disk_probe (x : Fin 3 →o Q) {q : Q} (hx : x 2 ≤ q)
    {Z : Type} [TopologicalSpace Z] {p : Z} {F : Weights P → Z}
    (h : Probe (D.carrier q) p F) : BasedDisk p (F ∘ D.disk x) :=
  (D.disk_on x hx).probe (D.mem_of_le ((x.monotone (show 0 ≤ (2 : Fin 3) by decide)).trans hx))
    (D.mem_of_le ((x.monotone (show 1 ≤ (2 : Fin 3) by decide)).trans hx)) (D.mem_of_le hx) h

end TriangleStep

end TopologyByExample.CellLike
