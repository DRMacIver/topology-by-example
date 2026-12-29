/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Group
public import TopologyByExample.Theorems.TriangleGroups.Dual.FiniteOrbits
public import TopologyByExample.Theorems.TriangleGroups.Dual.Action
public import TopologyByExample.Theorems.TriangleGroups.FixedLabels

/-!
# The marked fibre product on the chamber tilings

The product of the two label kernels gives finitely many orbits
already. The entire group acts freely because every simultaneous
pair of vertex rotations is trivial.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

theorem K_corner (x : first.D) (hx : x ∈ K) (hc : AtCorner x) : x = 1 := by
  obtain ⟨_, h⟩ := hc
  exact Letters.first_realizes.detect h (MonoidHom.mem_ker.mp hx.2)

theorem J_corner (x : second.D) (hx : x ∈ J) (hc : AtCorner x) : x = 1 := by
  obtain ⟨_, h⟩ := hc
  exact Letters.second_realizes.detect h (MonoidHom.mem_ker.mp hx)

/-- The two projections acting on the chamber complexes. -/
def diagram : Diagram first second Gamma where
  a := firstProj
  b := snd
  free g := by
    rintro ⟨_, h⟩ ⟨_, k⟩
    exact into_injective ((Letters.vertex_free (g := into g) h k).trans (map_one into).symm)

private theorem reps {t : Signature} (A : Subgroup t.D) [A.FiniteIndex] :
    ∃ S : Set t.W, S.Finite ∧ ∀ x, ∃ y ∈ S, ∃ a : A, a.val.val * y = x := by
  let _ := act₂ A
  have := finite₂ A
  refine ⟨_, Set.finite_range (fun q : Orbits A t.W ↦ q.out), fun x ↦
    ⟨_, ⟨orbitOf A x, rfl⟩, ?_⟩⟩
  exact (orbitOf_eq A x (orbitOf A x).out).mp (Quotient.out_eq _).symm

theorem product_cocompact :
    ∃ S : Set (first.W × second.W), S.Finite ∧
      ∀ w, ∃ x ∈ S, ∃ g : K × J, (g.1.val.val, g.2.val.val) * x = w := by
  obtain ⟨S, hs, f⟩ := reps K
  obtain ⟨T, ht, g⟩ := reps J
  refine ⟨_, hs.prod ht, ?_⟩
  rintro ⟨x, y⟩
  obtain ⟨a, ha, k, rfl⟩ := f x
  obtain ⟨b, hb, j, rfl⟩ := g y
  exact ⟨(a, b), ⟨ha, hb⟩, (k, j), rfl⟩

theorem cocompact : diagram.Cocompact := by
  obtain ⟨S, hs, h⟩ := product_cocompact
  refine ⟨S, hs, fun w ↦ ?_⟩
  obtain ⟨x, hx, g, he⟩ := h w
  exact ⟨x, hx, product g, he⟩

end TopologyByExample.TriangleGroups.Marked
