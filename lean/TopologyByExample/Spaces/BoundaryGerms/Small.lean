/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Push
public import TopologyByExample.Theorems.BoundaryGerms.Cozero
public import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Analysis.Real.Cardinality

/-!
# Separability, cozero complements and large dispersion sets

The ordinary square is a dense retract. Its vertical intervals
must all meet any dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

theorem separable : SeparableSpace Square :=
  old_dense.separableSpace square.old_open.continuous

theorem cozero : CozeroComplementedSpace Square :=
  (dense_retract_cozero square.old_open.continuous square.continuous_project
    old_dense square.section_old).mpr perfectlyNormal_cozeroComplemented

theorem not_dispersion : ¬ HasCountableDispersionSet Square := by
  rintro ⟨D, hc, hd⟩
  have : Uncountable I := by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_lt_continuum
  obtain ⟨x, -, hx⟩ := not_subset.mp (fun h ↦
    not_countable_univ ((hc.image (Prod.fst ∘ square.project)).mono h))
  let f (t : I) := square.old (x, t)
  have hf : Continuous f := square.old_open.continuous.comp (continuous_const.prodMk continuous_id)
  have hs : range f ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ h
    exact hx ⟨f t, h, rfl⟩
  have he := hd _ hs (isPreconnected_range hf) (mem_range_self 0) (mem_range_self 1)
  exact zero_ne_one (congrArg Prod.snd (square.section_old.injective he))

end TopologyByExample.BoundaryGerms
