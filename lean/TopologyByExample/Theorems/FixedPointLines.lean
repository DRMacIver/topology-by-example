/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Abel

/-!
# Sets on finitely many affine lines

A map given by finitely many affine rules along each line has a graph
of the same kind over any finite union of lines. The differences of
points of that graph lie in finitely many linear subspaces of dimension
at most three.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.FixedPointIndex

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- Containment in a finite union of affine lines, allowing degenerate lines. -/
@[expose] def OnLines (G : Set E) : Prop :=
  ∃ S : Set (E × E), S.Finite ∧ ∀ x ∈ G, ∃ p ∈ S, ∃ t : ℝ, x = p.1 + t • p.2

/-- On each parametrised line the values are pointwise given by finitely many
affine functions of the parameter. -/
@[expose] def AffineAlongLines (f : E → F) : Prop :=
  ∀ a b : E, ∃ S : Set (F × F), S.Finite ∧
    ∀ t : ℝ, ∃ p ∈ S, f (a + t • b) = p.1 + t • p.2

theorem OnLines.mono {G K : Set E} (h : OnLines G) (hk : K ⊆ G) : OnLines K := by
  obtain ⟨S, hs, he⟩ := h
  exact ⟨S, hs, fun x hx ↦ he x (hk hx)⟩

theorem AffineAlongLines.pi {ι : Type*} [Finite ι] {f : E → ι → F}
    (h : ∀ i, AffineAlongLines fun x ↦ f x i) : AffineAlongLines f := by
  intro a b
  choose S hs he using fun i ↦ h i a b
  let g (p : ι → F × F) : (ι → F) × (ι → F) := (fun i ↦ (p i).1, fun i ↦ (p i).2)
  refine ⟨_, (Set.Finite.pi' hs).image g, fun t ↦ ?_⟩
  choose p hp hp' using fun i ↦ he i t
  exact ⟨g p, ⟨p, hp, rfl⟩, funext hp'⟩

theorem OnLines.graph {G : Set E} (h : OnLines G) {f : E → F} (hf : AffineAlongLines f) :
    OnLines ((fun x ↦ (x, f x)) '' G) := by
  obtain ⟨S, hs, he⟩ := h
  choose T ht ht' using fun p : E × E ↦ hf p.1 p.2
  let g (p : E × E) (q : F × F) := ((p.1, q.1), (p.2, q.2))
  refine ⟨_, hs.biUnion (fun p _ ↦ (ht p).image (g p)), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, hp, t, rfl⟩ := he x hx
  obtain ⟨q, hq, hq'⟩ := ht' p t
  exact ⟨g p q, mem_iUnion₂.mpr ⟨p, hp, q, hq, rfl⟩, t, Prod.ext rfl hq'⟩

/-- Differences of points on two affine lines lie in a vector space of
dimension at most three. -/
theorem OnLines.differences {G : Set E} (h : OnLines G) :
    ∃ S : Set (Submodule ℝ E), S.Finite ∧ (∀ M ∈ S, Module.finrank ℝ M ≤ 3) ∧
      ∀ x ∈ G, ∀ y ∈ G, ∃ M ∈ S, x - y ∈ M := by
  obtain ⟨T, ht, hT⟩ := h
  let L (p q : E × E) := Submodule.span ℝ ({p.1 - q.1, p.2, q.2} : Set E)
  refine ⟨_, ht.biUnion (fun p _ ↦ ht.image (L p)), ?_, ?_⟩
  · intro M hM
    obtain ⟨p, _, q, _, rfl⟩ := mem_iUnion₂.mp hM
    refine (finrank_span_le_ncard _ (by simp)).trans ?_
    exact (ncard_insert_le _ _).trans (Nat.add_le_add_right
      ((ncard_insert_le _ _).trans (by simp)) _)
  · intro x hx y hy
    obtain ⟨p, hp, t, rfl⟩ := hT x hx
    obtain ⟨q, hq, u, rfl⟩ := hT y hy
    have ha : p.1 - q.1 ∈ L p q := Submodule.subset_span (by simp)
    have hb : p.2 ∈ L p q := Submodule.subset_span (by simp)
    have hc : q.2 ∈ L p q := Submodule.subset_span (by simp)
    refine ⟨L p q, mem_iUnion₂.mpr ⟨p, hp, q, hq, rfl⟩, ?_⟩
    rw [show p.1 + t • p.2 - (q.1 + u • q.2) =
      p.1 - q.1 + t • p.2 - u • q.2 by abel]
    exact (L p q).sub_mem ((L p q).add_mem ha ((L p q).smul_mem t hb))
      ((L p q).smul_mem u hc)

end TopologyByExample.FixedPointIndex
