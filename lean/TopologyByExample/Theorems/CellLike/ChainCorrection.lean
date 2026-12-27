/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ChainSupport
public import TopologyByExample.Theorems.CellLike.IntegralTriangles

/-!
# Correcting triangle assignments

A vertex array and arbitrary triangle cocycle can be corrected
by coning each prescribed boundary and adding the supported
cycle part of the original array. This procedure retracts onto
the arrays with the desired boundary and support conditions.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace ChainData

open IntegerArray

variable {P V U : Type} {s : Finset P} {o : P}
  {x : V → P} {a : TriangleCycle (Triangles P) V}

/-- A simplex is carried by s if both its vertices and its triangle
coefficients are supported there. -/
structure Inside (s : Finset P) (x : V → P) (a : TriangleCycle (Triangles P) V) : Prop where
  vertices : ∀ i, x i ∈ s
  supports : ∀ i j k, Within (TripleIn s) (a.val i j k)

theorem Inside.read (h : Inside s x a) (g : U → V) : Inside s (x ∘ g) (a.read g) :=
  ⟨fun _ ↦ h.vertices _, fun _ _ _ ↦ h.supports _ _ _⟩

theorem Inside.mono (h : Inside s x a) {t : Finset P} (hst : s ⊆ t) : Inside t x a :=
  ⟨fun _ ↦ hst (h.vertices _), fun _ _ _ ↦ (h.supports _ _ _).mono
    fun _ h' ↦ ⟨hst h'.1, hst h'.2.1, hst h'.2.2⟩⟩

theorem Inside.inter [DecidableEq P] (h : Inside s x a) {t : Finset P} (k : Inside t x a) :
    Inside (s ∩ t) x a := by
  refine ⟨fun i ↦ Finset.mem_inter.mpr ⟨h.vertices i, k.vertices i⟩, ?_⟩
  intro i j l u hu
  obtain ⟨ha, hb, hc⟩ := h.supports i j l u hu
  obtain ⟨ka, kb, kc⟩ := k.supports i j l u hu
  exact ⟨Finset.mem_inter.mpr ⟨ha, ka⟩, Finset.mem_inter.mpr ⟨hb, kb⟩,
    Finset.mem_inter.mpr ⟨hc, kc⟩⟩

variable [Fintype P]

/-- The assigned triangle chains fill the corresponding edge loops. -/
def Fills (x : V → P) (a : TriangleCycle (Triangles P) V) : Prop :=
  ∀ i j k, boundary (a.val i j k) = rim (x i) (x j) (x k)

theorem Fills.read (h : Fills x a) (g : U → V) : Fills (x ∘ g) (a.read g) :=
  fun i j k ↦ h (g i) (g j) (g k)

/-- Correction preserving already admissible assignments. -/
def correct (s : Finset P) (o : P) (x : V → P) (a : TriangleCycle (Triangles P) V) :
    TriangleCycle (Triangles P) V :=
  a.change (supportedCycle s o) +
    TriangleCycle.diff (fun i j ↦ cone o (edge (x i) (x j))) (fun i ↦ by rw [edge_self, map_zero])

theorem correct_apply (i j k : V) :
    (correct s o x a).val i j k =
      supportedCycle s o (a.val i j k) + cone o (rim (x i) (x j) (x k)) := by
  rw [rim, map_add, map_sub]
  rfl

theorem correct_inside (ho : o ∈ s) (hx : ∀ i, x i ∈ s) :
    Inside s x (correct s o x a) := by
  refine ⟨hx, ?_⟩
  intro i j k
  rw [correct_apply]
  exact (supportedCycle_within ho _).add
    (cone_within (rim_within (hx i) (hx j) (hx k)) ho)

theorem correct_fills : Fills x (correct s o x a) := by
  intro i j k
  rw [correct_apply, map_add, supportedCycle_boundary, zero_add, boundary_cone_rim]

theorem correct_eq (ho : Inside s x a) (ha : Fills x a) : correct s o x a = a := by
  apply TriangleCycle.ext
  intro i j k
  rw [correct_apply, supportedCycle_apply, (ho.supports i j k).cut_eq, ha, sub_add_cancel]

end ChainData

end TopologyByExample.CellLike
