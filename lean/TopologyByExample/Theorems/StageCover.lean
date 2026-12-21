/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StageLabels

/-!
# Translation of finite labels on the incidence ray

Translating every occupied label preserves the support and all label
ratios, hence leaves the stage constraints intact. Separating
neighbourhoods pull back along the projection to the label coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.StageLabels

variable {G : Type*} [Group G] [Countable G]

/-- Common left translation does not change the ratios or the occupied positions. -/
theorem Valid.smul {x : FiniteLabels.Total G} {m : ℕ} (h : Valid x m) (g : G) :
    Valid (g • x) m where
  bound i hi := by simp [FiniteLabels.smul_val, h.bound i hi]
  ratios := by
    rintro a ⟨i, ha⟩ b ⟨j, hb⟩
    rw [FiniteLabels.smul_val, Option.map_eq_some_iff] at ha hb
    obtain ⟨a, ha, rfl⟩ := ha
    obtain ⟨b, hb, rfl⟩ := hb
    simpa only [mul_inv_rev, mul_assoc, inv_mul_cancel_left] using
      h.ratios a ⟨i, ha⟩ b ⟨j, hb⟩

instance : MulAction G (Total G) where
  smul g x := ⟨(g • x.val.1, x.val.2), x.property.smul g⟩
  one_smul x := Subtype.ext (Prod.ext (one_smul G x.val.1) rfl)
  mul_smul g h x := Subtype.ext (Prod.ext (mul_smul g h x.val.1) rfl)

theorem smul_stage (g : G) (x : Total G) : (g • x).val.2 = x.val.2 := rfl

theorem smul_total (g : G) (x : Total G) : (g • x).val.1 = g • x.val.1 := rfl

theorem smul_val (g : G) (x : Total G) (i : ℕ) :
    (g • x).val.1.val.val i = (x.val.1.val.val i).map (g * ·) := rfl

/-- Finite labels on a ray up to simultaneous left translation. -/
abbrev Space (G : Type*) [Group G] [Countable G] := Quotient (MulAction.orbitRel G (Total G))

/-- Send a staged labelling to its orbit. -/
def project : Total G → Space G := Quotient.mk _

/-- The separating neighbourhoods on finite labellings also separate the staged labellings. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    have h := FiniteLabels.quotient_covering.continuous_const_smul g
    have hc : Continuous (fun x : FiniteLabels.Total G × Stage ↦ (g • x.1, x.2)) :=
      (h.comp continuous_fst).prodMk continuous_snd
    exact (hc.comp continuous_subtypeVal).subtype_mk (fun x : Total G ↦ x.property.smul g)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨U, hu, hd⟩ := FiniteLabels.quotient_covering.disjoint x.val.1
    have h : Continuous (fun y : Total G ↦ y.val.1) := continuous_fst.comp continuous_subtypeVal
    refine ⟨_, h.continuousAt.preimage_mem_nhds hu, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    exact hd g ⟨g • y.val.1, ⟨y.val.1, hy, rfl⟩, hg⟩

theorem project_smul (g : G) (x : Total G) : project (g • x) = project x :=
  quotient_covering.map_smul g

end TopologyByExample.StageLabels
