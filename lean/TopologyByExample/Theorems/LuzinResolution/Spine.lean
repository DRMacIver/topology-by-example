/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Windows
import Mathlib.Tactic.FunProp

/-!
# Contracting the positive part near a site

First move within each slice to the distinguished centre. Then
move along the graph of centres towards the distinguished fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ}

namespace Window

variable (W : Window E)

/-- The parameter on the way to the central slice. -/
noncomputable def along (s : I) (p : above W.region) : ℝ :=
  mix s (t p.val) W.x

theorem along_bound (s : I) (p : above W.region) : |W.along s p| ≤ 1 :=
  mix_unit _ (abs_t _) W.hx

theorem along_near (s : I) (p : above W.region) : |W.along s p - W.x| < W.ρ :=
  mix_close s p.property.2.1 (by simpa using W.hρ)

/-- A path along the graph from the centre at the original
parameter to the centre at the site. -/
noncomputable def spine (s : I) (p : above W.region) : Space E :=
  W.graph (W.along s p) (W.along_bound s p) (W.along_near s p)

theorem spine_mem (s : I) (p : above W.region) : W.spine s p ∈ above W.region :=
  W.graph_mem _ _ _

theorem continuous_spine :
    Continuous fun a : I × above W.region ↦ W.spine a.1 a.2 := by
  refine continuous_positive ?_ fun a ↦ (W.spine_mem a.1 a.2).1
  change Continuous fun a : I × above W.region ↦
    (W.along a.1 a.2, W.displacement (W.along a.1 a.2), W.b)
  have hc : Continuous fun a : I × above W.region ↦ W.along a.1 a.2 := by
    unfold along mix
    fun_prop
  unfold displacement
  exact hc.prodMk (((continuous_const.add (hc.sub continuous_const).abs).mul
    continuous_const |>.sub ((continuous_signal _).comp hc)).prodMk continuous_const)

/-- A contraction of the positive part in the prescribed region. -/
theorem contracts : ContractibleSpace (above W.region) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ?_
  let f : C(above W.region, above W.region) :=
    ⟨fun p ↦ ⟨W.spine 0 p, W.spine_mem 0 p⟩,
      (W.continuous_spine.comp (continuous_const.prodMk continuous_id)).subtype_mk _⟩
  have hf : (ContinuousMap.id (above W.region)).Homotopic f := by
    refine homotopic_segment (fun p ↦ p.property.1) (fun p ↦ (W.spine_mem 0 p).1)
      (fun s p ↦ ⟨segment_positive _ p.property.1 (W.spine_mem 0 p).1,
        W.segment_mem s p.property (W.spine_mem 0 p) ?_⟩)
    exact (mix_zero _ _).symm
  let h := show |(W.x : ℝ) - W.x| < W.ρ by simpa using W.hρ
  let q : above W.region := ⟨W.graph W.x W.hx h, W.graph_mem W.x W.hx h⟩
  refine ⟨q, hf.trans (homotopic_in _ W.continuous_spine
    (fun a ↦ W.spine_mem a.1 a.2) (fun _ ↦ rfl) ?_)⟩
  intro p
  apply eq_of_base (W.spine_mem 1 p).1
  have h₁ : W.along 1 p = W.x := mix_one _ _
  exact Prod.ext h₁ (Prod.ext (congrArg W.displacement h₁) rfl)

end Window

end TopologyByExample.LuzinResolution
