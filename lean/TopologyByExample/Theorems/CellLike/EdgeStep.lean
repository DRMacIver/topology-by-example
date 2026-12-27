/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.VertexStep
public import TopologyByExample.Theorems.CellLike.TriangleFaces
import Mathlib.Tactic.FinCases

/-!
# Attaching the edges

The delayed paths have the required endpoints, including
when the two vertex images agree. The entire path stays
in the carrier of the last vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  (D : TriangleStep P Q)

/-- The delayed path expressed on the geometric edge. -/
def segment (a : Fin 2 →o Q) (z : Geo 2) : Weights P :=
  delayed (D.map (a 0)) (D.map (a 1)) (Geo.time z 1)

omit [Fintype Q] in
theorem segment_face (a : Fin 2 →o Q) (i : Fin 2) (z : Geo 1) :
    D.segment a (Geo.face i z) = Weights.vertex (D.map (omitVertex a i 0)) := by
  fin_cases i
  · change D.segment a (Geo.face 0 z) = Weights.vertex (D.map (a 1))
    rw [segment, Geo.time_first, delayed_one]
  · change D.segment a (Geo.face 1 z) = Weights.vertex (D.map (a 0))
    rw [segment, Geo.time_last, delayed_zero]

theorem build_edges : ∃ f, D.Carried 2 f ∧ ∀ (a : Fin 2 →o Q), StrictMono a →
    ∀ t : I, f (affine a (Geo.edge t)) = delayed (D.map (a 0)) (D.map (a 1)) t := by
  obtain ⟨u, hu, eu⟩ := D.build_vertices
  have he (a : Fin 2 →o Q) (i : Fin 2) (z : Geo 1) :
      D.segment a (Geo.face i z) = u (affine a (Geo.face i z)) := by
    rw [segment_face, affine_face]
    exact (eu (omitVertex a i) z).symm
  obtain ⟨f, hf, e⟩ := hu.attach (fun a _ ↦ D.segment a)
    (fun _ _ ↦ (continuous_delayed _ _).comp (Geo.continuous_time _))
    (fun a _ z ↦ Skel.enlarge (show 2 ≤ 3 by decide)
      (delayed_mem (D.mem_of_le (a.monotone (Fin.le_last 0)))
        (D.mem (a 1)) (Geo.time z 1)))
    (fun a _ ↦ he a)
  exact ⟨f, hf, fun a ha t ↦ e a ha (Geo.edge t)⟩

end TriangleStep

end TopologyByExample.CellLike
