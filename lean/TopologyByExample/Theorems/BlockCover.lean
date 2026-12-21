/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBlocks
public import Mathlib.Topology.Covering.Quotient

/-!
# Block labellings modulo translation

Translation preserves each level. A single prescribed label separates a
neighbourhood from all of its translates by nonidentity elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactBlocks

variable {G : Type*} [Group G]

/-- Translate each occupied slot, preserving the set of occupied slots. -/
def translate (g : G) (x : Word G) : Word G :=
  fun n i ↦ (x n i).map (g * ·)

theorem translate_valid (g : G) {x : Word G} {m : ℕ} (h : Valid x m) :
    Valid (translate g x) m := by
  have hs : bad (translate g x) m ⊆ bad x m := by
    rintro n ⟨hn, hn'⟩
    refine ⟨hn, ?_⟩
    rintro ⟨a, ha, hb⟩
    apply hn'
    refine ⟨g * a, ?_, ?_⟩ <;> funext i <;> by_cases hi : i = 0 <;>
      simp [translate, ha, hb, single, hi]
  refine ⟨fun n hn i ↦ ?_, fun n hn ↦ ?_, fun n i hi ↦ ?_, h.finite.subset hs,
    (ncard_le_ncard hs h.finite).trans h.card⟩
  · simp [translate, h.before n hn i]
  · obtain ⟨i, a, ha⟩ := h.after n hn
    exact ⟨i, g * a, by simp [translate, ha]⟩
  · simp [translate, h.bound n i hi]

instance : MulAction G (Total G) where
  smul g x := ⟨translate g x.val, by
    obtain ⟨m, hm⟩ := x.property
    exact ⟨m, translate_valid g hm⟩⟩
  one_smul x := by
    apply Subtype.ext
    funext n i
    change (x.val n i).map ((1 : G) * ·) = x.val n i
    simp
  mul_smul g h x := by
    apply Subtype.ext
    funext n i
    change (x.val n i).map (g * h * ·) = ((x.val n i).map (h * ·)).map (g * ·)
    cases x.val n i <;> simp [mul_assoc]

theorem smul_val (g : G) (x : Total G) (n i : ℕ) :
    (g • x).val n i = (x.val n i).map (g * ·) := rfl

/-- The space of block labellings up to simultaneous left translation. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Send a block labelling to its orbit. -/
def project : Total G → Space G := Quotient.mk _

/-- Every block labelling has an occupied slot, giving a covering chart. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    apply (continuous_generateFrom_iff (b := {U | ∃ n i a, U = slice n i a})).mpr
    rintro _ ⟨n, i, a, rfl⟩
    convert open_slice n i (g⁻¹ * a) using 1
    ext x
    change (g • x).val n i = some a ↔ x.val n i = some (g⁻¹ * a)
    rw [smul_val]
    cases x.val n i <;> simp [eq_inv_mul_iff_mul_eq]
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨m, hm⟩ := x.property
    obtain ⟨i, a, ha⟩ := hm.after m le_rfl
    refine ⟨slice m i a, (open_slice m i a).mem_nhds ha, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    change y.val m i = some a at hy
    change (g • y).val m i = some a at hg
    simpa [smul_val, hy] using hg

theorem project_smul (g : G) (x : Total G) : project (g • x) = project x :=
  quotient_covering.map_smul g

end TopologyByExample.CompactBlocks
