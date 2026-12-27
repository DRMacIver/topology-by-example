/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Transport
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Tactic.TypeStar

/-!
# Extending local transport to all paths

Take a primitive on the parameter interval of a path. The increment of
this primitive gives the transport between the endpoints. Restricting a
primitive on a homotopy square to the four edges proves homotopy invariance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.VanKampen.Transport

local instance : ContractibleSpace I :=
  (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, left_mem_Icc.mpr zero_le_one⟩

local instance : StronglyLocallyContractibleSpace I := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  refine .of_bases path_connected_basis ?_
  intro x s hs
  have h := hs.2.image (continuous_subtypeVal (p := fun t : ℝ ↦ t ∈ unitInterval))
  exact (IsEmbedding.subtypeVal.homeomorphImage s).contractibleSpace_iff.mpr
    (h.isConnected.isPreconnected.convex.contractibleSpace h.nonempty)

variable {X Y G ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Group G]
    {U : ι → Set X} (T : Transport U G) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) {x y z : X}

/-- The value on a path given by a primitive on its parameter interval. -/
def value (p : Path x y) : G :=
  let k := (T.exists_primitive ho hc p.toContinuousMap).choose
  (k 1)⁻¹ * k 0

/-- Evaluate any path in the domain of a primitive by its endpoint increment. -/
theorem value_of_primitive {f : C(Y, X)} {k : Y → G} (h : T.Primitive f k)
    (p : Path x y) (e : C(I, Y)) (he : ∀ t, f (e t) = p t) :
    T.value ho hc p = (k (e 1))⁻¹ * k (e 0) := by
  have h' := h.comp e
  rw [show f.comp e = p.toContinuousMap from ContinuousMap.ext he] at h'
  exact (T.exists_primitive ho hc p.toContinuousMap).choose_spec.increment_eq h' 0 1

private theorem run_cast (p : Path x y) {x' y' : X} (hx : x' = x) (hy : y' = y) :
    T.run (p.cast hx hy) = T.run p := by
  subst x' y'
  rfl

/-- The extension recovers every prescribed transport. -/
theorem value_eq (i : ι) (p : Path x y) (hp : range p ⊆ U i) : T.value ho hc p = T.run p := by
  have : ContractibleSpace (univ : Set I) :=
    (Homeomorph.Set.univ I).contractibleSpace_iff.mpr inferInstance
  obtain ⟨k, hk⟩ := T.exists_patch p.toContinuousMap univ i (fun t _ ↦ hp (mem_range_self t))
  have h : T.Primitive p.toContinuousMap k := fun t ↦ ⟨univ, isOpen_univ, mem_univ t, hk⟩
  let r : Path (0 : I) 1 := ⟨ContinuousMap.id _, rfl, rfl⟩
  exact ((T.exists_primitive ho hc p.toContinuousMap).choose_spec.increment_eq h 0 1).trans
    ((hk r (subset_univ _)).symm.trans (T.run_cast p p.source p.target))

/-- The constant path has transport one. -/
theorem value_refl (x : X) : T.value ho hc (Path.refl x) = 1 := by
  obtain ⟨i, hi⟩ := hc x
  have hp : range (Path.refl x) ⊆ U i := range_subset_iff.mpr fun _ ↦ hi
  rw [T.value_eq ho hc i _ hp]
  have ht := T.trans i _ _ hp hp
  rw [Path.refl_trans_refl] at ht
  exact mul_left_cancel (ht.symm.trans (mul_one _).symm)

private def half (u : I) : C(I, I) where
  toFun t := ⟨((u : ℝ) + t) / 2, unitInterval.div_mem (add_nonneg u.property.1 t.property.1)
    zero_le_two (by linarith [u.property.2, t.property.2])⟩
  continuous_toFun := by fun_prop

/-- The extension takes concatenation to multiplication in composition order. -/
theorem value_trans (p : Path x y) (q : Path y z) :
    T.value ho hc (p.trans q) = T.value ho hc q * T.value ho hc p := by
  obtain ⟨k, hk⟩ := T.exists_primitive ho hc (p.trans q).toContinuousMap
  have h₁ (t : I) : (p.trans q) (half 0 t) = p t := by
    have h : (half 0 t : ℝ) ≤ 1 / 2 := by
      change (0 + (t : ℝ)) / 2 ≤ 1 / 2
      linarith [t.property.2]
    have e : 2 * (half 0 t : ℝ) = (t : ℝ) := by
      change 2 * ((0 + (t : ℝ)) / 2) = (t : ℝ)
      ring
    rw [← Path.extend_apply _ (half 0 t).property, Path.extend_trans_of_le_half _ _ h, e,
      Path.extend_apply _ t.property]
  have h₂ (t : I) : (p.trans q) (half 1 t) = q t := by
    have h : 1 / 2 ≤ (half 1 t : ℝ) := by
      change 1 / 2 ≤ (1 + (t : ℝ)) / 2
      linarith [t.property.1]
    have e : 2 * (half 1 t : ℝ) - 1 = (t : ℝ) := by
      change 2 * ((1 + (t : ℝ)) / 2) - 1 = (t : ℝ)
      ring
    rw [← Path.extend_apply _ (half 1 t).property, Path.extend_trans_of_half_le _ _ h, e,
      Path.extend_apply _ t.property]
  have zero : half 0 0 = 0 := Subtype.ext (by simp [half])
  have mid : half 1 0 = half 0 1 := Subtype.ext (by simp [half])
  have one : half 1 1 = 1 := Subtype.ext (by norm_num [half])
  rw [T.value_of_primitive ho hc hk p (half 0) h₁,
    T.value_of_primitive ho hc hk q (half 1) h₂, zero, mid, one, mul_assoc, mul_inv_cancel_left]
  exact (T.exists_primitive ho hc (p.trans q).toContinuousMap).choose_spec.increment_eq hk 0 1

/-- The extension is invariant under homotopies relative to the endpoints. -/
theorem value_homotopic (p q : Path x y) (h : p.Homotopic q) :
    T.value ho hc p = T.value ho hc q := by
  obtain ⟨H⟩ := h
  let f : C(I × I, X) := ⟨H, H.continuous⟩
  obtain ⟨k, hk⟩ := T.exists_primitive ho hc f
  let row (s : I) : C(I, I × I) := ⟨fun t ↦ (s, t), continuous_const.prodMk continuous_id⟩
  let col (t : I) : C(I, I × I) := ⟨fun s ↦ (s, t), continuous_id.prodMk continuous_const⟩
  have h₀ := T.value_of_primitive ho hc hk (Path.refl x) (col 0) H.source
  have h₁ := T.value_of_primitive ho hc hk (Path.refl y) (col 1) H.target
  rw [T.value_refl ho hc, eq_comm, inv_mul_eq_one] at h₀ h₁
  have hr (s : I) := T.value_of_primitive ho hc hk (H.eval s) (row s) (fun _ ↦ rfl)
  have hp := hr 0
  have hq := hr 1
  rw [H.eval_zero] at hp
  rw [H.eval_one] at hq
  rw [hp, hq]
  exact congrArg₂ (fun a b : G ↦ a⁻¹ * b) h₁.symm h₀.symm

end TopologyByExample.VanKampen.Transport
