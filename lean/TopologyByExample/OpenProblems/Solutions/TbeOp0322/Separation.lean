/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.Regular
import Mathlib.Topology.UrysohnsLemma

/-!
# Characters separate points of locally compact abelian groups

Use the regular representation on Haar `L²`. A compactly supported continuous function
detects any specified nonidentity element. Averaging a small set of translates then gives
an element of the double commutant which detects the same element and has norm-continuous
orbit, allowing us to apply Gelfand duality.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open MeasureTheory
open scoped ComplexInnerProductSpace

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

section Haar

variable [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]

private theorem moved [T2Space G] [LocallyCompactSpace G] (g : G) (hg : g ≠ 1) :
    ∃ v, translation μ g v ≠ v := by
  obtain ⟨f, hfg, hf1, hfc, -⟩ := exists_continuous_one_zero_of_isCompact
    isCompact_singleton isClosed_singleton (disjoint_singleton.mpr hg)
  let k : G → ℂ := Complex.ofReal ∘ f
  have hk : Continuous k := Complex.continuous_ofReal.comp f.continuous
  have hs : HasCompactSupport k := hfc.comp_left Complex.ofReal_zero
  have hl : MemLp k 2 μ := hk.memLp_of_hasCompactSupport hs
  let v := hl.toLp k
  refine ⟨v, fun he => ?_⟩
  have hv : ⇑v =ᵐ[μ] k := hl.coeFn_toLp
  have hm := measurePreserving_mul_left μ g⁻¹
  have ht : ⇑(translation μ g v) =ᵐ[μ] k ∘ (g⁻¹ * ·) :=
    (Lp.coeFn_compMeasurePreserving v hm).trans (hm.quasiMeasurePreserving.ae_eq_comp hv)
  rw [he] at ht
  have h := Measure.eq_of_ae_eq (hv.symm.trans ht) hk (hk.comp (continuous_const_mul _))
  have hg' : f g = 1 := hfg (mem_singleton _)
  have h1 : f 1 = 0 := hf1 (mem_singleton _)
  simpa [k, hg', h1] using congrFun h g

end Haar

/-- Continuous circle-valued characters separate points in every locally compact Hausdorff
abelian group. -/
theorem characters_separate [LocallyCompactSpace G] [T2Space G] (g : G) (hg : g ≠ 1) :
    ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1 := by
  let : MeasurableSpace G := borel G
  have : BorelSpace G := ⟨rfl⟩
  let μ : Measure G := Measure.haar
  obtain ⟨v, hv⟩ := moved μ g hg
  exact character_of_unitary μ (translation μ)
    (fun w => continuous_translate μ ENNReal.ofNat_ne_top w)
    (fun x w => (Lp.compMeasurePreservingₗᵢ ℂ _
      (measurePreserving_mul_left μ x⁻¹)).norm_map w)
    (translation_star μ) g v hv

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
