/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.UnitaryTransversals.Stabilizers
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Compactness of finite tuples of phases

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable [t : TopologicalSpace (UnitarySOT H)] [IsTopologicalGroup (UnitarySOT H)]
  [T2Space (UnitarySOT H)]

/-- If all sufficiently small unitaries preserve each test line, their phase tuples belong to
a compact torus. The isolation assumption then forces the identity to have a finite neighborhood. -/
theorem discrete_of_phases (W : Set (UnitarySOT H)) (hW : W ∈ 𝓝 1)
    (F : Finset H) (r : ℝ) (hr : 0 < r)
    (hiso : ∀ g ∈ W, (∀ v ∈ F, dist (g v) v < r) → g = 1)
    (hp : ∀ v ∈ F, ∀ᶠ g : UnitarySOT H in 𝓝 1, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v) :
    DiscreteTopology (UnitarySOT H) := by
  classical
  let d := fun p : UnitarySOT H × UnitarySOT H => p.1⁻¹ * p.2
  have hd : Continuous d := continuous_fst.inv.mul continuous_snd
  have hpair : d ⁻¹' W ∈ 𝓝 (1, 1) := hd.continuousAt.preimage_mem_nhds (by simpa [d] using hW)
  obtain ⟨S,hS,T,hT,hST⟩ := mem_nhds_prod_iff.mp hpair
  let B := S ∩ T ∩ {g : UnitarySOT H | ∀ v ∈ F, ∃ a : ℂ, ‖a‖ = 1 ∧ a • v = g v}
  have hB : B ∈ 𝓝 1 := inter_mem (inter_mem hS hT) (F.eventually_all.mpr hp)
  apply discreteTopology_of_isOpen_singleton_one
  apply isOpen_singleton_of_finite_mem_nhds 1 hB
  by_contra hb
  let : Infinite B := Set.infinite_coe_iff.mpr hb
  let g := Infinite.natEmbedding B
  choose a ha he using fun (n : ℕ) (v : F) => (g n).property.2 v v.property
  have hball (n : ℕ) : a n ∈ Metric.closedBall (0 : F → ℂ) 1 := by
    rw [Metric.mem_closedBall,dist_zero_right,pi_norm_le_iff_of_nonneg zero_le_one]
    exact fun v => (ha n v).le
  obtain ⟨z,_,φ,hφ,hz⟩ := (isCompact_closedBall _ _).tendsto_subseq hball
  let C := 1 + ∑ v ∈ F, ‖v‖
  have hC : 0 < C := by dsimp [C]; positivity
  obtain ⟨k,hk⟩ := Metric.cauchySeq_iff.mp hz.cauchySeq (r/C) (div_pos hr hC)
  let m := φ k
  let n := φ (k+1)
  have hclose : ‖a n - a m‖ < r/C := by
    simpa only [Function.comp_apply, dist_eq_norm] using hk (k+1) (Nat.le_succ k) k le_rfl
  let x := (g m).val
  let y := (g n).val
  have hxy : x⁻¹ * y ∈ W := hST (show (x,y) ∈ S ×ˢ T from
    ⟨(g m).property.1.1,(g n).property.1.2⟩)
  have hid := hiso _ hxy (by
    intro v hv
    let w : F := ⟨v,hv⟩
    have hvC : ‖v‖ ≤ C := by
      have h := Finset.single_le_sum (f := fun u : H => ‖u‖) (fun u _ => norm_nonneg u) hv
      dsimp [C]
      linarith
    have hc : ‖a n w - a m w‖ < r / C := (norm_le_pi_norm (a n - a m) w).trans_lt hclose
    calc dist ((x⁻¹*y) v) v = dist (y v) (x v) := by
          rw [← UnitarySOT.dist_apply x,UnitarySOT.mul_apply,UnitarySOT.apply_inv_self]
      _ = ‖a n w - a m w‖ * ‖v‖ := by
          rw [show y v = a n w • v from (he n w).symm,
            show x v = a m w • v from (he m w).symm,dist_eq_norm,← sub_smul,norm_smul]
      _ ≤ ‖a n w - a m w‖ * C := by gcongr
      _ < r := (lt_div_iff₀ hC).mp hc)
  have hval : x = y := inv_mul_eq_one.mp hid
  exact (hφ (Nat.lt_succ_self k)).ne (g.injective (Subtype.ext hval))

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
