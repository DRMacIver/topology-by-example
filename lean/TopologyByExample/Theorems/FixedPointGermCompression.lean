/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLocalGerm
public import TopologyByExample.Theorems.FixedPointCoreCompression
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Localising the germ of a compactly supported homeomorphism

Conjugating by a homeomorphism that is the identity near the
fixed point preserves the germ. The conjugacy can simultaneously
compress the given support into an arbitrary neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology

namespace TopologyByExample.FixedPointIndex.CanLocalize

variable {E X : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [MetricSpace X]

/-- At a fixed point in a chart, a homeomorphism supported in a compact
subset of the chart has realisations with arbitrarily small support. -/
theorem of_chart_compact {e : E → X} (he : IsOpenEmbedding e)
    {h : X ≃ₜ X} {o : X} (ho : o ∈ range e) (hf : h o = o)
    {K : Set X} (hk : IsCompact K) (hs : K ⊆ range e) (hfix : ∀ x ∉ K, h x = x) :
    CanLocalize h o := by
  intro U hu
  obtain ⟨g, -, hmap, hid⟩ := compress_chart_at he ho hk hs hu
  refine ⟨(g.symm.trans h).trans g, fun x hx ↦ ?_, ?_⟩
  · have hn : g.symm x ∉ K := fun h' ↦ hx ((g.apply_symm_apply x) ▸ hmap h')
    exact (congrArg g (hfix _ hn)).trans (g.apply_symm_apply _)
  have ht : Tendsto h (𝓝 o) (𝓝 o) := by
    simpa only [hf] using h.continuous.tendsto o
  filter_upwards [hid, hid.comp_tendsto ht] with x hx hx'
  have hsym : g.symm x = x := g.symm_apply_eq.mpr hx.symm
  change g (h (g.symm x)) = h x
  rw [hsym]
  exact hx'

/-- In Euclidean space a fixed point of any compactly supported
homeomorphism admits arbitrarily local realisations of its germ. -/
theorem of_compact {h : E ≃ₜ E} {o : E} (hf : h o = o)
    {K : Set E} (hk : IsCompact K) (hfix : ∀ x ∉ K, h x = x) :
    CanLocalize h o :=
  of_chart_compact IsOpenEmbedding.id (mem_range_self o) hf hk
    (fun x _ ↦ mem_range_self x) hfix

assert_standard_axioms of_chart_compact

end TopologyByExample.FixedPointIndex.CanLocalize
