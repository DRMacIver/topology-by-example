/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PausedEdge
import Mathlib.Tactic.FinCases

/-!
# Geometric triangle assignments

Each disk is supported in its carrier, takes the prescribed
paths on the edges and has the required class after every
collapse. All these properties persist on larger carriers.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights ChainData

variable {P : Type} [Fintype P] {s t : Finset P} {a b c : P}
  {x : Triangles P} {f : Geo 3 → Weights P}

/-- Realization of an assigned integral triangle chain. -/
structure TriangleDisk (s : Finset P) (a b c : P) (x : Triangles P)
    (f : Geo 3 → Weights P) : Prop where
  cont : Continuous f
  mem : ∀ z, f z ∈ Skel 3 s
  edge₀ : ∀ t, f (Geo.face 0 (Geo.edge t)) = delayed b c t
  edge₁ : ∀ t, f (Geo.face 1 (Geo.edge t)) = delayed a c t
  edge₂ : ∀ t, f (Geo.face 2 (Geo.edge t)) = delayed a b t
  reads : ∀ {Z : Type} [TopologicalSpace Z] {p : Z} {Q : Weights P → Z}, Probe s p Q →
    diskClass p (Q ∘ f) = measure p Q x

namespace TriangleDisk

theorem mono (h : TriangleDisk s a b c x f) (hs : s ⊆ t) : TriangleDisk t a b c x f :=
  ⟨h.cont, fun z ↦ Skel.mono hs (h.mem z), h.edge₀, h.edge₁, h.edge₂,
    fun hQ ↦ h.reads (hQ.restrict hs)⟩

theorem boundary_mem (h : TriangleDisk s a b c x f) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    {z : Geo 3} (hz : Geo.Boundary z) : f z ∈ Skel 2 s := by
  obtain ⟨i, y, rfl⟩ := hz.face
  rw [← Geo.edge_time y]
  fin_cases i
  · rw [show (⟨0, by decide⟩ : Fin 3) = 0 from rfl, h.edge₀]
    exact delayed_mem hb hc _
  · rw [show (⟨1, by decide⟩ : Fin 3) = 1 from rfl, h.edge₁]
    exact delayed_mem ha hc _
  · rw [show (⟨2, by decide⟩ : Fin 3) = 2 from rfl, h.edge₂]
    exact delayed_mem ha hb _

theorem probe (h : TriangleDisk s a b c x f) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s)
    {Z : Type} [TopologicalSpace Z] {p : Z} {Q : Weights P → Z} (hQ : Probe s p Q) :
    BasedDisk p (Q ∘ f) :=
  ⟨hQ.cont.comp_continuous h.cont h.mem,
    fun _ hz ↦ hQ.edge _ (h.boundary_mem ha hb hc hz)⟩

end TriangleDisk

end TopologyByExample.CellLike
