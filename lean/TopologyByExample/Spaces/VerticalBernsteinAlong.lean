/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinLabels

/-!
# Agreement on a complex line

A dense Bernstein trace gives agreement along the entire line where the homeomorphism
is defined.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

variable {G : Subgroup Motion} {A X : Set V}

theorem line_agrees [Countable G] (hX : Bernstein X) (ha : A.Countable)
    {h : off X ≃ₜ off X} (hh : ∀ x : off X, x.val ∉ A → (h x).val ∈ orbit G x.val)
    (x y : off X) (hd : Distinct G x.val) (hne : x.val ≠ y.val) :
    ∃ g : G, g.val x.val = (h x).val ∧ g.val y.val = (h y).val := by
  let c := line x.val y.val
  let D := c ⁻¹' remainder X G A
  have hb : Bernstein D := line_remainder hX ha x.property.2 hd hne
  let k : D → off X := fun z ↦ ⟨c z.val, z.property.1⟩
  have hL : Continuous c := (diff_line _ _).continuous
  have hk : Continuous k := (hL.comp continuous_subtypeVal).subtype_mk _
  obtain ⟨g, hg⟩ := one_label (trace_sigma hb) G (continuous_subtypeVal.comp hk)
    (continuous_subtypeVal.comp (h.continuous.comp hk))
    (fun z ↦ z.property.2.1) (fun z ↦ hh _ z.property.2.2)
  have hc : IsClosed {z : off X | g.val z.val = (h z).val} :=
    isClosed_eq (g.val.continuous.comp continuous_subtypeVal)
      (continuous_subtypeVal.comp h.continuous)
  obtain ⟨F, hF, he⟩ := IsInducing.subtypeVal.isClosed_iff.mp hc
  have e (z : off X) : z.val ∈ F ↔ g.val z.val = (h z).val := Set.ext_iff.mp he _
  have hD : D ⊆ c ⁻¹' F := fun z hz ↦ (e (k ⟨z, hz⟩)).mpr (hg _)
  have : PerfectSpace ℂ := perfectSpace_of_module ℝ _
  have all (t : ℂ) : c t ∈ F := closure_minimal hD (hF.preimage hL) (hb.dense t)
  exact ⟨g, (e x).mp (by simpa only [c, line_zero] using all 0),
    (e y).mp (by simpa only [c, line_one] using all 1)⟩

end TopologyByExample.VerticalBernstein
