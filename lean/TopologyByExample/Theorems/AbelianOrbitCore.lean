/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Maximal orbit closures for abelian torsion groups

A maximal infinite orbit closure of a compact Hausdorff space with finitely many
orbits and abelian torsion homeomorphism group is clopen. All orbits inside it
are dense there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A clopen subspace inherits commutativity of the full homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_isClopen [AbelianHomeomorphismGroup X]
    {s : Set X} (hs : IsClopen s) : AbelianHomeomorphismGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : AbelianHomeomorphismGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.abelianHomeomorphismGroup_iff e).mpr inferInstance
  exact (sum_abelian_reflects (X := s) (Y := ↥(sᶜ))).1

namespace AbelianOrbit

/-- Closure of an orbit under all homeomorphisms. -/
def hull (x : X) : Set X := closure (range fun g : X ≃ₜ X ↦ g x)

private theorem mem_hull (x : X) : x ∈ hull x := subset_closure ⟨Homeomorph.refl X, rfl⟩

private theorem hull_apply (g : X ≃ₜ X) (x : X) : hull (g x) = hull x := by
  unfold hull
  congr 1
  ext y
  constructor
  · rintro ⟨f, rfl⟩
    exact ⟨g.trans f, rfl⟩
  · rintro ⟨f, rfl⟩
    exact ⟨g.symm.trans f, by simp⟩

private theorem hull_subset {x y : X} (hy : y ∈ hull x) : hull y ⊆ hull x := by
  refine closure_minimal ?_ isClosed_closure
  rintro _ ⟨g, rfl⟩
  refine closure_mono (s := g '' range fun f : X ≃ₜ X ↦ f x) ?_ ?_
  · rintro _ ⟨_, ⟨f, rfl⟩, rfl⟩
    exact ⟨f.trans g, rfl⟩
  · rw [← g.image_closure]
    exact mem_image_of_mem g hy

private theorem finite_hulls [FinitelyManyOrbitsSpace X] : (range (hull (X := X))).Finite := by
  obtain ⟨S, hS, hc⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply (hS.image hull).subset
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, f, rfl⟩ := hc x
  exact ⟨y, hy, (hull_apply f y).symm⟩

private theorem maximal_region [FinitelyManyOrbitsSpace X] [Infinite X] :
    ∃ x : X, (hull x).Infinite ∧ IsOpen {y | hull y = hull x} := by
  have hf := finite_hulls (X := X)
  have hi : {s ∈ range (hull (X := X)) | s.Infinite}.Nonempty := by
    by_contra h
    have hfin : (univ : Set X).Finite := by
      refine (hf.sUnion fun s hs ↦ ?_).subset fun x _ ↦
        mem_sUnion.mpr ⟨hull x, mem_range_self x, mem_hull x⟩
      exact not_not.mp fun hn ↦ h ⟨s, hs, hn⟩
    exact infinite_univ hfin
  obtain ⟨K, ⟨⟨x, rfl⟩, hK⟩, hmax⟩ := (hf.sep fun s ↦ s.Infinite).exists_maximal hi
  refine ⟨x, hK, isClosed_compl_iff.mp ?_⟩
  let S := (range (hull (X := X))) \ {hull x}
  have he : {y | hull y = hull x}ᶜ = ⋃₀ S := by
    ext y
    constructor
    · exact fun hy ↦ mem_sUnion.mpr ⟨hull y, ⟨mem_range_self y, hy⟩, mem_hull y⟩
    · intro hy he
      obtain ⟨s, ⟨⟨z, rfl⟩, hne⟩, hz⟩ := mem_sUnion.mp hy
      have hsub : hull x ⊆ hull z := (show hull y = hull x from he) ▸ hull_subset hz
      exact hne (Subset.antisymm (hmax ⟨mem_range_self z, hK.mono hsub⟩ hsub) hsub)
  rw [he]
  refine (hf.sdiff).isClosed_sUnion ?_
  rintro _ ⟨⟨y, rfl⟩, _⟩
  exact isClosed_closure

variable [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]

private theorem finite_generated (s : Finset (X ≃ₜ X)) :
    Finite (Subgroup.closure (s : Set (X ≃ₜ X))) := by
  let : CommGroup (X ≃ₜ X) :=
    { (inferInstance : Group (X ≃ₜ X)) with
      mul_comm := fun f g ↦ AbelianHomeomorphismGroup.out g f }
  let H := Subgroup.closure (s : Set (X ≃ₜ X))
  have : Group.FG H := (Subgroup.fg_iff H).mpr ⟨s, rfl, s.finite_toSet⟩
  apply CommGroup.finite_of_fg_isMulTorsion H
  intro g
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out g.val
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, Subtype.ext ?_⟩
  rw [Subgroup.coe_pow]
  have hp (m : ℕ) (x : X) : (g.val ^ m) x = (g.val : X → X)^[m] x := by
    induction m with
    | zero => rfl
    | succ m ih => rw [pow_succ', Homeomorph.mul_apply, ih, Function.iterate_succ_apply']
  exact Homeomorph.ext fun x ↦ (hp n x).trans (congrFun he x)

omit [TorsionHomeomorphismGroup X] in
private theorem supported_motion {B : Set X} (hB : IsClopen B) (f : X ≃ₜ X)
    (hf : ∀ z, z ∈ B ↔ f z ∈ B) {x : X} (hx : x ∈ B) (hm : f x ≠ x) : hull x ⊆ B := by
  classical
  let k : X ≃ₜ X :=
    { toFun := fun z ↦ if z ∈ B then f z else z
      invFun := fun z ↦ if z ∈ B then f.symm z else z
      left_inv := by
        intro z
        by_cases h : z ∈ B
        · simp [h, (hf z).mp h]
        · simp [h]
      right_inv := by
        intro z
        by_cases h : z ∈ B
        · have h' : f.symm z ∈ B := (hf _).mpr (by simpa)
          simp [h, h']
        · simp [h]
      continuous_toFun := Continuous.if (by simp [hB.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hB.frontier_eq]) f.symm.continuous continuous_id }
  refine closure_minimal ?_ hB.isClosed
  rintro _ ⟨g, rfl⟩
  by_contra hn
  have he : g (k x) = k (g x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) x
  exact hm (g.injective (by simpa [k, hx, hn] using he))

private theorem clopen_neighborhood (U : Set X) (ho : IsOpen U)
    (hc : IsCompact (closure U)) (h : ∀ y ∈ closure U, ∃ g : X ≃ₜ X, g y ∈ U)
    (f : X ≃ₜ X) :
    ∃ B : Set X, IsClopen B ∧ U ⊆ B ∧ (∀ z, z ∈ B ↔ f z ∈ B) ∧
      ∀ z ∈ B, ∃ g : X ≃ₜ X, g z ∈ U := by
  classical
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover (fun g : X ≃ₜ X ↦ g ⁻¹' U)
    (fun g ↦ ho.preimage g.continuous) (fun y hy ↦ mem_iUnion.mpr (h y hy))
  let H := Subgroup.closure (↑(insert f s : Finset (X ≃ₜ X)) : Set (X ≃ₜ X))
  have : Finite H := finite_generated (insert f s)
  let B := ⋃ g : H, g.val ⁻¹' U
  have hclosed : B = ⋃ g : H, g.val ⁻¹' closure U := by
    ext z
    constructor
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨g, subset_closure hg⟩
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp (hs hg)
      have ha' : a ∈ H := Subgroup.subset_closure (Finset.mem_insert_of_mem ha)
      exact mem_iUnion.mpr ⟨(⟨a, ha'⟩ : H) * g, he⟩
  have hf : f ∈ H := Subgroup.subset_closure (Finset.mem_insert_self _ _)
  refine ⟨B, ⟨?_, isOpen_iUnion fun g : H ↦ ho.preimage g.val.continuous⟩,
    fun z hz ↦ mem_iUnion.mpr ⟨1, hz⟩, ?_, ?_⟩
  · rw [hclosed]
    exact isClosed_iUnion_of_finite fun g : H ↦ isClosed_closure.preimage g.val.continuous
  · intro z
    constructor
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      refine mem_iUnion.mpr ⟨g * (⟨f, hf⟩ : H)⁻¹, ?_⟩
      change g.val (f.symm (f z)) ∈ U
      rwa [f.symm_apply_apply]
    · intro hz
      obtain ⟨g, hg⟩ := mem_iUnion.mp hz
      exact mem_iUnion.mpr ⟨g * (⟨f, hf⟩ : H), hg⟩
  · intro z hz
    obtain ⟨g, hg⟩ := mem_iUnion.mp hz
    exact ⟨g.val, hg⟩

/-- There is an infinite clopen invariant subspace on which all ambient orbits
are dense. No metrizability is required. -/
theorem exists_clopen_hull [CompactSpace X] [T2Space X] [FinitelyManyOrbitsSpace X]
    [Infinite X] : ∃ x : X, (hull x).Infinite ∧ IsClopen (hull x) ∧
      ∀ y ∈ hull x, hull y = hull x := by
  obtain ⟨x, hi, ho⟩ := maximal_region (X := X)
  obtain ⟨U, hU, hx, hsub, hc⟩ := exists_open_between_and_isCompact_closure
    (isCompact_singleton (x := x)) ho (singleton_subset_iff.mpr rfl)
  have hxU := singleton_subset_iff.mp hx
  have hm : ∃ f : X ≃ₜ X, f x ≠ x := by
    by_contra! h
    exact hi ((finite_singleton x).subset
      (closure_minimal (range_subset_iff.mpr h) isClosed_singleton))
  obtain ⟨f, hf⟩ := hm
  have hcov (y : X) (hy : y ∈ closure U) : ∃ g : X ≃ₜ X, g y ∈ U := by
    have hyx : x ∈ hull y := (show hull y = hull x from hsub hy).symm ▸ mem_hull x
    obtain ⟨_, hz, g, rfl⟩ := mem_closure_iff.mp hyx U hU hxU
    exact ⟨g, hz⟩
  obtain ⟨B, hB, hUB, hBi, hBU⟩ := clopen_neighborhood U hU hc hcov f
  have hfull := supported_motion hB f hBi (hUB hxU) hf
  have he (y : X) (hy : y ∈ B) : hull y = hull x := by
    obtain ⟨g, hg⟩ := hBU y hy
    exact (hull_apply g y).symm.trans (hsub (subset_closure hg))
  have hEq : B = hull x :=
    Subset.antisymm (fun y hy ↦ (he y hy) ▸ mem_hull y) hfull
  exact ⟨x, hi, hEq ▸ hB, fun y hy ↦ he y (hfull hy)⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
private theorem preserves (x : X) (g : X ≃ₜ X) (z : X) : z ∈ hull x ↔ g z ∈ hull x := by
  have h (f : X ≃ₜ X) (w : X) (hw : w ∈ hull x) : f w ∈ hull x :=
    hull_subset hw (subset_closure ⟨f, rfl⟩)
  exact ⟨h g z, fun hz ↦ by simpa using h g.symm (g z) hz⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
/-- An orbit closure inherits finiteness of the number of orbits. -/
theorem finite_orbits_hull [FinitelyManyOrbitsSpace X] (x : X) :
    FinitelyManyOrbitsSpace (hull x) := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨Subtype.val ⁻¹' S, hS.preimage Subtype.val_injective.injOn, ?_⟩
  rintro ⟨y, hy⟩
  obtain ⟨z, hz, g, rfl⟩ := hcov y
  exact ⟨⟨z, (preserves x g z).mpr hy⟩, hz, g.subtype (preserves x g), rfl⟩

omit [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X] in
/-- If every point of an orbit closure generates it, the internal orbits are dense. -/
theorem dense_orbits_hull (x : X) (he : ∀ y ∈ hull x, hull y = hull x)
    (y : hull x) : Dense (range fun g : hull x ≃ₜ hull x ↦ g y) := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  intro z
  have hz : z.val ∈ hull y.val := by rw [he _ y.property]; exact z.property
  refine closure_mono ?_ hz
  rintro _ ⟨g, rfl⟩
  exact ⟨_, mem_range_self (g.subtype (preserves x g)), rfl⟩

end AbelianOrbit

end TopologyByExample.HomeoGroups
