/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.Banach.Reflexivity.Dentability

/-!
# Metrizability of norm-separable weakly compact sets

Choose norming functionals for a countable dense family of differences
of points in the set. They separate the points, hence give an embedding
of the weakly compact set into a countable product of real lines. In
particular the weak closure of a sequence in a weakly compact set is
metrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {s : Set (WeakSpace ℝ E)}

/-- A norm-separable weakly compact set is metrizable in its weak topology. -/
theorem metrizableSpace_of_isCompact_weak_of_isSeparable (hc : IsCompact s)
    (hs : IsSeparable ((toWeakSpace ℝ E) ⁻¹' s)) : MetrizableSpace s := by
  let W := toWeakSpace ℝ E
  let T := W ⁻¹' s
  let D := (fun p : E × E ↦ p.1 - p.2) '' (T ×ˢ T)
  have hd : IsSeparable D := (hs.prod hs).image (continuous_fst.sub continuous_snd)
  obtain ⟨d, hdc, hd'⟩ := hd
  have := hdc.to_subtype
  choose f hf he using fun i : d ↦ exists_dual_vector'' ℝ i.val
  let L (x : s) (i : d) := WeakSpace.pairing ℝ E x.val (f i)
  have hL : Continuous L := continuous_pi fun _ ↦ by unfold L; fun_prop
  have hi : Function.Injective L := by
    intro x y hxy
    let z := W.symm x.val - W.symm y.val
    have hz : z ∈ D := mem_image_of_mem _ (show (W.symm x.val, W.symm y.val) ∈ T ×ˢ T from
      ⟨by simp [T], by simp [T]⟩)
    have hb : ∀ v ∈ d, ‖v‖ ≤ ‖v - z‖ := by
      intro v hv
      let i : d := ⟨v, hv⟩
      have h0 : f i z = 0 := by
        rw [show z = W.symm x.val - W.symm y.val from rfl, map_sub, sub_eq_zero]
        exact congrFun hxy i
      calc
        ‖v‖ = ‖f i (v - z)‖ := by
          rw [map_sub, h0, sub_zero, show v = i.val from rfl, he]
          simp
        _ ≤ 1 * ‖v - z‖ := (f i).le_of_opNorm_le (hf i) _
        _ = ‖v - z‖ := one_mul _
    have hzero : z = 0 := by
      simpa using le_on_closure hb (by fun_prop) (by fun_prop) (hd' hz)
    exact Subtype.ext (W.symm.injective (sub_eq_zero.mp hzero))
  have := isCompact_iff_compactSpace.mp hc
  exact (hL.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- Every sequence with compact weak closure admits a weakly convergent subsequence. -/
theorem tendsto_subseq_of_isCompact_weak_closure {u : ℕ → WeakSpace ℝ E}
    (hc : IsCompact (closure (range u))) :
    ∃ x ∈ closure (range u), ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x) := by
  let K := closure (range u)
  have hs : IsSeparable ((toWeakSpace ℝ E) ⁻¹' K) := by
    have hs := isSeparable_weak_closure
      (((countable_range u).preimage (toWeakSpace ℝ E).injective).isSeparable)
    rwa [image_preimage_eq _ (toWeakSpace ℝ E).surjective] at hs
  have : MetrizableSpace K := metrizableSpace_of_isCompact_weak_of_isSeparable hc hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  let v (n : ℕ) : K := ⟨u n, subset_closure (mem_range_self n)⟩
  obtain ⟨y, φ, hφ, ht⟩ := CompactSpace.tendsto_subseq v
  exact ⟨y, y.property, φ, hφ, continuous_subtypeVal.continuousAt.tendsto.comp ht⟩

end TopologyByExample.Banach
