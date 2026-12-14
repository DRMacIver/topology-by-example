/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidCubeQuotient.Interval
import TopologyByExample.Spaces.PuncturedRigidSquareSum
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.TriageBatch10Theorems

/-!
# Removing the origin from the rigid interval quotient

The origin has a singleton fiber. Removing its image leaves a rigid, locally compact,
arc-connected, locally arc-connected space. The images of the unit vectors in the free
coordinates form a closed discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Topology Set Function Filter TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663.Puncture

open RigidCubeQuotient RigidCellLabels CompactHausdorff

/-- The point removed from the quotient. -/
def origin : RigidCubeQuotient.Continuum := endpoints.proj (fun _ ↦ 0)

/-- The open complement of the image of the origin. -/
abbrev X := ↥({origin}ᶜ : Set RigidCubeQuotient.Continuum)

/-- The puncture is an open subspace of a compact Hausdorff space. -/
theorem locallyCompact : LocallyCompactSpace X :=
  isClosed_singleton.isOpen_compl.locallyCompactSpace

/-- Every homeomorphism of the puncture extends to the compact quotient. -/
theorem rigid : RigidSpace X := by
  have : RigidSpace RigidCubeQuotient.Continuum := Continuum.rigid
  exact ⟨fun h ↦ Homeomorph.ext fun x ↦
    Subtype.ext ((RigidSpace.puncture_homeomorph h).2 x)⟩

/-- Raising all coordinates to a common lower bound joins any nonzero vector to the top
of the cube through nonzero vectors. -/
theorem arc : ArcConnectedSpace X := by
  suffices PathConnectedSpace X from arcConnectedSpace_of_t2_pathPreconnected
  apply isPathConnected_iff_pathConnectedSpace.mp
  have ht : endpoints.proj (fun _ ↦ 1) ≠ origin := by
    intro h
    exact one_ne_zero (congrFun (endpoints.zero_fiber _ h) (.inl (a₀, 0)))
  refine ⟨_, ht, ?_⟩
  rintro y hy
  obtain ⟨x, rfl⟩ := endpoints.surjective_proj y
  let f (t : unitInterval) (i : Coord) := max (x i) t
  have hc : Continuous f := continuous_pi fun _ ↦ continuous_const.max continuous_id
  have h0 : f 0 = x := funext fun _ ↦ max_eq_left (unitInterval.nonneg _)
  have h1 : f 1 = fun _ ↦ 1 := funext fun _ ↦ max_eq_right (unitInterval.le_one _)
  apply JoinedIn.symm
  refine ⟨⟨⟨endpoints.proj ∘ f, endpoints.continuous_proj.comp hc⟩,
    congrArg endpoints.proj h0, congrArg endpoints.proj h1⟩, ?_⟩
  intro t he
  have hzero := endpoints.zero_fiber (f t) he
  apply hy
  apply congrArg endpoints.proj
  funext i
  exact le_antisymm ((le_max_left _ _).trans_eq (congrFun hzero i)) (unitInterval.nonneg _)

/-- Local arc connectedness survives the puncture. -/
theorem local_arc : LocallyArcConnectedSpace X := by
  have : LocallyPathConnectedSpace RigidCubeQuotient.Continuum := Continuum.locallyPathConnected
  have : LocallyPathConnectedSpace X := isClosed_singleton.isOpen_compl.locallyPathConnectedSpace
  exact locallyArcConnectedSpace_of_t2_locallyPathConnected

private theorem no_weight : ¬WeightAtMostContinuum RigidCubeQuotient.Continuum :=
  fun _ ↦ Continuum.large.not_ge weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- Removing a point still leaves a copy of the Stone–Čech compactification of the naturals. -/
theorem beta : ContainsBetaNat X := by
  have : DyadicSpace RigidCubeQuotient.Continuum := Continuum.dyadic
  let e : OnePoint X ≃ₜ RigidCubeQuotient.Continuum :=
    OnePoint.equivOfIsEmbeddingOfRangeEq origin Subtype.val IsEmbedding.subtypeVal Subtype.range_val
  exact onePoint_containsBetaNat_reflects ((Homeomorph.containsBetaNat_iff e).mpr
    (dyadic_not_weightAtMostContinuum_containsBetaNat no_weight))

/-- A countable dense subset of the puncture would give one in the full space. -/
theorem no_sep : ¬SeparableSpace X := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have : SeparableSpace RigidCubeQuotient.Continuum := by
    refine ⟨insert origin (Subtype.val '' D), (hc.image _).insert _, fun x ↦ ?_⟩
    by_cases he : x = origin
    · exact subset_closure (mem_insert_iff.mpr (.inl he))
    have hm := image_closure_subset_closure_image continuous_subtypeVal
      (mem_image_of_mem Subtype.val (hd (⟨x, he⟩ : X)))
    exact closure_mono (subset_insert _ _) hm
  exact no_weight separable_regular_weightAtMostContinuum

open Classical in
/-- The unit vector on a marked row. -/
def spike (s : CellIndex × ℕ) : Coord → unitInterval :=
  fun i ↦ if i = .inl s then 1 else 0

/-- Project a unit vector into the puncture. -/
def point (s : CellIndex × ℕ) : X :=
  ⟨endpoints.proj (spike s), fun h ↦ one_ne_zero (α := unitInterval)
    ((show (1 : unitInterval) = spike s (.inl s) by simp [spike]).trans
      (congrFun (endpoints.zero_fiber _ h) (.inl s)))⟩

/-- Unit vectors lie in distinct classes. -/
theorem point_injective : Injective point := by
  intro s t h
  have e := endpoints.row (x := spike s) (y := spike t) (congrArg Subtype.val h) s.1 s.2
  by_contra hn
  simp [spike, hn] at e

/-- Adding the origin closes any set of unit vectors in the cube. -/
private theorem closed_spikes (S : Set (CellIndex × ℕ)) :
    IsClosed (insert (fun _ ↦ 0) (spike '' S)) := by
  apply isClosed_iff_frequently.mpr
  intro x hx
  by_cases he : x = fun _ ↦ 0
  · exact .inl he
  obtain ⟨i, hi⟩ := Function.ne_iff.mp he
  have hn : ∀ᶠ y : Coord → unitInterval in 𝓝 x, y i ≠ 0 :=
    (isOpen_ne_fun (continuous_apply i) continuous_const).mem_nhds hi
  have hz {y : Coord → unitInterval} (hy : y ∈ insert (fun _ ↦ 0) (spike '' S))
      (hyi : y i ≠ 0) : ∃ s ∈ S, y = spike s ∧ i = .inl s := by
    rcases hy with rfl | ⟨s, hs, rfl⟩
    · exact (hyi rfl).elim
    exact ⟨s, hs, rfl, by_contra fun h ↦ hyi (ite_eq_right h)⟩
  obtain ⟨y, hy, hyi⟩ := (hx.and_eventually hn).exists
  obtain ⟨s, hs, -, his⟩ := hz hy hyi
  refine .inr ⟨s, hs, Eq.symm ?_⟩
  apply isClosed_iff_frequently.mp (isClosed_singleton (x := spike s))
  apply (hx.and_eventually hn).mono
  rintro y ⟨hy, hyi⟩
  obtain ⟨t, -, rfl, hit⟩ := hz hy hyi
  exact congrArg spike (Sum.inl.inj (hit.symm.trans his))

/-- Every subfamily of the projected unit vectors is closed in the puncture. -/
theorem closed_points (S : Set (CellIndex × ℕ)) : IsClosed (point '' S) := by
  have he : point '' S = (Subtype.val : X → RigidCubeQuotient.Continuum) ⁻¹'
      (endpoints.proj '' insert (fun _ ↦ 0) (spike '' S)) := by
    ext x
    constructor
    · rintro ⟨s, hs, rfl⟩
      exact ⟨spike s, .inr ⟨s, hs, rfl⟩, rfl⟩
    · rintro ⟨y, rfl | ⟨s, hs, rfl⟩, e⟩
      · exact (x.property e.symm).elim
      exact ⟨s, hs, Subtype.ext e⟩
  rw [he]
  exact (endpoints.continuous_proj.isClosedMap _ (closed_spikes S)).preimage continuous_subtypeVal

/-- The closed discrete set of unit vectors witnesses failure of limit point compactness. -/
theorem no_limit : ¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have : Nonempty CellIndex := ⟨a₀⟩
  obtain ⟨x, hx⟩ := h (range point) (infinite_range_of_injective point_injective)
  let S := {s | point s ≠ x}
  have hne : x ∉ point '' S := fun ⟨_, hn, he⟩ ↦ hn he
  obtain ⟨_, ⟨hn, ⟨s, rfl⟩⟩, he⟩ :=
    accPt_iff_nhds.mp hx _ ((closed_points S).isOpen_compl.mem_nhds hne)
  exact hn ⟨s, he, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663.Puncture
