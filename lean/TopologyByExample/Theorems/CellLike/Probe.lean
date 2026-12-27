/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LabeledEdge
public import TopologyByExample.Theorems.CellLike.BasedDisk
public import TopologyByExample.Theorems.CellLike.ChainSupport

/-!
# Evaluating triangles after collapsing edges

A probe on the union of the triangles is any continuous
map constant on the union of the edges. It induces an
additive map on integral arrays of triangles. We use a
total function in ambient coordinates so the formula is
independent of any chosen carrier.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open Weights ChainData IntegerArray

variable {P Z : Type} [Fintype P] [TopologicalSpace Z]
  {s t : Finset P} {o a b c : P} {p : Z} {Q : Weights P → Z}

/-- An edge-collapsing probe on a carrier s. -/
structure Probe (s : Finset P) (p : Z) (Q : Weights P → Z) : Prop where
  cont : ContinuousOn Q (Skel 3 s)
  edge : ∀ x ∈ Skel 2 s, Q x = p

/-- Evaluate a chain on the affine triangles using the probe. -/
def measure (p : Z) (Q : Weights P → Z) : Triangles P →+ SquareClass p :=
  extend fun t ↦ diskClass p (Q ∘ affine ![t.1, t.2.1, t.2.2])

theorem measure_atom (p : Z) (Q : Weights P → Z) (a b c : P) :
    measure p Q (atom (a, b, c)) = diskClass p (Q ∘ affine ![a, b, c]) := extend_atom _ _

namespace Probe

theorem restrict (h : Probe s p Q) (ht : t ⊆ s) : Probe t p Q :=
  ⟨h.cont.mono (Skel.mono ht), fun _ hx ↦ h.edge _ (Skel.mono ht hx)⟩

theorem vertex (h : Probe s p Q) (ha : a ∈ s) : Q (Weights.vertex a) = p :=
  h.edge _ (vertex_mem ha)

theorem along (h : Probe s p Q) (ha : a ∈ s) (hb : b ∈ s) (u : I) :
    Q (path a b u) = p := h.edge _ (path_mem ha hb u)

theorem disk (h : Probe s p Q) (ha : a ∈ s) (hb : b ∈ s) (hc : c ∈ s) :
    BasedDisk p (Q ∘ affine ![a, b, c]) :=
  ⟨h.cont.comp_continuous (continuous_affine _) (affine_skel (labels ha hb hc)),
    fun _ hx ↦ h.edge _ (affine_boundary (labels ha hb hc) hx)⟩

theorem repeated (h : Probe s p Q) (ho : o ∈ s) (ha : a ∈ s) :
    diskClass p (Q ∘ affine ![o, a, a]) = 0 := by
  have e : Q ∘ affine ![o, a, a] = fun _ ↦ p :=
    funext fun x ↦ h.edge _ (repeat_mem ho ha x)
  rw [e]
  exact BasedSquare.class_const p

theorem fan_class (h : Probe s p Q) (ho : o ∈ s) (ha : a ∈ s) (b : P) :
    measure p Q (fan o a b) = diskClass p (Q ∘ affine ![o, a, b]) := by
  unfold fan
  split
  · subst b
    rw [map_zero, h.repeated ho ha]
  · exact measure_atom _ _ _ _ _

end Probe

end TopologyByExample.CellLike
