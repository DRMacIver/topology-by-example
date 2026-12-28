/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Ideal
public import TopologyByExample.Forcing.Boolean.Tukey

/-!
# Four cardinal characteristics of a Boolean-valued ideal

Membership and inclusion on the full ideal are Tukey equivalent to
membership and inclusion on any basis. Taking the two duals gives the
other two characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal

namespace BooleanRelation

variable {B X Y : Type u} [CompleteBooleanAlgebra B]
    {E : X → X → B} {F : X → Y → B} {κ : Cardinal.{u}}

theorem subsetValue_mono {M M' N N' : X → B} (h : M' ≤ M) (k : N ≤ N') :
    subsetValue M N ≤ subsetValue M' N' := by
  refine iInf_mono fun x => le_himp_iff.mpr ?_
  exact (inf_le_inf_left _ (h x)).trans ((le_himp_iff.mp le_rfl).trans (k x))

@[simp]
theorem dual_dual (R : X → Y → B) : dual (dual R) = R := by
  funext x y
  exact compl_compl _

namespace IdealBasis

variable (h : IdealBasis E F)
include h

theorem codes_to_sets : Tukey F (member (E := E) (F := F)) := by
  choose g hg using h.cover
  exact ⟨id, g, fun x M => hg M x⟩

theorem sets_to_codes : Tukey (member (E := E) (F := F)) F :=
  ⟨id, h.asSet, fun _ _ => le_rfl⟩

theorem inclusion_to_codes : Tukey (inclusion (E := E) (F := F)) (codeInclusion F) := by
  choose g hg using h.cover
  exact ⟨g, h.asSet, fun M _ => subsetValue_mono (hg M) le_rfl⟩

theorem codes_to_inclusion : Tukey (codeInclusion F) (inclusion (E := E) (F := F)) := by
  choose g hg using h.cover
  exact ⟨h.asSet, g, fun _ M => subsetValue_mono le_rfl (hg M)⟩

/-- Covering number. -/
theorem cov (hc : Minimum F κ) : Minimum (member (E := E) (F := F)) κ :=
  hc.transfer h.codes_to_sets h.sets_to_codes

/-- Uniformity number. -/
theorem non (hn : Minimum (dual F) κ) : Minimum (dual (member (E := E) (F := F))) κ :=
  hn.transfer h.sets_to_codes.dual h.codes_to_sets.dual

/-- Cofinality. -/
theorem cof (hc : Minimum (codeInclusion F) κ) : Minimum (inclusion (E := E) (F := F)) κ :=
  hc.transfer h.codes_to_inclusion h.inclusion_to_codes

/-- Additivity. -/
theorem add (ha : Minimum (dual (codeInclusion F)) κ) :
    Minimum (dual (inclusion (E := E) (F := F))) κ :=
  ha.transfer h.inclusion_to_codes.dual h.codes_to_inclusion.dual

end IdealBasis

end BooleanRelation

end TopologyByExample.Forcing
