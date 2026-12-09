/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Retractions of Sakai's ordinal space

Cutting the ordinal coordinate at a countable height gives a continuous idempotent map.
Its range embeds in the product of the real line with a countable ordinal interval, so the
range is second countable and has a countable network.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- Retain the real coordinate and truncate the ordinal coordinate at height `a`. -/
noncomputable def retract (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) : X φ :=
  ⟨(x.val.1, min x.val.2 a), (min_le_left _ _).trans x.property⟩

/-- Truncation is continuous in the order topology. -/
theorem continuous_retract (φ : ℝ → OmegaOne) (a : OmegaOne) : Continuous (retract φ a) :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk
    ((continuous_snd.comp continuous_subtypeVal).min continuous_const)).subtype_mk _

/-- Points at or below the chosen height are fixed. -/
theorem retract_eq_of_le {φ : ℝ → OmegaOne} {a : OmegaOne} {x : X φ} (hx : x.val.2 ≤ a) :
    retract φ a x = x := Subtype.ext (Prod.ext rfl (min_eq_left hx))

/-- Cutting an already truncated point leaves it unchanged. -/
theorem retract_idem (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) :
    retract φ a (retract φ a x) = retract φ a x := retract_eq_of_le (min_le_right _ _)

/-- The range of a truncation is second countable. -/
theorem secondCountable_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    SecondCountableTopology (range (retract φ a)) := by
  let R := range (retract φ a)
  have h (y : R) : y.val.val.2 ≤ a := by
    obtain ⟨x, hx⟩ := y.property
    rw [← hx]
    exact min_le_right _ _
  let e (y : R) : ℝ × Iic a := (y.val.val.1, ⟨y.val.val.2, h y⟩)
  let p (y : ℝ × Iic a) : ℝ × OmegaOne := (y.1, y.2.val)
  have hc : Continuous (fun y : R => y.val.val) := continuous_subtypeVal.comp continuous_subtypeVal
  have he : IsEmbedding e := IsEmbedding.of_comp
    ((continuous_fst.comp hc).prodMk ((continuous_snd.comp hc).subtype_mk _))
    (g := p) (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact he.secondCountableTopology

/-- Each truncation has countable network in its range. -/
theorem countableNetwork_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    HasCountableNetwork (range (retract φ a)) := by
  have := secondCountable_range_retract φ a
  let R := range (retract φ a)
  refine ⟨countableBasis R, countable_countableBasis R, ?_⟩
  intro U hU x hx
  exact (isBasis_countableBasis R).exists_subset_of_mem_open hx hU

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
