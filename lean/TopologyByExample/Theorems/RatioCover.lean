/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RatioBlocks

/-!
# Translation of block words with bounded ratios

Left translation preserves the ratios of all labels. The separating
neighbourhoods for the full space of block words restrict to separating
neighbourhoods on this invariant subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.RatioBlocks

variable {G : Type*} [Group G] [Countable G]

/-- Ratios of two labels are unchanged by simultaneous left translation. -/
theorem smul_mem (g : G) (x : Total G) : g • x.val ∈ E G := by
  obtain ⟨m, hm, hr⟩ := x.property
  refine ⟨m, CompactBlocks.translate_valid g hm, ?_⟩
  rintro a ⟨n, i, ha⟩ b ⟨k, j, hb⟩
  rw [CompactBlocks.smul_val, Option.map_eq_some_iff] at ha hb
  obtain ⟨a, ha, rfl⟩ := ha
  obtain ⟨b, hb, rfl⟩ := hb
  simpa only [mul_inv_rev, mul_assoc, inv_mul_cancel_left] using
    hr a ⟨n, i, ha⟩ b ⟨k, j, hb⟩

instance : MulAction G (Total G) where
  smul g x := ⟨g • x.val, smul_mem g x⟩
  one_smul x := Subtype.ext (one_smul G x.val)
  mul_smul g h x := Subtype.ext (mul_smul g h x.val)

theorem smul_total (g : G) (x : Total G) : (g • x).val = g • x.val := rfl

theorem smul_val (g : G) (x : Total G) (n i : ℕ) :
    (g • x).val.val n i = (x.val.val n i).map (g * ·) := rfl

/-- Block words with bounded ratios up to simultaneous left translation. -/
abbrev Space (G : Type*) [Group G] [Countable G] := Quotient (MulAction.orbitRel G (Total G))

/-- The orbit projection. -/
def project : Total G → Space G := Quotient.mk _

/-- Restrict the separating neighbourhoods from the ambient space of block words. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    have h := CompactBlocks.quotient_covering.continuous_const_smul g
    exact (h.comp continuous_subtypeVal).subtype_mk (smul_mem g)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, hu, hd⟩ := CompactBlocks.quotient_covering.disjoint x.val
    refine ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    exact hd g ⟨g • y.val, ⟨y.val, hy, rfl⟩, hg⟩

theorem project_smul (g : G) (x : Total G) : project (g • x) = project x :=
  quotient_covering.map_smul g

end TopologyByExample.RatioBlocks
