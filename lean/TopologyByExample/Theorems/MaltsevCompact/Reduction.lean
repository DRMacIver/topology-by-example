/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Cosets
public import TopologyByExample.Theorems.CompactUnitaryKernel
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Matrix group domination of compact group retracts

A compact connected neighbourhood extensor that is a retract of a compact
Hausdorff group is homotopy dominated by a connected compact matrix group.
Pass to the identity component, take a small unitary kernel using Peter–Weyl,
and contract the extra cube coordinate in the coset retraction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open CompactGroup

variable {G X K : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace X] [TopologicalSpace K]

/-- Translate a connected retract into the identity component. -/
theorem component_retract [ConnectedSpace X] {e : X → G} {r : G → X}
    (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e) :
    ∃ (i : X → Subgroup.connectedComponentOfOne G) (p : Subgroup.connectedComponentOfOne G → X),
      Continuous i ∧ Continuous p ∧ LeftInverse p i := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  let a := e x
  let f : X → G := fun y ↦ a⁻¹ * e y
  have hf : Continuous f := continuous_const.mul he
  have h (y : X) : f y ∈ Subgroup.connectedComponentOfOne G := by
    have ha : (1 : G) ∈ range f := ⟨x, inv_mul_cancel a⟩
    exact (isConnected_range hf).subset_connectedComponent ha (mem_range_self y)
  exact ⟨fun y ↦ ⟨f y, h y⟩, fun z ↦ r (a * z), hf.subtype_mk h,
    hr.comp (continuous_const.mul continuous_subtypeVal),
    fun y ↦ (congrArg r (mul_inv_cancel_left a (e y))).trans (hre y)⟩

variable [CompactSpace X] [CompactSpace G] [T2Space G]

/-- A retraction through a compact matrix quotient, with an auxiliary compact factor. -/
theorem CompactANE.unitary_retract [CompactSpace K] [T2Space K] (hX : CompactANE X)
    {e : X → G} {r : G → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e)
    {j : X → K} (hj : Continuous j) (hji : Injective j) :
    ∃ N : Subgroup G, UnitaryKernel N ∧
      ∃ R : (G ⧸ N) × K → X, Continuous R ∧
        ∀ x, R (QuotientGroup.mk (e x), j x) = x := by
  obtain ⟨U, hu, h⟩ := hX.small_retract he hr hre hj hji
  obtain ⟨N, hN, hNU⟩ := UnitaryKernel.exists_mem_nhds hu
  exact ⟨N, hN, h N hN.isClosed.isCompact hNU⟩

variable [T2Space X]

/-- Any compact group retraction of a compact Hausdorff neighbourhood extensor
descends up to homotopy to a finite-dimensional unitary quotient. -/
theorem CompactANE.unitary_domination (hX : CompactANE X)
    {e : X → G} {r : G → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e) :
    ∃ N : Subgroup G, UnitaryKernel N ∧
      ∃ R : C(G ⧸ N, X), (R.comp ⟨fun x ↦ QuotientGroup.mk (e x),
        QuotientGroup.continuous_mk.comp he⟩).Homotopic (ContinuousMap.id X) := by
  let K := C(X, unitInterval) → unitInterval
  let j : X → K := fun x f ↦ f x
  have hj : Continuous j := continuous_pi fun f ↦ f.continuous
  have hji : Injective j := by
    intro a b h
    by_contra hne
    obtain ⟨f, hf, hne'⟩ := separatesPoints_continuous_of_t35Space_Icc hne
    exact hne' (congrFun h ⟨f, hf⟩)
  obtain ⟨N, hN, R, hR, eq⟩ := hX.unitary_retract he hr hre hj hji
  let H : unitInterval × X → K := fun p f ↦ p.1 * j p.2 f
  have hH : Continuous H := continuous_pi fun f ↦
    continuous_fst.mul (f.continuous.comp continuous_snd)
  refine ⟨N, hN, ⟨fun g ↦ R (g, 0), hR.comp (continuous_id.prodMk continuous_const)⟩,
    ⟨⟨⟨fun p ↦ R (QuotientGroup.mk (e p.2), H p), hR.comp
      ((QuotientGroup.continuous_mk.comp (he.comp continuous_snd)).prodMk hH)⟩, ?_, ?_⟩⟩⟩
  · intro x
    have h0 : H (0, x) = 0 := funext fun f ↦ zero_mul _
    exact congrArg (fun z ↦ R (QuotientGroup.mk (e x), z)) h0
  · intro x
    have h1 : H (1, x) = j x := funext fun f ↦ one_mul _
    exact (congrArg (fun z ↦ R (QuotientGroup.mk (e x), z)) h1).trans (eq x)

/-- Connected compact neighbourhood extensors that are compact group retracts
are dominated by compact connected groups with faithful unitary representations. -/
theorem CompactANE.matrix_domination [ConnectedSpace X] (hX : CompactANE X)
    {e : X → G} {r : G → X} (he : Continuous e) (hr : Continuous r) (hre : LeftInverse r e) :
    ∃ (L : Type) (_ : Group L) (_ : TopologicalSpace L),
      IsTopologicalGroup L ∧ CompactSpace L ∧ T2Space L ∧ ConnectedSpace L ∧
      (∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι)
        (ρ : L →* Matrix.unitaryGroup ι ℂ), Continuous ρ ∧ Injective ρ) ∧
      ∃ (i : C(X, L)) (p : C(L, X)), (p.comp i).Homotopic (ContinuousMap.id X) := by
  let H := Subgroup.connectedComponentOfOne G
  have : CompactSpace H := isCompact_iff_compactSpace.mp
    (isClosed_connectedComponent (x := (1 : G))).isCompact
  have : ConnectedSpace H := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  obtain ⟨i, p, hi, hp, eq⟩ := component_retract he hr hre
  obtain ⟨_, ⟨ι, fι, dι, ρ, hρ, rfl⟩, R, hR⟩ := hX.unitary_domination hi hp eq
  have : IsClosed (ρ.ker : Set H) := isClosed_eq hρ continuous_const
  refine ⟨H ⧸ ρ.ker, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    (QuotientGroup.isQuotientMap_mk ρ.ker).surjective.connectedSpace QuotientGroup.continuous_mk,
    ⟨ι, fι, dι, QuotientGroup.kerLift ρ,
      hρ.quotient_lift _, QuotientGroup.kerLift_injective ρ⟩, ?_⟩
  exact ⟨_, R, hR⟩

end TopologyByExample.MaltsevCompact
