/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Angle
public import TopologyByExample.Spaces.MarkedTriangle.Sites
public import TopologyByExample.Spaces.MarkedTriangle.ChainMap

/-!
# The cochain of the last marked site

On the intermediate quotient single out the orbit of the last
marked site. A twisted bijection fixing this site preserves the
corresponding cochain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

open Classical in
/-- The characteristic function of the orbit of the last marked vertex. -/
def indicator (v : Vertex first) : ZMod 55 := if ∃ g : P, g • lastSite = v then 1 else 0

open Classical in
theorem indicator_site (d : first.D) (i : Fin 3) :
    indicator (vertex d.val i) = if i = 2 ∧ d ∈ P then 1 else 0 := by
  have eq (g : P) : g • lastSite = vertex g.val.val 2 := by
    change tr₀ g.val lastSite = _
    rw [lastSite, tr₀_vertex, Subgroup.coe_one, mul_one]
  have iff : (∃ g : P, g • lastSite = vertex d.val i) ↔ i = 2 ∧ d ∈ P := by
    constructor
    · rintro ⟨g, hg⟩
      rw [eq] at hg
      have hi : i = 2 := congrArg Vertex.index hg.symm
      subst i
      have h := (zpowers_le.mpr (show first.rot 2 ∈ P from generator.property))
        (vertex_eq.mp hg)
      exact ⟨rfl, by simpa only [mul_inv_cancel_left] using P.mul_mem g.property h⟩
    · rintro ⟨rfl, h⟩
      exact ⟨⟨d, h⟩, eq _⟩
  rw [indicator, if_congr iff rfl rfl]

theorem indicator_preserved {b : P ≃* P} (F : SurfaceMap b) (h : F.vertices lastSite = lastSite)
    (z : Ch (Vertex first)) : lin indicator (push F.vertices z) = lin indicator z := by
  classical
  have eq : (lin indicator).comp (push F.vertices) = lin indicator := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, push_atom, lin_atom, lin_atom]
    have iff : (∃ g : P, g • lastSite = F.vertices x) ↔ ∃ g : P, g • lastSite = x := by
      constructor
      · rintro ⟨g, hg⟩
        exact ⟨b.symm g, F.vertices.injective (by rw [F.equiv₀, h, b.apply_symm_apply, hg])⟩
      · rintro ⟨g, rfl⟩
        exact ⟨b g, by rw [F.equiv₀, h]⟩
    rw [indicator, indicator, if_congr iff rfl rfl]
  exact DFunLike.congr_fun eq z

end TopologyByExample.TriangleGroups.Marked
