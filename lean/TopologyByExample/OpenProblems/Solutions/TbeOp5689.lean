/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.Solutions.TbeOp5594
public import TopologyByExample.Theorems.OrderIntervals

/-!
# TBE-OP-5689: the open long ray is strongly locally homogeneous

We prove `FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous`. Every point `x` of
an open set `W` of the open long ray lies in an open interval `(l, u) ⊆ W`. The closed interval
`[l, u]` has a countable order-dense subset, so it is order-isomorphic to `[0, 1]`. Given two
points `a, b ∈ (l, u)`, transport to `[0, 1]` the order automorphism `t ↦ t ^ c` with
`c > 0` chosen so that it sends the image of `a` to that of `b`; it fixes the endpoints. Extended
by the identity outside `[l, u]` this gives an order automorphism of the open long ray, hence a
homeomorphism, which sends `a` to `b` and is the identity outside `(l, u)`. A short argument; not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5689

open Set TopologyByExample TopologyByExample.OpenProblems

section Extend

variable {X : Type*} [LinearOrder X] {l u : X}

/-- An order automorphism of `[l, u]` fixes `l`. -/
theorem orderIso_left (ψ : Icc l u ≃o Icc l u) (hl : l ∈ Icc l u) : ψ ⟨l, hl⟩ = ⟨l, hl⟩ := by
  refine le_antisymm ?_ (ψ ⟨l, hl⟩).property.1
  calc ψ ⟨l, hl⟩ ≤ ψ (ψ.symm ⟨l, hl⟩) := ψ.monotone (ψ.symm ⟨l, hl⟩).property.1
    _ = ⟨l, hl⟩ := ψ.apply_symm_apply _

/-- An order automorphism of `[l, u]` fixes `u`. -/
theorem orderIso_right (ψ : Icc l u ≃o Icc l u) (hu : u ∈ Icc l u) : ψ ⟨u, hu⟩ = ⟨u, hu⟩ := by
  refine le_antisymm (ψ ⟨u, hu⟩).property.2 ?_
  calc (⟨u, hu⟩ : Icc l u) = ψ (ψ.symm ⟨u, hu⟩) := (ψ.apply_symm_apply _).symm
    _ ≤ ψ ⟨u, hu⟩ := ψ.monotone (ψ.symm ⟨u, hu⟩).property.2

open scoped Classical in
/-- Extend an order automorphism of `[l, u]` by the identity. -/
def extendFun (ψ : Icc l u ≃o Icc l u) (z : X) : X :=
  if hz : z ∈ Icc l u then (ψ ⟨z, hz⟩).val else z

theorem extendFun_of_mem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∈ Icc l u) :
    extendFun ψ z = (ψ ⟨z, hz⟩).val := by simp [extendFun, hz]

theorem extendFun_of_notMem (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Icc l u) :
    extendFun ψ z = z := by simp [extendFun, hz]

theorem strictMono_extendFun (ψ : Icc l u ≃o Icc l u) : StrictMono (extendFun ψ) := by
  intro z₁ z₂ h
  by_cases h₁ : z₁ ∈ Icc l u <;> by_cases h₂ : z₂ ∈ Icc l u
  · rw [extendFun_of_mem ψ h₁, extendFun_of_mem ψ h₂]
    exact ψ.strictMono (show (⟨z₁, h₁⟩ : Icc l u) < ⟨z₂, h₂⟩ from h)
  · rw [extendFun_of_mem ψ h₁, extendFun_of_notMem ψ h₂]
    have hu : u < z₂ := by
      by_contra hc
      exact h₂ ⟨h₁.1.trans h.le, not_lt.1 hc⟩
    exact (ψ ⟨z₁, h₁⟩).property.2.trans_lt hu
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_mem ψ h₂]
    have hl : z₁ < l := by
      by_contra hc
      exact h₁ ⟨not_lt.1 hc, h.le.trans h₂.2⟩
    exact hl.trans_le (ψ ⟨z₂, h₂⟩).property.1
  · rw [extendFun_of_notMem ψ h₁, extendFun_of_notMem ψ h₂]
    exact h

theorem surjective_extendFun (ψ : Icc l u ≃o Icc l u) : Function.Surjective (extendFun ψ) := by
  intro y
  by_cases hy : y ∈ Icc l u
  · refine ⟨(ψ.symm ⟨y, hy⟩).val, ?_⟩
    rw [extendFun_of_mem ψ (ψ.symm ⟨y, hy⟩).property]
    simp
  · exact ⟨y, extendFun_of_notMem ψ hy⟩

/-- The order automorphism of `X` extending one of `[l, u]` by the identity. -/
def extend (ψ : Icc l u ≃o Icc l u) : X ≃o X :=
  (strictMono_extendFun ψ).orderIsoOfSurjective _ (surjective_extendFun ψ)

theorem extend_apply (ψ : Icc l u ≃o Icc l u) (z : X) : extend ψ z = extendFun ψ z := rfl

/-- The extension is the identity outside `(l, u)`. -/
theorem extend_of_notMem_Ioo (ψ : Icc l u ≃o Icc l u) {z : X} (hz : z ∉ Ioo l u) :
    extend ψ z = z := by
  rw [extend_apply]
  by_cases hz' : z ∈ Icc l u
  · rw [extendFun_of_mem ψ hz']
    rcases eq_or_lt_of_le hz'.1 with rfl | hl
    · rw [orderIso_left ψ hz']
    · rcases eq_or_lt_of_le hz'.2 with rfl | hu
      · rw [orderIso_right ψ hz']
      · exact absurd ⟨hl, hu⟩ hz
  · exact extendFun_of_notMem ψ hz'

end Extend

/-- For `0 < s, t < 1` the automorphism `x ↦ x ^ c`, `c = log t / log s`, of `[0, 1]` sends
`s` to `t`. -/
theorem exists_orderIso_unitInterval {s t : unitInterval} (hs0 : 0 < (s : ℝ)) (hs1 : (s : ℝ) < 1)
    (ht0 : 0 < (t : ℝ)) (ht1 : (t : ℝ) < 1) : ∃ g : unitInterval ≃o unitInterval, g s = t := by
  have hls : Real.log s < 0 := Real.log_neg hs0 hs1
  have hlt : Real.log t < 0 := Real.log_neg ht0 ht1
  have hc : 0 < Real.log t / Real.log s := div_pos_of_neg_of_neg hlt hls
  refine ⟨TbeOp5594.iccPow _ hc, Subtype.ext ?_⟩
  change (s : ℝ) ^ (Real.log t / Real.log s) = t
  rw [Real.rpow_def_of_pos hs0, mul_div_cancel₀ _ hls.ne, Real.exp_log ht0]

/-- Every nontrivial closed interval of the open long ray is order-isomorphic to `[0, 1]`. -/
theorem nonempty_orderIso_Icc {l u : OpenLongRay} (h : l < u) :
    Nonempty (Icc l u ≃o unitInterval) := by
  obtain ⟨D, hD, hd⟩ := LongRay.exists_countable_dense l.val u.val
  refine nonempty_orderIso_Icc_of_countable_dense h (D := Subtype.val ⁻¹' D)
    (hD.preimage Subtype.val_injective) fun x y hx hxy hy ↦ ?_
  obtain ⟨d, hdD, hxd, hdy⟩ := hd x.val y.val hx hxy hy
  exact ⟨⟨d, x.property.trans hxd⟩, hdD, hxd, hdy⟩

/-- TBE-OP-5689 holds: the open long ray is strongly locally homogeneous. -/
theorem proved : FrontierMined.PartialMatchOpenLongRayHasStronglyLocallyHomogeneous := by
  refine ⟨fun x W hW hxW ↦ ?_⟩
  obtain ⟨l, u, hxlu, hluW⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hxW)
  refine ⟨Ioo l u, isOpen_Ioo, hxlu, hluW, fun a ha b hb ↦ ?_⟩
  obtain ⟨e⟩ := nonempty_orderIso_Icc (hxlu.1.trans hxlu.2)
  have hl : l ∈ Icc l u := ⟨le_rfl, (hxlu.1.trans hxlu.2).le⟩
  have hu : u ∈ Icc l u := ⟨(hxlu.1.trans hxlu.2).le, le_rfl⟩
  have he0 : e ⟨l, hl⟩ = 0 :=
    le_antisymm ((e.monotone (e.symm 0).property.1).trans_eq (e.apply_symm_apply 0))
      unitInterval.nonneg'
  have he1 : e ⟨u, hu⟩ = 1 :=
    le_antisymm unitInterval.le_one'
      ((e.apply_symm_apply 1).symm.trans_le (e.monotone (e.symm 1).property.2))
  have hmem {z : OpenLongRay} (hz : z ∈ Ioo l u) : z ∈ Icc l u := Ioo_subset_Icc_self hz
  have hpos {z : OpenLongRay} (hz : z ∈ Ioo l u) : 0 < (e ⟨z, hmem hz⟩ : ℝ) := by
    have := e.strictMono (show (⟨l, hl⟩ : Icc l u) < ⟨z, hmem hz⟩ from hz.1)
    rw [he0] at this
    exact this
  have hlt {z : OpenLongRay} (hz : z ∈ Ioo l u) : (e ⟨z, hmem hz⟩ : ℝ) < 1 := by
    have := e.strictMono (show (⟨z, hmem hz⟩ : Icc l u) < ⟨u, hu⟩ from hz.2)
    rw [he1] at this
    exact this
  obtain ⟨g, hg⟩ := exists_orderIso_unitInterval (hpos ha) (hlt ha) (hpos hb) (hlt hb)
  let ψ : Icc l u ≃o Icc l u := e.trans (g.trans e.symm)
  refine ⟨(extend ψ).toHomeomorph, ?_, fun z hz ↦ extend_of_notMem_Ioo ψ hz⟩
  change extendFun ψ a = b
  rw [extendFun_of_mem ψ (hmem ha)]
  simp [ψ, hg]

end TopologyByExample.OpenProblems.Solutions.TbeOp5689
