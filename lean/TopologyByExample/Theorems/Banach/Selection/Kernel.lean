/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Convex.Basic
public import Mathlib.Topology.Semicontinuity.Hemicontinuity

/-!
# A family of linear subspaces with incompatible partial selections

At `(i,t)`, a real number `s` and a tail vector `v` are allowed when
the sum of `v` equals `θ t * s`. The equations admit continuous
adjustments under small parameter changes and decreases of the tail
index. When the tail index is large enough, any selection independent
of that index must vanish at boundary points of the zero set of `θ`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set
open scoped lp

namespace TopologyByExample.Banach.TailSelection

variable {ι T : Type*} [LinearOrder ι] {θ : T → ℝ}

/-- A field of linear subspaces defined by vanishing initial coordinates
and one linear relation between the real coordinate and the tail sum. -/
def movingKernel (θ : T → ℝ) (x : ι × T) : Submodule ℝ (ℝ × ℓ¹(ι, ℝ)) where
  carrier := {p | (∀ j < x.1, p.2 j = 0) ∧ lp.tsumCLM ℝ ι ℝ p.2 = θ x.2 * p.1}
  zero_mem' := ⟨fun _ _ ↦ rfl, by simp⟩
  add_mem' := by
    intro p q hp hq
    constructor
    · intro j hj
      change p.2 j + q.2 j = 0
      rw [hp.1 _ hj, hq.1 _ hj, zero_add]
    · rw [Prod.snd_add, map_add, hp.2, hq.2, Prod.fst_add, mul_add]
  smul_mem' := by
    intro a p hp
    constructor
    · intro j hj
      change a • p.2 j = 0
      rw [hp.1 _ hj, smul_zero]
    · change lp.tsumCLM ℝ ι ℝ (a • p.2) = θ x.2 * (a * p.1)
      rw [map_smul, hp.2, smul_eq_mul, mul_left_comm]

theorem mem_movingKernel {p : ℝ × ℓ¹(ι, ℝ)} {x : ι × T} :
    p ∈ movingKernel θ x ↔
      (∀ j < x.1, p.2 j = 0) ∧ lp.tsumCLM ℝ ι ℝ p.2 = θ x.2 * p.1 :=
  Iff.rfl

theorem isClosed_movingKernel (θ : T → ℝ) (x : ι × T) :
    IsClosed (movingKernel θ x : Set (ℝ × ℓ¹(ι, ℝ))) := by
  change IsClosed ({p : ℝ × ℓ¹(ι, ℝ) | ∀ j < x.1, p.2 j = 0} ∩
    {p | lp.tsumCLM ℝ ι ℝ p.2 = θ x.2 * p.1})
  simp only [ofPred_forall]
  refine IsClosed.inter (isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦ ?_)
    (isClosed_eq ((lp.tsumCLM ℝ ι ℝ).continuous.comp continuous_snd)
      (continuous_const.mul continuous_fst))
  exact isClosed_eq
    ((lp.evalCLM ℝ (fun _ : ι ↦ ℝ) 1 j).continuous.comp continuous_snd) continuous_const

/-- The vector `(1, 0)` is a selection where the parameter vanishes. -/
theorem one_zero_mem_movingKernel {x : ι × T} (h : θ x.2 = 0) :
    ((1, 0) : ℝ × ℓ¹(ι, ℝ)) ∈ movingKernel θ x :=
  mem_movingKernel.mpr ⟨fun _ _ ↦ rfl, by simp [h]⟩

/-- Adjust the total mass at the current tail index. -/
def adjust (θ : T → ℝ) (x : ι × T) (p : ℝ × ℓ¹(ι, ℝ)) (t : T) : ℝ × ℓ¹(ι, ℝ) :=
  (p.1, p.2 + ((θ t - θ x.2) * p.1) • lp.single 1 x.1 (1 : ℝ))

theorem adjust_self (θ : T → ℝ) (x : ι × T) (p : ℝ × ℓ¹(ι, ℝ)) :
    adjust θ x p x.2 = p := by simp [adjust]

theorem adjust_mem_movingKernel {x : ι × T} {p : ℝ × ℓ¹(ι, ℝ)}
    (hp : p ∈ movingKernel θ x) {i : ι} (hi : i ≤ x.1) (t : T) :
    adjust θ x p t ∈ movingKernel θ (i, t) := by
  have hm := mem_movingKernel.mp hp
  apply mem_movingKernel.mpr
  constructor
  · intro j hj
    change p.2 j + ((θ t - θ x.2) * p.1) •
      (lp.single 1 x.1 (1 : ℝ) : ℓ¹(ι, ℝ)) j = 0
    have hj' := lt_of_lt_of_le hj hi
    rw [hm.1 j hj', lp.coeFn_single, Pi.single_eq_of_ne hj'.ne, smul_zero, zero_add]
  · have he : lp.tsumCLM ℝ ι ℝ (lp.single 1 x.1 1) = 1 := by
      change ∑' j, (lp.single 1 x.1 (1 : ℝ) : ℓ¹(ι, ℝ)) j = 1
      rw [tsum_eq_single x.1]
      · exact Pi.single_eq_same _ _
      · exact fun j hj ↦ Pi.single_eq_of_ne hj _
    unfold adjust
    dsimp only
    rw [map_add, map_smul, hm.2, he, smul_eq_mul]
    ring

variable [TopologicalSpace T]

/-- The adjustment is continuous in the new parameter. -/
theorem continuous_adjust (hθ : Continuous θ) (x : ι × T) (p : ℝ × ℓ¹(ι, ℝ)) :
    Continuous (adjust θ x p) := by
  unfold adjust
  fun_prop

/-- With open initial segments, this field of subspaces is lower hemicontinuous. -/
theorem lowerHemicontinuous_movingKernel [TopologicalSpace ι]
    (ho : ∀ i : ι, IsOpen (Iic i)) (hθ : Continuous θ) :
    LowerHemicontinuous (fun x : ι × T ↦ (movingKernel θ x : Set (ℝ × ℓ¹(ι, ℝ)))) := by
  rw [lowerHemicontinuous_iff_isOpen_inter_nonempty]
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨p, hp, hu⟩
  refine ⟨Iic x.1 ×ˢ (adjust θ x p ⁻¹' U), ?_,
    (ho _).prod (hU.preimage (continuous_adjust hθ x p)), le_rfl, ?_⟩
  · exact fun y hy ↦ ⟨_, adjust_mem_movingKernel hp hy.1 y.2, hy.2⟩
  · rwa [mem_preimage, adjust_self]

/-- An exact selection independent of the index on a final segment
vanishes at every point of the closure of the nonzero locus. -/
theorem eq_zero_of_constant_tail [NoMaxOrder ι] {g : ι × T → ℝ × ℓ¹(ι, ℝ)}
    (hm : ∀ x, g x ∈ movingKernel θ x) {i : ι} (hg : Continuous fun t ↦ g (i, t))
    (he : ∀ j ≥ i, ∀ t, g (j, t) = g (i, t))
    {t : T} (ht : t ∈ closure {u | θ u ≠ 0}) : g (i, t) = 0 := by
  have hz (u : T) : (g (i, u)).2 = 0 := by
    ext j
    obtain ⟨k, hk⟩ := exists_gt (max i j)
    rw [← he k ((le_max_left _ _).trans hk.le)]
    exact (mem_movingKernel.mp (hm (k, u))).1 j ((le_max_right _ _).trans_lt hk)
  have heq : {u | θ u ≠ 0} ⊆ {u | g (i, u) = 0} := by
    intro u hu
    have h := (mem_movingKernel.mp (hm (i, u))).2
    rw [hz, map_zero] at h
    exact Prod.ext ((mul_eq_zero.mp h.symm).resolve_left hu) (hz u)
  exact closure_minimal heq (isClosed_eq hg continuous_const) ht

end TopologyByExample.Banach.TailSelection
