/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphStudy
public import TopologyByExample.Theorems.JonesOpenControl
public import TopologyByExample.Spaces.JonesOpenGaps
public import TopologyByExample.Spaces.JonesOpenSmall
public import TopologyByExample.Spaces.JonesOpenSplice

/-!
# Failure of compact-open inversion on additive Jones graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.JonesGraph.Example

variable {A : Example}

/-- Even evaluation of the inverse at the origin is discontinuous at the identity. -/
theorem not_inverse_evaluation (h : Linear A.graph) :
    let : TopologicalSpace (A.graph ≃ₜ A.graph) := compactOpenHomeoTopology A.graph
    ¬ ContinuousAt (fun f : A.graph ≃ₜ A.graph ↦ f.symm (A.axis.symm 0))
      (Homeomorph.refl A.graph) := by
  intro _ hg
  let p := A.axis.symm 0
  let V := {x : A.graph | x.val.2 < 1}
  have ho : IsOpen V := isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hp : p ∈ V := by
    change (A.point 0).2 < 1
    rw [graph_zero h]
    exact zero_lt_one
  obtain ⟨K, hk, U, hu, he⟩ := CompactOpenHomeoGroup.inverse_control (p := p) hg ho hp
  obtain ⟨a, b, c, d, hab, hb, hc, hcd, hs⟩ := A.two_gaps hk hu
  let W := Ioo b c ×ˢ Ioi (1 : ℝ)
  have hw : W.Nonempty := ⟨(0, 2), ⟨hb, hc⟩, show (1 : ℝ) < 2 by norm_num⟩
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp A.dense W
    (isOpen_Ioo.prod isOpen_Ioi) hw
  let t := y.1
  have hU := inter_mem hu (A.continuous_axis.continuousAt (x := p)
    (isOpen_Ioo.mem_nhds (show A.axis p ∈ Ioo b c by simpa [p] using And.intro hb hc)))
  have hK := (hk.insert (A.axis.symm b)).insert (A.axis.symm c)
  obtain ⟨r, hr, hr', hq⟩ := small_contraction h hK hU t
  let q (x : ℝ) := -(r * t) + r * x
  have hb' : b ≤ q b := by
    have ht := (hq _ (mem_insert_of_mem _ (mem_insert _ _))).2
    rw [mem_preimage, axis_lift, Equiv.apply_symm_apply] at ht
    exact ht.1.le
  have hc' : q c ≤ c := by
    have ht := (hq _ (mem_insert _ _)).2
    rw [mem_preimage, axis_lift, Equiv.apply_symm_apply] at ht
    exact ht.2.le
  obtain ⟨e, hf, hl⟩ := splice h hab (hb.trans hc) hcd hr hr' hb' hc'
  have hm : e.symm p ∈ V := by
    apply he
    intro x hx
    by_cases hi : A.axis x ∈ Ioo a d
    · obtain ⟨hw, hm⟩ := hs x hx hi
      rw [hl x hw]
      exact Or.inr ⟨hm, (hq x (mem_insert_of_mem _ (mem_insert_of_mem _ hx))).1⟩
    exact Or.inl (hf x hi)
  have ht : e.symm p = ⟨y, hy'⟩ := by
    apply e.symm_apply_eq.mpr
    rw [hl _ (Ioo_subset_Icc_self hy.1)]
    exact congrArg A.axis.symm (show (0 : ℝ) = -(r * t) + r * t by ring)
  rw [ht] at hm
  exact (show 1 < y.2 from hy.2).not_ge (le_of_lt (show y.2 < 1 from hm))

theorem not_compact_open (h : Linear A.graph) : ¬CompactOpenHomeoGroup A.graph := by
  intro hg
  exact not_inverse_evaluation h (CompactOpenHomeoGroup.inverse_evaluation _)

end TopologyByExample.JonesGraph.Example
