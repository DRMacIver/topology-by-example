/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Keller
public import TopologyByExample.Theorems.Banach.Measurements
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Keller's theorem with a separating dual

On a compact convex set with a countable base, select independent continuous
coordinates separating the points. Baire's theorem gives a point projecting
into the interior of every finite shadow. This supplies the translation
needed for the construction by successive cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Banach

open CubeLimit

private theorem dense_interior_preimage {K : Set (ℕ → ℝ)} (hc : Convex ℝ K)
    (n : ℕ) (hn : (interior (base K n)).Nonempty) :
    Dense {x : K | head n x.val ∈ interior (base K n)} := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨y, hy, rfl⟩ := interior_subset hp
  let L : (ℕ → ℝ) →ₗ[ℝ] (Fin n → ℝ) :=
    { toFun := head n
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
  intro x
  rw [closure_subtype]
  let f := fun t : ℝ ↦ t • y + (1 - t) • x.val
  have hf : Continuous f := continuous_id.smul continuous_const |>.add
    ((continuous_const.sub continuous_id).smul continuous_const)
  have ht : Tendsto f (𝓝[>] 0) (𝓝 x.val) := by
    simpa [f] using (hf.continuousWithinAt (x := 0) (s := Ioi 0)).tendsto
  apply mem_closure_of_tendsto ht
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (gt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))] with t h₀ h₁
  have h : 0 ≤ 1 - t := sub_nonneg.mpr (le_of_lt h₁)
  exact ⟨⟨f t, hc hy x.property (le_of_lt h₀) h (by rw [add_comm, sub_add_cancel])⟩,
    (hc.linear_image L).combo_interior_self_mem_interior hp
      (mem_image_of_mem _ x.property) h₀ h (by rw [add_comm, sub_add_cancel]), rfl⟩

/-- A compact convex set with full-dimensional finite projections
is a Hilbert cube. -/
theorem hilbertCube_of_interior_projection {K : Set (ℕ → ℝ)} (hk : IsCompact K)
    (hc : Convex ℝ K) (hn : ∀ n, (interior (base K n)).Nonempty) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨x, hx, -⟩ := interior_subset (hn 0).choose_spec
  let : Nonempty K := ⟨⟨x, hx⟩⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen (fun n ↦
    isOpen_interior.preimage ((continuous_head n).comp continuous_subtypeVal))
      (fun n ↦ dense_interior_preimage hc n (hn n))).nonempty
  let e := Homeomorph.addLeft (-z.val)
  suffices h : ∀ n, base (e '' K) n ∈ 𝓝 0 by
    obtain ⟨a⟩ := convex_homeomorph (hk.image e.continuous) (hc.translate _) h
    exact ⟨(e.image K).trans a⟩
  intro n
  let d := Homeomorph.addLeft (-head n z.val)
  have he : base (e '' K) n = d '' base K n := by
    unfold base
    rw [image_image, image_image]
    rfl
  have hd : d (head n z.val) = 0 := neg_add_cancel _
  rw [he, ← hd]
  exact d.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp (mem_iInter.mp hz n))

/-- Keller's theorem. An infinite-dimensional, second countable, compact
convex set in a real vector space with separating continuous dual is
homeomorphic to the Hilbert cube. -/
theorem compactConvex_homeomorph_hilbertCube {E : Type*}
    [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [SeparatingDual ℝ E]
    {K : Set E} [SecondCountableTopology K] (hk : IsCompact K) (hc : Convex ℝ K)
    (hi : ¬ FiniteDimensional ℝ (vectorSpan ℝ K)) :
    Nonempty (K ≃ₜ (ℕ → unitInterval)) := by
  have hn : K.Nonempty := by
    by_contra! hempty
    rw [hempty, vectorSpan_empty] at hi
    exact hi inferInstance
  obtain ⟨f, hsep, hind⟩ := exists_independent_measurements hi
  let F := ContinuousLinearMap.pi f
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let e := Continuous.homeoOfEquivCompactToT2 (f := hsep.bijOn_image.equiv F)
    ((F.continuous.comp continuous_subtypeVal).subtype_mk _)
  suffices h : ∀ n, (interior (base (F '' K) n)).Nonempty by
    obtain ⟨a⟩ := hilbertCube_of_interior_projection (hk.image F.continuous)
      (hc.linear_image F.toLinearMap) h
    exact ⟨e.trans a⟩
  intro n
  unfold base
  rw [image_image]
  let p := LinearMap.pi fun i : Fin n ↦ (f i.val).toLinearMap
  exact interior_projection hn hc p (surjective_pi_of_linearIndependent
    (hind.comp (Fin.val : Fin n → ℕ) Fin.val_injective))

end TopologyByExample.Banach
