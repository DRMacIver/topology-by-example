/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Blend

/-!
# A test ray through a generic point

All three starting coordinates avoid the rational levels of a
wall. Every hit is on a horizontal face and there are finitely many
hits, counted separately on the different sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}
  {A B C D E Q K : Set X} {i j : Axis}

/-- The base of the ray avoids all rational face levels. -/
def Fresh (a : Pt) : Prop := ∀ i, ¬Level (a i)

/-- A closed ray parallel to the third coordinate axis. -/
def column (a : Pt) : Set Pt :=
  {b | (∀ i, i ≠ 2 → b i = a i) ∧ a 2 ≤ b 2}

/-- The wall points over the ray. -/
def hits (π : X → Pt) (a : Pt) (S : Set X) : Set X := S ∩ π ⁻¹' column a

/-- Mod-two count with sheet multiplicity. -/
def parity (π : X → Pt) (a : Pt) (S : Set X) : Bit := (hits π a S).ncard

theorem column_closed (a : Pt) : IsClosed (column a) := by
  change IsClosed ({b : Pt | ∀ i, i ≠ 2 → b i = a i} ∩ {b : Pt | a 2 ≤ b 2})
  apply IsClosed.inter
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const
  exact isClosed_le continuous_const (continuous_apply _)

theorem Fresh.vertical (ha : Fresh a) (hs : Orthogonal π S) (hx : π x ∈ column a)
    (hi : x ∈ locus π S i) : i = 2 := by
  by_contra hn
  exact ha i ((hx.1 i hn) ▸ hs.level hi)

theorem Sphere.vertical (h : Sphere π S) (hp : Sheet π) (ha : Fresh a)
    (hx : x ∈ hits π a S) : x ∈ locus π S 2 := by
  obtain ⟨_, hd⟩ := h.oriented
  obtain ⟨f, -, hm⟩ := hd _ hx.1
  obtain ⟨i, hi, -⟩ := (hm.here.mp hx.1).free
  have hz := hm.locus hp hi
  exact ha.vertical h.orthogonal hx.2 hz ▸ hz

theorem Sphere.above (h : Sphere π S) (hp : Sheet π) (ha : Fresh a)
    (hx : x ∈ hits π a S) : a 2 < π x 2 :=
  lt_of_le_of_ne (show π x ∈ column a from hx.2).2 fun he ↦
    ha 2 (he.symm ▸ h.orthogonal.level (h.vertical hp ha hx))

theorem Sphere.finite_hits (h : Sphere π S) (hp : Sheet π) (ha : Fresh a) :
    (hits π a S).Finite := by
  have hf := h.orthogonal.finite_levels hp 2
  refine Finite.of_injOn (f := fun x ↦ π x 2) ?_ ?_ hf
  · exact fun _ hx ↦ ⟨_, h.vertical hp ha hx, rfl⟩
  intro x hx y hy he
  apply h.injective 2 (h.vertical hp ha hx) (h.vertical hp ha hy)
  ext i
  by_cases hi : i = 2
  · exact hi.symm ▸ he
  exact ((show π x ∈ column a from hx.2).1 i hi).trans
    ((show π y ∈ column a from hy.2).1 i hi).symm

theorem Crossing.missed (h : Crossing π S T C) (hp : Sheet π) (ha : Fresh a)
    (hx : x ∈ C) : π x ∉ column a := by
  intro hy
  exact h.trans (x := x) (i := 2) (h.left.vertical hp ha ⟨h.subset hx, hy⟩)
    (h.right.vertical hp ha ⟨h.swap.subset hx, hy⟩)

end TopologyByExample.FixedPointIndex.Cubical
