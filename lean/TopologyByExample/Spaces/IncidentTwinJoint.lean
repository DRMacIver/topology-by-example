/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinSeparators

/-!
# Uniform variation implies joint continuity

Compare a varying function at a varying point with the original
function at that same point before comparing the two arguments.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.UrysohnSeparators

open Set Filter Topology

variable {X : Type*} [TopologicalSpace X]

/-- Uniform control of the functions makes their evaluation jointly continuous. -/
theorem joint_continuous {f : Pairs X → C(X, ℝ)}
    (h : ∀ p ε, 0 < ε → ∃ U : Set (Pairs X), IsOpen U ∧ p ∈ U ∧
      ∀ q ∈ U, ∀ x, |f q x - f p x| < ε) :
    Continuous fun z : Pairs X × X ↦ f z.1 z.2 := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨p, x⟩
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨U, ho, hp, hu⟩ := h p (ε / 2) (half_pos hε)
  have hx : ∀ᶠ y in 𝓝 x, dist (f p y) (f p x) < ε / 2 :=
    Metric.tendsto_nhds.mp (f p).continuous.continuousAt (ε / 2) (half_pos hε)
  filter_upwards [prod_mem_nhds (ho.mem_nhds hp) hx] with z hz
  refine lt_of_le_of_lt (dist_triangle _ (f p z.2) _) ?_
  have hu' := hu z.1 hz.1 z.2
  rw [← Real.dist_eq] at hu'
  exact (add_lt_add hu' hz.2).trans_eq (add_halves ε)

theorem Strong.weak (h : Strong X) : Weak X := by
  obtain ⟨ht, f, -, hn, hu⟩ := h
  let F := fun z : Pairs X × X ↦ f z.1 z.2
  have hf : Continuous F := joint_continuous hu
  let l := fun p : Pairs X ↦ f p p.val.1
  let r := fun p : Pairs X ↦ f p p.val.2
  have hl : Continuous l :=
    hf.comp (continuous_id.prodMk (continuous_fst.comp continuous_subtypeVal))
  have hr : Continuous r :=
    hf.comp (continuous_id.prodMk (continuous_snd.comp continuous_subtypeVal))
  have he (p : Pairs X) : r p - l p ≠ 0 := sub_ne_zero.mpr (hn p).symm
  refine ⟨ht, fun z ↦ (F z - l z.1) / (r z.1 - l z.1),
    (hf.sub (hl.comp continuous_fst)).div ((hr.sub hl).comp continuous_fst)
      (fun z ↦ he z.1), fun p ↦ ⟨?_, ?_⟩⟩
  · exact (show (l p - l p) / (r p - l p) = 0 by rw [sub_self, zero_div])
  exact div_self (he p)

end TopologyByExample.UrysohnSeparators
