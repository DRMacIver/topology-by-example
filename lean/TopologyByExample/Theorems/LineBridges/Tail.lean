/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Retain
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Strong connectedness after finite deletion

No old point can be isolated. A dense marked row therefore
remains dense after discarding any finite initial segment, and
a late enough tail avoids all the deleted points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] [T2Space Y] (D : Rows Y I)

omit [T2Space Y] in
/-- A dense sequence of distinct marked points rules out isolated points. -/
theorem puncture {i : I} (hd : D.DenseRow i) (y : Y) : NeBot (𝓝[≠] y) := by
  by_contra ho
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at ho
  obtain ⟨_, hy, n, hn⟩ := mem_closure_iff.mp (hd y) _ ho (mem_singleton y)
  have he : D.chart (i, n) 0 = y := hn.trans hy
  rw [← he] at ho
  have hs : IsOpen ({(0 : ℝ)} : Set ℝ) := by
    have hm := ho.preimage (D.opened (i, n)).continuous
    have eq : D.chart (i, n) ⁻¹' {D.chart (i, n) 0} = {0} :=
      Set.ext fun _ ↦ (D.opened (i, n)).injective.eq_iff
    rwa [eq] at hm
  exact (NeBot.ne (inferInstance : NeBot (𝓝[≠] (0 : ℝ))))
    ((isOpen_singleton_iff_punctured_nhds 0).mp hs)

theorem tail_dense {i : I} (hd : D.DenseRow i) (k : ℕ) :
    DenseRange (fun n : ℕ ↦ D.mark (i, k + n)) := by
  have := D.puncture hd
  let f (n : ℕ) := D.mark (i, n)
  apply (Dense.sdiff_finite (show Dense (range f) from hd)
    ((finite_Iio k).image f)).mono
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  have hnk : k ≤ n := le_of_not_gt fun h ↦ hn ⟨n, h, rfl⟩
  exact ⟨n - k, congrArg f (Nat.add_sub_of_le hnk)⟩

/-- Deleting any finite set leaves a tail of the dense row untouched. -/
theorem finite_deletion {i : I} (hd : D.DenseRow i) {F : Set D.Space} (hf : F.Finite) :
    StronglyConnectedSpace ↥(Fᶜ : Set D.Space) := by
  have hp := hf.preimage D.point_injective.injOn
  have hb := hf.preimage D.joint_injective.injOn
  obtain ⟨k, hk⟩ := ((hp.union hb).image Prod.snd).bddAbove
  have hs (n : ℕ) : (i, k + 1 + n) ∉ D.point ⁻¹' F ∪ D.joint ⁻¹' F := by
    intro h
    exact (show k < k + 1 + n by omega).not_ge (hk (mem_image_of_mem Prod.snd h))
  exact (D.contains_tail (D.tail_dense hd (k + 1))
    (fun n h ↦ hs n (.inl h)) (fun n h ↦ hs n (.inr h))).2

theorem no_cut {i : I} (hd : D.DenseRow i) : ¬ HasCutPoint D.Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_point
  have := D.finite_deletion hd (finite_singleton x)
  exact hx (isPreconnected_iff_preconnectedSpace.mpr
    StronglyConnectedSpace.preconnectedSpace)

end Rows

end TopologyByExample.LineBridges
