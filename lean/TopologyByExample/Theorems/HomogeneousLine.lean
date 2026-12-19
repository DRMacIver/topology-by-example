/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExistingCharacterisations

/-!
# An equivariant continuous bijection to the real line

If the open rays are connected in the original topology, any homeomorphism
still acts by homeomorphisms in the coarser order topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousOrder

variable {X : Type*} [t : TopologicalSpace X] [LinearOrder X] [OrderClosedTopology X]

omit [OrderClosedTopology X] in
private theorem orderOpen_of_partition
    (hs : ∀ p : X, IsConnected (Iio p) ∧ IsConnected (Ioi p)) {p : X} {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (hd : Disjoint U V) (he : U ∪ V = {p}ᶜ) :
    @IsOpen X (Preorder.topology X) U := by
  have hL := (hs p).1.isPreconnected
  have hR := (hs p).2.isPreconnected
  have hleft : ∀ x ∈ U, x < p → Iio p ⊆ U := fun x hx hxp ↦
    hL.subset_left_of_subset_union hu hv hd
      (fun _ hy ↦ he.symm.subset (ne_of_lt hy)) ⟨x, hxp, hx⟩
  have hright : ∀ x ∈ U, p < x → Ioi p ⊆ U := fun x hx hpx ↦
    hR.subset_left_of_subset_union hu hv hd
      (fun _ hy ↦ he.symm.subset (ne_of_gt hy)) ⟨x, hpx, hx⟩
  let : TopologicalSpace X := Preorder.topology X
  have : OrderTopology X := ⟨rfl⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  rcases lt_or_gt_of_ne (show x ≠ p from he.subset (Or.inl hx)) with h | h
  · exact ⟨Iio p, hleft x hx h, isOpen_Iio, h⟩
  exact ⟨Ioi p, hright x hx h, isOpen_Ioi, h⟩

private theorem continuous_order
    (hs : ∀ p : X, IsConnected (Iio p) ∧ IsConnected (Ioi p)) (e : X ≃ₜ X) :
    @Continuous X X (Preorder.topology X) (Preorder.topology X) e := by
  have hopen (y : X) :
      @IsOpen X (Preorder.topology X) (e ⁻¹' Ioi y) ∧
      @IsOpen X (Preorder.topology X) (e ⁻¹' Iio y) := by
    have hL : IsOpen (e ⁻¹' Iio y) := isOpen_Iio.preimage e.continuous
    have hR : IsOpen (e ⁻¹' Ioi y) := isOpen_Ioi.preimage e.continuous
    have hd : Disjoint (e ⁻¹' Ioi y) (e ⁻¹' Iio y) :=
      disjoint_left.mpr fun _ h h' ↦ lt_asymm h h'
    have he : (e ⁻¹' Ioi y) ∪ (e ⁻¹' Iio y) = {e.symm y}ᶜ := by
      ext x
      change y < e x ∨ e x < y ↔ x ≠ e.symm y
      rw [or_comm, ← ne_iff_lt_or_gt]
      exact not_congr (show e x = y ↔ x = e.symm y by
        constructor
        · rintro rfl
          exact (e.symm_apply_apply x).symm
        · rintro rfl
          exact e.apply_symm_apply y)
    exact ⟨orderOpen_of_partition hs hR hL hd he,
      orderOpen_of_partition hs hL hR hd.symm ((union_comm _ _).trans he)⟩
  let : TopologicalSpace X := Preorder.topology X
  have : OrderTopology X := ⟨rfl⟩
  exact OrderTopology.continuous_iff.mpr hopen

private def OrderedCopy (α : Type*) := α

private instance : LinearOrder (OrderedCopy X) := inferInstanceAs (LinearOrder X)

private instance : TopologicalSpace (OrderedCopy X) := Preorder.topology (OrderedCopy X)

private instance : OrderTopology (OrderedCopy X) := ⟨rfl⟩

/-- Connected open rays of a homogeneous connected separable space give a continuous
bijection to the real line intertwining a transitive family of homeomorphisms. -/
public theorem exists_line [PreconnectedSpace X] [SeparableSpace X]
    [HomogeneousSpace X] [Nontrivial X]
    (hs : ∀ p : X, IsConnected (Iio p) ∧ IsConnected (Ioi p)) :
    ∃ f : X ≃ ℝ, Continuous f ∧ ∀ x y : X, ∃ (e : X ≃ₜ X) (d : ℝ ≃ₜ ℝ),
      e x = y ∧ ∀ z, f (e z) = d (f z) := by
  let i : X ≃ OrderedCopy X := Equiv.refl X
  have hi : Continuous i := by
    apply OrderTopology.continuous_iff.mpr
    intro a
    change IsOpen (Ioi (i.symm a)) ∧ IsOpen (Iio (i.symm a))
    exact ⟨isOpen_Ioi, isOpen_Iio⟩
  let lift (e : X ≃ₜ X) : OrderedCopy X ≃ₜ OrderedCopy X :=
    ⟨e.toEquiv, continuous_order hs e, continuous_order hs e.symm⟩
  have : HomogeneousSpace (OrderedCopy X) := by
    constructor
    intro x y
    obtain ⟨e, he⟩ := HomogeneousSpace.out (X := X) x y
    exact ⟨lift e, he⟩
  have : PreconnectedSpace (OrderedCopy X) := by
    constructor
    simpa only [image_univ, i.surjective.range_eq] using
      isPreconnected_univ.image i hi.continuousOn
  have : SeparableSpace (OrderedCopy X) := i.surjective.denseRange.separableSpace hi
  obtain ⟨f⟩ := Characterisations.connected_separable_lots_homogeneous_nontrivial
    (X := OrderedCopy X) ⟨inferInstance, inferInstance⟩ (not_subsingleton X)
  refine ⟨i.trans f.toEquiv, f.continuous.comp hi, ?_⟩
  intro x y
  obtain ⟨e, he⟩ := HomogeneousSpace.out x y
  refine ⟨e, (f.symm.trans (lift e)).trans f, he, fun z ↦ ?_⟩
  change f (i (e z)) = f (lift e (f.symm (f (i z))))
  rw [f.symm_apply_apply]
  rfl

end TopologyByExample.HomogeneousOrder
