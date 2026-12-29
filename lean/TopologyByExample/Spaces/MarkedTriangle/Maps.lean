/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Reversal
public import TopologyByExample.Spaces.MarkedTriangle.Congruence
public import TopologyByExample.Spaces.MarkedTriangle.Rotation
public import TopologyByExample.Spaces.MarkedTriangle.Transport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An equivariant chain map fixing the last site modulo the label kernel

Extend a vertex map for the normalised automorphism. Restriction
to the intermediate group detects the power of the last turn, and
the sign calculation then puts the conjugating label in its cyclic
subgroup. Undoing the conjugation fixes the last site on the surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Subgroup

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

attribute [local instance] act₀ act₁ act₂

theorem in_kernel {x : H} (h : markedLabels x = 1) : ∃ k : K, inc k = x :=
  ⟨⟨x.val, x.property, h⟩, rfl⟩

theorem same_site (d : H) (hd : markedLabels d ∈ zpowers turn) :
    ∃ k : K, d • lastSite = k • lastSite := by
  obtain ⟨n, hn⟩ := hd
  have e : markedLabels (lastTurn ^ n) = markedLabels d := (map_zpow _ _ _).trans hn
  obtain ⟨k, hk⟩ := in_kernel (x := d * (lastTurn ^ n)⁻¹) (by
    rw [map_mul, map_inv, e, mul_inv_cancel])
  have hf : (lastTurn ^ n) • lastSite = lastSite := (last_fixed _).mpr ⟨n, rfl⟩
  refine ⟨k, ?_⟩
  change d • lastSite = inc k • lastSite
  rw [hk, mul_smul, inv_smul_eq_iff.mpr hf.symm]

theorem maps (A : Symmetry) :
    ∃ F : SurfaceMap A.aut, ∃ k : K, F.vertices lastSite = k • lastSite := by
  have := first.infinite
  obtain ⟨d, j, a, b, hd, ha, hb, hm, ht⟩ := normalized_turn A
  obtain ⟨u, hu, he⟩ := vertex_map a (ha.symm ▸ pow_mem (mem_zpowers lastTurn) j)
  obtain ⟨F, hf⟩ := SurfaceMap.extend (a := a) u he
  have hv : F.vertices lastSite = lastSite := by rw [hf, hu]
  have h := rotation_congruence (F.restrict intoH intoH_val hb) hv hm
  obtain ⟨k, hk⟩ := same_site d (power_detect d j ht h)
  refine ⟨F.translate d hd, k, ?_⟩
  change d • F.vertices lastSite = _
  rw [hv, hk]

assert_standard_axioms maps

end TopologyByExample.TriangleGroups.Marked
