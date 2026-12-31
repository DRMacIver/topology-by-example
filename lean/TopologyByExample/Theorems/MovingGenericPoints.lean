/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.Inseparable
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.TypeStar

/-!
# Moving a generic point and a closed point

A homeomorphism without fixed points moves a generic point and a closed
point through four distinct positions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample

/-- A generic point, a closed point and their images under a fixed-point-free
homeomorphism form a four-point set. -/
theorem four_points_of_generic_closed {X : Type*} [TopologicalSpace X]
    (h : X ≃ₜ X) (hm : ∀ x, h x ≠ x) {g c : X} (hg : ∀ x, g ⤳ x)
    (hc : IsClosed ({c} : Set X)) : #({g, h g, c, h c} : Set X) = 4 := by
  have sep {a b : X} (ha : ∀ x, a ⤳ x) (hb : IsClosed ({b} : Set X)) : a ≠ b :=
    fun he ↦ hm b ((ha (h b)).mem_closed hb he)
  have hg' : ∀ x, h g ⤳ x := fun x ↦ by
    simpa only [h.apply_symm_apply] using (hg (h.symm x)).map h.continuous
  have hc' : IsClosed ({h c} : Set X) := by
    simpa only [image_singleton] using h.isClosedMap _ hc
  have not_g : g ∉ ({h g, c, h c} : Set X) := by
    rintro (he | he | he)
    · exact hm g he.symm
    · exact sep hg hc he
    · exact sep hg hc' he
  have not_hg : h g ∉ ({c, h c} : Set X) :=
    fun he ↦ he.elim (sep hg' hc) (sep hg' hc')
  rw [mk_insert not_g, mk_insert not_hg, mk_insert (hm c).symm, mk_singleton]
  norm_num

end TopologyByExample
