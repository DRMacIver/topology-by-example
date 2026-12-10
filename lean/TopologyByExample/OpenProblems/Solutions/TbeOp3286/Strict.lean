/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4194
public import Mathlib.Topology.Algebra.Order.Field

/-!
# Strict minimality of an ordered field as a one-dimensional vector space

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

private theorem zero_basis (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [TopologicalSpace K] [OrderTopology K] :
    (𝓝 (0 : K)).HasBasis (fun r : K ↦ 0 < r) (fun r ↦ {x : K | |x| < r}) := by
  simpa using nhds_basis_abs_sub_lt (0 : K)

private theorem continuous_coordinates {K V : Type} [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [TopologicalSpace K] [OrderTopology K] [AddCommGroup V]
    [TopologicalSpace V] [IsTopologicalAddGroup V] [T2Space V] (e : V ≃+ K)
    (hm : Continuous (fun p : K × V ↦ e.symm (p.1 * e p.2))) : Continuous e := by
  have h1 : e.symm 1 ≠ 0 := fun h ↦ (one_ne_zero (α := K)) (by simpa using congrArg e h)
  have hU : {e.symm 1}ᶜ ∈ 𝓝 (e.symm ((0 : K) * e 0)) := by
    simp only [zero_mul, map_zero]
    exact isClosed_singleton.isOpen_compl.mem_nhds (fun h ↦ h1 h.symm)
  have hp := hm.continuousAt (x := (0, 0)) hU
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.mp hp
  obtain ⟨r, hr, hrA⟩ := (zero_basis K).mem_iff.mp hA
  have bound (v : V) (hv : v ∈ B) : |e v| ≤ r⁻¹ := by
    by_contra! h
    have hpos := (inv_pos.mpr hr).trans h
    have hn : e v ≠ 0 := abs_pos.mp hpos
    have small : |(e v)⁻¹| < r := by
      rw [abs_inv]
      exact (inv_lt_comm₀ hpos hr).mpr h
    have ex := hAB (Set.mk_mem_prod (hrA small) hv)
    exact ex (by simp [hn])
  apply continuous_of_tendsto_nhds_zero e
  apply (zero_basis K).tendsto_right_iff.mpr
  intro δ hδ
  obtain ⟨c, hc, hcδ⟩ := exists_pos_mul_lt hδ r⁻¹
  have m : Continuous (fun v : V ↦ e.symm (c⁻¹ * e v)) :=
    hm.comp (continuous_const.prodMk continuous_id)
  have pre := m.continuousAt (x := 0) (by simpa using hB : B ∈ 𝓝 (e.symm (c⁻¹ * e 0)))
  filter_upwards [pre] with v hv
  have h := bound _ hv
  simp only [AddEquiv.apply_symm_apply, abs_mul, abs_inv, abs_of_pos hc] at h
  have he : |e v| ≤ c * r⁻¹ := by
    calc |e v| = c * (c⁻¹ * |e v|) := by field_simp
         _ ≤ c * r⁻¹ := mul_le_mul_of_nonneg_left h hc.le
  exact he.trans_lt (by rwa [mul_comm])

/-- Scalar multiplication by an order-topologized field detects its usual topology on
any Hausdorff one-dimensional topological vector space. -/
theorem ordered_strict (K : Type) [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [t : TopologicalSpace K] [OrderTopology K]
    (t' : TopologicalSpace K) (hle : t ≤ t') (ht : @T2Space K t')
    (ha : @Continuous (K × K) K (@instTopologicalSpaceProd K K t' t') t' (fun p ↦ p.1 + p.2))
    (hn : @Continuous K K t' t' (fun x ↦ -x))
    (hm : @Continuous (K × K) K (@instTopologicalSpaceProd K K t t') t' (fun p ↦ p.1 * p.2)) :
    t' = t := by
  let top : @IsTopologicalAddGroup K t' _ :=
    { toContinuousAdd := ⟨ha⟩, toContinuousNeg := ⟨hn⟩ }
  have back := @continuous_coordinates K K _ _ _ t _ _ t' top ht (AddEquiv.refl K) hm
  exact le_antisymm (continuous_id_iff_le.mp back) hle

end TopologyByExample.OpenProblems.Solutions.TbeOp3286
