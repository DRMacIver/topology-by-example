/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.Operators.ConsolidatedPart01
import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CWComplexes.Bundle01
public import TopologyByExample.Spaces.GroupsAndActions.Bundle01
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import all TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle05

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle03`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AbelianOrbitCore
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableOpenOrbits
section _Consolidated_002

/-!
# Countable homeomorphism groups and partitions into open sets

An open partition on whose pieces the group of partition-preserving
homeomorphisms acts transitively must have only finitely many pieces
if the full homeomorphism group is countable. Apply this to open orbits
and to the indistinguishability classes of an Alexandrov R₀ space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [CountableHomeomorphismGroup X]

/-- The homeomorphism group of a clopen subspace is countable when that
of the whole space is countable. -/
theorem countableHomeo_of_isClopen {s : Set X} (hs : IsClopen s) :
    CountableHomeomorphismGroup s := by
  classical
  let e : s ⊕ ↥(sᶜ) ≃ₜ X := (Equiv.Set.sumCompl s).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hs.isOpen.isOpenMap_subtypeVal, hs.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : CountableHomeomorphismGroup (s ⊕ ↥(sᶜ)) :=
    (Homeomorph.countableHomeomorphismGroup_iff e).mpr inferInstance
  exact (sum_countableHomeo_reflects (Y := ↥(sᶜ))).1

variable {Q : Type*} (q : X → Q) (ho : ∀ x, IsOpen {y | q y = q x})

include ho in
omit [CountableHomeomorphismGroup X] in
private theorem continuous_choose (f : Q → X ≃ₜ X) :
    Continuous (fun x ↦ f (q x) x) := by
  rw [continuous_iff_continuousAt]
  intro x
  apply (f (q x)).continuous.continuousAt.congr
  filter_upwards [(ho x).mem_nhds (show x ∈ {y | q y = q x} from rfl)] with y hy
  rw [show q y = q x from hy]

include ho in
private theorem finite_moving :
    {u | ∃ (x : X) (e : X ≃ₜ X), q x = u ∧ e x ≠ x ∧ ∀ z, q (e z) = q z}.Finite := by
  classical
  let S := {u | ∃ (x : X) (e : X ≃ₜ X), q x = u ∧ e x ≠ x ∧ ∀ z, q (e z) = q z}
  by_contra h
  let a := Set.Infinite.natEmbedding S h
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have step (u : Q) : ∃ e : X ≃ₜ X, (∀ z, q (e z) = q z) ∧
      ∀ n, (a n).val = u → ∃ x, q x = u ∧ e x ≠ g n x := by
    by_cases hu : ∃ n, (a n).val = u
    · obtain ⟨n, rfl⟩ := hu
      obtain ⟨x, e, hx, he, hq⟩ := (a n).property
      by_cases hgn : g n x = x
      · refine ⟨e, hq, fun m hm ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hm)
        exact ⟨x, hx, by rwa [hgn]⟩
      · refine ⟨Homeomorph.refl X, fun _ ↦ rfl, fun m hm ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hm)
        exact ⟨x, hx, Ne.symm hgn⟩
    · exact ⟨Homeomorph.refl X, fun _ ↦ rfl, fun n hn ↦ (hu ⟨n, hn⟩).elim⟩
  choose f hf hd using step
  have hback (u : Q) (x : X) : q ((f u).symm x) = q x := by
    simpa using (hf u ((f u).symm x)).symm
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hf, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hback, Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_choose q ho f
      continuous_invFun := continuous_choose q ho (fun u ↦ (f u).symm) }
  obtain ⟨n, hn⟩ := hg e
  obtain ⟨x, hx, hne⟩ := hd (a n).val n rfl
  exact hne (by rw [hn, ← hx]; rfl)

include ho in
private theorem finite_range_partition
    (ht : ∀ x y, q y = q x → ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, q (e z) = q z) :
    (range q).Finite := by
  let C := {x | ∀ y, q y = q x → y = x}
  have iso (x) (hx : x ∈ C) : IsOpen ({x} : Set X) := by
    have he : {y | q y = q x} = {x} := Subset.antisymm (fun y hy ↦ hx y hy)
      (singleton_subset_iff.mpr rfl)
    exact he ▸ ho x
  have hC : IsClopen C := by
    constructor
    · apply isOpen_compl_iff.mp
      refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨_, ?_, ho x, rfl⟩
      intro y hy hcy
      exact hx ((hcy x (Eq.symm hy)).symm ▸ hcy)
    · exact isOpen_iff_forall_mem_open.mpr fun x hx ↦
        ⟨_, singleton_subset_iff.mpr hx, iso x hx, rfl⟩
  have := countableHomeo_of_isClopen hC
  have : DiscreteTopology C := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    exact (show Subtype.val ⁻¹' ({x.val} : Set X) = ({x} : Set C) from
      by ext y; exact Subtype.ext_iff.symm) ▸ (iso x x.property).preimage continuous_subtypeVal
  have : Finite C := discrete_countableHomeo_finite
  refine (((Set.toFinite C).image q).union (finite_moving q ho)).subset ?_
  rintro _ ⟨x, rfl⟩
  by_cases hx : x ∈ C
  · exact Or.inl (mem_image_of_mem q hx)
  change ¬∀ y, q y = q x → y = x at hx
  push Not at hx
  obtain ⟨y, hy, hne⟩ := hx
  obtain ⟨e, rfl, he⟩ := ht x y hy
  exact Or.inr ⟨x, e, rfl, hne, he⟩

/-- Open orbits and countability of the homeomorphism group force finite orbit count. -/
theorem finitelyManyOrbits_of_countableHomeo_openOrbits [OpenOrbitsSpace X] :
    FinitelyManyOrbitsSpace X := by
  let q := Quotient.mk (homeoOrbitSetoid X)
  have ho (x) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = {y | ∃ e : X ≃ₜ X, e x = y} :=
      Set.ext fun y ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have ht (x y) (hy : q y = q x) : ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, q (e z) = q z := by
    obtain ⟨e, he⟩ := Quotient.exact hy.symm
    exact ⟨e, he, fun z ↦ Eq.symm (Quotient.sound ⟨e, rfl⟩)⟩
  have hr : range q = univ := range_eq_univ.mpr Quotient.mk_surjective
  exact ⟨Set.finite_univ_iff.mp (hr ▸ finite_range_partition q ho ht)⟩

private theorem finite_of_countable_perm (Y : Type*) [Countable (Equiv.Perm Y)] : Finite Y := by
  let _ : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : CountableHomeomorphismGroup Y := by
    have hi : Function.Injective (fun e : Y ≃ₜ Y ↦ e.toEquiv) :=
      fun a b h ↦ Homeomorph.ext fun x ↦ congrArg (fun e : Equiv.Perm Y ↦ e x) h
    exact ⟨hi.countable⟩
  exact discrete_countableHomeo_finite

private theorem continuous_same_nhds {Y : Type*} [TopologicalSpace Y] {f : Y → Y}
    (hf : ∀ z, 𝓝 (f z) = 𝓝 z) : Continuous f := by
  apply continuous_def.mpr
  intro U ho
  have he : f ⁻¹' U = U := Set.ext fun z ↦
    inseparable_iff_forall_isOpen.mp (show Inseparable (f z) z from hf z) U ho
  exact he.symm ▸ ho

/-- An Alexandrov R₀ space with countable homeomorphism group is finite. -/
theorem finite_of_countableHomeo_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] :
    Finite X := by
  classical
  have he (x : X) : {y | 𝓝 y = 𝓝 x} = nhdsKer {x} := Set.ext fun y ↦
    specializes_iff_inseparable.symm.trans mem_nhdsKer_singleton.symm
  have ho (x : X) : IsOpen {y | 𝓝 y = 𝓝 x} := by rw [he]; exact isOpen_nhdsKer
  have ht (x y : X) (hy : 𝓝 y = 𝓝 x) :
      ∃ e : X ≃ₜ X, e x = y ∧ ∀ z, 𝓝 (e z) = 𝓝 z := by
    have hs (z : X) : 𝓝 (Equiv.swap x y z) = 𝓝 z := by
      by_cases hx : z = x
      · rwa [hx, Equiv.swap_apply_left]
      by_cases hz : z = y
      · rw [hz, Equiv.swap_apply_right, hy]
      rw [Equiv.swap_apply_of_ne_of_ne hx hz]
    have hc := continuous_same_nhds hs
    exact ⟨⟨Equiv.swap x y, hc, by simpa using hc⟩, Equiv.swap_apply_left _ _, hs⟩
  have hr := finite_range_partition (fun x : X ↦ 𝓝 x) ho ht
  have hf : ∀ u ∈ range (fun x : X ↦ 𝓝 x), {x | 𝓝 x = u}.Finite := by
    rintro _ ⟨x, rfl⟩
    let C := {y : X | 𝓝 y = 𝓝 x}
    have hC : IsClopen C := by
      refine ⟨isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦
        ⟨_, ?_, ho y, rfl⟩), ho x⟩
      exact fun z hz hzx ↦ hy ((show 𝓝 z = 𝓝 y from hz).symm.trans hzx)
    have := (countableHomeo_of_isClopen hC).out
    have cont (f : C → C) : Continuous f := by
      apply continuous_same_nhds
      intro y
      exact IsInducing.subtypeVal.inseparable_iff.mp
        ((show 𝓝 (f y).val = 𝓝 x from (f y).property).trans (Eq.symm y.property))
    let g (e : Equiv.Perm C) : C ≃ₜ C := ⟨e, cont _, cont _⟩
    have hg : Function.Injective g := fun a b h ↦ congrArg Homeomorph.toEquiv h
    have : Countable (Equiv.Perm C) := hg.countable
    exact finite_of_countable_perm C
  apply Set.finite_univ_iff.mp
  exact (hr.biUnion hf).subset fun x _ ↦ mem_iUnion₂.mpr ⟨𝓝 x, mem_range_self x, rfl⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.HomeomorphismGroupExamples
section _Consolidated_003

/-!
# Homeomorphism group properties of landmark spaces

This file proves homeomorphism-group properties of landmark spaces in the repository across
non-`T₁` `T₀` spaces (`Prop`, `Prop × Prop`, `Topology.WithUpper ℕ`, `Topology.WithUpper ℕᵒᵈ`,
`Topology.WithUpper ℝ`, `ClosedExtension ℕ`), `T₁` non-Hausdorff spaces (`CofiniteTopology ℕ`,
`CocountableTopology ℝ`), and Hausdorff/metrizable spaces (`Bool`, `ℝ`, `ℚ`, `unitInterval`,
`Set.Ico (0 : ℝ) 1`, `Circle`, `ℕ → Bool`, `ℕ → ℕ`, `ℕ → ℝ`, `SorgenfreyLine`,
`RealProjectivePlane`, and `S²`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.HomeoGroups

/-! ### 1. Sierpiński space (`Prop`) and Sierpiński square (`Prop × Prop`) -/

/-- The Sierpiński space `Prop` is rigid. -/
theorem sierpinski_rigid : RigidSpace Prop := by
  refine ⟨fun h ↦ ?_⟩
  have hT_open : IsOpen ({True} : Set Prop) := isOpen_singleton_true
  have hF_not_open : ¬IsOpen ({False} : Set Prop) := fun hF ↦ by
    have hmem : True ∈ ({False} : Set Prop) :=
      Topology.IsUpper.isUpperSet_of_isOpen hF (False.elim : False ≤ True) rfl
    exact Eq.mp (mem_singleton_iff.1 hmem) trivial
  have hT : h True = True := by
    by_cases hp : h True
    · exact propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩
    · have hF : h True = False := propext ⟨hp, False.elim⟩
      have hopen : IsOpen ({h True} : Set Prop) := by
        rw [← image_singleton]
        exact h.isOpenMap _ hT_open
      rw [hF] at hopen
      exact absurd hopen hF_not_open
  have hF : h False = False := by
    by_cases hp : h False
    · have heq : h False = True := propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩
      have hFT : False = True := h.injective (heq.trans hT.symm)
      exact absurd (Eq.mp hFT.symm trivial) id
    · exact propext ⟨hp, False.elim⟩
  ext p
  by_cases hp : p
  · have : p = True := propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩
    rw [this, hT]; rfl
  · have : p = False := propext ⟨hp, False.elim⟩
    rw [this, hF]; rfl

/-- The Sierpiński space `Prop` is not countable dense homogeneous. -/
theorem sierpinski_not_cdh : ¬CountableDenseHomogeneousSpace Prop := by
  intro hcdh
  have hTd : Dense ({True} : Set Prop) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨p, hpU⟩
    exact ⟨True, Topology.IsUpper.isUpperSet_of_isOpen hUo (fun _ ↦ trivial) hpU, rfl⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out {True} univ
    (Set.to_countable _) hTd (Set.to_countable _) dense_univ
  have h1 : False ∈ h '' {True} := hh ▸ mem_univ False
  have h2 : True ∈ h '' {True} := hh ▸ mem_univ True
  obtain ⟨a, ha, hae⟩ := h1
  obtain ⟨b, hb, hbe⟩ := h2
  rw [mem_singleton_iff.1 ha] at hae
  rw [mem_singleton_iff.1 hb] at hbe
  exact Eq.mp (hae.symm.trans hbe).symm trivial

/-- Helper: every autohomeomorphism of `Prop × Prop` fixes `(True, True)` and `(False, False)`. -/
private theorem sierpinskiSquare_fixes_top_bot (h : (Prop × Prop) ≃ₜ (Prop × Prop)) :
    h (True, True) = (True, True) ∧ h (False, False) = (False, False) := by
  have hTT_open : IsOpen ({(True, True)} : Set (Prop × Prop)) := by
    have : ({(True, True)} : Set (Prop × Prop)) = ({True} : Set Prop) ×ˢ ({True} : Set Prop) := by
      ext ⟨p, q⟩; simp
    rw [this]
    exact isOpen_singleton_true.prod isOpen_singleton_true
  have hFF_closed : IsClosed ({(False, False)} : Set (Prop × Prop)) := by
    have hFc : IsClosed ({False} : Set Prop) := by
      rw [← isOpen_compl_iff]
      have : ({False} : Set Prop)ᶜ = {True} := by
        ext p; simp only [mem_compl_iff, mem_singleton_iff]
        constructor
        · intro h; by_cases hp : p; · exact propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩
          · exact absurd (propext ⟨hp, False.elim⟩) h
        · rintro rfl h; exact Eq.mp h trivial
      rw [this]; exact isOpen_singleton_true
    have : ({(False, False)} : Set (Prop × Prop)) =
        ({False} : Set Prop) ×ˢ ({False} : Set Prop) := by
      ext ⟨p, q⟩; simp
    rw [this]
    exact hFc.prod hFc
  have hopen_only : ∀ p : Prop × Prop, IsOpen ({p} : Set (Prop × Prop)) → p = (True, True) := by
    intro ⟨a, b⟩ hab
    have hupper : ∀ x y : Prop × Prop, (x.1 → y.1) → (x.2 → y.2) →
        ∀ U : Set (Prop × Prop), IsOpen U → x ∈ U → y ∈ U := fun x y h1 h2 U hUo hxU ↦ by
      rw [isOpen_prod_iff] at hUo
      obtain ⟨u, v, huo, hvo, hxu, hxv, huv⟩ := hUo x.1 x.2 hxU
      exact huv ⟨Topology.IsUpper.isUpperSet_of_isOpen huo h1 hxu,
        Topology.IsUpper.isUpperSet_of_isOpen hvo h2 hxv⟩
    have hmem : (True, True) ∈ ({(a, b)} : Set (Prop × Prop)) :=
      hupper (a, b) (True, True) (fun _ ↦ trivial) (fun _ ↦ trivial) _ hab rfl
    exact (mem_singleton_iff.1 hmem).symm
  have hclosed_only : ∀ p : Prop × Prop,
      IsClosed ({p} : Set (Prop × Prop)) → p = (False, False) := by
    intro ⟨a, b⟩ hab
    have hupper : ∀ x y : Prop × Prop, (x.1 → y.1) → (x.2 → y.2) →
        ∀ U : Set (Prop × Prop), IsOpen U → x ∈ U → y ∈ U := fun x y h1 h2 U hUo hxU ↦ by
      rw [isOpen_prod_iff] at hUo
      obtain ⟨u, v, huo, hvo, hxu, hxv, huv⟩ := hUo x.1 x.2 hxU
      exact huv ⟨Topology.IsUpper.isUpperSet_of_isOpen huo h1 hxu,
        Topology.IsUpper.isUpperSet_of_isOpen hvo h2 hxv⟩
    by_contra hne
    have hnot : (False, False) ∈ ({(a, b)} : Set (Prop × Prop))ᶜ := fun h ↦
      hne (mem_singleton_iff.1 h).symm
    have hmem : (a, b) ∈ ({(a, b)} : Set (Prop × Prop))ᶜ :=
      hupper (False, False) (a, b) False.elim False.elim _ hab.isOpen_compl hnot
    exact hmem rfl
  constructor
  · apply hopen_only
    rw [← image_singleton]
    exact h.isOpenMap _ hTT_open
  · apply hclosed_only
    rw [← image_singleton]
    exact (h.isClosed_image (s := {(False, False)})).2 hFF_closed

/-- Every autohomeomorphism of `Prop × Prop` is either `refl` or `prodComm`. -/
private theorem sierpinskiSquare_eq_refl_or_swap (h : (Prop × Prop) ≃ₜ (Prop × Prop)) :
    h = Homeomorph.refl (Prop × Prop) ∨ h = Homeomorph.prodComm Prop Prop := by
  obtain ⟨hTT, hFF⟩ := sierpinskiSquare_fixes_top_bot h
  have hprop : ∀ p : Prop, p = True ∨ p = False := fun p ↦ by
    by_cases hp : p
    · exact Or.inl (propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩)
    · exact Or.inr (propext ⟨hp, False.elim⟩)
  have hmid : ∀ x : Prop × Prop, x = (True, False) ∨ x = (False, True) →
      h x = (True, False) ∨ h x = (False, True) := fun x hx ↦ by
    rcases hprop (h x).1 with h1 | h1 <;> rcases hprop (h x).2 with h2 | h2
    · exfalso
      have heq : h x = (True, True) := Prod.ext h1 h2
      have := h.injective (heq.trans hTT.symm)
      rcases hx with rfl | rfl
      · exact Eq.mp (congrArg Prod.snd this).symm trivial
      · exact Eq.mp (congrArg Prod.fst this).symm trivial
    · exact Or.inl (Prod.ext h1 h2)
    · exact Or.inr (Prod.ext h1 h2)
    · exfalso
      have heq : h x = (False, False) := Prod.ext h1 h2
      have := h.injective (heq.trans hFF.symm)
      rcases hx with rfl | rfl
      · exact Eq.mp (congrArg Prod.fst this) trivial
      · exact Eq.mp (congrArg Prod.snd this) trivial
  rcases hmid (True, False) (Or.inl rfl) with hTF | hTF
  · left
    have hFT : h (False, True) = (False, True) := by
      rcases hmid (False, True) (Or.inr rfl) with h1 | h1
      · exfalso
        have := h.injective (h1.trans hTF.symm)
        exact Eq.mp (congrArg Prod.fst this).symm trivial
      · exact h1
    ext ⟨a, b⟩ <;> rcases hprop a with rfl | rfl <;> rcases hprop b with rfl | rfl <;>
      simp [hTT, hFF, hTF, hFT]
  · right
    have hFT : h (False, True) = (True, False) := by
      rcases hmid (False, True) (Or.inr rfl) with h1 | h1
      · exact h1
      · exfalso
        have := h.injective (h1.trans hTF.symm)
        exact Eq.mp (congrArg Prod.fst this).symm trivial
    ext ⟨a, b⟩ <;> rcases hprop a with rfl | rfl <;> rcases hprop b with rfl | rfl <;>
      simp [hTT, hFF, hTF, hFT]

/-- The Sierpiński square has an abelian homeomorphism group (`ℤ/2ℤ`). -/
theorem sierpinskiSquare_abelian : AbelianHomeomorphismGroup (Prop × Prop) := by
  refine ⟨fun f g ↦ ?_⟩
  rcases sierpinskiSquare_eq_refl_or_swap f with rfl | rfl <;>
    rcases sierpinskiSquare_eq_refl_or_swap g with rfl | rfl <;>
    ext ⟨a, b⟩ <;> rfl

/-- The Sierpiński square is not rigid (`Prod.swap` is a nontrivial autohomeomorphism). -/
theorem sierpinskiSquare_not_rigid : ¬RigidSpace (Prop × Prop) := by
  intro hrig
  have h := congrArg (fun k : (Prop × Prop) ≃ₜ (Prop × Prop) ↦ (k (True, False)).1)
    (RigidSpace.out (Homeomorph.prodComm Prop Prop))
  exact Eq.mp h.symm trivial

/-- The Sierpiński square has the homeomorphism fixed-point property (every homeo fixes
`(True, True)`). -/
theorem sierpinskiSquare_hfpp : HomeomorphismFixedPointProperty (Prop × Prop) :=
  ⟨fun h ↦ ⟨(True, True), (sierpinskiSquare_fixes_top_bot h).1⟩⟩

/-- The Sierpiński square is not countable dense homogeneous. -/
theorem sierpinskiSquare_not_cdh : ¬CountableDenseHomogeneousSpace (Prop × Prop) := by
  intro hcdh
  have hTTd : Dense ({(True, True)} : Set (Prop × Prop)) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨⟨a, b⟩, habU⟩
    rw [isOpen_prod_iff] at hUo
    obtain ⟨u, v, huo, hvo, hau, hbv, huv⟩ := hUo a b habU
    exact ⟨(True, True), huv ⟨Topology.IsUpper.isUpperSet_of_isOpen huo (fun _ ↦ trivial) hau,
      Topology.IsUpper.isUpperSet_of_isOpen hvo (fun _ ↦ trivial) hbv⟩, rfl⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out {(True, True)} univ
    (Set.to_countable _) hTTd (Set.to_countable _) dense_univ
  have h1 : (False, False) ∈ h '' {(True, True)} := hh ▸ mem_univ _
  obtain ⟨p, hp, hpe⟩ := h1
  rw [mem_singleton_iff.1 hp, (sierpinskiSquare_fixes_top_bot h).1] at hpe
  exact Eq.mp (congrArg Prod.fst hpe) trivial

/-- The Sierpiński square does not have open orbits. -/
theorem sierpinskiSquare_not_openOrbits : ¬OpenOrbitsSpace (Prop × Prop) := by
  intro ho
  have : PreconnectedSpace (Prop × Prop) := by
    have : PreconnectedSpace Prop := ⟨isPreconnected_iff_subset_of_disjoint_closed.2
      fun u v hu hv huv hdisj ↦ by
      by_cases hTu : True ∈ u
      · left; intro p _
        by_cases hp : p
        · have : p = True := propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩; rwa [this]
        · have : p = False := propext ⟨hp, False.elim⟩
          subst this
          by_contra hFu
          have hTc : True ∈ uᶜ := Topology.IsUpper.isUpperSet_of_isOpen hu.isOpen_compl
            (fun _ ↦ trivial) hFu
          exact hTc hTu
      · right; intro p _
        have hTv : True ∈ v := (huv (mem_univ True)).resolve_left hTu
        by_cases hp : p
        · have : p = True := propext ⟨fun _ ↦ trivial, fun _ ↦ hp⟩; rwa [this]
        · have : p = False := propext ⟨hp, False.elim⟩
          subst this
          by_contra hFv
          have hTc : True ∈ vᶜ := Topology.IsUpper.isUpperSet_of_isOpen hv.isOpen_compl
            (fun _ ↦ trivial) hFv
          exact hTc hTv⟩
    infer_instance
  have hhom : HomogeneousSpace (Prop × Prop) := openOrbits_connected_homogeneous
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (True, True) (False, False)
  rw [(sierpinskiSquare_fixes_top_bot h).1] at hh
  exact Eq.mp (congrArg Prod.fst hh) trivial

/-! ### 2. Two-point discrete space (`Bool`) -/

/-- The two-point discrete space `Bool` has an abelian homeomorphism group (`ℤ/2ℤ`). -/
theorem bool_abelian : AbelianHomeomorphismGroup Bool := by
  refine ⟨fun f g ↦ ?_⟩
  ext b
  cases hb : b <;> cases hf0 : f false <;> cases hf1 : f true <;>
    cases hg0 : g false <;> cases hg1 : g true <;>
    first
    | exact absurd (f.injective (hf0.trans hf1.symm)) Bool.false_ne_true
    | exact absurd (g.injective (hg0.trans hg1.symm)) Bool.false_ne_true
    | (change g (f _) = f (g _); simp only [hf0, hf1, hg0, hg1])

/-- The two-point discrete space `Bool` is uniquely homogeneous. -/
theorem bool_uniquelyHomogeneous : UniquelyHomogeneousSpace Bool := by
  refine ⟨fun x y ↦ ?_⟩
  refine ⟨if x = y then Homeomorph.refl Bool else discreteHomeomorph (Equiv.swap true false),
    ?_, fun h hh ↦ ?_⟩
  · cases x <;> cases y <;> rfl
  · ext b
    by_cases hbx : b = x
    · subst hbx
      rw [hh]
      cases b <;> cases y <;> rfl
    · have hby : h b ≠ y := fun heq ↦ hbx (h.injective (heq.trans hh.symm))
      cases hx : x <;> cases hy : y <;> cases hb : b <;> cases hhb : h b <;>
        simp_all [discreteHomeomorph]

/-! ### 3. Right order topologies on `ℕ`, `ℕᵒᵈ`, and `ℝ` -/

/-- `Topology.WithUpper ℕ` is rigid. -/
theorem rightOrderNat_rigid : RigidSpace (Topology.WithUpper ℕ) := by
  refine ⟨fun h ↦ ?_⟩
  have hle : ∀ x y : Topology.WithUpper ℕ, x ≤ y ↔ h x ≤ h y := fun x y ↦ by
    rw [← Topology.IsUpper.specializes_iff, ← Topology.IsUpper.specializes_iff]
    refine ⟨fun hs ↦ hs.map h.continuous, fun hs ↦ ?_⟩
    have h1 := hs.map h.symm.continuous
    rwa [h.symm_apply_apply, h.symm_apply_apply] at h1
  have hlt : ∀ x y : Topology.WithUpper ℕ, x < y ↔ h x < h y := fun x y ↦
    ⟨fun h1 ↦ lt_of_le_of_ne ((hle x y).1 h1.le) (h.injective.ne h1.ne),
     fun h1 ↦ lt_of_le_of_ne ((hle x y).2 h1.le) (fun heq ↦ h1.ne (congrArg h heq))⟩
  have hnat : ∀ n : ℕ, Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper n)) = n := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      set m := Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper n))
      have hge : n ≤ m := by
        by_contra hlt_nm
        push Not at hlt_nm
        have hm_lt : m < n := hlt_nm
        have heq := ih m hm_lt
        have h1 : h (Topology.WithUpper.toUpper m) = h (Topology.WithUpper.toUpper n) := by
          apply Topology.WithUpper.ofUpper.injective
          exact heq
        exact hm_lt.ne (congrArg Topology.WithUpper.ofUpper (h.injective h1))
      have hle_nm : m ≤ n := by
        by_contra hgt_nm
        push Not at hgt_nm
        let p := Topology.WithUpper.ofUpper (h.symm (Topology.WithUpper.toUpper n))
        have hpn : p < n := by
          have : h (Topology.WithUpper.toUpper p) < h (Topology.WithUpper.toUpper n) := by
            have e : h (Topology.WithUpper.toUpper p) = Topology.WithUpper.toUpper n :=
              h.apply_symm_apply _
            rw [e]
            exact hgt_nm
          exact (hlt _ _).2 this
        have hpeq := ih p hpn
        have h1 : Topology.WithUpper.ofUpper (h (Topology.WithUpper.toUpper p)) = n := by
          have e : h (Topology.WithUpper.toUpper p) = Topology.WithUpper.toUpper n :=
            h.apply_symm_apply _
          exact congrArg Topology.WithUpper.ofUpper e
        omega
      omega
  ext x
  exact hnat (Topology.WithUpper.ofUpper x)

/-- `Topology.WithUpper ℕ` is not countable dense homogeneous. -/
theorem rightOrderNat_not_cdh : ¬CountableDenseHomogeneousSpace (Topology.WithUpper ℕ) := by
  intro hcdh
  let D₁ : Set (Topology.WithUpper ℕ) := {x | 1 ≤ Topology.WithUpper.ofUpper x}
  have hD₁d : Dense D₁ := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨u, huU⟩
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hUo.mem_nhds huU) with
      ⟨a, _, haU⟩ | hUuniv
    · exact ⟨Topology.WithUpper.toUpper (Topology.WithUpper.ofUpper a + 1),
        haU (by change Topology.WithUpper.ofUpper a < Topology.WithUpper.ofUpper a + 1; omega),
        by change 1 ≤ Topology.WithUpper.ofUpper a + 1; omega⟩
    · exact ⟨Topology.WithUpper.toUpper 1, hUuniv ▸ mem_univ _, by change 1 ≤ 1; omega⟩
  have : Countable (Topology.WithUpper ℕ) := Countable.of_equiv ℕ Topology.WithUpper.toUpper
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ univ
    (Set.to_countable _) hD₁d (Set.to_countable _) dense_univ
  rw [RigidSpace.out (self := rightOrderNat_rigid) h] at hh
  have h0 : Topology.WithUpper.toUpper (0 : ℕ) ∈ D₁ := by
    have : Topology.WithUpper.toUpper (0 : ℕ) ∈ Homeomorph.refl _ '' D₁ := hh ▸ mem_univ _
    simpa using this
  change 1 ≤ (0 : ℕ) at h0
  omega

/-- `Topology.WithUpper ℕᵒᵈ` is rigid. -/
theorem rightOrderRevNat_rigid : RigidSpace (Topology.WithUpper ℕᵒᵈ) := by
  refine ⟨fun h ↦ ?_⟩
  have hle : ∀ x y : Topology.WithUpper ℕᵒᵈ, x ≤ y ↔ h x ≤ h y := fun x y ↦ by
    rw [← Topology.IsUpper.specializes_iff, ← Topology.IsUpper.specializes_iff]
    refine ⟨fun hs ↦ hs.map h.continuous, fun hs ↦ ?_⟩
    have h1 := hs.map h.symm.continuous
    rwa [h.symm_apply_apply, h.symm_apply_apply] at h1
  -- Pull back to an order-automorphism of `ℕ`!
  let f : ℕ → ℕ := fun n ↦ OrderDual.ofDual (Topology.WithUpper.ofUpper
    (h (Topology.WithUpper.toUpper (OrderDual.toDual n))))
  have hf_inj : Injective f := fun a b hab ↦ by
    have h1 : h (Topology.WithUpper.toUpper (OrderDual.toDual a)) =
        h (Topology.WithUpper.toUpper (OrderDual.toDual b)) := by
      apply Topology.WithUpper.ofUpper.injective
      exact OrderDual.ofDual.injective hab
    exact OrderDual.toDual.injective (Topology.WithUpper.toUpper.injective (h.injective h1))
  have hf_lt : ∀ a b : ℕ, a < b ↔ f a < f b := fun a b ↦ by
    have h1 := hle (Topology.WithUpper.toUpper (OrderDual.toDual b))
      (Topology.WithUpper.toUpper (OrderDual.toDual a))
    have hle_nat : a ≤ b ↔ f a ≤ f b := h1
    exact ⟨fun hlt ↦ lt_of_le_of_ne (hle_nat.1 hlt.le) (hf_inj.ne hlt.ne),
      fun hlt ↦ lt_of_le_of_ne (hle_nat.2 hlt.le) (fun heq ↦ hlt.ne (congrArg f heq))⟩
  have hf_id : ∀ n : ℕ, f n = n := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have hge : n ≤ f n := by
        by_contra hlt_nm
        push Not at hlt_nm
        exact hlt_nm.ne (hf_inj ((ih (f n) hlt_nm).trans rfl))
      have hle_nm : f n ≤ n := by
        by_contra hgt_nm
        push Not at hgt_nm
        let p := OrderDual.ofDual (Topology.WithUpper.ofUpper
          (h.symm (Topology.WithUpper.toUpper (OrderDual.toDual n))))
        have hfp : f p = n := by
          change OrderDual.ofDual (Topology.WithUpper.ofUpper
            (h (h.symm (Topology.WithUpper.toUpper (OrderDual.toDual n))))) = n
          rw [h.apply_symm_apply]
          rfl
        have hpn : p < n := (hf_lt p n).2 (hfp.symm ▸ hgt_nm)
        have := ih p hpn
        omega
      omega
  ext x
  exact congrArg OrderDual.toDual (hf_id (OrderDual.ofDual (Topology.WithUpper.ofUpper x)))

/-- `Topology.WithUpper ℕᵒᵈ` is not countable dense homogeneous. -/
theorem rightOrderRevNat_not_cdh : ¬CountableDenseHomogeneousSpace (Topology.WithUpper ℕᵒᵈ) := by
  intro hcdh
  let top : Topology.WithUpper ℕᵒᵈ := Topology.WithUpper.toUpper (OrderDual.toDual (0 : ℕ))
  have htopd : Dense ({top} : Set (Topology.WithUpper ℕᵒᵈ)) := by
    rw [dense_iff_inter_open]
    intro U hUo ⟨u, huU⟩
    refine ⟨top, ?_, rfl⟩
    have hle : u ≤ top := by
      change (0 : ℕ) ≤ OrderDual.ofDual (Topology.WithUpper.ofUpper u)
      exact Nat.zero_le _
    exact Topology.IsUpper.isUpperSet_of_isOpen hUo hle huU
  have : Countable (Topology.WithUpper ℕᵒᵈ) :=
    Countable.of_equiv ℕ (OrderDual.toDual.trans Topology.WithUpper.toUpper)
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out {top} univ
    (Set.to_countable _) htopd (Set.to_countable _) dense_univ
  rw [RigidSpace.out (self := rightOrderRevNat_rigid) h] at hh
  have h1 : Topology.WithUpper.toUpper (OrderDual.toDual (1 : ℕ)) ∈ ({top} : Set _) := by
    have : Topology.WithUpper.toUpper (OrderDual.toDual (1 : ℕ)) ∈
        Homeomorph.refl _ '' {top} := hh ▸ mem_univ _
    simpa using this
  have h10 : (1 : ℕ) = 0 :=
    OrderDual.toDual.injective (Topology.WithUpper.toUpper.injective (mem_singleton_iff.1 h1))
  omega

/-- Helper: any strictly increasing bijection `e : ℝ ≃o ℝ` induces an autohomeomorphism of
`Topology.WithUpper ℝ`. -/
def rightOrderRealOfOrderIso (e : ℝ ≃o ℝ) :
    Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ where
  toEquiv := Topology.WithUpper.ofUpper.trans (e.toEquiv.trans Topology.WithUpper.toUpper)
  continuous_toFun := by
    rw [Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
    intro s hs
    rcases hs with rfl | ⟨a, rfl⟩
    · exact isOpen_univ
    · have heq : (Topology.WithUpper.ofUpper.trans
            (e.toEquiv.trans Topology.WithUpper.toUpper)) ⁻¹' (Iic a)ᶜ =
          (Iic (Topology.WithUpper.toUpper (e.symm (Topology.WithUpper.ofUpper a))))ᶜ := by
        ext x
        simp only [mem_preimage, mem_compl_iff, mem_Iic]
        change ¬(e (Topology.WithUpper.ofUpper x) ≤ Topology.WithUpper.ofUpper a) ↔
          ¬(Topology.WithUpper.ofUpper x ≤ e.symm (Topology.WithUpper.ofUpper a))
        rw [OrderIso.le_symm_apply]
      change IsOpen ((Topology.WithUpper.ofUpper.trans
        (e.toEquiv.trans Topology.WithUpper.toUpper)) ⁻¹' (Iic a)ᶜ)
      rw [heq]
      exact isClosed_Iic.isOpen_compl
  continuous_invFun := by
    rw [Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.continuous_iff]
    intro s hs
    rcases hs with rfl | ⟨a, rfl⟩
    · exact isOpen_univ
    · have heq : (Topology.WithUpper.ofUpper.trans
            (e.toEquiv.trans Topology.WithUpper.toUpper)).symm ⁻¹' (Iic a)ᶜ =
          (Iic (Topology.WithUpper.toUpper (e (Topology.WithUpper.ofUpper a))))ᶜ := by
        ext x
        simp only [mem_preimage, mem_compl_iff, mem_Iic]
        change ¬(e.symm (Topology.WithUpper.ofUpper x) ≤ Topology.WithUpper.ofUpper a) ↔
          ¬(Topology.WithUpper.ofUpper x ≤ e (Topology.WithUpper.ofUpper a))
        rw [OrderIso.symm_apply_le]
      change IsOpen ((Topology.WithUpper.ofUpper.trans
        (e.toEquiv.trans Topology.WithUpper.toUpper)).symm ⁻¹' (Iic a)ᶜ)
      rw [heq]
      exact isClosed_Iic.isOpen_compl

/-- `Topology.WithUpper ℝ` is strongly locally homogeneous (via piecewise-linear rays). -/
theorem rightOrderReal_slh : StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hWo.mem_nhds hxW) with
    ⟨a, hax, haW⟩ | hWuniv
  · refine ⟨Ioi a, isOpen_Ioi, hax, haW, fun p hp q hq ↦ ?_⟩
    set r : ℝ := Topology.WithUpper.ofUpper a
    set u : ℝ := Topology.WithUpper.ofUpper p
    set v : ℝ := Topology.WithUpper.ofUpper q
    have hru : r < u := hp
    have hrv : r < v := hq
    have hpos : 0 < (v - r) / (u - r) := div_pos (sub_pos.2 hrv) (sub_pos.2 hru)
    have hpos' : 0 < (u - r) / (v - r) := div_pos (sub_pos.2 hru) (sub_pos.2 hrv)
    let f : ℝ → ℝ := fun t ↦ if t ≤ r then t else r + ((v - r) / (u - r)) * (t - r)
    let g : ℝ → ℝ := fun t ↦ if t ≤ r then t else r + ((u - r) / (v - r)) * (t - r)
    have hf_mono : StrictMono f := fun t₁ t₂ h₁₂ ↦ by
      by_cases ht1 : t₁ ≤ r
      · by_cases ht2 : t₂ ≤ r
        · simp [f, ht1, ht2, h₁₂]
        · simp only [f, ht1, ht2, ↓reduceIte]
          have h2r : 0 < t₂ - r := sub_pos.2 (not_le.1 ht2)
          have := mul_pos hpos h2r
          linarith
      · have ht2 : ¬t₂ ≤ r := fun h ↦ ht1 (h₁₂.le.trans h)
        simp only [f, ht1, ht2, ↓reduceIte]
        have : ((v - r) / (u - r)) * (t₁ - r) < ((v - r) / (u - r)) * (t₂ - r) :=
          mul_lt_mul_of_pos_left (sub_lt_sub_right h₁₂ r) hpos
        linarith
    have hfg : LeftInverse g f := fun t ↦ by
      by_cases ht : t ≤ r
      · simp [f, g, ht]
      · have hgt : ¬(r + ((v - r) / (u - r)) * (t - r) ≤ r) := by
          have := mul_pos hpos (sub_pos.2 (not_le.1 ht))
          linarith
        simp only [f, g, ht, hgt, ↓reduceIte]
        have hu0 : u - r ≠ 0 := (sub_pos.2 hru).ne'
        have hv0 : v - r ≠ 0 := (sub_pos.2 hrv).ne'
        field_simp [hu0, hv0]
        ring
    have hgf : RightInverse g f := fun t ↦ by
      by_cases ht : t ≤ r
      · simp [f, g, ht]
      · have hgt : ¬(r + ((u - r) / (v - r)) * (t - r) ≤ r) := by
          have := mul_pos hpos' (sub_pos.2 (not_le.1 ht))
          linarith
        simp only [f, g, ht, hgt, ↓reduceIte]
        have hu0 : u - r ≠ 0 := (sub_pos.2 hru).ne'
        have hv0 : v - r ≠ 0 := (sub_pos.2 hrv).ne'
        field_simp [hu0, hv0]
        ring
    let e : ℝ ≃o ℝ :=
      { toEquiv := ⟨f, g, hfg, hgf⟩
        map_rel_iff' := fun {t₁ t₂} ↦ hf_mono.le_iff_le }
    refine ⟨rightOrderRealOfOrderIso e, ?_, ?_⟩
    · apply Topology.WithUpper.ofUpper.injective
      change f u = v
      have hnot : ¬u ≤ r := not_le.2 hru
      simp only [f, hnot, ↓reduceIte]
      have hu0 : u - r ≠ 0 := (sub_pos.2 hru).ne'
      field_simp [hu0]
      ring
    · intro z hz
      have hzr : Topology.WithUpper.ofUpper z ≤ r := not_lt.1 hz
      apply Topology.WithUpper.ofUpper.injective
      change f (Topology.WithUpper.ofUpper z) = Topology.WithUpper.ofUpper z
      simp [f, hzr]
  · refine ⟨univ, isOpen_univ, mem_univ x, hWuniv ▸ Subset.rfl, fun p _ q _ ↦ ?_⟩
    let d : ℝ := Topology.WithUpper.ofUpper q - Topology.WithUpper.ofUpper p
    refine ⟨rightOrderRealOfOrderIso (OrderIso.addRight d), ?_, fun _ hz ↦ absurd (mem_univ _) hz⟩
    apply Topology.WithUpper.ofUpper.injective
    change Topology.WithUpper.ofUpper p + d = Topology.WithUpper.ofUpper q
    simp [d]

/-- `Topology.WithUpper ℝ` is not bihomogeneous (every autohomeomorphism is order-preserving). -/
theorem rightOrderReal_not_bihomogeneous : ¬BihomogeneousSpace (Topology.WithUpper ℝ) := by
  intro hbi
  obtain ⟨h, h01, h10⟩ := BihomogeneousSpace.out
    (Topology.WithUpper.toUpper (0 : ℝ)) (Topology.WithUpper.toUpper (1 : ℝ))
  have hspec : Topology.WithUpper.toUpper (1 : ℝ) ⤳ Topology.WithUpper.toUpper (0 : ℝ) := by
    rw [Topology.IsUpper.specializes_iff]
    change (0 : ℝ) ≤ 1; norm_num
  have hmap : Topology.WithUpper.toUpper (0 : ℝ) ⤳ Topology.WithUpper.toUpper (1 : ℝ) := by
    have := hspec.map h.continuous
    rwa [h10, h01] at this
  rw [Topology.IsUpper.specializes_iff] at hmap
  change (1 : ℝ) ≤ 0 at hmap
  linarith

/-- `Topology.WithUpper ℝ` has an uncountable homeomorphism group (translations inject `ℝ`). -/
theorem rightOrderReal_not_countableHomeo :
    ¬CountableHomeomorphismGroup (Topology.WithUpper ℝ) := by
  intro hcnt
  have := hcnt.out
  let φ : ℝ → (Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ) :=
    fun c ↦ rightOrderRealOfOrderIso (OrderIso.addRight c)
  have hφ : Injective φ := fun a b hab ↦ by
    have := congrArg (fun k : Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ ↦
      Topology.WithUpper.ofUpper (k (Topology.WithUpper.toUpper 0))) hab
    change (0 : ℝ) + a = (0 : ℝ) + b at this
    linarith
  exact not_countable (hφ.countable)

/-- `Topology.WithUpper ℝ` does not have a torsion homeomorphism group (`x ↦ x + 1`). -/
theorem rightOrderReal_not_torsion : ¬TorsionHomeomorphismGroup (Topology.WithUpper ℝ) := by
  intro htor
  let h := rightOrderRealOfOrderIso (OrderIso.addRight (1 : ℝ))
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ,
      Topology.WithUpper.ofUpper ((h : Topology.WithUpper ℝ → Topology.WithUpper ℝ)^[m]
        (Topology.WithUpper.toUpper 0)) = (m : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change Topology.WithUpper.ofUpper ((h : _)^[m] _) + 1 = _
      rw [ih]; push_cast; rfl
  have h0 := congrArg Topology.WithUpper.ofUpper (congrFun hiter (Topology.WithUpper.toUpper 0))
  rw [hpow n] at h0
  change (n : ℝ) = 0 at h0
  have : (n : ℝ) > 0 := Nat.cast_pos.2 hn
  linarith

/-- `Topology.WithUpper ℝ` fails the homeomorphism fixed-point property (`x ↦ x + 1`). -/
theorem rightOrderReal_not_hfpp : ¬HomeomorphismFixedPointProperty (Topology.WithUpper ℝ) := by
  intro h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out
    (rightOrderRealOfOrderIso (OrderIso.addRight (1 : ℝ)))
  have e := congrArg Topology.WithUpper.ofUpper hx
  change Topology.WithUpper.ofUpper x + 1 = Topology.WithUpper.ofUpper x at e
  linarith

/-- `Topology.WithUpper ℝ` is not countable dense homogeneous (`ℕ` vs `ℤ`). -/
theorem rightOrderReal_not_cdh : ¬CountableDenseHomogeneousSpace (Topology.WithUpper ℝ) := by
  intro hcdh
  let D₁ : Set (Topology.WithUpper ℝ) := range (fun n : ℕ ↦ Topology.WithUpper.toUpper (n : ℝ))
  let D₂ : Set (Topology.WithUpper ℝ) := range (fun k : ℤ ↦ Topology.WithUpper.toUpper (k : ℝ))
  have hdense : ∀ (D : Set (Topology.WithUpper ℝ)),
      (∀ a : ℝ, ∃ x ∈ D, a < Topology.WithUpper.ofUpper x) → Dense D := fun D hD ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨u, huU⟩
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hUo.mem_nhds huU) with
      ⟨a, _, haU⟩ | hUuniv
    · obtain ⟨x, hxD, hax⟩ := hD (Topology.WithUpper.ofUpper a)
      exact ⟨x, haU hax, hxD⟩
    · obtain ⟨x, hxD, _⟩ := hD 0
      exact ⟨x, hUuniv ▸ mem_univ x, hxD⟩
  have hD₁d : Dense D₁ := hdense D₁ fun a ↦ by
    obtain ⟨n, hn⟩ := exists_nat_gt a
    exact ⟨Topology.WithUpper.toUpper (n : ℝ), ⟨n, rfl⟩, hn⟩
  have hD₂d : Dense D₂ := hdense D₂ fun a ↦ by
    obtain ⟨n, hn⟩ := exists_nat_gt a
    exact ⟨Topology.WithUpper.toUpper ((n : ℤ) : ℝ), ⟨(n : ℤ), rfl⟩, by simpa using hn⟩
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out D₁ D₂
    (countable_range _) hD₁d (countable_range _) hD₂d
  have hle : ∀ x y : Topology.WithUpper ℝ, x ≤ y → h x ≤ h y := fun x y hxy ↦ by
    rw [← Topology.IsUpper.specializes_iff] at hxy ⊢
    exact hxy.map h.continuous
  -- `h (toUpper 0)` is a least element of `D₂ = ℤ`, impossible!
  have h0_mem : h (Topology.WithUpper.toUpper (0 : ℝ)) ∈ D₂ :=
    hh ▸ ⟨Topology.WithUpper.toUpper (0 : ℝ), ⟨0, by simp⟩, rfl⟩
  obtain ⟨k₀, hk₀⟩ := h0_mem
  have hprev : Topology.WithUpper.toUpper ((k₀ - 1 : ℤ) : ℝ) ∈ h '' D₁ :=
    hh.symm ▸ ⟨k₀ - 1, rfl⟩
  obtain ⟨x, ⟨n, rfl⟩, hx⟩ := hprev
  have h0le : Topology.WithUpper.toUpper (0 : ℝ) ≤ Topology.WithUpper.toUpper (n : ℝ) := by
    change (0 : ℝ) ≤ (n : ℝ); exact Nat.cast_nonneg n
  have h1 := hle _ _ h0le
  rw [← hk₀, hx] at h1
  change ((k₀ : ℤ) : ℝ) ≤ ((k₀ - 1 : ℤ) : ℝ) at h1
  push_cast at h1
  linarith

/-- `Topology.WithUpper ℝ` does not have a compact-open topological homeomorphism group. -/
theorem rightOrderReal_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (Topology.WithUpper ℝ) := by
  intro hco
  let : TopologicalSpace (Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ) :=
    compactOpenHomeoTopology (Topology.WithUpper ℝ)
  let U₀ : Set (Topology.WithUpper ℝ) := Ioi (Topology.WithUpper.toUpper (-1 : ℝ))
  have hU₀o : IsOpen U₀ := isOpen_Ioi
  let W : Set (Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ) :=
    (fun h : Topology.WithUpper ℝ ≃ₜ Topology.WithUpper ℝ ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(Topology.WithUpper ℝ, Topology.WithUpper ℝ) |
        MapsTo f {Topology.WithUpper.toUpper (0 : ℝ)} U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl (Topology.WithUpper ℝ) ∈ W := by
    simp only [W, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
      Homeomorph.coe_toContinuousMap, forall_eq]
    change (-1 : ℝ) < 0; norm_num
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl (Topology.WithUpper ℝ)).toContinuousMap ∈ V := by
    rw [← hVW] at hreflW; exact hreflW
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set (Topology.WithUpper ℝ)) (U : Set (Topology.WithUpper ℝ)) ↦
      {f : C(Topology.WithUpper ℝ, Topology.WithUpper ℝ) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨_, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  let s1 := rightOrderRealOfOrderIso (OrderIso.addRight (1 : ℝ))
  have hs1 : s1.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    obtain ⟨K, _, U, hUo, rfl⟩ := hSsub hs
    have hid : MapsTo (Homeomorph.refl (Topology.WithUpper ℝ)) K U := hreflS _ hs
    intro x hxK
    have hle : x ≤ s1 x := by
      change Topology.WithUpper.ofUpper x ≤ Topology.WithUpper.ofUpper x + 1
      linarith
    exact Topology.IsUpper.isUpperSet_of_isOpen hUo hle (hid hxK)
  have hs1W : s1 ∈ W := hVW ▸ hSV hs1
  have hlt : (-1 : ℝ) < (0 : ℝ) - 1 := hs1W (mem_singleton _)
  linarith

/-! ### 4. Cofinite topology on `ℕ` and Cocountable topology on `ℝ` -/

/-- Any bijection of `X` is an autohomeomorphism of `CofiniteTopology X`. -/
def cofiniteHomeo {X : Type*} (e : X ≃ X) : CofiniteTopology X ≃ₜ CofiniteTopology X where
  toEquiv := (CofiniteTopology.of : X ≃ CofiniteTopology X).symm.trans
    (e.trans (CofiniteTopology.of : X ≃ CofiniteTopology X))
  continuous_toFun := CofiniteTopology.continuous_of_injective
    ((CofiniteTopology.of : X ≃ CofiniteTopology X).symm.trans
      (e.trans (CofiniteTopology.of : X ≃ CofiniteTopology X))).injective
  continuous_invFun := CofiniteTopology.continuous_of_injective
    ((CofiniteTopology.of : X ≃ CofiniteTopology X).symm.trans
      (e.trans (CofiniteTopology.of : X ≃ CofiniteTopology X))).symm.injective

/-- Evaluation of `cofiniteHomeo`. -/
@[simp]
theorem cofiniteHomeo_apply {X : Type*} (e : X ≃ X) (x : CofiniteTopology X) :
    cofiniteHomeo e x = CofiniteTopology.of (e (CofiniteTopology.of.symm x)) := rfl

/-- `CofiniteTopology ℕ` is strongly 2-homogeneous. -/
theorem cofiniteNat_stronglyTwoHomogeneous :
    StronglyTwoHomogeneousSpace (CofiniteTopology ℕ) := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let s₁ : Equiv.Perm ℕ := Equiv.swap (CofiniteTopology.of.symm x₁) (CofiniteTopology.of.symm y₁)
  let s₂ : Equiv.Perm ℕ :=
    Equiv.swap (s₁ (CofiniteTopology.of.symm x₂)) (CofiniteTopology.of.symm y₂)
  refine ⟨cofiniteHomeo (s₁.trans s₂), ?_, ?_⟩
  · apply CofiniteTopology.of.symm.injective
    simp only [cofiniteHomeo_apply, Equiv.symm_apply_apply, Equiv.trans_apply]
    have h1 : s₁ (CofiniteTopology.of.symm x₁) = CofiniteTopology.of.symm y₁ :=
      Equiv.swap_apply_left _ _
    have hne : s₁ (CofiniteTopology.of.symm x₂) ≠ CofiniteTopology.of.symm y₁ := fun h ↦
      hx (CofiniteTopology.of.symm.injective (s₁.injective (h1.trans h.symm)))
    rw [h1]
    exact Equiv.swap_apply_of_ne_of_ne hne.symm (CofiniteTopology.of.symm.injective.ne hy)
  · apply CofiniteTopology.of.symm.injective
    simp only [cofiniteHomeo_apply, Equiv.symm_apply_apply, Equiv.trans_apply]
    exact Equiv.swap_apply_left _ _

/-- `CofiniteTopology ℕ` is strongly locally homogeneous. -/
theorem cofiniteNat_slh : StronglyLocallyHomogeneousSpace (CofiniteTopology ℕ) := by
  refine ⟨fun x W hWo hxW ↦ ⟨W, hWo, hxW, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  refine ⟨cofiniteHomeo (Equiv.swap (CofiniteTopology.of.symm a) (CofiniteTopology.of.symm b)),
    ?_, fun z hz ↦ ?_⟩
  · apply CofiniteTopology.of.symm.injective
    simp only [cofiniteHomeo_apply, Equiv.symm_apply_apply]
    exact Equiv.swap_apply_left _ _
  · apply CofiniteTopology.of.symm.injective
    simp only [cofiniteHomeo_apply, Equiv.symm_apply_apply]
    exact Equiv.swap_apply_of_ne_of_ne
      (fun h ↦ hz (CofiniteTopology.of.symm.injective h ▸ ha))
      (fun h ↦ hz (CofiniteTopology.of.symm.injective h ▸ hb))

/-- `CofiniteTopology ℕ` has an uncountable homeomorphism group. -/
theorem cofiniteNat_not_countableHomeo : ¬CountableHomeomorphismGroup (CofiniteTopology ℕ) := by
  intro hcnt
  have := hcnt.out
  let swapPerm (f : ℕ → Bool) : Equiv.Perm ℕ :=
    { toFun := fun k ↦ if f (k / 2) then (if k % 2 = 0 then k + 1 else k - 1) else k
      invFun := fun k ↦ if f (k / 2) then (if k % 2 = 0 then k + 1 else k - 1) else k
      left_inv := fun k ↦ by
        by_cases hfk : f (k / 2) = true
        · by_cases hmod : k % 2 = 0
          · have hdiv : (k + 1) / 2 = k / 2 := by omega
            have hmod' : (k + 1) % 2 ≠ 0 := by omega
            simp [hfk, hmod, hdiv, hmod']
          · have hdiv : (k - 1) / 2 = k / 2 := by omega
            have hmod' : (k - 1) % 2 = 0 := by omega
            have hkpos : 1 ≤ k := by omega
            simp [hfk, hmod, hdiv, hmod', Nat.sub_add_cancel hkpos]
        · simp [hfk]
      right_inv := fun k ↦ by
        by_cases hfk : f (k / 2) = true
        · by_cases hmod : k % 2 = 0
          · have hdiv : (k + 1) / 2 = k / 2 := by omega
            have hmod' : (k + 1) % 2 ≠ 0 := by omega
            simp [hfk, hmod, hdiv, hmod']
          · have hdiv : (k - 1) / 2 = k / 2 := by omega
            have hmod' : (k - 1) % 2 = 0 := by omega
            have hkpos : 1 ≤ k := by omega
            simp [hfk, hmod, hdiv, hmod', Nat.sub_add_cancel hkpos]
        · simp [hfk] }
  let φ : (ℕ → Bool) → (CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ) :=
    fun f ↦ cofiniteHomeo (swapPerm f)
  have hφ : Injective φ := fun f g hfg ↦ by
    funext n
    have hpt := congrArg (fun k : CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ ↦
      CofiniteTopology.of.symm (k (CofiniteTopology.of (2 * n)))) hfg
    simp only [φ, cofiniteHomeo_apply, Equiv.symm_apply_apply] at hpt
    have hdiv : (2 * n) / 2 = n := by omega
    have hmod : (2 * n) % 2 = 0 := by omega
    simp only [swapPerm, Equiv.coe_fn_mk, hdiv, hmod, ↓reduceIte] at hpt
    cases hf : f n <;> cases hg : g n
    · rfl
    · simp only [hf, hg, ↓reduceIte, Bool.false_eq_true] at hpt; omega
    · simp only [hf, hg, ↓reduceIte, Bool.false_eq_true] at hpt; omega
    · rfl
  have : Countable (ℕ → Bool) := hφ.countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg (fun k ↦ !(g k k))
  have hnn := congrFun hn n
  cases hb : g n n <;> simp [hb] at hnn

/-- `CofiniteTopology ℕ` does not have a torsion homeomorphism group. -/
theorem cofiniteNat_not_torsion : ¬TorsionHomeomorphismGroup (CofiniteTopology ℕ) := by
  intro htor
  let σ : Equiv.Perm ℕ :=
    Equiv.intEquivNat.symm.trans ((Equiv.addRight (1 : ℤ)).trans Equiv.intEquivNat)
  let h : CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ := cofiniteHomeo σ
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, CofiniteTopology.of.symm
      ((h : CofiniteTopology ℕ → CofiniteTopology ℕ)^[m]
        (CofiniteTopology.of (Equiv.intEquivNat 0))) = Equiv.intEquivNat m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      simp only [h, cofiniteHomeo_apply, Equiv.symm_apply_apply]
      rw [ih]
      simp [σ]
  have h0 := (hpow n).symm.trans
    (congrArg CofiniteTopology.of.symm (congrFun hiter (CofiniteTopology.of (Equiv.intEquivNat 0))))
  have h1 : (n : ℤ) = (0 : ℤ) := Equiv.intEquivNat.injective (by simpa using h0)
  omega

/-- `CofiniteTopology ℕ` fails the homeomorphism fixed-point property. -/
theorem cofiniteNat_not_hfpp : ¬HomeomorphismFixedPointProperty (CofiniteTopology ℕ) := by
  intro h
  let σ : Equiv.Perm ℕ :=
    { toFun := fun k ↦ if k % 2 = 0 then k + 1 else k - 1
      invFun := fun k ↦ if k % 2 = 0 then k + 1 else k - 1
      left_inv := fun k ↦ by
        by_cases hm : k % 2 = 0
        · have : (k + 1) % 2 ≠ 0 := by omega
          simp [hm, this]
        · have : (k - 1) % 2 = 0 := by omega
          have hk : 1 ≤ k := by omega
          simp [hm, this, Nat.sub_add_cancel hk]
      right_inv := fun k ↦ by
        by_cases hm : k % 2 = 0
        · have : (k + 1) % 2 ≠ 0 := by omega
          simp [hm, this]
        · have : (k - 1) % 2 = 0 := by omega
          have hk : 1 ≤ k := by omega
          simp [hm, this, Nat.sub_add_cancel hk] }
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (cofiniteHomeo σ)
  have h1 := congrArg CofiniteTopology.of.symm hx
  simp only [cofiniteHomeo_apply, Equiv.symm_apply_apply] at h1
  set k := CofiniteTopology.of.symm x
  change (if k % 2 = 0 then k + 1 else k - 1) = k at h1
  by_cases hm : k % 2 = 0
  · simp [hm] at h1
  · simp [hm] at h1; omega

/-- `CofiniteTopology ℕ` is not countable dense homogeneous (`univ` vs `{0}ᶜ`). -/
theorem cofiniteNat_not_cdh : ¬CountableDenseHomogeneousSpace (CofiniteTopology ℕ) := by
  intro hcdh
  have hinf : ({CofiniteTopology.of (0 : ℕ)}ᶜ : Set (CofiniteTopology ℕ)).Infinite :=
    (finite_singleton _).infinite_compl
  have hd : Dense ({CofiniteTopology.of (0 : ℕ)}ᶜ : Set (CofiniteTopology ℕ)) :=
    CofiniteTopology.dense_of_infinite hinf
  obtain ⟨h, hh⟩ := CountableDenseHomogeneousSpace.out univ {CofiniteTopology.of (0 : ℕ)}ᶜ
    (Set.to_countable _) dense_univ (Set.to_countable _) hd
  have hsurj : h '' univ = univ := image_univ.trans h.surjective.range_eq
  rw [hsurj] at hh
  have : CofiniteTopology.of (0 : ℕ) ∈
      ({CofiniteTopology.of (0 : ℕ)}ᶜ : Set (CofiniteTopology ℕ)) :=
    hh ▸ mem_univ _
  exact this rfl

/-- On `CofiniteTopology ℕ`, the compact-open topology on `Homeo` equals the pointwise
convergence topology (since `{h | h x = y} = S({x}ᶜ, {y}ᶜ)`), hence is a topological group! -/
theorem cofiniteNat_compactOpenHomeoGroup : CompactOpenHomeoGroup (CofiniteTopology ℕ) := by
  let : TopologicalSpace (CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ) :=
    compactOpenHomeoTopology (CofiniteTopology ℕ)
  have hsub : ∀ x y : CofiniteTopology ℕ,
      IsOpen {h : CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ | h x = y} := fun x y ↦ by
    have hK : IsCompact ({x}ᶜ : Set (CofiniteTopology ℕ)) := CofiniteTopology.isCompact _
    have hU : IsOpen ({y}ᶜ : Set (CofiniteTopology ℕ)) := isClosed_singleton.isOpen_compl
    have heq : {h : CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ | h x = y} =
        Homeomorph.toContinuousMap ⁻¹'
          {f : C(CofiniteTopology ℕ, CofiniteTopology ℕ) | MapsTo f {x}ᶜ {y}ᶜ} := by
      ext h
      simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
        mem_compl_iff, mem_singleton_iff]
      constructor
      · intro hxy z hzx hzy
        exact hzx (h.injective (hzy.trans hxy.symm))
      · intro hm
        by_contra hne
        have h1 : h.symm y ≠ x := fun heq ↦ hne (by rw [← heq, h.apply_symm_apply])
        have h2 := hm h1
        rw [h.apply_symm_apply] at h2
        exact h2 rfl
    rw [heq]
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage continuous_induced_dom
  have hcont_iff : ∀ {Y : Type} [TopologicalSpace Y]
      (φ : Y → (CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ)),
      Continuous φ ↔ ∀ x y : CofiniteTopology ℕ, IsOpen {p : Y | φ p x = y} := fun {Y} _ φ ↦ by
    constructor
    · intro hφ x y
      exact (hsub x y).preimage hφ
    · intro hopen
      rw [continuous_induced_rng]
      change Continuous (fun p : Y ↦ (φ p).toContinuousMap)
      rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
      rintro _ ⟨K, _, U, hUo, rfl⟩
      by_cases hUemp : U = ∅
      · subst hUemp
        by_cases hKemp : K = ∅
        · subst hKemp
          have : (fun p : Y ↦ (φ p).toContinuousMap) ⁻¹' {f | MapsTo f ∅ ∅} = univ := by
            ext p; simp [MapsTo]
          rw [this]; exact isOpen_univ
        · obtain ⟨x₀, hx₀⟩ := Set.ne_empty_iff_nonempty.1 hKemp
          have : (fun p : Y ↦ (φ p).toContinuousMap) ⁻¹' {f | MapsTo f K ∅} = ∅ := by
            ext p; simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
            intro hm; exact hm hx₀
          rw [this]; exact isOpen_empty
      · have hUfin : Uᶜ.Finite := by
          have hc : IsClosed Uᶜ := hUo.isClosed_compl
          rcases _root_.CofiniteTopology.isClosed_iff.1 hc with h | h
          · exact absurd (by rw [← compl_compl U, h, compl_univ]) hUemp
          · exact h
        have heq : (fun p : Y ↦ (φ p).toContinuousMap) ⁻¹' {f | MapsTo f K U} =
            ⋂ y ∈ Uᶜ, ⋃ z ∈ Kᶜ, {p : Y | φ p z = y} := by
          ext p
          simp only [mem_preimage, mem_ofPred_eq, MapsTo, Homeomorph.coe_toContinuousMap,
            mem_iInter, mem_iUnion, mem_compl_iff]
          constructor
          · intro hm y hyU
            refine ⟨(φ p).symm y, fun hmem ↦ hyU ?_, (φ p).apply_symm_apply y⟩
            have := hm hmem
            rwa [(φ p).apply_symm_apply] at this
          · intro hall x hxK
            by_contra hnot
            obtain ⟨z, hzK, hzeq⟩ := hall (φ p x) hnot
            exact hzK ((φ p).injective hzeq ▸ hxK)
        rw [heq]
        exact hUfin.isOpen_biInter fun y _ ↦ isOpen_biUnion fun z _ ↦ hopen z y
  refine ⟨?_, ?_⟩
  · rw [hcont_iff]
    intro x z
    have heq : {p : (CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ) ×
          (CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ) | (p.1.trans p.2) x = z} =
        ⋃ y : CofiniteTopology ℕ, ({f | f x = y} ×ˢ {g | g y = z}) := by
      ext ⟨f, g⟩; simp
    rw [heq]
    exact isOpen_iUnion fun y ↦ (hsub x y).prod (hsub y z)
  · rw [hcont_iff]
    intro x y
    have heq : {h : CofiniteTopology ℕ ≃ₜ CofiniteTopology ℕ | h.symm x = y} =
        {h | h y = x} := by
      ext h
      change h.symm x = y ↔ h y = x
      rw [Homeomorph.symm_apply_eq, eq_comm]
    rw [heq]
    exact hsub y x

/-- Any bijection of `X` is an autohomeomorphism of `CocountableTopology X`. -/
def cocountableHomeo {X : Type*} (e : X ≃ X) :
    CocountableTopology X ≃ₜ CocountableTopology X where
  toEquiv := (CocountableTopology.of (X := X)).symm.trans
    (e.trans (CocountableTopology.of (X := X)))
  continuous_toFun := by
    rw [continuous_iff_isClosed]
    intro s hs
    rcases CocountableTopology.isClosed_iff.1 hs with rfl | hcnt
    · exact isClosed_univ
    · exact CocountableTopology.isClosed_iff.2 (Or.inr (hcnt.preimage
        ((CocountableTopology.of (X := X)).symm.trans
          (e.trans (CocountableTopology.of (X := X)))).injective))
  continuous_invFun := by
    rw [continuous_iff_isClosed]
    intro s hs
    rcases CocountableTopology.isClosed_iff.1 hs with rfl | hcnt
    · exact isClosed_univ
    · exact CocountableTopology.isClosed_iff.2 (Or.inr (hcnt.preimage
        ((CocountableTopology.of (X := X)).symm.trans
          (e.trans (CocountableTopology.of (X := X)))).symm.injective))

/-- `CocountableTopology ℝ` is strongly 2-homogeneous. -/
theorem cocountableReal_stronglyTwoHomogeneous :
    StronglyTwoHomogeneousSpace (CocountableTopology ℝ) := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  classical
  let s₁ : Equiv.Perm ℝ :=
    Equiv.swap (CocountableTopology.of.symm x₁) (CocountableTopology.of.symm y₁)
  let s₂ : Equiv.Perm ℝ :=
    Equiv.swap (s₁ (CocountableTopology.of.symm x₂)) (CocountableTopology.of.symm y₂)
  refine ⟨cocountableHomeo (s₁.trans s₂), ?_, ?_⟩
  · apply CocountableTopology.of.symm.injective
    change s₂ (s₁ (CocountableTopology.of.symm x₁)) = CocountableTopology.of.symm y₁
    have h1 : s₁ (CocountableTopology.of.symm x₁) = CocountableTopology.of.symm y₁ :=
      Equiv.swap_apply_left _ _
    have hne : s₁ (CocountableTopology.of.symm x₂) ≠ CocountableTopology.of.symm y₁ := fun h ↦
      hx (CocountableTopology.of.symm.injective (s₁.injective (h1.trans h.symm)))
    rw [h1]
    exact Equiv.swap_apply_of_ne_of_ne hne.symm (CocountableTopology.of.symm.injective.ne hy)
  · apply CocountableTopology.of.symm.injective
    change s₂ (s₁ (CocountableTopology.of.symm x₂)) = CocountableTopology.of.symm y₂
    exact Equiv.swap_apply_left _ _

/-- `CocountableTopology ℝ` is strongly locally homogeneous. -/
theorem cocountableReal_slh : StronglyLocallyHomogeneousSpace (CocountableTopology ℝ) := by
  refine ⟨fun x W hWo hxW ↦ ⟨W, hWo, hxW, Subset.rfl, fun a ha b hb ↦ ?_⟩⟩
  classical
  refine ⟨cocountableHomeo
      (Equiv.swap (CocountableTopology.of.symm a) (CocountableTopology.of.symm b)),
    ?_, fun z hz ↦ ?_⟩
  · apply CocountableTopology.of.symm.injective
    change Equiv.swap _ _ (CocountableTopology.of.symm a) = CocountableTopology.of.symm b
    exact Equiv.swap_apply_left _ _
  · apply CocountableTopology.of.symm.injective
    change Equiv.swap _ _ (CocountableTopology.of.symm z) = CocountableTopology.of.symm z
    exact Equiv.swap_apply_of_ne_of_ne
      (fun h ↦ hz (CocountableTopology.of.symm.injective h ▸ ha))
      (fun h ↦ hz (CocountableTopology.of.symm.injective h ▸ hb))

/-- `CocountableTopology ℝ` is vacuously countable dense homogeneous (no countable set is dense). -/
theorem cocountableReal_cdh : CountableDenseHomogeneousSpace (CocountableTopology ℝ) := by
  refine ⟨fun D₁ _ hD₁c hD₁d _ _ ↦ ?_⟩
  exfalso
  have hcl : IsClosed D₁ := CocountableTopology.isClosed_iff.2 (Or.inr hD₁c)
  have huniv : D₁ = univ := hcl.closure_eq.symm.trans hD₁d.closure_eq
  have : Countable ℝ := by
    have : Countable (univ : Set (CocountableTopology ℝ)) := huniv ▸ hD₁c.to_subtype
    have : Countable (CocountableTopology ℝ) := Countable.of_equiv _ (Equiv.Set.univ _)
    exact Countable.of_equiv _ CocountableTopology.of.symm
  exact not_countable this

/-- `CocountableTopology ℝ` has an uncountable homeomorphism group. -/
theorem cocountableReal_not_countableHomeo :
    ¬CountableHomeomorphismGroup (CocountableTopology ℝ) := by
  intro hcnt
  have := hcnt.out
  let φ : ℝ → (CocountableTopology ℝ ≃ₜ CocountableTopology ℝ) :=
    fun c ↦ cocountableHomeo (Equiv.addRight c)
  have hφ : Injective φ := fun a b hab ↦ by
    have := congrArg (fun k : CocountableTopology ℝ ≃ₜ CocountableTopology ℝ ↦
      CocountableTopology.of.symm (k (CocountableTopology.of (0 : ℝ)))) hab
    change (0 : ℝ) + a = (0 : ℝ) + b at this
    linarith
  exact not_countable hφ.countable

/-- `CocountableTopology ℝ` does not have a torsion homeomorphism group. -/
theorem cocountableReal_not_torsion : ¬TorsionHomeomorphismGroup (CocountableTopology ℝ) := by
  intro htor
  let h : CocountableTopology ℝ ≃ₜ CocountableTopology ℝ :=
    cocountableHomeo (Equiv.addRight (1 : ℝ))
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, CocountableTopology.of.symm
      ((h : CocountableTopology ℝ → CocountableTopology ℝ)^[m]
        (CocountableTopology.of (0 : ℝ))) = (m : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change CocountableTopology.of.symm ((h : _)^[m] _) + 1 = _
      rw [ih]; push_cast; rfl
  have h0 := (hpow n).symm.trans
    (congrArg CocountableTopology.of.symm (congrFun hiter (CocountableTopology.of (0 : ℝ))))
  change (n : ℝ) = (0 : ℝ) at h0
  have : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.2 hn
  linarith

/-- `CocountableTopology ℝ` fails the homeomorphism fixed-point property. -/
theorem cocountableReal_not_hfpp : ¬HomeomorphismFixedPointProperty (CocountableTopology ℝ) := by
  intro h
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (cocountableHomeo (Equiv.addRight (1 : ℝ)))
  have h1 := congrArg CocountableTopology.of.symm hx
  change CocountableTopology.of.symm x + 1 = CocountableTopology.of.symm x at h1
  linarith

/-- Inversion is discontinuous in the compact-open topology on `Homeo(CocountableTopology ℝ)`
(via a 3-cycle `0 ↦ z ↦ y ↦ 0`). -/
theorem cocountableReal_not_compactOpenHomeoGroup :
    ¬CompactOpenHomeoGroup (CocountableTopology ℝ) := by
  intro hco
  let : TopologicalSpace (CocountableTopology ℝ ≃ₜ CocountableTopology ℝ) :=
    compactOpenHomeoTopology (CocountableTopology ℝ)
  let Npos : Set (CocountableTopology ℝ) :=
    range (fun n : ℕ ↦ CocountableTopology.of ((n + 1 : ℕ) : ℝ))
  let U₀ : Set (CocountableTopology ℝ) := Nposᶜ
  have hU₀o : IsOpen U₀ := by
    rw [← isClosed_compl_iff, compl_compl]
    exact CocountableTopology.isClosed_iff.2 (Or.inr (countable_range _))
  let p0 : CocountableTopology ℝ := CocountableTopology.of (0 : ℝ)
  let W : Set (CocountableTopology ℝ ≃ₜ CocountableTopology ℝ) :=
    (fun h : CocountableTopology ℝ ≃ₜ CocountableTopology ℝ ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(CocountableTopology ℝ, CocountableTopology ℝ) |
        MapsTo f {p0} U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl (CocountableTopology ℝ) ∈ W := by
    simp only [W, mem_preimage, mem_ofPred_eq, MapsTo, mem_singleton_iff,
      Homeomorph.coe_toContinuousMap, forall_eq, U₀, mem_compl_iff]
    rintro ⟨n, hn⟩
    have h1 := congrArg CocountableTopology.of.symm hn
    change ((n + 1 : ℕ) : ℝ) = 0 at h1
    have : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := Nat.cast_pos.2 (Nat.succ_pos n)
    linarith
  rw [isOpen_induced_iff] at hWo
  obtain ⟨V, hVo, hVW⟩ := hWo
  have hreflV : (Homeomorph.refl (CocountableTopology ℝ)).toContinuousMap ∈ V := by
    rw [← hVW] at hreflW; exact hreflW
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set (CocountableTopology ℝ)) (U : Set (CocountableTopology ℝ)) ↦
      {f : C(CocountableTopology ℝ, CocountableTopology ℝ) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  have hKU : ∀ s : S, ∃ K U : Set (CocountableTopology ℝ),
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(CocountableTopology ℝ, CocountableTopology ℝ) |
        MapsTo f K U} := fun s ↦ by
    obtain ⟨K, hKc, U, hUo, hse⟩ := hSsub s.property
    exact ⟨K, U, hKc, hUo, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  have hKf_fin : ∀ s : S, (Kf s).Finite := fun s ↦
    CocountableTopology.isCompact_iff_finite.1 (hKf s)
  let F : Set (CocountableTopology ℝ) := ⋃ s : S, Kf s
  let B : Set (CocountableTopology ℝ) :=
    ⋃ s : S, if Uf s = ∅ then (∅ : Set (CocountableTopology ℝ)) else (Uf s)ᶜ
  have hFfin : F.Finite := finite_iUnion hKf_fin
  have hBcnt : B.Countable := countable_iUnion fun s ↦ by
    by_cases hUe : Uf s = ∅
    · simp [hUe]
    · simp only [hUe, ↓reduceIte]
      rcases CocountableTopology.isClosed_iff.1 (hUf s).isClosed_compl with h | h
      · exact absurd (by rw [← compl_compl (Uf s), h, compl_univ]) hUe
      · exact h
  have hNpos_inf : Npos.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have h1 : ((a + 1 : ℕ) : ℝ) = ((b + 1 : ℕ) : ℝ) := CocountableTopology.of.injective hab
    have : (a + 1 : ℕ) = (b + 1 : ℕ) := Nat.cast_injective h1
    omega
  obtain ⟨y, hyN, hyF⟩ := (hNpos_inf.sdiff hFfin).nonempty
  have hy0 : y ≠ p0 := by
    obtain ⟨n, rfl⟩ := hyN
    intro h
    have h1 : ((n + 1 : ℕ) : ℝ) = 0 := CocountableTopology.of.injective h
    have : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := Nat.cast_pos.2 (Nat.succ_pos n)
    linarith
  have hbad_cnt : (F ∪ B ∪ {p0, y}).Countable :=
    (hFfin.countable.union hBcnt).union ((countable_singleton y).insert p0)
  have hex_z : ∃ z : CocountableTopology ℝ, z ∉ F ∪ B ∪ {p0, y} := by
    by_contra hall
    push Not at hall
    have huniv : F ∪ B ∪ {p0, y} = univ := eq_univ_iff_forall.2 hall
    have : Countable ℝ := by
      have : Countable (univ : Set (CocountableTopology ℝ)) := huniv ▸ hbad_cnt.to_subtype
      have : Countable (CocountableTopology ℝ) := Countable.of_equiv _ (Equiv.Set.univ _)
      exact Countable.of_equiv _ CocountableTopology.of.symm
    exact not_countable this
  obtain ⟨z, hz⟩ := hex_z
  have hzF : z ∉ F := fun h ↦ hz (Or.inl (Or.inl h))
  have hzB : z ∉ B := fun h ↦ hz (Or.inl (Or.inr h))
  have hz0 : z ≠ p0 := fun h ↦ hz (Or.inr (Or.inl h))
  have hzy : z ≠ y := fun h ↦ hz (Or.inr (Or.inr h))
  classical
  let τ : Equiv.Perm ℝ :=
    (Equiv.swap (CocountableTopology.of.symm y) (CocountableTopology.of.symm z)).trans
      (Equiv.swap (0 : ℝ) (CocountableTopology.of.symm z))
  let h : CocountableTopology ℝ ≃ₜ CocountableTopology ℝ := cocountableHomeo τ
  have h_p0 : h p0 = z := by
    apply CocountableTopology.of.symm.injective
    change Equiv.swap (0 : ℝ) (CocountableTopology.of.symm z)
      (Equiv.swap (CocountableTopology.of.symm y) (CocountableTopology.of.symm z) 0) =
      CocountableTopology.of.symm z
    have h0y : (0 : ℝ) ≠ CocountableTopology.of.symm y :=
      fun heq ↦ hy0 (CocountableTopology.of.symm.injective heq.symm)
    have h0z : (0 : ℝ) ≠ CocountableTopology.of.symm z :=
      fun heq ↦ hz0 (CocountableTopology.of.symm.injective heq.symm)
    rw [Equiv.swap_apply_of_ne_of_ne h0y h0z, Equiv.swap_apply_left]
  have h_y : h y = p0 := by
    apply CocountableTopology.of.symm.injective
    change Equiv.swap (0 : ℝ) (CocountableTopology.of.symm z)
      (Equiv.swap (CocountableTopology.of.symm y) (CocountableTopology.of.symm z)
        (CocountableTopology.of.symm y)) = 0
    rw [Equiv.swap_apply_left, Equiv.swap_apply_right]
  have h_fix : ∀ x : CocountableTopology ℝ, x ≠ p0 → x ≠ y → x ≠ z → h x = x :=
    fun x hx0 hxy hxz ↦ by
      apply CocountableTopology.of.symm.injective
      change Equiv.swap (0 : ℝ) (CocountableTopology.of.symm z)
        (Equiv.swap (CocountableTopology.of.symm y) (CocountableTopology.of.symm z)
          (CocountableTopology.of.symm x)) = CocountableTopology.of.symm x
      rw [Equiv.swap_apply_of_ne_of_ne (CocountableTopology.of.symm.injective.ne hxy)
            (CocountableTopology.of.symm.injective.ne hxz),
          Equiv.swap_apply_of_ne_of_ne
            (show CocountableTopology.of.symm x ≠ 0 from
              fun heq ↦ hx0 (CocountableTopology.of.symm.injective heq))
            (CocountableTopology.of.symm.injective.ne hxz)]
  have hhS : h.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change h.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    have hid := hreflS s hs
    change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
    rw [hs_eq si] at hid
    have hxU : x ∈ Uf si := hid hxK
    have hxF : x ∈ F := mem_iUnion.2 ⟨si, hxK⟩
    by_cases hx0 : x = p0
    · subst hx0
      have hUne : Uf si ≠ ∅ := fun hUe ↦ by rw [hUe] at hxU; exact hxU
      change h p0 ∈ Uf si
      rw [h_p0]
      by_contra hnot
      refine hzB (mem_iUnion.2 ⟨si, ?_⟩)
      simp only [hUne, ↓reduceIte]
      exact hnot
    · have hxy : x ≠ y := fun heq ↦ hyF (heq ▸ hxF)
      have hxz : x ≠ z := fun heq ↦ hzF (heq ▸ hxF)
      change h x ∈ Uf si
      rw [h_fix x hx0 hxy hxz]
      exact hxU
  have hhW : h ∈ W := by rw [← hVW]; exact hSV hhS
  have h0U : h.symm p0 ∈ U₀ := hhW (mem_singleton _)
  have hsymm0 : h.symm p0 = y := by
    apply h.injective
    rw [h.apply_symm_apply]
    exact h_y.symm
  rw [hsymm0] at h0U
  exact h0U hyN

/-! ### 5. Real line (`ℝ`), Unit interval (`[0, 1]`), Half-open interval (`[0, 1)`), and `ℚ` -/

/-- `ℝ` is strongly 2-homogeneous (via affine homeomorphisms). -/
theorem real_stronglyTwoHomogeneous : StronglyTwoHomogeneousSpace ℝ := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  let a : ℝ := (y₂ - y₁) / (x₂ - x₁)
  have ha : a ≠ 0 := div_ne_zero (sub_ne_zero.2 hy.symm) (sub_ne_zero.2 hx.symm)
  let h : ℝ ≃ₜ ℝ := (Homeomorph.mulLeft₀ a ha).trans (Homeomorph.addRight (y₁ - a * x₁))
  refine ⟨h, ?_, ?_⟩
  · change a * x₁ + (y₁ - a * x₁) = y₁; ring
  · change a * x₂ + (y₁ - a * x₁) = y₂
    have hdx : x₂ - x₁ ≠ 0 := sub_ne_zero.2 hx.symm
    have : a * (x₂ - x₁) = y₂ - y₁ := div_mul_cancel₀ _ hdx
    linarith

/-- `ℝ` is strongly locally homogeneous (via piecewise-linear bump homeomorphisms on `(c, d)`). -/
theorem real_slh : StronglyLocallyHomogeneousSpace ℝ := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo x hxW
  refine ⟨Ioo (x - ε) (x + ε), isOpen_Ioo, ⟨by linarith, by linarith⟩, ?_, fun a ha b hb ↦ ?_⟩
  · intro z hz
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hz.1], by linarith [hz.2]⟩
  · set c := x - ε
    set d := x + ε
    have hca : c < a := ha.1
    have had : a < d := ha.2
    have hcb : c < b := hb.1
    have hbd : b < d := hb.2
    let f : ℝ → ℝ := fun t ↦
      if t ≤ c then t
      else if t ≤ a then c + ((b - c) / (a - c)) * (t - c)
      else if t ≤ d then b + ((d - b) / (d - a)) * (t - a)
      else t
    let g : ℝ → ℝ := fun t ↦
      if t ≤ c then t
      else if t ≤ b then c + ((a - c) / (b - c)) * (t - c)
      else if t ≤ d then a + ((d - a) / (d - b)) * (t - b)
      else t
    have h1pos : 0 < (b - c) / (a - c) := div_pos (sub_pos.2 hcb) (sub_pos.2 hca)
    have h2pos : 0 < (d - b) / (d - a) := div_pos (sub_pos.2 hbd) (sub_pos.2 had)
    have h1pos' : 0 < (a - c) / (b - c) := div_pos (sub_pos.2 hca) (sub_pos.2 hcb)
    have h2pos' : 0 < (d - a) / (d - b) := div_pos (sub_pos.2 had) (sub_pos.2 hbd)
    have hca0 : a - c ≠ 0 := (sub_pos.2 hca).ne'
    have hcb0 : b - c ≠ 0 := (sub_pos.2 hcb).ne'
    have had0 : d - a ≠ 0 := (sub_pos.2 had).ne'
    have hbd0 : d - b ≠ 0 := (sub_pos.2 hbd).ne'
    have hcont_f : Continuous f := by
      have h1 : ContinuousOn (fun t ↦ t) (Iic c) := continuousOn_id
      have h2 : ContinuousOn (fun t ↦ c + ((b - c) / (a - c)) * (t - c)) (Icc c a) :=
        by fun_prop
      have h3 : ContinuousOn (fun t ↦ b + ((d - b) / (d - a)) * (t - a)) (Icc a d) :=
        by fun_prop
      have h4 : ContinuousOn (fun t ↦ t) (Ici d) := continuousOn_id
      -- Use piecewise gluing at `c`, `a`, `d` via `Continuous.if_le`!
      have hg1 : Continuous (fun t ↦ if t ≤ d then b + ((d - b) / (d - a)) * (t - a) else t) := by
        refine Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const ?_
        intro t ht; rw [ht]; field_simp [had0]; ring
      have hg2 : Continuous (fun t ↦ if t ≤ a then c + ((b - c) / (a - c)) * (t - c) else
          if t ≤ d then b + ((d - b) / (d - a)) * (t - a) else t) := by
        refine Continuous.if_le (by fun_prop) hg1 continuous_id continuous_const ?_
        intro t ht; rw [ht]; simp only [had.le, ↓reduceIte]; field_simp [hca0]; ring
      refine Continuous.if_le continuous_id hg2 continuous_id continuous_const ?_
      intro t ht; rw [ht]; simp only [hca.le, ↓reduceIte]; ring
    have hcont_g : Continuous g := by
      have hg1 : Continuous (fun t ↦ if t ≤ d then a + ((d - a) / (d - b)) * (t - b) else t) := by
        refine Continuous.if_le (by fun_prop) continuous_id continuous_id continuous_const ?_
        intro t ht; rw [ht]; field_simp [hbd0]; ring
      have hg2 : Continuous (fun t ↦ if t ≤ b then c + ((a - c) / (b - c)) * (t - c) else
          if t ≤ d then a + ((d - a) / (d - b)) * (t - b) else t) := by
        refine Continuous.if_le (by fun_prop) hg1 continuous_id continuous_const ?_
        intro t ht; rw [ht]; simp only [hbd.le, ↓reduceIte]; field_simp [hcb0]; ring
      refine Continuous.if_le continuous_id hg2 continuous_id continuous_const ?_
      intro t ht; rw [ht]; simp only [hcb.le, ↓reduceIte]; ring
    have hfg : LeftInverse g f := fun t ↦ by
      by_cases htc : t ≤ c
      · simp [f, g, htc]
      · by_cases hta : t ≤ a
        · have h1 : c < c + ((b - c) / (a - c)) * (t - c) := by
            have := mul_pos h1pos (sub_pos.2 (not_le.1 htc)); linarith
          have h2 : c + ((b - c) / (a - c)) * (t - c) ≤ b := by
            have : ((b - c) / (a - c)) * (t - c) ≤ ((b - c) / (a - c)) * (a - c) :=
              mul_le_mul_of_nonneg_left (sub_le_sub_right hta c) h1pos.le
            rw [div_mul_cancel₀ _ hca0] at this; linarith
          simp only [f, g, htc, hta, not_le.2 h1, h2, ↓reduceIte]
          field_simp [hca0, hcb0]; ring
        · by_cases htd : t ≤ d
          · have h1 : b < b + ((d - b) / (d - a)) * (t - a) := by
              have := mul_pos h2pos (sub_pos.2 (not_le.1 hta)); linarith
            have h2 : b + ((d - b) / (d - a)) * (t - a) ≤ d := by
              have : ((d - b) / (d - a)) * (t - a) ≤ ((d - b) / (d - a)) * (d - a) :=
                mul_le_mul_of_nonneg_left (sub_le_sub_right htd a) h2pos.le
              rw [div_mul_cancel₀ _ had0] at this; linarith
            have h1c : c < b + ((d - b) / (d - a)) * (t - a) := hcb.trans h1
            simp only [f, g, htc, hta, htd, not_le.2 h1c, not_le.2 h1, h2, ↓reduceIte]
            field_simp [had0, hbd0]; ring
          · have htb : ¬t ≤ b := fun h ↦ htd (h.trans hbd.le)
            simp [f, g, htc, hta, htd, htb]
    have hgf : RightInverse g f := fun t ↦ by
      by_cases htc : t ≤ c
      · simp [f, g, htc]
      · by_cases htb : t ≤ b
        · have h1 : c < c + ((a - c) / (b - c)) * (t - c) := by
            have := mul_pos h1pos' (sub_pos.2 (not_le.1 htc)); linarith
          have h2 : c + ((a - c) / (b - c)) * (t - c) ≤ a := by
            have : ((a - c) / (b - c)) * (t - c) ≤ ((a - c) / (b - c)) * (b - c) :=
              mul_le_mul_of_nonneg_left (sub_le_sub_right htb c) h1pos'.le
            rw [div_mul_cancel₀ _ hcb0] at this; linarith
          simp only [f, g, htc, htb, not_le.2 h1, h2, ↓reduceIte]
          field_simp [hca0, hcb0]; ring
        · by_cases htd : t ≤ d
          · have h1 : a < a + ((d - a) / (d - b)) * (t - b) := by
              have := mul_pos h2pos' (sub_pos.2 (not_le.1 htb)); linarith
            have h2 : a + ((d - a) / (d - b)) * (t - b) ≤ d := by
              have : ((d - a) / (d - b)) * (t - b) ≤ ((d - a) / (d - b)) * (d - b) :=
                mul_le_mul_of_nonneg_left (sub_le_sub_right htd b) h2pos'.le
              rw [div_mul_cancel₀ _ hbd0] at this; linarith
            have h1c : c < a + ((d - a) / (d - b)) * (t - b) := hca.trans h1
            simp only [f, g, htc, htb, htd, not_le.2 h1c, not_le.2 h1, h2, ↓reduceIte]
            field_simp [had0, hbd0]; ring
          · have hta : ¬t ≤ a := fun h ↦ htd (h.trans had.le)
            simp [f, g, htc, htb, htd, hta]
    refine ⟨⟨⟨f, g, hfg, hgf⟩, hcont_f, hcont_g⟩, ?_, fun z hz ↦ ?_⟩
    · change f a = b
      simp only [f, not_le.2 hca, le_rfl, ↓reduceIte]
      field_simp [hca0]; ring
    · change f z = z
      rw [mem_Ioo, not_and_or] at hz
      rcases hz with hzc | hzd
      · simp [f, not_lt.1 hzc]
      · have hzc' : ¬z ≤ c := fun h ↦ hzd (lt_of_le_of_lt h (hca.trans had))
        have hza' : ¬z ≤ a := fun h ↦ hzd (lt_of_le_of_lt h had)
        by_cases hzd_eq : z = d
        · subst hzd_eq
          simp only [f, hzc', hza', le_rfl, ↓reduceIte]
          field_simp [had0]; ring
        · have hzd' : ¬z ≤ d := not_le.2 (lt_of_le_of_ne (not_lt.1 hzd) (Ne.symm hzd_eq))
          simp [f, hzc', hza', hzd']

/-- `ℝ` has an uncountable homeomorphism group. -/
theorem real_not_countableHomeo : ¬CountableHomeomorphismGroup ℝ := by
  intro hcnt
  have := hcnt.out
  let φ : ℝ → (ℝ ≃ₜ ℝ) := fun c ↦ Homeomorph.addRight c
  have hφ : Injective φ := fun a b hab ↦ by
    have := congrArg (fun k : ℝ ≃ₜ ℝ ↦ k 0) hab
    simpa [φ] using this
  exact not_countable hφ.countable

/-- `ℝ` does not have a torsion homeomorphism group (`x ↦ x + 1`). -/
theorem real_not_torsion : ¬TorsionHomeomorphismGroup ℝ := by
  intro htor
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out (Homeomorph.addRight (1 : ℝ))
  have hpow : ∀ m : ℕ, ((Homeomorph.addRight (1 : ℝ) : ℝ → ℝ)^[m] 0) = (m : ℝ) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change ((Homeomorph.addRight (1 : ℝ) : ℝ → ℝ)^[m] 0) + 1 = _
      rw [ih]; push_cast; rfl
  have h0 : (n : ℝ) = 0 := (hpow n).symm.trans (congrFun hiter (0 : ℝ))
  have : (0 : ℝ) < (n : ℝ) := Nat.cast_pos.2 hn
  linarith

/-- `ℝ` has a compact-open topological homeomorphism group (Arens's theorem on `ℝ`, using
monotonicity of autohomeomorphisms of `ℝ`). -/
theorem real_compactOpenHomeoGroup : CompactOpenHomeoGroup ℝ := by
  let : TopologicalSpace (ℝ ≃ₜ ℝ) := compactOpenHomeoTopology ℝ
  refine ⟨?_, ?_⟩
  · -- Composition is continuous since `ℝ` is locally compact.
    rw [continuous_induced_rng]
    have h1 : Continuous (fun p : (ℝ ≃ₜ ℝ) × (ℝ ≃ₜ ℝ) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    have h2 : Continuous (fun q : C(ℝ, ℝ) × C(ℝ, ℝ) ↦ q.2.comp q.1) :=
      ContinuousMap.continuous_comp'
    convert h2.comp h1 using 1
    funext ⟨f, g⟩; ext x; rfl
  · -- Inversion is continuous: check preimage of every subbasic `S(K, U)` is open via IVT.
    rw [continuous_induced_rng]
    change Continuous (fun h : ℝ ≃ₜ ℝ ↦ h.symm.toContinuousMap)
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    rw [isOpen_iff_forall_mem_open]
    intro f₀ hf₀
    -- For each `y ∈ K`, `x = f₀.symm y ∈ U` has `[x - ε, x + ε] ⊆ U` with `y` strictly between
    -- `f₀ (x - ε)` and `f₀ (x + ε)`.
    have hloc : ∀ y ∈ K, ∃ (p q a b : ℝ), p < q ∧ Icc p q ⊆ U ∧ a < y ∧ y < b ∧
        ((f₀ p < a ∧ b < f₀ q) ∨ (f₀ q < a ∧ b < f₀ p)) := fun y hyK ↦ by
      set x := f₀.symm y
      have hxU : x ∈ U := hf₀ hyK
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
      have hsub : Icc (x - ε / 2) (x + ε / 2) ⊆ U := fun t ht ↦ by
        apply hball
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
      let p := x - ε / 2
      let q := x + ε / 2
      have hpx : p < x := by dsimp [p]; linarith
      have hxq : x < q := by dsimp [q]; linarith
      have hfx : f₀ x = y := f₀.apply_symm_apply y
      have hfp_ne : f₀ p ≠ y := fun h ↦ hpx.ne (f₀.injective (h.trans hfx.symm))
      have hfq_ne : f₀ q ≠ y := fun h ↦ hxq.ne' (f₀.injective (h.trans hfx.symm))
      have hbetween : (f₀ p < y ∧ y < f₀ q) ∨ (f₀ q < y ∧ y < f₀ p) := by
        rcases lt_or_gt_of_ne hfp_ne with h1 | h1 <;> rcases lt_or_gt_of_ne hfq_ne with h2 | h2
        · exfalso
          let m := (max (f₀ p) (f₀ q) + y) / 2
          have hm1 : f₀ p < m := by
            have : f₀ p ≤ max (f₀ p) (f₀ q) := le_max_left _ _
            have : max (f₀ p) (f₀ q) < y := max_lt h1 h2
            dsimp [m]; linarith
          have hm2 : f₀ q < m := by
            have : f₀ q ≤ max (f₀ p) (f₀ q) := le_max_right _ _
            have : max (f₀ p) (f₀ q) < y := max_lt h1 h2
            dsimp [m]; linarith
          have hmy : m < y := by
            have : max (f₀ p) (f₀ q) < y := max_lt h1 h2
            dsimp [m]; linarith
          have h1m : m ∈ Icc (f₀ p) (f₀ x) := ⟨hm1.le, hfx.symm ▸ hmy.le⟩
          have h2m : m ∈ Icc (f₀ q) (f₀ x) := ⟨hm2.le, hfx.symm ▸ hmy.le⟩
          obtain ⟨t₁, ht₁, hft₁⟩ :=
            intermediate_value_Icc hpx.le f₀.continuous.continuousOn h1m
          obtain ⟨t₂, ht₂, hft₂⟩ :=
            intermediate_value_Icc' hxq.le f₀.continuous.continuousOn h2m
          have ht12 : t₁ = t₂ := f₀.injective (hft₁.trans hft₂.symm)
          have ht1x : t₁ = x := le_antisymm ht₁.2 (ht12 ▸ ht₂.1)
          rw [ht1x, hfx] at hft₁
          linarith
        · exact Or.inl ⟨h1, h2⟩
        · exact Or.inr ⟨h2, h1⟩
        · exfalso
          let m := (y + min (f₀ p) (f₀ q)) / 2
          have hm1 : m < f₀ p := by
            have : min (f₀ p) (f₀ q) ≤ f₀ p := min_le_left _ _
            have : y < min (f₀ p) (f₀ q) := lt_min h1 h2
            dsimp [m]; linarith
          have hm2 : m < f₀ q := by
            have : min (f₀ p) (f₀ q) ≤ f₀ q := min_le_right _ _
            have : y < min (f₀ p) (f₀ q) := lt_min h1 h2
            dsimp [m]; linarith
          have hmy : y < m := by
            have : y < min (f₀ p) (f₀ q) := lt_min h1 h2
            dsimp [m]; linarith
          have h1m : m ∈ Icc (f₀ x) (f₀ p) := ⟨hfx.symm ▸ hmy.le, hm1.le⟩
          have h2m : m ∈ Icc (f₀ x) (f₀ q) := ⟨hfx.symm ▸ hmy.le, hm2.le⟩
          obtain ⟨t₁, ht₁, hft₁⟩ :=
            intermediate_value_Icc' hpx.le f₀.continuous.continuousOn h1m
          obtain ⟨t₂, ht₂, hft₂⟩ :=
            intermediate_value_Icc hxq.le f₀.continuous.continuousOn h2m
          have ht12 : t₁ = t₂ := f₀.injective (hft₁.trans hft₂.symm)
          have ht1x : t₁ = x := le_antisymm ht₁.2 (ht12 ▸ ht₂.1)
          rw [ht1x, hfx] at hft₁
          linarith
      rcases hbetween with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨p, q, (f₀ p + y) / 2, (y + f₀ q) / 2, hpx.trans hxq, hsub,
          by linarith, by linarith, Or.inl ⟨by linarith, by linarith⟩⟩
      · exact ⟨p, q, (f₀ q + y) / 2, (y + f₀ p) / 2, hpx.trans hxq, hsub,
          by linarith, by linarith, Or.inr ⟨by linarith, by linarith⟩⟩
    choose pf qf af bf hlt hsub hya hyb hside using hloc
    have hcov : K ⊆ ⋃ (y : K), Ioo (af y.val y.property) (bf y.val y.property) := fun y hy ↦
      mem_iUnion.2 ⟨⟨y, hy⟩, hya y hy, hyb y hy⟩
    obtain ⟨s, hs⟩ := hKc.elim_finite_subcover
      (fun y : K ↦ Ioo (af y.val y.property) (bf y.val y.property))
      (fun _ ↦ isOpen_Ioo) hcov
    let W : Set (ℝ ≃ₜ ℝ) := ⋂ i ∈ s,
      if f₀ (pf i.val i.property) < af i.val i.property ∧
          bf i.val i.property < f₀ (qf i.val i.property) then
        (Homeomorph.toContinuousMap ⁻¹' {f : C(ℝ, ℝ) | MapsTo f {pf i.val i.property}
            (Iio (af i.val i.property))}) ∩
        (Homeomorph.toContinuousMap ⁻¹' {f : C(ℝ, ℝ) | MapsTo f {qf i.val i.property}
            (Ioi (bf i.val i.property))})
      else
        (Homeomorph.toContinuousMap ⁻¹' {f : C(ℝ, ℝ) | MapsTo f {qf i.val i.property}
            (Iio (af i.val i.property))}) ∩
        (Homeomorph.toContinuousMap ⁻¹' {f : C(ℝ, ℝ) | MapsTo f {pf i.val i.property}
            (Ioi (bf i.val i.property))})
    refine ⟨W, ?_, ?_, ?_⟩
    · intro f hfW y hyK
      have hycov := hs hyK
      simp only [mem_iUnion] at hycov
      obtain ⟨i, his, hyIoo⟩ := hycov
      have hfi := mem_iInter₂.1 hfW i his
      by_cases hcond : f₀ (pf i.val i.property) < af i.val i.property ∧
          bf i.val i.property < f₀ (qf i.val i.property)
      · simp only [hcond] at hfi
        have hyIcc : y ∈ Icc (f (pf i.val i.property)) (f (qf i.val i.property)) :=
          ⟨((hfi.1 (mem_singleton _)).trans hyIoo.1).le,
            (hyIoo.2.trans (hfi.2 (mem_singleton _))).le⟩
        obtain ⟨t, ht, hft⟩ := intermediate_value_Icc (hlt i.val i.property).le
          f.continuous.continuousOn hyIcc
        have hsymm : f.symm y = t := f.injective (by rw [f.apply_symm_apply, hft])
        exact hsymm ▸ hsub i.val i.property ht
      · simp only [hcond, ↓reduceIte] at hfi
        have hyIcc : y ∈ Icc (f (qf i.val i.property)) (f (pf i.val i.property)) :=
          ⟨((hfi.1 (mem_singleton _)).trans hyIoo.1).le,
            (hyIoo.2.trans (hfi.2 (mem_singleton _))).le⟩
        obtain ⟨t, ht, hft⟩ := intermediate_value_Icc' (hlt i.val i.property).le
          f.continuous.continuousOn hyIcc
        have hsymm : f.symm y = t := f.injective (by rw [f.apply_symm_apply, hft])
        exact hsymm ▸ hsub i.val i.property ht
    · refine s.finite_toSet.isOpen_biInter fun i _ ↦ ?_
      split_ifs
      · exact ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton isOpen_Iio).preimage
            continuous_induced_dom).inter
          ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton isOpen_Ioi).preimage
            continuous_induced_dom)
      · exact ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton isOpen_Iio).preimage
            continuous_induced_dom).inter
          ((ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton isOpen_Ioi).preimage
            continuous_induced_dom)
    · refine mem_iInter₂.2 fun i _ ↦ ?_
      rcases hside i.val i.property with h1 | h2
      · simp only [h1, and_self, ↓reduceIte]
        exact ⟨fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.1,
          fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.2⟩
      · by_cases h1 : f₀ (pf i.val i.property) < af i.val i.property ∧
            bf i.val i.property < f₀ (qf i.val i.property)
        · simp only [h1]
          exact ⟨fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.1,
            fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h1.2⟩
        · simp only [h1, ↓reduceIte]
          exact ⟨fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h2.1,
            fun _ hx ↦ (mem_singleton_iff.1 hx) ▸ h2.2⟩

/-! ### 6. Countable power of `ℝ` (`ℕ → ℝ`) -/

private lemma continuous_finset_prod_real {X : Type*} [TopologicalSpace X]
    {ι : Type*} (s : Finset ι) (f : ι → X → ℝ) (hf : ∀ i ∈ s, Continuous (f i)) :
    Continuous (fun x ↦ ∏ i ∈ s, f i x) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (continuous_const : Continuous fun _ : X ↦ (1 : ℝ))
  | insert a s ha ih =>
    have heq : (fun x ↦ ∏ i ∈ insert a s, f i x) = fun x ↦ f a x * ∏ i ∈ s, f i x :=
      funext fun x ↦ Finset.prod_insert ha
    rw [heq]
    exact (hf a (Finset.mem_insert_self a s)).mul
      (ih fun i hi ↦ hf i (Finset.mem_insert_of_mem hi))

private def realPowerShear1 (I : Finset ℕ) (N : ℕ) (hNI : N ∉ I) (ε M : ℝ) :
    (ℕ → ℝ) ≃ₜ (ℕ → ℝ) :=
  let φ : (ℕ → ℝ) → ℝ := fun x ↦ ∏ i ∈ I, max (0 : ℝ) (1 - 2 * |x i| / ε)
  have hφ_cont : Continuous φ :=
    continuous_finset_prod_real (X := ℕ → ℝ) I (fun i x ↦ max (0 : ℝ) (1 - 2 * |x i| / ε))
      fun i _ ↦ by fun_prop
  have hφ_indep : ∀ (x : ℕ → ℝ) (t : ℝ), φ (Function.update x N t) = φ x := fun x t ↦ by
    refine Finset.prod_congr rfl fun i hi ↦ ?_
    have hiN : i ≠ N := fun h ↦ hNI (h ▸ hi)
    simp [Function.update_of_ne hiN]
  { toEquiv :=
      { toFun := fun x ↦ Function.update x N (x N + (M + 1) * φ x)
        invFun := fun x ↦ Function.update x N (x N - (M + 1) * φ x)
        left_inv := fun x ↦ by
          ext i
          by_cases hi : i = N
          · subst hi; simp [hφ_indep]
          · simp [hi]
        right_inv := fun x ↦ by
          ext i
          by_cases hi : i = N
          · subst hi; simp [hφ_indep]
          · simp [hi] }
    continuous_toFun := continuous_pi fun i ↦ by
      by_cases hi : i = N
      · subst hi; simp only [Function.update_self]
        exact (continuous_apply i).add (continuous_const.mul hφ_cont)
      · simp only [Function.update_of_ne hi]; exact continuous_apply i
    continuous_invFun := continuous_pi fun i ↦ by
      by_cases hi : i = N
      · subst hi; simp only [Function.update_self]
        exact (continuous_apply i).sub (continuous_const.mul hφ_cont)
      · simp only [Function.update_of_ne hi]; exact continuous_apply i }

private def realPowerShear2 (N : ℕ) (hN0 : N ≠ 0) (M : ℝ) : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) where
  toEquiv :=
    { toFun := fun x ↦ Function.update x 0 (x 0 + 2 * max (0 : ℝ) (x N - M))
      invFun := fun x ↦ Function.update x 0 (x 0 - 2 * max (0 : ℝ) (x N - M))
      left_inv := fun x ↦ by
        ext i
        by_cases hi : i = 0
        · subst hi; simp [hN0]
        · simp [hi]
      right_inv := fun x ↦ by
        ext i
        by_cases hi : i = 0
        · subst hi; simp [hN0]
        · simp [hi] }
  continuous_toFun := continuous_pi fun i ↦ by
    by_cases hi : i = 0
    · subst hi; simp only [Function.update_self]
      exact (continuous_apply 0).add
        (continuous_const.mul
          (continuous_const.max ((continuous_apply N).sub continuous_const)))
    · simp only [Function.update_of_ne hi]; exact continuous_apply i
  continuous_invFun := continuous_pi fun i ↦ by
    by_cases hi : i = 0
    · subst hi; simp only [Function.update_self]
      exact (continuous_apply 0).sub
        (continuous_const.mul
          (continuous_const.max ((continuous_apply N).sub continuous_const)))
    · simp only [Function.update_of_ne hi]; exact continuous_apply i

/-- Composition is discontinuous in `Homeo_{co}(ℕ → ℝ)` (via two global coordinate shears). -/
theorem realPower_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup (ℕ → ℝ) := by
  intro hco
  let : TopologicalSpace ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) := compactOpenHomeoTopology (ℕ → ℝ)
  let U₀ : Set (ℕ → ℝ) := {x : ℕ → ℝ | |x 0| < 1}
  have hU₀o : IsOpen U₀ :=
    isOpen_lt (continuous_abs.comp (continuous_apply 0)) continuous_const
  let W : Set ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) :=
    Homeomorph.toContinuousMap ⁻¹' {f : C(ℕ → ℝ, ℕ → ℝ) | MapsTo f {(0 : ℕ → ℝ)} U₀}
  have hWo : IsOpen W :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU₀o).preimage continuous_induced_dom
  have hreflW : (Homeomorph.refl (ℕ → ℝ), Homeomorph.refl (ℕ → ℝ)) ∈
      (fun p : ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) × ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) ↦ p.1.trans p.2) ⁻¹' W := by
    simp [W, MapsTo, U₀]
  have hcomp_open : IsOpen
      ((fun p : ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) × ((ℕ → ℝ) ≃ₜ (ℕ → ℝ)) ↦ p.1.trans p.2) ⁻¹' W) :=
    hWo.preimage hco.continuous_comp
  rw [isOpen_prod_iff] at hcomp_open
  obtain ⟨A, B, hAo, hBo, hreflA, hreflB, hAB⟩ := hcomp_open _ _ hreflW
  let A' := A ∩ B
  have hA'o : IsOpen A' := hAo.inter hBo
  have hreflA' : Homeomorph.refl (ℕ → ℝ) ∈ A' := ⟨hreflA, hreflB⟩
  rw [isOpen_induced_iff] at hA'o
  obtain ⟨V, hVo, hVA'⟩ := hA'o
  have hreflV : (Homeomorph.refl (ℕ → ℝ)).toContinuousMap ∈ V := by
    rw [← hVA'] at hreflA'; exact hreflA'
  rw [ContinuousMap.compactOpen_eq] at hVo
  have hbasis := isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set (ℕ → ℝ)) (U : Set (ℕ → ℝ)) ↦
      {f : C(ℕ → ℝ, ℕ → ℝ) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSV⟩ := hbasis.isOpen_iff.1 hVo _ hreflV
  -- Collect the finite list of `(Kᵢ, Uᵢ)` from `S`.
  have hKU : ∀ s : S, ∃ K U : Set (ℕ → ℝ),
      IsCompact K ∧ IsOpen U ∧ s.val = {f : C(ℕ → ℝ, ℕ → ℝ) | MapsTo f K U} :=
    fun s ↦ by obtain ⟨K, hK, U, hU, hse⟩ := hSsub s.property; exact ⟨K, U, hK, hU, hse.symm⟩
  choose Kf Uf hKf hUf hs_eq using hKU
  have : Finite S := hSfin.to_subtype
  let K : Set (ℕ → ℝ) := ⋃ s : S, Kf s
  have hKcmp : IsCompact K := isCompact_iUnion hKf
  classical
  -- Neighbourhood of `0` inside `⋂_{0 ∈ Kᵢ} Uᵢ ∩ ⋂_{0 ∉ Kⱼ} Kⱼᶜ`.
  let G : Set (ℕ → ℝ) :=
    ⋂ s : S, if (0 : ℕ → ℝ) ∈ Kf s then Uf s else (Kf s)ᶜ
  have hGo : IsOpen G := isOpen_iInter_of_finite fun s ↦ by
    by_cases h0 : (0 : ℕ → ℝ) ∈ Kf s
    · simp only [h0, ↓reduceIte]; exact hUf s
    · simp only [h0, ↓reduceIte]; exact (hKf s).isClosed.isOpen_compl
  have h0G : (0 : ℕ → ℝ) ∈ G := by
    refine mem_iInter.2 fun s ↦ ?_
    by_cases h0 : (0 : ℕ → ℝ) ∈ Kf s
    · simp only [h0, ↓reduceIte]
      have hid := hreflS s.val s.property
      change (Homeomorph.refl _).toContinuousMap ∈ s.val at hid
      rw [hs_eq s] at hid
      exact hid h0
    · simp only [h0, ↓reduceIte]; exact h0
  rw [isOpen_pi_iff] at hGo
  obtain ⟨I, u, hu, hIG⟩ := hGo 0 h0G
  -- Pick coordinate `N ∉ I` and `N ≠ 0`!
  let N : ℕ := (insert 0 I).sup id + 1
  have hN0 : N ≠ 0 := by
    have : 0 ≤ (insert 0 I).sup id := Finset.le_sup (f := id) (Finset.mem_insert_self 0 I)
    omega
  have hNI : N ∉ I := fun hmem ↦ by
    have : N ≤ (insert 0 I).sup id :=
      Finset.le_sup (f := id) (Finset.mem_insert_of_mem hmem)
    omega
  -- Pick `ε > 0` such that `∀ i ∈ I, (-ε, ε) ⊆ u i`.
  have hε_ex : ∃ ε : ℝ, 0 < ε ∧ ∀ i ∈ I, ∀ t : ℝ, |t| < ε → t ∈ u i := by
    have hball : ∀ i ∈ I, ∃ δ : ℝ, 0 < δ ∧ ∀ t : ℝ, |t| < δ → t ∈ u i := fun i hi ↦ by
      obtain ⟨δ, hδ, hsub⟩ := Metric.isOpen_iff.1 (hu i hi).1 0 (hu i hi).2
      exact ⟨δ, hδ, fun t ht ↦ hsub (by simpa [Metric.mem_ball, Real.dist_eq] using ht)⟩
    choose δ hδpos hδsub using hball
    by_cases hIemp : I.Nonempty
    · have hne : (I.attach.image fun i ↦ δ i.val i.property).Nonempty := by
        obtain ⟨i, hi⟩ := hIemp
        exact ⟨δ i hi, Finset.mem_image.2 ⟨⟨i, hi⟩, Finset.mem_attach _ _, rfl⟩⟩
      let ε := (I.attach.image fun i ↦ δ i.val i.property).min' hne
      refine ⟨ε, ?_, fun i hi t ht ↦ hδsub i hi t (lt_of_lt_of_le ht ?_)⟩
      · have hmem := Finset.min'_mem (I.attach.image fun i ↦ δ i.val i.property) hne
        obtain ⟨⟨i, hi⟩, _, heq⟩ := Finset.mem_image.1 hmem
        change 0 < (I.attach.image fun i ↦ δ i.val i.property).min' hne
        rw [← heq]
        exact hδpos i hi
      · exact Finset.min'_le (I.attach.image fun j ↦ δ j.val j.property) (δ i hi)
          (Finset.mem_image.2 ⟨⟨i, hi⟩, Finset.mem_attach I _, rfl⟩)
    · rw [Finset.not_nonempty_iff_eq_empty] at hIemp
      exact ⟨1, zero_lt_one, fun i hi ↦ by simp [hIemp] at hi⟩
  obtain ⟨ε, hεpos, hεsub⟩ := hε_ex
  -- Bound coordinate `N` on the compact set `K`.
  have hM_ex : ∃ M : ℝ, 0 ≤ M ∧ ∀ x ∈ K, |x N| ≤ M := by
    have hKc : IsCompact ((fun x : ℕ → ℝ ↦ |x N|) '' K) :=
      hKcmp.image (continuous_abs.comp (continuous_apply N))
    obtain ⟨M, hM⟩ := hKc.isBounded.subset_closedBall (0 : ℝ)
    refine ⟨max 0 M, le_max_left _ _, fun x hx ↦ ?_⟩
    have hm := hM ⟨x, hx, rfl⟩
    rw [Metric.mem_closedBall, Real.dist_eq, sub_zero, abs_of_nonneg (abs_nonneg _)] at hm
    exact hm.trans (le_max_right _ _)
  obtain ⟨M, hM0, hM⟩ := hM_ex
  -- Define bump function `φ(x) = ∏_{i ∈ I} max 0 (1 - 2 * |x i| / ε)` supported in `(-ε/2, ε/2)^I`.
  let φ : (ℕ → ℝ) → ℝ := fun x ↦ ∏ i ∈ I, max (0 : ℝ) (1 - 2 * |x i| / ε)
  have hφ0 : φ 0 = 1 := by simp [φ]
  have hφ_zero_of_out : ∀ x : ℕ → ℝ, x ∉ (I : Set ℕ).pi u → φ x = 0 := fun x hx ↦ by
    rw [Set.mem_pi] at hx
    push Not at hx
    obtain ⟨i, hiI, hxu⟩ := hx
    have hge : ε ≤ |x i| := by
      by_contra hlt
      exact hxu (hεsub i hiI (x i) (not_le.1 hlt))
    have hle0 : 1 - 2 * |x i| / ε ≤ 0 := by
      have : 1 ≤ |x i| / ε := (one_le_div hεpos).2 hge
      rw [mul_div_assoc]
      linarith
    exact Finset.prod_eq_zero hiI (max_eq_left hle0)
  let g : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) := realPowerShear1 I N hNI ε M
  let f : (ℕ → ℝ) ≃ₜ (ℕ → ℝ) := realPowerShear2 N hN0 M
  -- Both `g` and `f` lie in `⋂₀ S ⊆ V`, hence in `A' = A ∩ B`!
  have hgS : g.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change g.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    by_cases hxI : x ∈ (I : Set ℕ).pi u
    · have hgxI : g x ∈ (I : Set ℕ).pi u := fun i hi ↦ by
        have hiN : i ≠ N := fun h ↦ hNI (h ▸ hi)
        change Function.update x N _ i ∈ u i
        rw [Function.update_of_ne hiN]
        exact hxI i hi
      have hgxG : g x ∈ G := hIG hgxI
      have h0in : (0 : ℕ → ℝ) ∈ Kf si := by
        by_contra h0not
        have hxG : x ∈ G := hIG hxI
        have hmem := mem_iInter.1 hxG si
        simp only [h0not, ↓reduceIte] at hmem
        exact hmem hxK
      have hmem := mem_iInter.1 hgxG si
      simp only [h0in, ↓reduceIte] at hmem
      exact hmem
    · have hgx : g x = x := by
        ext i
        by_cases hi : i = N
        · subst hi
          change Function.update x N (x N + (M + 1) * φ x) N = x N
          rw [Function.update_self, hφ_zero_of_out x hxI]; ring
        · change Function.update x N _ i = x i
          rw [Function.update_of_ne hi]
      change g x ∈ Uf si
      rw [hgx]
      have hid := hreflS s hs
      change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
      rw [hs_eq si] at hid
      exact hid hxK
  have hfS : f.toContinuousMap ∈ ⋂₀ S := by
    intro s hs
    let si : S := ⟨s, hs⟩
    change f.toContinuousMap ∈ si.val
    rw [hs_eq si]
    intro x hxK
    have hxK' : x ∈ K := mem_iUnion.2 ⟨si, hxK⟩
    have hle : x N ≤ M := (le_abs_self (x N)).trans (hM x hxK')
    have hfx : f x = x := by
      ext i
      by_cases hi : i = 0
      · subst hi
        change Function.update x 0 (x 0 + 2 * max (0 : ℝ) (x N - M)) 0 = x 0
        rw [Function.update_self, max_eq_left (sub_nonpos.2 hle)]; ring
      · change Function.update x 0 _ i = x i
        rw [Function.update_of_ne hi]
    change f x ∈ Uf si
    rw [hfx]
    have hid := hreflS s hs
    change (Homeomorph.refl _).toContinuousMap ∈ si.val at hid
    rw [hs_eq si] at hid
    exact hid hxK
  have hgA' : g ∈ A' := by rw [← hVA']; exact hSV hgS
  have hfA' : f ∈ A' := by rw [← hVA']; exact hSV hfS
  have hgfW : g.trans f ∈ W := hAB (mk_mem_prod hgA'.1 hfA'.2)
  have hlt1 : |(f (g 0)) 0| < 1 := hgfW (mem_singleton _)
  have hg0N : g 0 N = M + 1 := by
    change Function.update (0 : ℕ → ℝ) N ((0 : ℕ → ℝ) N + (M + 1) * φ 0) N = M + 1
    simp [hφ0]
  have hg00 : g 0 0 = 0 := by
    change Function.update (0 : ℕ → ℝ) N ((0 : ℕ → ℝ) N + (M + 1) * φ 0) 0 = 0
    simp [hN0.symm]
  have hfg0 : (f (g 0)) 0 = 2 := by
    change g 0 0 + 2 * max (0 : ℝ) (g 0 N - M) = 2
    rw [hg00, hg0N]
    have : max (0 : ℝ) (M + 1 - M) = 1 := by norm_num
    rw [this]; norm_num
  rw [hfg0] at hlt1
  norm_num at hlt1

/-! ### 7. Unit interval (`[0, 1]`) and half-open interval (`[0, 1)`) -/

/-- `unitInterval` has finitely many homeomorphism orbits (endpoints `{0, 1}` and `(0, 1)`). -/
theorem unitInterval_finitelyManyOrbits : FinitelyManyOrbitsSpace unitInterval := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  let half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨{0, half}, (finite_singleton _).union (finite_singleton _), fun x ↦ ?_⟩
  by_cases h0 : x = 0
  · exact ⟨0, Or.inl rfl, Homeomorph.refl _, h0.symm⟩
  · by_cases h1 : x = 1
    · refine ⟨0, Or.inl rfl,
        { toEquiv :=
            { toFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
              invFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
              left_inv := fun t ↦ Subtype.ext (by simp)
              right_inv := fun t ↦ Subtype.ext (by simp) }
          continuous_toFun := by fun_prop
          continuous_invFun := by fun_prop }, ?_⟩
      ext; simp [h1]
    · -- `0 < x.val < 1`: piecewise linear homeomorphism of `[0, 1]` sending `1/2 ↦ x`.
      have hx0 : 0 < x.val := lt_of_le_of_ne x.property.1 (fun h ↦ h0 (Subtype.ext h.symm))
      have hx1 : x.val < 1 := lt_of_le_of_ne x.property.2 (fun h ↦ h1 (Subtype.ext h))
      let f : ℝ → ℝ := fun t ↦
        if t ≤ 1 / 2 then (2 * x.val) * t else x.val + (2 * (1 - x.val)) * (t - 1 / 2)
      let g : ℝ → ℝ := fun t ↦
        if t ≤ x.val then t / (2 * x.val) else 1 / 2 + (t - x.val) / (2 * (1 - x.val))
      have hf_mem : ∀ t : unitInterval, f t.val ∈ Icc (0 : ℝ) 1 := fun t ↦ by
        by_cases ht : t.val ≤ 1 / 2
        · simp only [f, ht, ↓reduceIte]
          exact ⟨by nlinarith [t.property.1], by nlinarith⟩
        · simp only [f, ht, ↓reduceIte]
          exact ⟨by nlinarith, by nlinarith [t.property.2]⟩
      have hg_mem : ∀ t : unitInterval, g t.val ∈ Icc (0 : ℝ) 1 := fun t ↦ by
        by_cases ht : t.val ≤ x.val
        · simp only [g, ht, ↓reduceIte]
          refine ⟨div_nonneg t.property.1 (by linarith), ?_⟩
          rw [div_le_iff₀ (by linarith)]; linarith
        · simp only [g, ht, ↓reduceIte]
          refine ⟨by
            have := div_nonneg (sub_nonneg.2 (not_le.1 ht).le)
              (by linarith : (0 : ℝ) ≤ 2 * (1 - x.val))
            linarith, ?_⟩
          have : (t.val - x.val) / (2 * (1 - x.val)) ≤ 1 / 2 := by
            rw [div_le_iff₀ (by linarith)]; linarith [t.property.2]
          linarith
      have hcf : Continuous f := by
        refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
        intro t ht; rw [ht]; ring
      have hcg : Continuous g := by
        refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
        intro t ht; rw [ht]; field_simp [hx0.ne']; ring
      refine ⟨half, Or.inr rfl,
        { toEquiv :=
            { toFun := fun t ↦ ⟨f t.val, hf_mem t⟩
              invFun := fun t ↦ ⟨g t.val, hg_mem t⟩
              left_inv := fun t ↦ Subtype.ext (by
                by_cases ht : t.val ≤ 1 / 2
                · have h1 : (2 * x.val) * t.val ≤ x.val := by nlinarith
                  simp only [f, g, ht, h1, ↓reduceIte]; field_simp [hx0.ne']
                · have h1 : ¬(x.val + 2 * (1 - x.val) * (t.val - 1 / 2) ≤ x.val) := by nlinarith
                  simp only [f, g, ht, h1, ↓reduceIte]
                  have h1x : 1 - x.val ≠ 0 := (sub_pos.2 hx1).ne'
                  field_simp [h1x]; ring)
              right_inv := fun t ↦ Subtype.ext (by
                by_cases ht : t.val ≤ x.val
                · have h1 : t.val / (2 * x.val) ≤ 1 / 2 := by
                    rw [div_le_iff₀ (by linarith)]; linarith
                  simp only [f, g, ht, h1, ↓reduceIte]; field_simp [hx0.ne']
                · have h1 : ¬(1 / 2 + (t.val - x.val) / (2 * (1 - x.val)) ≤ 1 / 2) := by
                    have := div_pos (sub_pos.2 (not_le.1 ht))
                      (by linarith : (0 : ℝ) < 2 * (1 - x.val))
                    linarith
                  simp only [f, g, ht, h1, ↓reduceIte]
                  have h1x : 1 - x.val ≠ 0 := (sub_pos.2 hx1).ne'
                  field_simp [h1x]; ring) }
          continuous_toFun := (hcf.comp continuous_subtypeVal).subtype_mk _
          continuous_invFun := (hcg.comp continuous_subtypeVal).subtype_mk _ }, ?_⟩
      ext
      change f (1 / 2) = x.val
      simp only [f, le_rfl, ↓reduceIte]
      ring

/-- `unitInterval` does not have open orbits (since it is connected and not homogeneous). -/
theorem unitInterval_not_openOrbits : ¬OpenOrbitsSpace unitInterval := by
  intro ho
  have hhom : HomogeneousSpace unitInterval := openOrbits_connected_homogeneous
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (0 : unitInterval) ⟨1 / 2, by norm_num, by norm_num⟩
  have hconn : IsPreconnected (({(0 : unitInterval)}ᶜ : Set unitInterval)) := by
    have : IsPreconnected (Ioc (0 : ℝ) 1) := isPreconnected_Ioc
    have hsub : IsPreconnected (Subtype.val ⁻¹' Ioc (0 : ℝ) 1 : Set unitInterval) := by
      have heq : (Subtype.val ⁻¹' Ioc (0 : ℝ) 1 : Set unitInterval) =
          (fun x : ℝ ↦ (⟨max 0 (min x 1), le_max_left _ _,
            max_le zero_le_one (min_le_right _ _)⟩ : unitInterval)) '' Ioc (0 : ℝ) 1 := by
        ext t
        constructor
        · intro ht
          refine ⟨t.val, ht, Subtype.ext ?_⟩
          change max 0 (min t.val 1) = t.val
          rw [min_eq_left t.property.2, max_eq_right t.property.1]
        · rintro ⟨v, ⟨hv0, hv1⟩, rfl⟩
          change max 0 (min v 1) ∈ Ioc (0 : ℝ) 1
          rw [min_eq_left hv1, max_eq_right hv0.le]
          exact ⟨hv0, hv1⟩
      rw [heq]
      exact this.image _ (by fun_prop : Continuous _).continuousOn
    convert hsub using 1
    ext t
    simp only [mem_compl_iff, mem_singleton_iff, mem_preimage, mem_Ioc]
    constructor
    · intro ht
      exact ⟨lt_of_le_of_ne t.property.1 (fun heq ↦ ht (Subtype.ext heq.symm)), t.property.2⟩
    · intro ⟨hpos, _⟩ h0
      have : t.val = 0 := congrArg Subtype.val h0
      linarith
  have himg : h '' ({(0 : unitInterval)}ᶜ) = ({⟨1 / 2, by norm_num, by norm_num⟩}ᶜ) := by
    ext y
    simp only [mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨x, hx0, rfl⟩ heq
      exact hx0 (h.injective (heq.trans hh.symm))
    · intro hy
      exact ⟨h.symm y, fun heq ↦ hy (by rw [← hh, ← heq, h.apply_symm_apply]), h.apply_symm_apply y⟩
  have hconn2 : IsPreconnected (({⟨1 / 2, by norm_num, by norm_num⟩}ᶜ : Set unitInterval)) :=
    himg ▸ hconn.image h h.continuous.continuousOn
  let U : Set unitInterval := {t | t.val < 1 / 2}
  let V : Set unitInterval := {t | 1 / 2 < t.val}
  have hUo : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const continuous_subtypeVal
  have hcov : ({⟨1 / 2, by norm_num, by norm_num⟩}ᶜ : Set unitInterval) ⊆ U ∪ V := fun t ht ↦ by
    rcases lt_trichotomy t.val (1 / 2) with h | h | h
    · exact Or.inl h
    · exact absurd (Subtype.ext h) ht
    · exact Or.inr h
  obtain ⟨z, _, hzU, hzV⟩ := hconn2 U V hUo hVo hcov
    ⟨0, by intro h; have := congrArg Subtype.val h; norm_num at this, by norm_num [U]⟩
    ⟨1, by intro h; have := congrArg Subtype.val h; norm_num at this, by norm_num [V]⟩
  linarith [show z.val < 1 / 2 from hzU, show 1 / 2 < z.val from hzV]

/-- `unitInterval` has an uncountable, non-torsion, non-abelian homeomorphism group (`x ↦ x^c`). -/
def unitIntervalPow (c : ℝ) (hc : 0 < c) : unitInterval ≃ₜ unitInterval where
  toEquiv :=
    { toFun := fun t ↦ ⟨t.val ^ c, Real.rpow_nonneg t.property.1 c,
        Real.rpow_le_one t.property.1 t.property.2 hc.le⟩
      invFun := fun t ↦ ⟨t.val ^ c⁻¹, Real.rpow_nonneg t.property.1 c⁻¹,
        Real.rpow_le_one t.property.1 t.property.2 (inv_pos.2 hc).le⟩
      left_inv := fun t ↦ Subtype.ext (Real.rpow_rpow_inv t.property.1 hc.ne')
      right_inv := fun t ↦ Subtype.ext (Real.rpow_inv_rpow t.property.1 hc.ne') }
  continuous_toFun :=
    (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr hc.le).subtype_mk _
  continuous_invFun :=
    (continuous_subtypeVal.rpow_const fun _ ↦ Or.inr (inv_pos.2 hc).le).subtype_mk _

theorem unitInterval_not_countableHomeo : ¬CountableHomeomorphismGroup unitInterval := by
  intro hcnt
  have := hcnt.out
  let φ : Set.Ioi (0 : ℝ) → (unitInterval ≃ₜ unitInterval) :=
    fun c ↦ unitIntervalPow c.val c.property
  have hφ : Injective φ := fun a b hab ↦ Subtype.ext (by
    have hpt := congrArg (fun k : unitInterval ≃ₜ unitInterval ↦
      (k ⟨1 / 2, by norm_num, by norm_num⟩).val) hab
    change (1 / 2 : ℝ) ^ a.val = (1 / 2 : ℝ) ^ b.val at hpt
    have hlog := congrArg Real.log hpt
    rw [Real.log_rpow (by norm_num), Real.log_rpow (by norm_num)] at hlog
    have hne : Real.log (1 / 2 : ℝ) ≠ 0 := by
      have : Real.log (1 / 2 : ℝ) < 0 := Real.log_neg (by norm_num) (by norm_num)
      linarith
    exact mul_right_cancel₀ hne hlog)
  have hcnt_pos : Countable (Set.Ioi (0 : ℝ)) := hφ.countable
  have hcnt_real : Countable ℝ := by
    let e : ℝ ≃ Set.Ioi (0 : ℝ) :=
      { toFun := fun x ↦ ⟨Real.exp x, Real.exp_pos x⟩
        invFun := fun y ↦ Real.log y.val
        left_inv := fun x ↦ Real.log_exp x
        right_inv := fun y ↦ Subtype.ext (Real.exp_log y.property) }
    exact Countable.of_equiv _ e.symm
  exact not_countable hcnt_real

theorem unitInterval_not_torsion : ¬TorsionHomeomorphismGroup unitInterval := by
  intro htor
  let h := unitIntervalPow 2 (by norm_num)
  obtain ⟨n, hn, hiter⟩ := TorsionHomeomorphismGroup.out h
  have hpow : ∀ m : ℕ, ((h : unitInterval → unitInterval)^[m]
      ⟨1 / 2, by norm_num, by norm_num⟩).val = (1 / 2 : ℝ) ^ (2 ^ m) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      change (((h : _)^[m] _).val) ^ (2 : ℝ) = _
      rw [ih, ← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]
      norm_cast
  have h0 := congrArg Subtype.val (congrFun hiter ⟨1 / 2, by norm_num, by norm_num⟩)
  rw [hpow n] at h0
  change (1 / 2 : ℝ) ^ (2 ^ n) = (1 / 2 : ℝ) at h0
  have h2n : 2 ≤ 2 ^ n := by
    calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  have hlt : (1 / 2 : ℝ) ^ (2 ^ n) < 1 / 2 := by
    calc (1 / 2 : ℝ) ^ (2 ^ n) ≤ (1 / 2 : ℝ) ^ 2 :=
          pow_le_pow_of_le_one (by norm_num) (by norm_num) h2n
    _ < 1 / 2 := by norm_num
  linarith

theorem unitInterval_not_abelian : ¬AbelianHomeomorphismGroup unitInterval := by
  intro hab
  let f := unitIntervalPow 2 (by norm_num)
  let g : unitInterval ≃ₜ unitInterval :=
    { toEquiv :=
        { toFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
          invFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
          left_inv := fun t ↦ Subtype.ext (by simp)
          right_inv := fun t ↦ Subtype.ext (by simp) }
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have hcomm := congrArg (fun k : unitInterval ≃ₜ unitInterval ↦
    (k ⟨1 / 2, by norm_num, by norm_num⟩).val) (AbelianHomeomorphismGroup.out f g)
  have h1 : ((f.trans g) ⟨1 / 2, by norm_num, by norm_num⟩).val = 3 / 4 := by
    change 1 - (1 / 2 : ℝ) ^ (2 : ℝ) = 3 / 4; norm_num
  have h2 : ((g.trans f) ⟨1 / 2, by norm_num, by norm_num⟩).val = 1 / 4 := by
    change (1 - (1 / 2 : ℝ)) ^ (2 : ℝ) = 1 / 4; norm_num
  rw [h1, h2] at hcomm
  norm_num at hcomm

/-- Every autohomeomorphism of `[0, 1)` fixes `0` (unique non-cut point). -/
theorem halfOpenInterval_fixes_zero (h : Set.Ico (0 : ℝ) 1 ≃ₜ Set.Ico (0 : ℝ) 1) :
    h ⟨0, le_rfl, zero_lt_one⟩ = ⟨0, le_rfl, zero_lt_one⟩ := by
  by_contra hne
  let p : Set.Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
  let q : Set.Ico (0 : ℝ) 1 := h p
  have hq0 : 0 < q.val := lt_of_le_of_ne q.property.1 (fun heq ↦ hne (Subtype.ext heq.symm))
  have hq1 : q.val < 1 := q.property.2
  have hconn : IsPreconnected (({p}ᶜ : Set (Set.Ico (0 : ℝ) 1))) := by
    have : PreconnectedSpace (Set.Ioo (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioo
    have heq : ({p}ᶜ : Set (Set.Ico (0 : ℝ) 1)) =
        (fun x : Set.Ioo (0 : ℝ) 1 ↦
          (⟨x.val, x.property.1.le, x.property.2⟩ : Set.Ico (0 : ℝ) 1)) '' univ := by
      ext t
      constructor
      · intro ht
        have hpos : 0 < t.val := lt_of_le_of_ne t.property.1 (fun heq ↦ ht (Subtype.ext heq.symm))
        exact ⟨⟨t.val, hpos, t.property.2⟩, mem_univ _, rfl⟩
      · rintro ⟨⟨v, hv0, hv1⟩, _, rfl⟩ h0
        have : v = 0 := congrArg Subtype.val h0
        linarith
    rw [heq]
    exact isPreconnected_univ.image _ (by fun_prop : Continuous _).continuousOn
  have himg : h '' ({p}ᶜ) = ({q}ᶜ) := by
    ext y
    simp only [mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨x, hxp, rfl⟩ heq
      exact hxp (h.injective heq)
    · intro hy
      exact ⟨h.symm y, fun heq ↦ hy (by rw [← h.apply_symm_apply y, heq]), h.apply_symm_apply y⟩
  have hconn2 : IsPreconnected (({q}ᶜ : Set (Set.Ico (0 : ℝ) 1))) :=
    himg ▸ hconn.image h h.continuous.continuousOn
  let U : Set (Set.Ico (0 : ℝ) 1) := {t | t.val < q.val}
  let V : Set (Set.Ico (0 : ℝ) 1) := {t | q.val < t.val}
  have hUo : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const continuous_subtypeVal
  have hcov : ({q}ᶜ : Set (Set.Ico (0 : ℝ) 1)) ⊆ U ∪ V := fun t ht ↦ by
    rcases lt_trichotomy t.val q.val with hlt | heq | hgt
    · exact Or.inl hlt
    · exact absurd (Subtype.ext heq) ht
    · exact Or.inr hgt
  let r : Set.Ico (0 : ℝ) 1 := ⟨(q.val + 1) / 2, by linarith, by linarith⟩
  obtain ⟨z, _, hzU, hzV⟩ := hconn2 U V hUo hVo hcov
    ⟨p, fun heq ↦ hne heq.symm, hq0⟩
    ⟨r, fun heq ↦ by have := congrArg Subtype.val heq; simp [r] at this; linarith,
      by change q.val < (q.val + 1) / 2; linarith⟩
  linarith [show z.val < q.val from hzU, show q.val < z.val from hzV]

/-- `[0, 1)` has the homeomorphism fixed-point property. -/
theorem halfOpenInterval_hfpp : HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) :=
  ⟨fun h ↦ ⟨⟨0, le_rfl, zero_lt_one⟩, halfOpenInterval_fixes_zero h⟩⟩

/-- `[0, 1)` has finitely many homeomorphism orbits (`{0}` and `(0, 1)`). -/
theorem halfOpenInterval_finitelyManyOrbits : FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  let p : Set.Ico (0 : ℝ) 1 := ⟨0, le_rfl, zero_lt_one⟩
  let half : Set.Ico (0 : ℝ) 1 := ⟨1 / 2, by norm_num, by norm_num⟩
  refine ⟨{p, half}, (finite_singleton _).union (finite_singleton _), fun x ↦ ?_⟩
  by_cases h0 : x = p
  · exact ⟨p, Or.inl rfl, Homeomorph.refl _, h0.symm⟩
  · have hx0 : 0 < x.val := lt_of_le_of_ne x.property.1 (fun h ↦ h0 (Subtype.ext h.symm))
    have hx1 : x.val < 1 := x.property.2
    let f : ℝ → ℝ := fun t ↦
      if t ≤ 1 / 2 then (2 * x.val) * t else x.val + (2 * (1 - x.val)) * (t - 1 / 2)
    let g : ℝ → ℝ := fun t ↦
      if t ≤ x.val then t / (2 * x.val) else 1 / 2 + (t - x.val) / (2 * (1 - x.val))
    have hf_mem : ∀ t : Set.Ico (0 : ℝ) 1, f t.val ∈ Ico (0 : ℝ) 1 := fun t ↦ by
      by_cases ht : t.val ≤ 1 / 2
      · simp only [f, ht, ↓reduceIte]
        exact ⟨by nlinarith [t.property.1], by nlinarith⟩
      · simp only [f, ht, ↓reduceIte]
        exact ⟨by nlinarith, by nlinarith [t.property.2]⟩
    have hg_mem : ∀ t : Set.Ico (0 : ℝ) 1, g t.val ∈ Ico (0 : ℝ) 1 := fun t ↦ by
      by_cases ht : t.val ≤ x.val
      · simp only [g, ht, ↓reduceIte]
        refine ⟨div_nonneg t.property.1 (by linarith), ?_⟩
        have : t.val / (2 * x.val) ≤ 1 / 2 := by rw [div_le_iff₀ (by linarith)]; linarith
        linarith
      · simp only [g, ht, ↓reduceIte]
        refine ⟨by
          have := div_nonneg (sub_nonneg.2 (not_le.1 ht).le)
            (by linarith : (0 : ℝ) ≤ 2 * (1 - x.val))
          linarith, ?_⟩
        have : (t.val - x.val) / (2 * (1 - x.val)) < 1 / 2 := by
          rw [div_lt_iff₀ (by linarith)]; linarith [t.property.2]
        linarith
    have hcf : Continuous f := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
      intro t ht; rw [ht]; ring
    have hcg : Continuous g := by
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_id continuous_const ?_
      intro t ht; rw [ht]; field_simp [hx0.ne']; ring
    refine ⟨half, Or.inr rfl,
      { toEquiv :=
          { toFun := fun t ↦ ⟨f t.val, hf_mem t⟩
            invFun := fun t ↦ ⟨g t.val, hg_mem t⟩
            left_inv := fun t ↦ Subtype.ext (by
              by_cases ht : t.val ≤ 1 / 2
              · have h1 : (2 * x.val) * t.val ≤ x.val := by nlinarith
                simp only [f, g, ht, h1, ↓reduceIte]; field_simp [hx0.ne']
              · have h1 : ¬(x.val + 2 * (1 - x.val) * (t.val - 1 / 2) ≤ x.val) := by nlinarith
                simp only [f, g, ht, h1, ↓reduceIte]
                have h1x : 1 - x.val ≠ 0 := (sub_pos.2 hx1).ne'
                field_simp [h1x]; ring)
            right_inv := fun t ↦ Subtype.ext (by
              by_cases ht : t.val ≤ x.val
              · have h1 : t.val / (2 * x.val) ≤ 1 / 2 := by
                  rw [div_le_iff₀ (by linarith)]; linarith
                simp only [f, g, ht, h1, ↓reduceIte]; field_simp [hx0.ne']
              · have h1 : ¬(1 / 2 + (t.val - x.val) / (2 * (1 - x.val)) ≤ 1 / 2) := by
                  have := div_pos (sub_pos.2 (not_le.1 ht))
                    (by linarith : (0 : ℝ) < 2 * (1 - x.val))
                  linarith
                simp only [f, g, ht, h1, ↓reduceIte]
                have h1x : 1 - x.val ≠ 0 := (sub_pos.2 hx1).ne'
                field_simp [h1x]; ring) }
        continuous_toFun := (hcf.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (hcg.comp continuous_subtypeVal).subtype_mk _ }, ?_⟩
    ext; change f (1 / 2) = x.val; simp only [f, le_rfl, ↓reduceIte]; ring

/-- `[0, 1)` does not have open orbits. -/
theorem halfOpenInterval_not_openOrbits : ¬OpenOrbitsSpace (Set.Ico (0 : ℝ) 1) := by
  intro ho
  have : PreconnectedSpace (Set.Ico (0 : ℝ) 1) := isPreconnected_iff_preconnectedSpace.1
    isPreconnected_Ico
  have hhom : HomogeneousSpace (Set.Ico (0 : ℝ) 1) := openOrbits_connected_homogeneous
  obtain ⟨h, hh⟩ := HomogeneousSpace.out (⟨0, le_rfl, zero_lt_one⟩ : Set.Ico (0 : ℝ) 1)
    ⟨1 / 2, by norm_num, by norm_num⟩
  rw [halfOpenInterval_fixes_zero h] at hh
  have := congrArg Subtype.val hh
  norm_num at this

end TopologyByExample.HomeoGroups

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HomogeneousMoreArrow
section _Consolidated_004

/-!
# Reflections of clopen segments in the double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace DoubleArrow

open Prod.Lex

private def side (x : DoubleArrow) : Bool := (ofLex x.val).2

private theorem le_coordinates (x y : DoubleArrow) :
    x ≤ y ↔ (proj x).val < (proj y).val ∨
      ((proj x).val = (proj y).val ∧ side x ≤ side y) := by
  change toLex (proj x, side x) ≤ toLex (proj y, side y) ↔ _
  rw [toLex_le_toLex]
  simp only [Subtype.val_inj]
  rfl

private theorem flip_exists {c : unitInterval} (hc : 0 < c)
    (x : Iic (lower c hc)) : ∃ y : Iic (lower c hc),
    (proj y.val).val = c.val - (proj x.val).val ∧ side y.val = !side x.val := by
  obtain ⟨p, hp⟩ := x
  change p ≤ lower c hc at hp
  have hle := (monotone_proj hp)
  change (proj p).val ≤ c.val at hle
  let d : unitInterval := ⟨c.val - (proj p).val, sub_nonneg.mpr hle,
    (sub_le_self _ (proj p).property.1).trans c.property.2⟩
  have hd : d ≤ c := sub_le_self _ (proj p).property.1
  cases p using DoubleArrow.induction with
  | lower t ht =>
    have hd' : d < c := sub_lt_self _ (show 0 < t.val from ht)
    exact ⟨⟨upper d (hd'.trans_le unitInterval.le_one'), upper_le_lower.mpr hd'⟩, rfl, rfl⟩
  | upper t ht =>
    have hd' : 0 < d := sub_pos.mpr (show t.val < c.val from upper_le_lower.mp hp)
    exact ⟨⟨lower d hd', lower_le_lower.mpr hd⟩, rfl, rfl⟩

private theorem reflect {c : unitInterval} (hc : 0 < c) :
    ∃ e : Iic (lower c hc) ≃ₜ Iic (lower c hc),
    (∀ x, side (e x).val = !side x.val) ∧
    (e ⟨lower c hc, self_mem_Iic⟩).val = upper 0 zero_lt_one := by
  choose f hcoord hside using flip_exists hc
  have hinv : Function.Involutive f := by
    intro x
    apply Subtype.ext
    apply le_antisymm <;> rw [le_coordinates] <;> right <;>
      simp only [hcoord, hside, Bool.not_not, le_refl, and_true] <;> ring
  let e : Iic (lower c hc) ≃o (Iic (lower c hc))ᵒᵈ :=
    { toEquiv := hinv.toPerm.trans OrderDual.toDual
      map_rel_iff' := by
        intro x y
        change (f y).val ≤ (f x).val ↔ x.val ≤ y.val
        rw [le_coordinates, le_coordinates, hcoord, hcoord, hside, hside,
          sub_lt_sub_iff_left, sub_right_inj, eq_comm (a := (proj y.val).val)]
        cases side x.val <;> cases side y.val <;> simp }
  refine ⟨⟨hinv.toPerm, e.continuous, e.continuous⟩, hside, ?_⟩
  let x : Iic (lower c hc) := ⟨lower c hc, self_mem_Iic⟩
  change (f x).val = _
  have hz : (proj (f x).val).val = 0 := (hcoord x).trans (sub_self _)
  have hm : (f x).val ∈ proj ⁻¹' {0} := Subtype.ext hz
  rw [proj_preimage_zero] at hm
  exact hm

private theorem extend {s : Set DoubleArrow} (hs : IsClopen s) (e : s ≃ₜ s) :
    ∃ g : DoubleArrow ≃ₜ DoubleArrow, ∀ x : s, g x.val = (e x).val := by
  classical
  let F (e : s ≃ₜ s) (x : DoubleArrow) := if h : x ∈ s then (e ⟨x, h⟩).val else x
  have hinv (e : s ≃ₜ s) (x) : F e.symm (F e x) = x := by
    by_cases h : x ∈ s
    · simp only [F, dite_eq_left h, Subtype.coe_prop, ↓reduceDIte, Subtype.coe_eta,
        Homeomorph.symm_apply_apply]
    simp [F, h]
  have hc (e : s ≃ₜ s) : Continuous (F e) := by
    constructor
    intro U hu
    have he : F e ⁻¹' U =
        Subtype.val '' (e ⁻¹' (Subtype.val ⁻¹' U)) ∪ (sᶜ ∩ U) := by
      ext x
      by_cases h : x ∈ s
      · simp [F, h]
      simp [F, h]
    rw [he]
    exact (hs.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _
      ((hu.preimage continuous_subtypeVal).preimage e.continuous)).union (hs.compl.isOpen.inter hu)
  exact ⟨⟨⟨F e, F e.symm, hinv e, hinv e.symm⟩, hc _, hc _⟩, fun x ↦
    show F e x.val = _ by simp [F]⟩

private theorem move_lower {c : unitInterval} (hc : 0 < c) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e (lower c hc) = upper 0 zero_lt_one := by
  have hopen : IsOpen (Iic (lower c hc)) := by
    rcases unitInterval.le_one' (t := c) |>.lt_or_eq with h | h
    · have he : Iic (lower c hc) = Iio (upper c h) := by
        ext z
        exact ⟨fun hz ↦ (show z ≤ _ from hz).trans_lt (lower_covBy_upper).1,
          fun hz ↦ le_of_not_gt fun h' ↦ (lower_covBy_upper (hx := hc) (hx' := h)).2 h' hz⟩
      rw [he]; exact isOpen_Iio
    have he : Iic (lower c hc) = univ := by
      subst c
      exact eq_univ_of_forall fun z ↦ z.property.2
    rw [he]; exact isOpen_univ
  obtain ⟨e, _, he⟩ := reflect hc
  obtain ⟨g, hg⟩ := extend ⟨isClosed_Iic, hopen⟩ e
  exact ⟨g, (hg ⟨lower c hc, self_mem_Iic⟩).trans he⟩

private theorem move (x : DoubleArrow) :
    ∃ e : DoubleArrow ≃ₜ DoubleArrow, e x = upper 0 zero_lt_one := by
  cases x using DoubleArrow.induction with
  | lower x hx => exact move_lower hx
  | upper x hx =>
    obtain ⟨e, he, _⟩ := reflect (c := 1) zero_lt_one
    obtain ⟨g, hg⟩ := extend (s := Iic (lower 1 zero_lt_one))
      ⟨isClosed_Iic, by
        rw [show Iic (lower 1 zero_lt_one) = univ from eq_univ_of_forall fun z ↦ z.property.2]
        exact isOpen_univ⟩ e
    let p : Iic (lower 1 zero_lt_one) := ⟨upper x hx, upper_le_lower.mpr hx⟩
    have hh : side (g (upper x hx)) = false := (congrArg side (hg p)).trans (he p)
    have hex : ∀ z, side z = false →
        ∃ h : DoubleArrow ≃ₜ DoubleArrow, h z = upper 0 zero_lt_one := by
      intro z
      cases z using DoubleArrow.induction with
      | lower t ht => exact fun _ ↦ move_lower ht
      | upper t ht => exact fun h ↦ (Bool.noConfusion h)
    obtain ⟨k, hk⟩ := hex _ hh
    exact ⟨g.trans k, hk⟩

/-- Clopen initial segments can be reflected independently. -/
theorem homogeneous : HomogeneousSpace DoubleArrow := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := move x
  obtain ⟨d, hd⟩ := move y
  exact ⟨e.trans d.symm, d.symm_apply_eq.mpr (he.trans hd.symm)⟩

end DoubleArrow

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.InseparableActions
section _Consolidated_005

/-!
# Homeomorphisms within indistinguishability classes

Any family of permutations of the fibres of the neighbourhood filter map
gives a homeomorphism. Countability restricts the sizes and number of the
nonsingleton fibres. The fixed-point property requires a singleton fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Function

variable {X : Type*} [TopologicalSpace X]

private abbrev Fiber (q : Filter X) := {x : X // 𝓝 x = q}

private def fiberPerm (g : ∀ q : Filter X, Equiv.Perm (Fiber q)) : X ≃ₜ X :=
  let e := Equiv.sigmaFiberEquiv (𝓝 : X → Filter X)
  let f := e.symm.trans ((Equiv.sigmaCongrRight g).trans e)
  ⟨f, continuous_same_nhds (fun x ↦ (g (𝓝 x) ⟨x, rfl⟩).property),
    continuous_same_nhds (fun x ↦ ((g (𝓝 x)).symm ⟨x, rfl⟩).property)⟩

private theorem fiberPerm_apply (g : ∀ q : Filter X, Equiv.Perm (Fiber q))
    (q : Filter X) (x : Fiber q) :
    fiberPerm g x = (g q x).val := by
  rcases x with ⟨x, rfl⟩
  rfl

private theorem finite_fiber [CountableHomeomorphismGroup X] (q : Filter X) :
    Finite (Fiber q) := by
  classical
  let f (e : Equiv.Perm (Fiber q)) := update (fun t ↦ Equiv.refl (Fiber t)) q e
  have hi : Injective (fun e ↦ fiberPerm (f e)) := by
    intro e d h
    ext x
    have hh := congrArg (fun g : X ≃ₜ X ↦ g x) h
    simpa only [fiberPerm_apply, f, update_self] using hh
  have := CountableHomeomorphismGroup.out (X := X)
  have := hi.countable
  exact finite_of_countable_perm _

private theorem finite_nonsingleton_fibers [CountableHomeomorphismGroup X] :
    {q : Filter X | Nontrivial (Fiber q)}.Finite := by
  classical
  by_contra hi
  let a := Set.Infinite.natEmbedding _ hi
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨g, hg⟩ := exists_surjective_nat (X ≃ₜ X)
  have aux (q : Filter X) : ∃ e : Equiv.Perm (Fiber q),
      ∀ n, (a n).val = q → ∃ x : Fiber q, (e x).val ≠ g n x := by
    by_cases h : ∃ n, (a n).val = q
    · obtain ⟨i, rfl⟩ := h
      have : Nontrivial (Fiber (a i).val) := (a i).property
      obtain ⟨x, y, hxy⟩ := exists_pair_ne (Fiber (a i).val)
      by_cases hx : g i x = x.val
      · refine ⟨Equiv.swap x y, fun n hn ↦ ?_⟩
        obtain rfl := a.injective (Subtype.ext hn)
        exact ⟨x, by rw [Equiv.swap_apply_left, hx]; exact fun e ↦ hxy (Subtype.ext e.symm)⟩
      refine ⟨Equiv.refl _, fun n hn ↦ ?_⟩
      obtain rfl := a.injective (Subtype.ext hn)
      exact ⟨x, Ne.symm hx⟩
    exact ⟨Equiv.refl _, fun n hn ↦ (h ⟨n, hn⟩).elim⟩
  choose e he using aux
  obtain ⟨n, hn⟩ := hg (fiberPerm e)
  obtain ⟨x, hx⟩ := he (a n).val n rfl
  exact hx (by rw [hn, fiberPerm_apply])

/-- Only finitely many points have an indistinguishable partner when the
homeomorphism group is countable. -/
theorem finite_inseparable_points [CountableHomeomorphismGroup X] :
    {x : X | ∃ y ≠ x, Inseparable x y}.Finite := by
  refine (finite_nonsingleton_fibers.biUnion (fun q _ ↦
    (finite_coe_iff.mp (finite_fiber q) : {x : X | 𝓝 x = q}.Finite))).subset ?_
  rintro x ⟨y, hy, hxy⟩
  have h : Nontrivial (Fiber (𝓝 x)) :=
    ⟨⟨⟨y, hxy.symm⟩, ⟨x, rfl⟩, fun e ↦ hy (congrArg Subtype.val e)⟩⟩
  exact mem_iUnion₂.mpr ⟨𝓝 x, h, rfl⟩

private theorem partners [HomogeneousSpace X] (h : ¬ T0Space X) (z : X) :
    ∃ y ≠ z, Inseparable z y := by
  rw [t0Space_iff_inseparable] at h
  push Not at h
  obtain ⟨x, y, hxy, hn⟩ := h
  obtain ⟨g, rfl⟩ := HomogeneousSpace.out x z
  exact ⟨g y, fun e ↦ hn (g.injective e.symm), hxy.map g.continuous⟩

/-- A homogeneous non-T₀ space with countably many homeomorphisms is finite. -/
theorem finite_of_homogeneous_not_t0_countableHomeo [HomogeneousSpace X]
    [CountableHomeomorphismGroup X] (h : ¬ T0Space X) : Finite X :=
  finite_univ_iff.mp (finite_inseparable_points.subset fun x _ ↦ partners h x)

private theorem exists_derangement (Y : Type*) [Nontrivial Y] :
    ∃ e : Equiv.Perm Y, ∀ y, e y ≠ y := by
  by_contra! h
  let _ : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : HomeomorphismFixedPointProperty Y := ⟨fun g ↦ h g.toEquiv⟩
  exact not_subsingleton Y discrete_hfpp_subsingleton

/-- The homeomorphism fixed-point property forces T₀ in a homogeneous space. -/
theorem t0_of_homogeneous_hfpp [HomogeneousSpace X] [HomeomorphismFixedPointProperty X] :
    T0Space X := by
  by_contra h
  have aux (q : Filter X) : ∃ e : Equiv.Perm (Fiber q), ∀ x, e x ≠ x := by
    cases isEmpty_or_nonempty (Fiber q) with
    | inl he => exact ⟨Equiv.refl _, fun x ↦ isEmptyElim x⟩
    | inr hne =>
      obtain ⟨⟨x, rfl⟩⟩ := hne
      obtain ⟨y, hy, hxy⟩ := partners h x
      have : Nontrivial (Fiber (𝓝 x)) :=
        ⟨⟨⟨y, hxy.symm⟩, ⟨x, rfl⟩, fun e ↦ hy (congrArg Subtype.val e)⟩⟩
      exact exists_derangement _
  choose e he using aux
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (fiberPerm e)
  exact he (𝓝 x) ⟨x, rfl⟩ (Subtype.ext hx)

end TopologyByExample.HomeoGroups

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.IsolatedPointHomeoGroups
section _Consolidated_006

/-!
# Compact-open inversion and permutations of isolated points

Any permutation of finitely many isolated points of a `T₁` space, extended by the identity, is a
homeomorphism. Such permutations already break continuity of inversion in the compact-open
topology on the homeomorphism group as soon as isolated points can be found arbitrarily close to
two distinct points but outside any prescribed compact set.

Let `x` be a limit of isolated points lying in a compact set `K₀`, and let `x'` be a second point
outside `K₀`, with disjoint neighbourhoods `W₀ ⊇ K₀` and `U' ∋ x'`. The inverse test is
"`h⁻¹` maps `K₀` into `W₀`". Any compact-open neighbourhood of the identity only checks a compact
set `K` and closeness at `x`; the three-cycle `c ↦ d ↦ b ↦ c`, with `c ∈ K₀` an isolated point
near `x`, `d` an isolated point near `x` outside `K ∪ K₀`, and `b ∈ U'` an isolated point outside
`K`, passes those checks, but its inverse sends `c` to `b ∉ W₀`.

* `TopologyByExample.HomeoGroups.isolatedSwap`: the transposition of two isolated points.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_isolated_escape`: the general
  criterion described above.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_of_ne`: a
  first-countable Hausdorff space with a dense set of isolated points and two distinct points
  without compact neighbourhoods.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`:
  a second-countable Hausdorff space with a dense set of isolated points that is not
  `σ`-compact.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

section Swap

variable [T1Space X] [DecidableEq X]

/-- The transposition of two isolated points of a `T₁` space is continuous. -/
theorem continuous_swap_of_isOpen_singleton {p q : X} (hp : IsOpen ({p} : Set X))
    (hq : IsOpen ({q} : Set X)) : Continuous (Equiv.swap p q) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  by_cases hz : z = p ∨ z = q
  · have hzo : IsOpen ({z} : Set X) := by rcases hz with rfl | rfl <;> assumption
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure z).mp hzo]
    exact tendsto_pure_nhds _ _
  · simp only [not_or] at hz
    have hn : ({p, q} : Set X)ᶜ ∈ 𝓝 z :=
      ((Set.toFinite _).isClosed).isOpen_compl.mem_nhds (by simp [hz.1, hz.2])
    refine continuousAt_id.congr (mem_of_superset hn fun w hw ↦ ?_)
    simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hw
    exact (Equiv.swap_apply_of_ne_of_ne hw.1 hw.2).symm

/-- The transposition of two isolated points of a `T₁` space, as a homeomorphism. -/
noncomputable def isolatedSwap {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X)) :
    X ≃ₜ X where
  toEquiv := Equiv.swap p q
  continuous_toFun := continuous_swap_of_isOpen_singleton hp hq
  continuous_invFun := by
    simpa [Equiv.symm_swap] using continuous_swap_of_isOpen_singleton hp hq

@[simp]
theorem isolatedSwap_apply {p q : X} (hp : IsOpen ({p} : Set X)) (hq : IsOpen ({q} : Set X))
    (z : X) : isolatedSwap hp hq z = Equiv.swap p q z :=
  rfl

end Swap

variable [T2Space X]

/-- Inversion is not continuous for the compact-open topology on the homeomorphism group if
there are a compact set `K₀`, a point `x ∈ K₀` in the closure of the isolated points of `K₀`, and
a point `x' ∉ K₀`, such that near `x` and near `x'` there are isolated points outside any given
compact set. -/
theorem not_compactOpenHomeoGroup_of_isolated_escape {K₀ : Set X} (hK₀ : IsCompact K₀) {x x' : X}
    (hxK : x ∈ closure (K₀ ∩ {z | IsOpen ({z} : Set X)})) (hx'K : x' ∉ K₀)
    (esc : ∀ y ∈ ({x, x'} : Set X), ∀ V L : Set X, IsOpen V → y ∈ V → IsCompact L →
      ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L) :
    ¬ CompactOpenHomeoGroup X := by
  classical
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨W₀, U', hW₀, hU', hKW, hxU, hd⟩ :=
    SeparatedNhds.of_isCompact_isCompact hK₀ isCompact_singleton
      (disjoint_singleton_right.mpr hx'K)
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ W₀}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hW₀).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' B := by
    exact fun z hz ↦ hKW hz
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨c, hcV, hcK₀, hc⟩ := mem_closure_iff.mp hxK V hV hxV
  obtain ⟨d, hd₁, hdV, hdL⟩ := esc x (by simp) V (K ∪ K₀) hV hxV (hK.union hK₀)
  obtain ⟨b, hb₁, hbU, hbL⟩ := esc x' (by simp) U' (insert d K) hU' (hxU rfl) (hK.insert d)
  simp only [mem_union, not_or] at hdL
  simp only [mem_insert_iff, not_or] at hbL
  have hbW : b ∉ W₀ := fun hb ↦ disjoint_left.mp hd hb hbU
  have hbc : b ≠ c := fun hbc ↦ hbW (hKW (hbc ▸ hcK₀))
  have hdc : d ≠ c := fun hdc ↦ hdL.2 (hdc ▸ hcK₀)
  let g : X ≃ₜ X := (isolatedSwap hb₁ hd₁).trans (isolatedSwap hc hd₁)
  have hgc : g c = d := by
    simp [g, Equiv.swap_apply_of_ne_of_ne hbc.symm hdc.symm]
  have hgy : ∀ y, y ≠ b → y ≠ d → y ≠ c → g y = y := by
    intro y hyb hyd hyc
    simp [g, Equiv.swap_apply_of_ne_of_ne hyb hyd, Equiv.swap_apply_of_ne_of_ne hyc hyd]
  have hgb : g.symm c = b := by
    rw [Homeomorph.symm_apply_eq]
    simp [g]
  have hp : g ∈ Homeomorph.symm ⁻¹' B := by
    rw [← he]
    apply test
    intro y hy
    by_cases hyc : y = c
    · subst hyc
      exact Or.inr ⟨hcV, hgc ▸ hdV⟩
    · exact Or.inl (hgy y (fun h ↦ hbL.2 (h ▸ hy)) (fun h ↦ hdL.1 (h ▸ hy)) hyc)
  exact hbW (hgb ▸ (show MapsTo g.symm K₀ W₀ from hp) hcK₀)

/-- In a Hausdorff space with a dense set of isolated points, a point without a compact
neighbourhood has isolated points arbitrarily close to it outside any compact set. -/
theorem exists_isolated_mem_not_mem_of_dense_isolated
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {y : X}
    (hy : ∀ K : Set X, IsCompact K → K ∉ 𝓝 y) {V L : Set X} (hV : IsOpen V) (hyV : y ∈ V)
    (hL : IsCompact L) : ∃ d, IsOpen ({d} : Set X) ∧ d ∈ V ∧ d ∉ L := by
  have hne : (V \ L).Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hn
    exact hy L hL (mem_of_superset (hV.mem_nhds hyV) hn)
  obtain ⟨d, ⟨hdV, hdL⟩, hd⟩ := hdense.inter_open_nonempty _ (hV.sdiff hL.isClosed) hne
  exact ⟨d, hd, hdV, hdL⟩

/-- A first-countable Hausdorff space with a dense set of isolated points and two distinct points
without compact neighbourhoods does not have a topological homeomorphism group in the compact-open
topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_of_ne [FirstCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) {x x' : X} (hxx' : x ≠ x')
    (hx : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x) (hx' : ∀ K : Set X, IsCompact K → K ∉ 𝓝 x') :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨a, ha, hlim⟩ := mem_closure_iff_seq_limit.mp (hdense.closure_eq ▸ mem_univ x)
  have hiso : ∀ y : X, (∀ K : Set X, IsCompact K → K ∉ 𝓝 y) → ¬ IsOpen ({y} : Set X) :=
    fun y hy ho ↦ hy {y} isCompact_singleton (ho.mem_nhds rfl)
  refine not_compactOpenHomeoGroup_of_isolated_escape (K₀ := insert x (range a))
    hlim.isCompact_insert_range (x := x) (x' := x') ?_ ?_ ?_
  · refine mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ ⟨?_, ha n⟩)
    exact mem_insert_of_mem _ (mem_range_self n)
  · rintro (h | ⟨n, hn⟩)
    · exact hxx' h.symm
    · exact hiso x' hx' (hn ▸ ha n)
  · rintro y hy V L hV hyV hL
    rcases hy with rfl | rfl
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx hV hyV hL
    · exact exists_isolated_mem_not_mem_of_dense_isolated hdense hx' hV hyV hL

omit [T2Space X] in
/-- In a second-countable space that is not `σ`-compact, every finite set misses a point
without a compact neighbourhood. -/
theorem exists_not_mem_nhds_compact_of_not_sigmaCompact [SecondCountableTopology X]
    (hσ : ¬ SigmaCompactSpace X) {s : Set X} (hs : s.Finite) :
    ∃ y ∉ s, ∀ K : Set X, IsCompact K → K ∉ 𝓝 y := by
  by_contra! hc
  choose K hK hKy using hc
  obtain ⟨T, hT, hTU⟩ := isOpen_iUnion_countable
    (fun y : ↥(sᶜ : Set X) ↦ interior (K y.val y.property)) (fun _ ↦ isOpen_interior)
  apply hσ
  rw [← isSigmaCompact_univ_iff]
  have hcov : univ ⊆ (⋃ y ∈ T, K y.val y.property) ∪ ⋃ z ∈ s, {z} := by
    intro z _
    by_cases hz : z ∈ s
    · exact Or.inr (mem_biUnion hz rfl)
    · have hm : z ∈ ⋃ y : ↥(sᶜ : Set X), interior (K y.val y.property) :=
        mem_iUnion.mpr ⟨⟨z, hz⟩, mem_interior_iff_mem_nhds.mpr (hKy z hz)⟩
      rw [← hTU] at hm
      obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hm
      exact Or.inl (mem_biUnion hy (interior_subset hzy))
  rw [univ_subset_iff.mp hcov |>.symm]
  rw [union_eq_iUnion]
  refine isSigmaCompact_iUnion _ fun i ↦ ?_
  cases i
  · exact isSigmaCompact_biUnion hs.countable fun _ _ ↦ isCompact_singleton.isSigmaCompact
  · exact isSigmaCompact_biUnion hT fun y _ ↦ (hK y.val y.property).isSigmaCompact

/-- A second-countable Hausdorff space with a dense set of isolated points that is not
`σ`-compact does not have a topological homeomorphism group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact [SecondCountableTopology X]
    (hdense : Dense {z : X | IsOpen ({z} : Set X)}) (hσ : ¬ SigmaCompactSpace X) :
    ¬ CompactOpenHomeoGroup X := by
  obtain ⟨x, -, hx⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ finite_empty
  obtain ⟨x', hx's, hx'⟩ := exists_not_mem_nhds_compact_of_not_sigmaCompact hσ (finite_singleton x)
  exact not_compactOpenHomeoGroup_of_dense_isolated_of_ne hdense (Ne.symm hx's) hx hx'

end TopologyByExample.HomeoGroups

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.MetricIsolatedActions
section _Consolidated_007

/-!
# Isolated points in spaces with few homeomorphisms

In a sequential Hausdorff space, either the isolated points are closed or
some sequence of them converges to a nonisolated point. In either case, an
infinite set of isolated points yields an infinite discrete subspace whose
permutations extend by the identity. Countability of the underlying space
also suffices, by diagonal selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

open HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

private theorem continuous_supported_perm {A : Set X} (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite)
    (f : Equiv.Perm X) (hf : ∀ x ∉ A, f x = x) : Continuous f := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ A
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (ha _ hx), tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  rw [ContinuousAt, hf _ hx]
  intro U hu
  change f ⁻¹' U ∈ 𝓝 x
  rcases hb x hx U hu with h | h
  · filter_upwards [hu, h] with y hy hy'
    change f y ∈ U
    rwa [hf y hy']
  have hcl := (h.preimage f.injective.injOn).isClosed
  have hm : x ∈ (f ⁻¹' (A \ U))ᶜ := by simp [hf _ hx, hx]
  filter_upwards [hu, hcl.isOpen_compl.mem_nhds hm] with y hy hy'
  change f y ∈ U
  by_contra he
  have hn : f y ∉ A := fun h ↦ hy' ⟨h, he⟩
  apply he
  rwa [f.injective (hf _ hn)]

private theorem finite_piece [CountableHomeomorphismGroup X] {A : Set X}
    (ha : ∀ x ∈ A, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ A, ∀ U ∈ 𝓝 x, Aᶜ ∈ 𝓝 x ∨ (A \ U).Finite) : A.Finite := by
  have hd : DiscreteTopology A := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    have he : Subtype.val ⁻¹' {x.val} = ({x} : Set A) := by
      ext y
      exact Subtype.val_injective.eq_iff
    rw [← he]
    exact (ha x x.property).preimage continuous_subtypeVal
  let f := fun e : A ≃ₜ A ↦ extendPerm Subtype.val Subtype.val_injective e.toEquiv
  have hfix (e : A ≃ₜ A) (x : X) (hx : x ∉ A) : f e x = x := by
    simp [f, extendPerm, hx]
  let g (e : A ≃ₜ A) : X ≃ₜ X :=
    ⟨f e, continuous_supported_perm ha hb (f e) (hfix e),
      continuous_supported_perm ha hb (f e.symm) (hfix e.symm)⟩
  have hg : Function.Injective g := by
    intro e d h
    ext x
    have he := congrArg (fun u : X ≃ₜ X ↦ u x) h
    change f e x = f d x at he
    unfold f at he
    rw [extendPerm_apply, extendPerm_apply] at he
    exact he
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup A := ⟨hg.countable⟩
  exact Set.finite_coe_iff.mp discrete_countableHomeo_finite

/-- The isolated points form a finite set in any sequential Hausdorff space with
countably many homeomorphisms. -/
theorem finite_isolated_of_sequential_countableHomeomorphismGroup [SequentialSpace X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u p hu ht
    by_contra hp
    have hpu : p ∉ range u := fun ⟨n, hn⟩ ↦ hp (hn ▸ hu n)
    have hr : (range u).Finite := by
      apply finite_piece
      · rintro _ ⟨n, rfl⟩
        exact hu n
      intro x hx U hU
      by_cases he : x = p
      · subst x
        right
        obtain ⟨N, hN⟩ := eventually_atTop.mp (ht hU)
        apply ((finite_lt_nat N).image u).subset
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, lt_of_not_ge fun h ↦ hn (hN n h), rfl⟩
      left
      have hm : x ∉ insert p (range u) := fun h ↦ h.elim he hx
      exact mem_of_superset (ht.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hm)
        (compl_subset_compl.mpr (subset_insert _ _))
    exact hpu (hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  exact finite_piece (A := A) (fun _ h ↦ h) fun _ h _ _ ↦ .inl (hc.isOpen_compl.mem_nhds h)

/-- In particular this applies to first-countable Hausdorff spaces. -/
theorem finite_isolated_of_countableHomeomorphismGroup [FirstCountableTopology X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite :=
  finite_isolated_of_sequential_countableHomeomorphismGroup


/-- Every infinite set of isolated points can be thinned to miss a neighbourhood
of a prescribed point. Otherwise all its permutations extend by the identity. -/
private theorem can_thin [CountableHomeomorphismGroup X] {S : Set X}
    (hs : S.Infinite) (ho : ∀ y ∈ S, IsOpen ({y} : Set X)) (x : X) :
    ∃ U ∈ 𝓝 x, (S \ U).Infinite := by
  by_contra! h
  apply hs
  refine finite_piece ho fun y hy V hv ↦ ?_
  by_cases e : y = x
  · exact Or.inr (h _ (e ▸ hv))
  obtain ⟨A, B, ha, hb, hya, hxb, hd⟩ := t2_separation e
  left
  have hn : y ∉ S \ B := fun he ↦ hy he.1
  have hf : (S \ B).Finite := h B (hb.mem_nhds hxb)
  filter_upwards [ha.mem_nhds hya, hf.isClosed.isOpen_compl.mem_nhds hn] with z hz hn
  exact fun he ↦ hn ⟨he, fun hz' ↦ disjoint_left.mp hd hz hz'⟩

/-- In a countable Hausdorff space a diagonal sequence of isolated points can
avoid a neighbourhood of each point eventually. Its range is then closed and
discrete, so countability of the homeomorphism group rules this out. -/
theorem finite_isolated_of_countable_countableHomeomorphismGroup [Countable X]
    [CountableHomeomorphismGroup X] : {x : X | IsOpen ({x} : Set X)}.Finite := by
  let D := {x : X | IsOpen ({x} : Set X)}
  by_contra hi
  have hinf : D.Infinite := hi
  have : Nonempty X := hinf.nonempty.to_subtype.map Subtype.val
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {S : Set X // S.Infinite ∧ S ⊆ D}
  have step (n : ℕ) (S : C) : ∃ T : C, T.val ⊆ S.val ∧ T.valᶜ ∈ 𝓝 (e n) := by
    obtain ⟨U, hu, h⟩ := can_thin S.property.1 (fun _ hy ↦ S.property.2 hy) (e n)
    exact ⟨⟨_, h, sdiff_subset.trans S.property.2⟩, sdiff_subset,
      mem_of_superset hu (fun _ hz h' ↦ h'.2 hz)⟩
  choose shrink hsub hout using step
  let S : ℕ → C := Nat.rec ⟨D, hinf, subset_rfl⟩ shrink
  have ha : Antitone fun n ↦ (S n).val := antitone_nat_of_succ_le fun n ↦ hsub n (S n)
  choose u hu using fun n ↦ (S n).property.1.nonempty
  have avoid (x : X) : ∃ U ∈ 𝓝 x, ∀ᶠ n in atTop, u n ∉ U := by
    obtain ⟨k, rfl⟩ := he x
    refine ⟨(S (k + 1)).valᶜ, hout k (S k), ?_⟩
    exact (eventually_ge_atTop (k + 1)).mono fun n hn h ↦ h (ha hn (hu n))
  have hr : (range u).Finite := by
    apply finite_piece
    · rintro _ ⟨n, rfl⟩
      exact (S n).property.2 (hu n)
    intro x hx _ _
    left
    obtain ⟨U, hU, ht⟩ := avoid x
    obtain ⟨N, hN⟩ := eventually_atTop.mp ht
    have hn : x ∉ u '' Iio N := fun ⟨n, _, he⟩ ↦ hx ⟨n, he⟩
    filter_upwards [hU, ((finite_lt_nat N).image u).isClosed.isOpen_compl.mem_nhds hn] with y hy hn
    rintro ⟨n, rfl⟩
    exact hn ⟨n, lt_of_not_ge fun h ↦ hN n h hy, rfl⟩
  have hh : ∀ᶠ n in atTop, ∀ x ∈ range u, u n ≠ x := by
    apply (eventually_all_finite hr).mpr
    intro x _
    obtain ⟨U, hU, ht⟩ := avoid x
    exact ht.mono fun _ hn he ↦ hn (he.symm ▸ mem_of_mem_nhds hU)
  obtain ⟨n, hn⟩ := hh.exists
  exact hn _ (mem_range_self n) rfl

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OpenOrbitSeparation
section _Consolidated_008

/-!
# Isolated and closed points in open orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- If the orbits are open, scattering forces discreteness. -/
theorem discreteTopology_of_scattered_openOrbits [ScatteredSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  let O : Set X := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen O := OpenOrbitsSpace.out x
  obtain ⟨y, hy, U, hu, hsub⟩ := ScatteredSpace.exists_isolated
    (s := O) ⟨x, Homeomorph.refl X, rfl⟩
  have hmem := Filter.mem_of_superset (Filter.inter_mem hu (ho.mem_nhds hy)) hsub
  obtain ⟨e, rfl⟩ := hy
  have hopen : IsOpen ({e x} : Set X) := isOpen_iff_mem_nhds.mpr (by simpa using hmem)
  have he : e ⁻¹' {e x} = {x} := by ext; simp
  rw [← he]
  exact hopen.preimage e.continuous

/-- On a compact T₀ space with open orbits all points are closed. -/
theorem t1Space_of_compact_t0_openOrbits [CompactSpace X] [T0Space X] : T1Space X where
  t1 x := by
    obtain ⟨y, -, hy, hmin⟩ := SecondScott.exists_minimal_below isCompact_univ (mem_univ x)
    obtain ⟨e, he⟩ := specLE_iff_forall_isOpen.mp hy _ (OpenOrbitsSpace.out y)
      ⟨Homeomorph.refl X, rfl⟩
    have hclosed : IsClosed ({y} : Set X) := closure_subset_iff_isClosed.mp
      fun z hz ↦ hmin z (mem_univ _) hz
    simpa [he] using e.isClosedMap _ hclosed

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PengAnalysisGroup
section _Consolidated_009

/-!
# Hereditary Lindelöfness of the Peng–Wu group from oscillation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

/-- Evaluate an integer linear combination of the generators at a coordinate. -/
def evaluate (s : Finset Ω) (f : Ω → ℤ) (α : Ω) : ℝ :=
  ∑ j ∈ s, (f j : ℝ) * generator j α

/-- Every point has a finite word representation. Its sum can be padded
by zero terms to cover extra coordinates. -/
theorem word_representation (x : Space) :
    ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x.val α = evaluate t f α := by
  obtain ⟨x, hx⟩ := x
  change ∃ (s : Finset Ω) (f : Ω → ℤ), ∀ t ⊇ s, ∀ α, x α = evaluate t f α
  induction hx using AddSubgroup.closure_induction with
  | mem z hz =>
    obtain ⟨j, rfl⟩ := hz
    refine ⟨{j}, fun i ↦ if i = j then 1 else 0, fun t ht α ↦ ?_⟩
    have hj := Finset.singleton_subset_iff.mp ht
    simp [evaluate, ite_mul, hj]
  | zero => exact ⟨∅, 0, fun t _ α ↦ by simp [evaluate]⟩
  | add x y _ _ hx hy =>
    obtain ⟨s, f, hf⟩ := hx
    obtain ⟨u, g, hg⟩ := hy
    refine ⟨s ∪ u, f + g, fun t ht α ↦ ?_⟩
    rw [Pi.add_apply, hf t (Finset.subset_union_left.trans ht),
      hg t (Finset.subset_union_right.trans ht)]
    simp [evaluate, add_mul, Finset.sum_add_distrib]
  | neg x _ hx =>
    obtain ⟨s, f, hf⟩ := hx
    exact ⟨s, -f, fun t ht α ↦ by simp [hf t ht, evaluate]⟩

private theorem basic {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) (ξ : Ω) :
    ∃ (s : Finset Ω) (f : Ω → ℤ) (V : Ω → Set ℝ), ξ ∈ s ∧
      (∀ α, x.val α = evaluate s f α) ∧ (∀ α ∈ s, IsOpen (V α) ∧ x.val α ∈ V α) ∧
      ∀ y : Space, (∀ α ∈ s, y.val α ∈ V α) → y ∈ U := by
  obtain ⟨t, f, hf⟩ := word_representation x
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hw x.val hx
  let s := insert ξ (F ∪ t)
  have hF : F ⊆ s := Finset.subset_union_left.trans (Finset.subset_insert _ _)
  have ht : t ⊆ s := Finset.subset_union_right.trans (Finset.subset_insert _ _)
  refine ⟨s, f, fun α ↦ if α ∈ F then V α else univ, Finset.mem_insert_self _ _,
    hf s ht, ?_, ?_⟩
  · intro α _
    dsimp only
    split
    · rename_i h
      exact hv α h
    · exact ⟨isOpen_univ, trivial⟩
  · intro y hy
    apply hs (a := y.val)
    intro α h
    have hh : α ∈ F := h
    simpa [hh] using hy α (hF hh)

private theorem clean (h : ¬HereditarilyLindelofSpace Space) :
    ∃ (S : Set Ω) (D H : Ω → Finset Ω) (f : Ω → Ω → ℤ) (V : Ω → Ω → Set ℝ),
      ¬BddAbove S ∧
      (∀ ξ ∈ S, (H ξ).Nonempty ∧ H ξ ⊆ D ξ ∧ ∀ j ∈ H ξ, f ξ j ≠ 0) ∧
      (∀ ξ ∈ S, ∀ α ∈ D ξ, V ξ α ∈ countableBasis ℝ ∧ evaluate (H ξ) (f ξ) α ∈ V ξ α) ∧
      (∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) ∧
      ∀ ξ ∈ S, ∀ η ∈ S, ξ < η →
        ¬∀ α ∈ D ξ, evaluate (H η) (f η) α ∈ V ξ α := by
  obtain ⟨x, U, ho, hx, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose G f W hm he hw hU using fun ξ ↦ basic (ho ξ) (hx ξ) ξ
  have hunc : ¬(G '' univ).Countable := by
    intro hc
    refine not_countable_univ (α := Ω)
      ((hc.biUnion fun t _ ↦ t.finite_toSet.countable).mono ?_)
    exact fun ξ _ ↦ mem_biUnion (mem_image_of_mem G (mem_univ ξ)) (hm ξ)
  obtain ⟨S₀, -, h₀, hi⟩ := exists_injOn_not_bddAbove G hunc
  obtain ⟨S₁, -, h₁, R, hR⟩ := exists_indexed_deltaSystem h₀ G hi
  have hRG (ξ) (hξ : ξ ∈ S₁) : R ⊆ G ξ := by
    obtain ⟨η, hη, hξη⟩ := not_bddAbove_iff.mp h₁ ξ
    rw [← hR ξ hξ η hη hξη.ne]
    exact Finset.inter_subset_left
  let D := fun ξ ↦ G ξ \ R
  let H := fun ξ ↦ (D ξ).filter (fun j ↦ f ξ j ≠ 0)
  have split (ξ) (hξ : ξ ∈ S₁) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + evaluate R (f ξ) α := by
    rw [he]
    unfold evaluate H D
    rw [Finset.sum_filter_of_ne, Finset.sum_sdiff (hRG ξ hξ)]
    exact fun j _ hn hj ↦ hn (by rw [hj]; simp)
  obtain ⟨g, h₂⟩ := exists_not_bddAbove_fiber h₁ fun ξ (j : R) ↦ f ξ j
  let S₂ := S₁ ∩ (fun ξ (j : R) ↦ f ξ j) ⁻¹' {g}
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove h₂
  let r := evaluate R (f ζ)
  have he' (ξ) (hξ : ξ ∈ S₂) (α) :
      (x ξ).val α = evaluate (H ξ) (f ξ) α + r α := by
    rw [split ξ hξ.1]
    congr 1
    apply Finset.sum_congr rfl
    intro j hj
    have hh : f ξ j = f ζ j := (congrFun hξ.2 ⟨j, hj⟩).trans (congrFun hζ.2 ⟨j, hj⟩).symm
    rw [hh]
  have bad : {ξ ∈ S₂ | H ξ = ∅}.Subsingleton := by
    intro ξ hξ η hη
    apply injective_of_rightSeparated hx hsep
    exact Subtype.ext (funext fun α ↦ by
      simp [he' ξ hξ.1, he' η hη.1, hξ.2, hη.2, evaluate])
  let S₃ := S₂ \ {ξ ∈ S₂ | H ξ = ∅}
  have h₃ : ¬BddAbove S₃ := not_bddAbove_diff h₂ bad.countable
  have fail (γ) : (S₃ ∩ {ξ | ¬∀ α ∈ D ξ, γ < α}).Countable := by
    refine ((OmegaOne.countable_Iic γ).biUnion fun α _ ↦
      (show {ξ ∈ S₃ | α ∈ D ξ}.Subsingleton from ?_).countable).mono ?_
    · intro ξ hξ η hη
      by_contra hn
      have hmem := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hξ.2).1,
        (Finset.mem_sdiff.mp hη.2).1⟩
      rw [hR ξ hξ.1.1.1 η hη.1.1.1 hn] at hmem
      exact (Finset.mem_sdiff.mp hξ.2).2 hmem
    · rintro ξ ⟨hξ, hh⟩
      push Not at hh
      obtain ⟨α, ha, hα⟩ := hh
      exact mem_biUnion hα ⟨hξ, ha⟩
  obtain ⟨S, hs, hS, hthin⟩ := exists_thin' h₃ (fun ξ ↦ (D ξ).sup id)
    (fun γ ξ ↦ ∀ α ∈ D ξ, γ < α) fail fun _ _ _ h h' α hα ↦ h.trans_lt (h' α hα)
  have hs₂ (ξ) (hξ : ξ ∈ S) : ξ ∈ S₂ := (hs hξ).1
  have aux (ξ) (hξ : ξ ∈ S) (α) (hα : α ∈ G ξ) :
      ∃ T ∈ countableBasis ℝ, evaluate (H ξ) (f ξ) α ∈ T ∧
        ∀ t ∈ T, t + r α ∈ W ξ α := by
    have h₀ := (hw ξ α hα).2
    rw [he' ξ (hs₂ ξ hξ)] at h₀
    exact (isBasis_countableBasis ℝ).exists_subset_of_mem_open
      (u := (fun t ↦ t + r α) ⁻¹' W ξ α) h₀
      ((hw ξ α hα).1.preimage (continuous_id.add continuous_const))
  choose! V hv hy hsub using aux
  obtain ⟨v, -, h₄⟩ := exists_not_bddAbove_fiber_of_mapsTo hS
    (f := fun ξ (j : R) ↦ V ξ j) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ j ↦ hv ξ hξ _ (hRG ξ (hs₂ ξ hξ).1 j.property))
  refine ⟨_, D, H, f, V, h₄, ?_, ?_, ?_, ?_⟩
  · intro ξ hξ
    refine ⟨Finset.ne_empty_iff_nonempty.mp (fun heq ↦
      (hs hξ.1).2 ⟨hs₂ ξ hξ.1, heq⟩), Finset.filter_subset _ _,
      fun j hj ↦ (Finset.mem_filter.mp hj).2⟩
  · intro ξ hξ α hα
    have hh := (Finset.mem_sdiff.mp hα).1
    exact ⟨hv ξ hξ.1 α hh, hy ξ hξ.1 α hh⟩
  · intro ξ hξ η hη hlt α hα β hβ
    exact (Finset.le_sup (f := id) hα).trans_lt (hthin ξ hξ.1 η hη.1 hlt β hβ)
  · intro ξ hξ η hη hlt hh
    apply hsep ξ η hlt
    apply hU
    intro α hα
    rw [he' η (hs₂ η hη.1)]
    apply hsub ξ hξ.1 α hα
    by_cases hr : α ∈ R
    · have heq : V ξ α = V η α :=
        (congrFun hξ.2 ⟨α, hr⟩).trans (congrFun hη.2 ⟨α, hr⟩).symm
      rw [heq]
      exact hy η hη.1 α (hRG η (hs₂ η hη.1).1 hr)
    · exact hh α (Finset.mem_sdiff.mpr ⟨hα, hr⟩)


private theorem enum (F : Ω → Finset Ω) {S : Set Ω} {k : ℕ}
    (h : ∀ ξ ∈ S, (F ξ).card = k) :
    ∃ a : Ω → Fin k → Ω, ∀ ξ ∈ S, StrictMono (a ξ) ∧ ∀ α, α ∈ F ξ ↔ ∃ i, a ξ i = α := by
  classical
  refine ⟨fun ξ ↦ if hξ : ξ ∈ S then (F ξ).orderEmbOfFin (h ξ hξ) else fun _ ↦ ⊥, ?_⟩
  intro ξ hξ
  simp only [dite_eq_left hξ]
  refine ⟨(Finset.orderEmbOfFin _ _).strictMono, fun α ↦ ?_⟩
  rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ (h ξ hξ)]
  rfl

private theorem high {S : Set Ω} (hS : ¬BddAbove S) {D : Ω → Finset Ω}
    (h : ∀ ξ ∈ S, ∀ η ∈ S, ξ < η → ∀ α ∈ D ξ, ∀ β ∈ D η, α < β) (γ : Ω) :
    ∃ ξ ∈ S, ∀ α ∈ D ξ, γ < α := by
  by_contra! hh
  choose! g hg hle using hh
  have hi : InjOn g S := by
    intro ξ hξ η hη he
    by_contra hn
    rcases lt_or_gt_of_ne hn with hlt | hlt
    · exact (h ξ hξ η hη hlt _ (hg ξ hξ) _ (hg η hη)).ne he
    · exact (h η hη ξ hξ hlt _ (hg η hη) _ (hg ξ hξ)).ne he.symm
  exact not_bddAbove_iff_not_countable.mp hS
    (MapsTo.countable_of_injOn (fun ξ hξ ↦ hle ξ hξ) hi (OmegaOne.countable_Iic γ))

/-- Hereditary Lindelöfness of the Peng–Wu group follows from the oscillation
progressions and constant differences of columns. -/
theorem hereditary_of_osc (hc : OscHypothesis count) (hd : OffsetHypothesis count) :
    HereditarilyLindelofSpace Space := by
  by_contra h
  obtain ⟨S, D, H, f, V, hS, hH, hV, hthin, hsep⟩ := clean h
  let widths := fun ξ ↦ ((D ξ).card, (H ξ).card)
  obtain ⟨⟨k, p⟩, hw⟩ := exists_not_bddAbove_fiber hS widths
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hw
  have hp : 0 < p := by
    rw [← show (H ξ).card = p from congrArg Prod.snd hξ.2]
    exact Finset.card_pos.mpr (hH ξ hξ.1).1
  obtain ⟨l, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  let S₁ := S ∩ widths ⁻¹' {(k, l + 1)}
  obtain ⟨a, ha⟩ := enum D (S := S₁) (k := k) (fun _ h ↦ congrArg Prod.fst h.2)
  obtain ⟨b, hb⟩ := enum H (S := S₁) (k := l + 1) (fun _ h ↦ congrArg Prod.snd h.2)
  have ma (ξ) (hξ : ξ ∈ S₁) (i) : a ξ i ∈ D ξ := ((ha ξ hξ).2 _).mpr ⟨i, rfl⟩
  have mb (ξ) (hξ : ξ ∈ S₁) (j) : b ξ j ∈ H ξ := ((hb ξ hξ).2 _).mpr ⟨j, rfl⟩
  obtain ⟨n, hn⟩ := exists_not_bddAbove_fiber hw (fun ξ j ↦ f ξ (b ξ j))
  let S₂ := S₁ ∩ (fun ξ j ↦ f ξ (b ξ j)) ⁻¹' {n}
  obtain ⟨U, hu, ht⟩ := exists_not_bddAbove_fiber_of_mapsTo hn
    (f := fun ξ i ↦ V ξ (a ξ i)) (countable_pi fun _ ↦ countable_countableBasis ℝ)
    (fun ξ hξ i ↦ (hV ξ hξ.1.1 _ (ma ξ hξ.1 i)).1)
  let T := S₂ ∩ (fun ξ i ↦ V ξ (a ξ i)) ⁻¹' {U}
  have hhi := high ht (D := D)
    (fun ξ hξ η hη ↦ hthin ξ hξ.1.1.1 η hη.1.1.1)
  have hA (γ) : ∃ u ∈ a '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨a ξ, mem_image_of_mem _ hξ, fun i ↦ hh _ (ma ξ hξ.1.1 i)⟩
  have hB (γ) : ∃ u ∈ b '' T, ∀ i, γ < u i := by
    obtain ⟨ξ, hξ, hh⟩ := hhi γ
    exact ⟨b ξ, mem_image_of_mem _ hξ, fun j ↦
      hh _ ((hH ξ hξ.1.1.1).2.1 (mb ξ hξ.1.1 j))⟩
  obtain ⟨ζ, hζ⟩ := nonempty_of_not_bddAbove ht
  have hn₀ : n 0 ≠ 0 := by
    rw [← congrFun (show (fun j ↦ f ζ (b ζ j)) = n from hζ.1.2) 0]
    exact (hH ζ hζ.1.1.1).2.2 _ (mb ζ hζ.1.1 0)
  have hnU (i) : (U i).Nonempty := by
    rw [← congrFun (show (fun i ↦ V ζ (a ζ i)) = U from hζ.2) i]
    exact ⟨_, (hV ζ hζ.1.1.1 _ (ma ζ hζ.1.1 i)).2⟩
  obtain ⟨_, ⟨ξ, hx, rfl⟩, _, ⟨η, hy, rfl⟩, hlt, hh⟩ :=
    simultaneous hc hd hA hB (forall_mem_image.mpr fun ξ hξ ↦ (ha ξ hξ.1.1).1)
      (forall_mem_image.mpr fun ξ hξ ↦ (hb ξ hξ.1.1).1)
      n hn₀ U (fun i ↦ isOpen_of_mem_countableBasis (hu i)) hnU
  have hxy : ξ < η := by
    have h₀ := (hH η hy.1.1.1).2.1 (mb η hy.1.1 0)
    obtain ⟨i, hi⟩ := ((ha η hy.1.1).2 _).mp h₀
    rcases lt_trichotomy ξ η with h | rfl | h
    · exact h
    · exact ((hlt i).ne hi).elim
    · exact ((hlt i).not_ge (hthin η hy.1.1.1 ξ hx.1.1.1 h _ h₀ _ (ma ξ hx.1.1 i)).le).elim
  apply hsep ξ hx.1.1.1 η hy.1.1.1 hxy
  intro α hα
  obtain ⟨i, rfl⟩ := ((ha ξ hx.1.1).2 _).mp hα
  rw [show V ξ (a ξ i) = U i from congrFun hx.2 i]
  suffices (∑ j, (n j : ℝ) * generator (b η j) (a ξ i)) = evaluate (H η) (f η) (a ξ i) by
    rw [← this]
    exact hh i
  refine Finset.sum_bij (fun j _ ↦ b η j) (fun j _ ↦ mb η hy.1.1 j)
    (fun _ _ _ _ he ↦ (hb η hy.1.1).1.injective he) ?_ ?_
  · intro α hα
    obtain ⟨j, rfl⟩ := ((hb η hy.1.1).2 _).mp hα
    exact ⟨j, Finset.mem_univ _, rfl⟩
  · intro j _
    rw [show f η (b η j) = n j from congrFun hy.1.2 j]

end TopologyByExample.PengWu

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PowerGroups
section _Consolidated_010

/-!
# Group operations on powers and fixed-point-free translations

Products carry coordinatewise operations. For a single translation to be a homeomorphism
one only needs continuous addition, since the inverse is translation by a fixed element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- A compatible group structure induces one on every power. -/
theorem admitsTopologicalGroupStructure_power {ι X : Type*} [TopologicalSpace X]
    (h : AdmitsTopologicalGroupStructure X) : AdmitsTopologicalGroupStructure (ι → X) := by
  obtain ⟨g, hg⟩ := h.out
  exact ⟨⟨inferInstance, inferInstance⟩⟩

/-- Boolean cubes carry the coordinatewise group operation. -/
theorem boolPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → Bool) :=
  admitsTopologicalGroupStructure_power PolishSpaces.bool_admitsTopologicalGroupStructure

/-- Powers of the discrete naturals carry compatible group structures. -/
theorem natPower_admitsTopologicalGroupStructure {ι : Type*} :
    AdmitsTopologicalGroupStructure (ι → ℕ) :=
  admitsTopologicalGroupStructure_power PolishSpaces.nat_admitsTopologicalGroupStructure

/-- The Sorgenfrey line admits a fixed-point-free translation. -/
theorem SorgenfreyLine.not_homeomorphismFixedPointProperty :
    ¬ HomeomorphismFixedPointProperty SorgenfreyLine := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (0 : SorgenfreyLine)
  obtain ⟨x, hx⟩ := h.out (Homeomorph.addLeft a)
  exact ha (add_right_cancel ((show a + x = x from hx).trans (zero_add x).symm))

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.RigidEnvelopeProperties
section _Consolidated_011

/-!
# Local and global obstructions in the rigid envelope

Every neighbourhood of a tree vertex contains an infinite set all of whose
subsets are closed in the envelope. Compact neighbourhoods and countable
tightness are therefore impossible. The closed embedding at the base also
preserves witnesses to failure of coherence.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces.RigidEnvelope

open Space RigidCellLabels

variable {Z : Type}

theorem huge : 2 ^ 𝔠 < #(Space Z) := by
  refine large_index.trans_le (mk_le_of_injective
    (f := fun i ↦ (node (Branch.pt k [i]) : Space Z)) ?_)
  exact fun _ _ h ↦ (List.cons.inj (node.inj h)).1

instance : Uncountable (Space Z) :=
  aleph0_lt_mk_iff.mp (aleph0_lt_continuum.trans ((cantor _).trans huge))

variable [TopologicalSpace Z] [Fact (#Z ≤ 2 ^ 𝔠)]

theorem crowded (x : Tree) : ¬IsOpen ({x} : Set Tree) := Branch.crowded k upper x

theorem dense : DenseRange (node : Tree → Space Z) := by
  rintro (z | x)
  · exact closure_mono (range_comp_subset_range _ _) (marked z)
  · exact subset_closure (mem_range_self x)

theorem notCountablyTight : ¬CountablyTightSpace (Space Z) := by
  intro h
  let x : Tree := Branch.pt k []
  obtain ⟨A, hn, hc, _⟩ := Branch.witness k upper x
  obtain ⟨D, hs, hd, hx⟩ := h.out (node '' A) (node x)
    (image_closure_subset_closure_image treeEmbedding.continuous (mem_image_of_mem _ hc))
  refine (Branch.bound k x).not_ge ((treeLower x ?_ hx).trans (mk_le_aleph0_iff.mpr hd.to_subtype))
  intro hy
  obtain ⟨y, hY, he⟩ := hs hy
  exact hn (node.inj he ▸ hY)

theorem notCoherent [T1Space Z] (hn : ¬CoherentSpace Z) : ¬CoherentSpace (Space Z) := by
  intro h
  apply hn
  refine ⟨fun A B hA _ hB _ ↦ ?_⟩
  have hf := baseEmbedding (Z := Z)
  have hi := h.isCompact_inter _ _
    (hA.image hf.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
    (hB.image hf.continuous) (SmythPowerdomain.isSaturated_of_t1Space _)
  rw [← image_inter hf.injective] at hi
  exact hf.isInducing.isCompact_iff.mpr hi

private theorem discreteInside (V : Set (Space Z)) (hv : IsOpen V)
    (hx : node (Branch.pt k []) ∈ V) :
    ∃ D ⊆ V, D.Infinite ∧ ∀ A ⊆ D, IsClosed A := by
  let x : Tree := Branch.pt k []
  have hi : (node ⁻¹' V).Infinite := fun hf ↦ crowded x
    (isOpen_singleton_of_finite_mem_nhds x ((hv.preimage treeEmbedding.continuous).mem_nhds hx) hf)
  obtain ⟨E, hs, hc, he⟩ := hi.exists_subset_countable_infinite
  refine ⟨node '' E, image_subset_iff.mpr hs, he.image treeEmbedding.injective.injOn, ?_⟩
  intro A ha
  have hs' : node ⁻¹' A ⊆ E := (preimage_mono ha).trans
    (preimage_image_eq _ treeEmbedding.injective).subset
  have hh := closedNodes (Z := Z) (node ⁻¹' A) (hc.mono hs')
  rwa [image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))] at hh

theorem notLimitPointCompact :
    ¬ (∀ s : Set (Space Z), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨D, _, hi, hc⟩ := discreteInside (Z := Z) _ isOpen_univ trivial
  obtain ⟨x, hx⟩ := h D hi
  have ho := (hc (D \ {x}) sdiff_subset).isOpen_compl
  obtain ⟨y, ⟨hy, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _ (ho.mem_nhds (fun hh ↦ hh.2 rfl))
  exact hy ⟨hyD, hne⟩

theorem notCountablyCompact : ¬CountablyCompactSpace (Space Z) := by
  intro h
  refine notLimitPointCompact (Z := Z) fun s hs ↦ ?_
  obtain ⟨x, _, hx⟩ := h.isCountablyCompact_univ.exists_accPt_of_infinite (subset_univ s) hs
  exact ⟨x, hx⟩

theorem notWeak : ¬WeaklyLocallyCompactSpace (Space Z) := by
  intro h
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (node (Branch.pt k []) : Space Z)
  obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hx
  obtain ⟨D, hd, hi, hc⟩ := discreteInside V ho hv
  apply hi
  apply (hk.of_isClosed_subset (hc _ Subset.rfl) (hd.trans hs)).finite
  exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun s hs ↦
    ⟨s, hc s hs, inter_eq_self_of_subset_left hs⟩

theorem notCore : ¬CoreCompactSpace (Space Z) := by
  intro h
  obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen _ isOpen_univ (node (Branch.pt k [])) trivial
  obtain ⟨D, hs, hinf, hc⟩ := discreteInside V ho hx
  let C := {U : Set (Space Z) | IsOpen U ∧ (U ∩ D).Subsingleton}
  have hcov : Set.univ ⊆ ⋃₀ C := by
    intro y _
    refine mem_sUnion.mpr ⟨(D \ {y})ᶜ, ⟨(hc _ sdiff_subset).isOpen_compl, ?_⟩,
      fun hy ↦ hy.2 rfl⟩
    exact subsingleton_of_forall_eq y fun z hz ↦ by_contra fun hn ↦ hz.1 ⟨hz.2, hn⟩
  obtain ⟨F, hf, hfin, hsub⟩ := hw.2 C (fun _ hu ↦ hu.1) hcov
  apply hinf
  apply (hfin.biUnion (t := fun U ↦ U ∩ D) fun U hu ↦ (hf hu).2.finite).subset
  intro z hz
  obtain ⟨U, hu, hzU⟩ := mem_sUnion.mp (hsub (hs hz))
  exact mem_iUnion₂.mpr ⟨U, hu, hzU, hz⟩

/-- The unused letters on the first level give an open partition indexed by the reals. -/
theorem partition :
    ∃ f : Space Z → ℝ, Function.Surjective f ∧ ∀ V, IsOpen (f ⁻¹' V) := by
  let e : ℝ ↪ CellIndex := ⟨fun r ↦ assign Z (.inr r),
    fun _ _ h ↦ Sum.inr.inj ((assign Z).injective h)⟩
  let g : CellIndex → ℝ := Function.extend e id (fun _ ↦ 0)
  let f : Space Z → ℝ
    | base _ => 0
    | node x => (Branch.val k x).getLast?.elim 0 g
  refine ⟨f, fun r ↦ ⟨node (Branch.pt k [e r]), e.injective.extend_apply id (fun _ ↦ 0) r⟩, ?_⟩
  intro V
  refine ⟨?_, ?_, ?_⟩
  · change IsOpen ((fun _ : Z ↦ (0 : ℝ)) ⁻¹' V)
    by_cases h : (0 : ℝ) ∈ V
    · simp [Set.preimage, h]
    · simp [Set.preimage, h]
  · intro x hx
    refine ⟨range e, mk_range_le.trans_lt (mk_real.trans_lt (large x)), ?_⟩
    rintro y (rfl | ⟨i, hi, hiy⟩)
    · exact hx
    have he : f (node y) = f (node x) := by
      obtain ⟨l, hl⟩ := hiy
      change (Branch.val k y).getLast?.elim 0 g = (Branch.val k x).getLast?.elim 0 g
      rw [← hl, List.getLast?_append_cons]
      cases h : Branch.val k x with
      | nil => exact Function.extend_apply' (f := e) id (fun _ ↦ 0) i hi
      | cons j t => rw [← List.singleton_append, List.getLast?_append_of_ne_nil _ (by simp)]
    exact show f (node y) ∈ V from he.symm ▸ (show f (node x) ∈ V from hx)
  · intro z hz
    refine countable_empty.mono ?_
    intro r hr
    have hn : assign Z (.inl (z, r)) ∉ range e := by
      rintro ⟨s, he⟩
      cases (assign Z).injective he
    have he : f (node (mark z r)) = 0 :=
      Function.extend_apply' (f := e) id (fun _ ↦ 0) _ hn
    exact (hr (show f (node (mark z r)) ∈ V from he.symm ▸ (show (0 : ℝ) ∈ V from hz))).elim

theorem notConnected : ¬ PreconnectedSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  obtain ⟨x, hx⟩ := hs 0
  obtain ⟨y, hy⟩ := hs 1
  have hc : IsClopen (f ⁻¹' {0}) := ⟨isOpen_compl_iff.mp (ho {0}ᶜ), ho _⟩
  have h0 : f y = 0 := show y ∈ f ⁻¹' {0} by rw [hc.eq_univ ⟨x, hx⟩]; trivial
  exact one_ne_zero (hy.symm.trans h0)

theorem notPseudo : ¬PseudocompactSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  have hf : Continuous f := continuous_def.mpr fun V _ ↦ ho V
  obtain ⟨a, ha⟩ := (h.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨b, hb⟩ := exists_gt a
  exact hb.not_ge (ha (hs b))

theorem notLindelof : ¬LindelofSpace (Space Z) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  have hc : Set.univ ⊆ ⋃ r : ℝ, f ⁻¹' {r} := fun x _ ↦ mem_iUnion.mpr ⟨f x, rfl⟩
  obtain ⟨D, hd, hcov⟩ := isLindelof_univ.elim_countable_subcover _ (fun r ↦ ho {r}) hc
  apply not_countable_univ (α := ℝ)
  refine hd.mono ?_
  intro r _
  obtain ⟨x, hx⟩ := hs r
  obtain ⟨s, hs, he⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact (show s = r from (show f x = s from he).symm.trans hx) ▸ hs

theorem notCCC :
    ¬(∀ S : Set (Set (Space Z)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro h
  obtain ⟨f, hs, ho⟩ := partition (Z := Z)
  let U := fun r ↦ f ⁻¹' {r}
  have hc : (range U).Countable := by
    apply h
    · rintro _ ⟨r, rfl⟩
      exact ⟨ho _, hs r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hn
      exact disjoint_left.mpr fun x hx hy ↦ hn (congrArg U
        ((show f x = r from hx).symm.trans (show f x = s from hy)))
  have hi : Function.Injective U := by
    intro r s he
    obtain ⟨x, hx⟩ := hs r
    exact hx.symm.trans (show x ∈ U s from he ▸ (show x ∈ U r from hx))
  have hle := mk_le_aleph0_iff.mpr hc.to_subtype
  rw [mk_range_eq U hi, mk_real] at hle
  exact aleph0_lt_continuum.not_ge hle

theorem notRelative : ¬LocallyRelativelyCompactSpace (Space Z) := by
  intro h
  apply notWeak (Z := Z)
  constructor
  intro x
  obtain ⟨K, hx, _, hk⟩ := locallyRelativelyCompactSpace_iff_closed.mp h x
  exact ⟨K, hk, hx⟩

theorem meagre : IsMeagre (Set.univ : Set (Space Z)) := by
  let U := fun n : ℕ ↦ {x : Tree | n ≤ (Branch.val k x).length}
  have ho (n : ℕ) : IsOpen (U n) := by
    intro x hx
    exact ⟨∅, Branch.empty_lt k x, fun _ hy ↦ le_trans hx (Branch.basic_suffix k hy).length_le⟩
  have hd (n : ℕ) : Dense (U n) := by
    induction n with
    | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro V hv hn
      obtain ⟨x, hx, hxu⟩ := ih.inter_open_nonempty V hv hn
      obtain ⟨S, hs, hsub⟩ := hv x hx
      have hs' : S ≠ Set.univ := by
        rintro rfl
        rw [mk_univ] at hs
        exact hs.not_ge (upper _)
      obtain ⟨i, hi⟩ := nonempty_compl.mpr hs'
      exact ⟨Branch.pt k (i :: Branch.val k x), hsub (Or.inr ⟨i, hi, List.suffix_refl _⟩),
        Nat.succ_le_succ hxu⟩
  have hf := treeEmbedding (Z := Z)
  have hres : (⋂ n, node '' U n) ∈ residual (Space Z) :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (hf.isOpenMap _ (ho n)) (dense.dense_image hf.continuous (hd n))
  refine Filter.mem_of_superset hres fun y hy ↦ ?_
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp hy 0
  obtain ⟨z, hz, he⟩ := mem_iInter.mp hy ((Branch.val k x).length + 1)
  have hzx := node.inj he
  subst z
  exact (Nat.not_succ_le_self _ hz).elim

theorem notBaire : ¬BaireSpace (Space Z) :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ (univ_nonempty (α := Space Z)) meagre

/-- Partition the markers of a base point into two uncountable families.
The corresponding unions of subtrees are disjoint open sets with the
base point in both closures. -/
theorem notExtremal (z : Z) : ¬ExtremallyDisconnected (Space Z) := by
  intro h
  obtain ⟨e⟩ : Nonempty ((Bool × ℝ) ↪ ℝ) := by
    apply (Cardinal.le_def _ _).mp
    rw [mk_prod, lift_id, lift_id, mk_bool, mk_real]
    exact (Cardinal.mul_eq_right aleph0_le_continuum
      ((by simp : (2 : Cardinal) ≤ ℵ₀).trans aleph0_le_continuum) (by simp)).le
  let U := fun b : Bool ↦ (node : Tree → Space Z) ''
    (⋃ r : ℝ, Branch.basic k (mark z (e (b, r))) ∅)
  have ho (b : Bool) : IsOpen (U b) := treeEmbedding.isOpenMap _
    (isOpen_iUnion fun _ ↦ Branch.basic_open k _ _ (Branch.empty_lt k _))
  have hd : Disjoint (U false) (U true) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    have he' := node.inj he
    subst y
    obtain ⟨r, hr⟩ := mem_iUnion.mp hx
    obtain ⟨s, hs⟩ := mem_iUnion.mp hy
    have heq := List.suffix_of_suffix_length_le (Branch.basic_suffix k hr)
      (Branch.basic_suffix k hs) le_rfl
    have hmark : mark z (e (false, r)) = mark z (e (true, s)) := heq.eq_of_length rfl
    cases e.injective (mark_inj hmark).2
  have hc (b : Bool) : base z ∈ closure (U b) := by
    apply mem_closure_iff.mpr
    intro V hv hz
    by_contra hn
    have hi : Function.Injective (fun r : ℝ ↦ e (b, r)) :=
      fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    apply not_countable_univ (α := ℝ)
    refine ((hv.2.2 z hz).preimage hi).mono ?_
    intro r _ hr
    exact hn ⟨_, hr, _, mem_iUnion.mpr ⟨r, Branch.mem_basic _ _ _⟩, rfl⟩
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hd (ho false) (ho true)) (hc false) (hc true)

/-- In a T₁ space, an irreducible set meeting an open Hausdorff chart is a singleton.
Its trace in the chart is both dense in the set and closed in the ambient space. -/
theorem singleton_of_chart {X A : Type} [TopologicalSpace X] [T1Space X]
    [TopologicalSpace A] [T2Space A] {f : A → X} (hf : IsOpenEmbedding f)
    {S : Set X} (hs : IsPreirreducible S) {a : A} (ha : f a ∈ S) :
    S = {f a} := by
  have hd := (isPreirreducible_iff_subset_closure_inter_open S).mp hs
    _ hf.isOpen_range ⟨_, ha, mem_range_self a⟩
  refine Subset.antisymm (hd.trans (closure_minimal ?_ isClosed_singleton))
    (singleton_subset_iff.mpr ha)
  rintro _ ⟨hx, b, rfl⟩
  exact congrArg f ((hs.preimage hf).subsingleton hx ha)

/-- A sober T₁ base yields a sober envelope. Irreducible sets missing the open tree
are irreducible in the original space. -/
theorem sober [T1Space Z] [SoberSpace Z] : SoberSpace (Space Z) where
  toT0Space := inferInstance
  sober := by
    intro S hs hc
    by_cases ht : ∃ x : Tree, node x ∈ S
    · obtain ⟨x, hx⟩ := ht
      exact ⟨node x, closure_singleton.trans (singleton_of_chart treeEmbedding hs.2 hx).symm⟩
    have hb : S ⊆ range (base : Z → Space Z) := by
      rintro (z | x) hx
      · exact mem_range_self z
      · exact (ht ⟨x, hx⟩).elim
    have he := baseEmbedding (Z := Z)
    have hi : IsIrreducible (base ⁻¹' S : Set Z) := by
      obtain ⟨x, hx⟩ := hs.1
      obtain ⟨z, rfl⟩ := hb hx
      refine ⟨⟨z, hx⟩, ?_⟩
      rintro U V hu hv ⟨u, hsu, hu'⟩ ⟨v, hsv, hv'⟩
      obtain ⟨A, ha, rfl⟩ := he.isInducing.isOpen_iff.mp hu
      obtain ⟨B, hB, rfl⟩ := he.isInducing.isOpen_iff.mp hv
      obtain ⟨y, hy, h⟩ := hs.2 A B ha hB ⟨base u, hsu, hu'⟩ ⟨base v, hsv, hv'⟩
      obtain ⟨w, rfl⟩ := hb hy
      exact ⟨w, hy, h⟩
    obtain ⟨z, hz⟩ := QuasiSober.sober hi (hc.preimage he.continuous)
    change closure {z} = base ⁻¹' S at hz
    refine ⟨base z, ?_⟩
    change closure {base z} = S
    rw [closure_singleton] at hz ⊢
    simpa only [image_singleton, image_preimage_eq_of_subset hb] using congrArg (Set.image base) hz

end TopologyByExample.Spaces.RigidEnvelope

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.RigidSquare
section _Consolidated_012

/-!
# Homeomorphisms of squares with rigid coordinate structure

Suppose every homeomorphism of a square acts independently on the two coordinates,
possibly followed by a swap. Squaring removes the swap, and interchanging two
diagonal points requires interchanging their values on the base. If the base is
uniquely homogeneous, fixing two distinct points in one vertical line forces a
homeomorphism of the square to be the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- Every homeomorphism is a product of two homeomorphisms, possibly followed
by the interchange of coordinates. -/
@[expose] def RigidSquare (X : Type) [TopologicalSpace X] : Prop :=
  ∀ e : X × X ≃ₜ X × X, ∃ f g : X ≃ₜ X,
    e = f.prodCongr g ∨ e = (f.prodCongr g).trans (Homeomorph.prodComm X X)

namespace RigidSquare

variable {X : Type} [TopologicalSpace X]

/-- A homeomorphism of the square is specified by two base homeomorphisms and one bit. -/
theorem countHomeo (h : RigidSquare X) [Nonempty X] [Countable X]
    [UniquelyHomogeneousSpace X] : CountableHomeomorphismGroup (X × X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have : Countable (X ≃ₜ X) :=
    Function.Injective.countable (f := fun e : X ≃ₜ X ↦ e x) fun f g he ↦
      (UniquelyHomogeneousSpace.out x (g x)).unique he rfl
  let q : Bool × (X ≃ₜ X) × (X ≃ₜ X) → (X × X ≃ₜ X × X)
    | (false, f, g) => f.prodCongr g
    | (true, f, g) => (f.prodCongr g).trans (Homeomorph.prodComm X X)
  have onto : Function.Surjective q := by
    intro e
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨(false, f, g), rfl⟩
    · exact ⟨(true, f, g), rfl⟩
  exact ⟨onto.countable⟩

/-- A square of a homogeneous space is homogeneous. -/
theorem homogeneous (_h : RigidSquare X) [UniquelyHomogeneousSpace X] :
    HomogeneousSpace (X × X) := by
  have : HomogeneousSpace X := uniquelyHomogeneous_homogeneous
  exact PolishSpaces.prod_homogeneous

/-- The square has a single orbit when the base is nonempty and homogeneous. -/
theorem finiteOrbits (h : RigidSquare X) [UniquelyHomogeneousSpace X] :
    FinitelyManyOrbitsSpace (X × X) := by
  have := h.homogeneous
  exact homogeneous_finitelyManyOrbits

/-- The swap fixes the diagonal but is distinct from the identity. -/
theorem notUnique (_h : RigidSquare X) [Nontrivial X] :
    ¬ UniquelyHomogeneousSpace (X × X) := by
  intro hu
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  have he : Homeomorph.prodComm X X = Homeomorph.refl (X × X) :=
    (hu.out (x, x) (x, x)).unique rfl rfl
  exact hxy (congrArg Prod.snd (DFunLike.congr_fun he (x, y)))

/-- An abelian transitive action would be sharply transitive. -/
theorem notAbelian (h : RigidSquare X) [Nontrivial X] [UniquelyHomogeneousSpace X] :
    ¬ AbelianHomeomorphismGroup (X × X) := by
  intro ha
  have := h.homogeneous
  exact h.notUnique homogeneous_abelian_uniquelyHomogeneous

/-- The fixed point property would pass to the base and force it to be a singleton. -/
theorem notHfpp (_h : RigidSquare X) [Nontrivial X] [UniquelyHomogeneousSpace X] :
    ¬ HomeomorphismFixedPointProperty (X × X) := by
  intro hf
  have : HomeomorphismFixedPointProperty X := (prod_hfpp_reflects (X := X) (Y := X)).1
  exact not_subsingleton X uniquelyHomogeneous_hfpp_subsingleton

/-- Squaring removes the coordinate swap. A common multiple of the two resulting
periods then gives a period for the square of the homeomorphism. -/
theorem torsion_iff (h : RigidSquare X) [Nonempty X] :
    TorsionHomeomorphismGroup (X × X) ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro ht
    exact (prod_torsion_reflects (X := X) (Y := X)).1
  intro ht
  constructor
  intro e
  have hs : ∃ f g : X ≃ₜ X, e^[2] = ⇑(f.prodCongr g) := by
    obtain ⟨a, b, rfl | rfl⟩ := h e
    · exact ⟨a.trans a, b.trans b, rfl⟩
    · exact ⟨a.trans b, b.trans a, rfl⟩
  obtain ⟨f, g, he⟩ := hs
  obtain ⟨m, hm, hf⟩ := ht.out f
  obtain ⟨n, hn, hg⟩ := ht.out g
  refine ⟨2 * (m * n), Nat.mul_pos (by decide) (Nat.mul_pos hm hn), ?_⟩
  rw [Function.iterate_mul, he]
  have h₁ : Function.Semiconj Prod.fst (f.prodCongr g) f := fun _ ↦ rfl
  have h₂ : Function.Semiconj Prod.snd (f.prodCongr g) g := fun _ ↦ rfl
  funext p
  apply Prod.ext
  · rw [h₁.iterate_right, Function.iterate_mul, hf, Function.iterate_id]
    rfl
  · rw [h₂.iterate_right, Nat.mul_comm, Function.iterate_mul, hg, Function.iterate_id]
    rfl

/-- An interchange of two diagonal points gives an interchange on the base. -/
theorem bihomogeneous_iff (h : RigidSquare X) :
    BihomogeneousSpace (X × X) ↔ BihomogeneousSpace X := by
  constructor
  · intro hb
    constructor
    intro x y
    obtain ⟨e, hx, hy⟩ := hb.out (x, x) (y, y)
    obtain ⟨f, g, rfl | rfl⟩ := h e
    · exact ⟨f, congrArg Prod.fst hx, congrArg Prod.fst hy⟩
    · exact ⟨f, congrArg Prod.snd hx, congrArg Prod.snd hy⟩
  intro hb
  exact PolishSpaces.prod_bihomogeneous

/-- Two points sharing a coordinate cannot be sent to two differing in both. -/
theorem notStronglyTwo (h : RigidSquare X) [Nontrivial X] :
    ¬ StronglyTwoHomogeneousSpace (X × X) := by
  intro ht
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨e, he, he'⟩ := ht.out (x, x) (x, y) (x, x) (y, y)
    (fun a ↦ hxy (congrArg Prod.snd a)) (fun a ↦ hxy (congrArg Prod.fst a))
  obtain ⟨f, g, rfl | rfl⟩ := h e
  · exact hxy ((congrArg Prod.fst he).symm.trans (congrArg Prod.fst he'))
  · exact hxy ((congrArg Prod.snd he).symm.trans (congrArg Prod.snd he'))

private theorem fixed_line (h : RigidSquare X) [UniquelyHomogeneousSpace X]
    (e : X × X ≃ₜ X × X) {x y z : X} (hyz : y ≠ z)
    (hy : e (x, y) = (x, y)) (hz : e (x, z) = (x, z)) :
    e = Homeomorph.refl _ := by
  obtain ⟨f, g, rfl | rfl⟩ := h e
  · have hf : f = Homeomorph.refl X :=
      (UniquelyHomogeneousSpace.out x x).unique (congrArg Prod.fst hy) rfl
    have hg : g = Homeomorph.refl X :=
      (UniquelyHomogeneousSpace.out y y).unique (congrArg Prod.snd hy) rfl
    rw [hf, hg]
    rfl
  · exact (hyz ((congrArg Prod.snd hy).symm.trans (congrArg Prod.snd hz))).elim

/-- Deleting two points on a vertical line leaves no nonidentity homeomorphism
supported in the complement. Strong local homogeneity would force discreteness. -/
theorem notSlh (h : RigidSquare X) [T1Space X] [UniquelyHomogeneousSpace X]
    (hn : ¬ T2Space X) : ¬ StronglyLocallyHomogeneousSpace (X × X) := by
  intro hs
  apply hn
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp fun _ ↦ hn inferInstance
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    obtain ⟨y, hy⟩ := exists_ne x
    let W := ({(y, x), (y, y)} : Set (X × X))ᶜ
    have ho : IsOpen W := ((Set.finite_singleton _).insert _).isClosed.isOpen_compl
    have hx : (x, x) ∈ W := by simp [W, hy.symm]
    obtain ⟨U, hu, hxu, hsub, move⟩ := hs.out (x, x) W ho hx
    have he : U = {(x, x)} := by
      apply Set.eq_singleton_iff_unique_mem.mpr
      refine ⟨hxu, fun z hz ↦ ?_⟩
      obtain ⟨e, he, hfix⟩ := move z hz (x, x) hxu
      have hr := h.fixed_line e hy.symm
        (hfix (y, x) fun h' ↦ (hsub h') (by simp))
        (hfix (y, y) fun h' ↦ (hsub h') (by simp))
      rw [hr] at he
      exact he
    rw [he] at hu
    have heq : ({x} : Set X) = (fun z : X ↦ (z, x)) ⁻¹' {(x, x)} := by ext z; simp
    rw [heq]
    exact hu.preimage (continuous_id.prodMk continuous_const)
  infer_instance

end RigidSquare

end TopologyByExample.HomeoGroups

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.ScatteredActions
section _Consolidated_013

/-!
# Permuting isolated points

In a T₁ space transpositions of isolated points are homeomorphisms.
An infinite regular scattered space contains an infinite set of isolated
points on which even arbitrary permutations extend by the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

private theorem scattered_dense [ScatteredSpace X] :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨x, hx, V, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  refine ⟨x, hx, isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ (rfl : _ = x)
  exact mem_of_superset (inter_mem hv (hu.mem_nhds hx)) hs

private theorem countable_baire_dense [Countable X] [T1Space X] [BaireSpace X] :
    Dense {x : X | IsOpen ({x} : Set X)} := by
  let I := {x : X // ¬ IsOpen ({x} : Set X)}
  have hd (i : I) : Dense ({i.val}ᶜ : Set X) := by
    apply dense_iff_inter_open.mpr
    intro U hu hn
    by_contra he
    have hs : U ⊆ {i.val} := fun x hx ↦ by_contra fun h ↦ he ⟨x, hx, h⟩
    obtain ⟨x, hx⟩ := hn
    have heq := Subset.antisymm hs (singleton_subset_iff.mpr ((show x = i.val from hs hx) ▸ hx))
    exact i.property (heq ▸ hu)
  refine (dense_iInter_of_isOpen (fun _ : I ↦ isOpen_compl_singleton) hd).mono ?_
  exact fun x hx ↦ by_contra fun h ↦ mem_iInter.mp hx (⟨x, h⟩ : I) rfl

private theorem finite_of_finite_isolated [T1Space X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)})
    (hf : {x : X | IsOpen ({x} : Set X)}.Finite) : Finite X := by
  rw [← finite_univ_iff, ← hd.closure_eq, hf.isClosed.closure_eq]
  exact hf

private theorem swap_isolated [T1Space X] {a b : X} (ha : IsOpen ({a} : Set X))
    (hb : IsOpen ({b} : Set X)) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ y, y ≠ a → y ≠ b → h y = y := by
  classical
  let e := Equiv.swap a b
  have hc : Continuous e := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases h : x ∈ ({a, b} : Set X)
    · have ho : IsOpen ({x} : Set X) := by
        rcases h with rfl | h
        · exact ha
        exact (show x = b from h).symm ▸ hb
      exact mem_of_superset (ho.mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hx)
    have he (y : X) (hy : y ∉ ({a, b} : Set X)) : e y = y :=
      Equiv.swap_apply_of_ne_of_ne (fun h ↦ hy (.inl h)) (fun h ↦ hy (.inr h))
    have hU : x ∈ U := (he x h) ▸ (show e x ∈ U from hx)
    filter_upwards [hu.mem_nhds hU, (isClosed_singleton.union
      isClosed_singleton).isOpen_compl.mem_nhds h] with y hy hy'
    exact show e y ∈ U by rwa [he y hy']
  exact ⟨⟨e, hc, by simpa [e] using hc⟩, Equiv.swap_apply_left _ _,
    fun _ ha hb ↦ Equiv.swap_apply_of_ne_of_ne ha hb⟩

private theorem abelian_dense_finite [T1Space X] [AbelianHomeomorphismGroup X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) : Finite X := by
  apply finite_of_finite_isolated hd
  by_contra hi
  have hi' : {x : X | IsOpen ({x} : Set X)}.Infinite := hi
  obtain ⟨a, ha⟩ := hi'.nonempty
  obtain ⟨b, hb, hba⟩ := (hi'.sdiff (finite_singleton a)).nonempty
  obtain ⟨c, hc, hcab⟩ := (hi'.sdiff ((finite_singleton b).insert a)).nonempty
  have hca : c ≠ a := fun h ↦ hcab (.inl h)
  have hcb : c ≠ b := fun h ↦ hcab (.inr h)
  obtain ⟨f, hf, hf'⟩ := swap_isolated ha hb
  obtain ⟨g, hg, hg'⟩ := swap_isolated ha hc
  have he : g (f a) = f (g a) :=
    congrArg (fun k : X ≃ₜ X ↦ k a) (AbelianHomeomorphismGroup.out f g)
  rw [hf, hg, hg' b hba hcb.symm, hf' c hca hcb] at he
  exact hcb he.symm

private theorem finite_dense_finite [T1Space X] [FiniteHomeomorphismGroup X]
    (hd : Dense {x : X | IsOpen ({x} : Set X)}) : Finite X := by
  apply finite_of_finite_isolated hd
  rcases eq_empty_or_nonempty {x : X | IsOpen ({x} : Set X)} with h | ⟨x, hx⟩
  · rw [h]
    exact finite_empty
  have := FiniteHomeomorphismGroup.out (X := X)
  refine (finite_range fun f : X ≃ₜ X ↦ f x).subset ?_
  intro y hy
  obtain ⟨f, hf, _⟩ := swap_isolated hx hy
  exact ⟨f, hf⟩

/-- A scattered T₁ space with abelian homeomorphism group is finite. -/
theorem scattered_t1_abelian_finite [ScatteredSpace X] [T1Space X] [AbelianHomeomorphismGroup X] :
    Finite X := abelian_dense_finite scattered_dense

/-- A scattered T₁ space with finite homeomorphism group is finite. -/
theorem scattered_t1_finiteHomeo_finite [ScatteredSpace X] [T1Space X]
    [FiniteHomeomorphismGroup X] : Finite X := finite_dense_finite scattered_dense

/-- A countable Baire T₁ space with abelian homeomorphism group is finite. -/
theorem countable_baire_t1_abelian_finite [Countable X] [BaireSpace X] [T1Space X]
    [AbelianHomeomorphismGroup X] : Finite X := abelian_dense_finite countable_baire_dense

/-- A countable Baire T₁ space with finite homeomorphism group is finite. -/
theorem countable_baire_t1_finiteHomeo_finite [Countable X] [BaireSpace X] [T1Space X]
    [FiniteHomeomorphismGroup X] : Finite X := finite_dense_finite countable_baire_dense

private theorem unrestricted [RegularSpace X] [ScatteredSpace X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧
      ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite := by
  let I := {x : X | IsOpen ({x} : Set X)}
  by_cases hex : ∃ D : Set X, D ⊆ I ∧ D.Infinite ∧ IsClosed D
  · obtain ⟨D, hs, hi, hc⟩ := hex
    exact ⟨D, hi, fun _ hx ↦ hs hx, fun _ hx _ _ _ ↦ .inl (hc.isOpen_compl.mem_nhds hx)⟩
  have hn : Iᶜ.Nonempty := by
    by_contra h
    exact hex ⟨univ, fun x _ ↦ by_contra fun hx ↦ h ⟨x, hx⟩, infinite_univ, isClosed_univ⟩
  obtain ⟨p, hp, V, hv, hsub⟩ := ScatteredSpace.exists_isolated hn
  obtain ⟨C, hn, hc, hcv⟩ := exists_mem_nhds_isClosed_subset hv
  have hs : C \ {p} ⊆ I := fun x hx ↦
    by_contra fun h ↦ hx.2 (hsub ⟨hcv hx.1, h⟩)
  have hi : (C \ {p}).Infinite := by
    intro hf
    apply hp
    apply isOpen_iff_mem_nhds.mpr
    intro y hy
    rw [show y = p from hy]
    refine mem_of_superset (inter_mem hn (hf.isClosed.isOpen_compl.mem_nhds
      (show p ∈ (C \ {p})ᶜ by simp))) ?_
    exact fun x hx ↦ by_contra fun h ↦ hx.2 ⟨hx.1, h⟩
  refine ⟨_, hi, fun _ hx ↦ hs hx, fun x hx U hu hxu ↦ ?_⟩
  by_cases h : x ∈ C
  · have he : x = p := by_contra fun h' ↦ hx ⟨h, h'⟩
    subst x
    right
    have hf : (C \ U).Finite := by
      by_contra hinf
      exact hex ⟨_, (show C \ U ⊆ C \ {p} from sdiff_subset_sdiff_right
        (singleton_subset_iff.mpr hxu)).trans hs, hinf, hc.sdiff hu⟩
    exact hf.subset (sdiff_subset_sdiff_left sdiff_subset)
  exact .inl (mem_of_superset (hc.isOpen_compl.mem_nhds h) (compl_subset_compl.mpr sdiff_subset))

private theorem extend_isolated [T1Space X] {D : Set X}
    (ho : ∀ x ∈ D, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite)
    (e : D ≃ₜ D) : ∃ f : X ≃ₜ X, ∀ x : D, f x = (e x).val := by
  classical
  let ext (σ : Equiv.Perm D) := σ.extendDomain (Equiv.refl D)
  have onD (σ : Equiv.Perm D) (x : D) : ext σ x = (σ x).val :=
    σ.extendDomain_apply_image (Equiv.refl D) x
  have offD (σ : Equiv.Perm D) {x : X} (hx : x ∉ D) : ext σ x = x :=
    σ.extendDomain_apply_not_subtype (Equiv.refl D) hx
  have cont (σ : Equiv.Perm D) : Continuous (ext σ) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases hd : x ∈ D
    · exact mem_of_superset ((ho x hd).mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hx)
    have hxu : x ∈ U := offD σ hd ▸ (show ext σ x ∈ U from hx)
    rcases hb x hd U hu hxu with h | h
    · filter_upwards [h, hu.mem_nhds hxu] with y hy hy'
      exact show ext σ y ∈ U by rwa [offD σ hy]
    have hf := h.preimage (ext σ).injective.injOn
    have hm : x ∈ (ext σ ⁻¹' (D \ U))ᶜ := fun h ↦ h.2 hx
    filter_upwards [hf.isClosed.isOpen_compl.mem_nhds hm, hu.mem_nhds hxu] with y hy hy'
    by_cases hdy : y ∈ D
    · have hs : ext σ y ∈ D := (onD σ ⟨y, hdy⟩).symm ▸ (σ ⟨y, hdy⟩).property
      exact by_contra fun h ↦ hy ⟨hs, h⟩
    exact show ext σ y ∈ U by rwa [offD σ hdy]
  exact ⟨⟨ext e.toEquiv, cont _, cont e.symm.toEquiv⟩, onD _⟩

/-- An infinite regular scattered space contains an infinite discrete set of isolated points
whose permutations all extend to homeomorphisms. -/
theorem extend_permutations_of_regular_scattered [RegularSpace X] [ScatteredSpace X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧ DiscreteTopology D ∧
      ∀ e : D ≃ₜ D, ∃ f : X ≃ₜ X, ∀ x : D, f x = (e x).val := by
  obtain ⟨D, hi, ho, hb⟩ := unrestricted (X := X)
  have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  exact ⟨D, hi, ho, isDiscrete_iff_discreteTopology.mp hd, extend_isolated ho hb⟩

/-- In a regular scattered space a countable homeomorphism group forces finiteness. -/
theorem regular_scattered_countableHomeo_finite [RegularSpace X] [ScatteredSpace X]
    [CountableHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨D, hi, _, hd, he⟩ := extend_permutations_of_regular_scattered (X := X)
  choose f hf using he
  have hinj : Function.Injective f := by
    intro e g heg
    ext x
    rw [← hf, heg, hf]
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup D := ⟨hinj.countable⟩
  exact hi (finite_coe_iff.mp discrete_countableHomeo_finite)

/-- In a regular scattered space a torsion homeomorphism group forces finiteness. -/
theorem regular_scattered_torsion_finite [RegularSpace X] [ScatteredSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := not_finite_iff_infinite.mp h
  obtain ⟨D, hi, _, hd, he⟩ := extend_permutations_of_regular_scattered (X := X)
  have : TorsionHomeomorphismGroup D := by
    constructor
    intro e
    obtain ⟨f, hf⟩ := he e
    obtain ⟨n, hn, hn'⟩ := TorsionHomeomorphismGroup.out f
    have hs : Function.Semiconj (Subtype.val : D → X) e f := fun x ↦ (hf x).symm
    exact ⟨n, hn, funext fun x ↦ Subtype.ext ((hs.iterate_right n x).trans (congrFun hn' _))⟩
  exact hi (finite_coe_iff.mp discrete_torsionHomeo_finite)

end TopologyByExample.HomeoGroups

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.ScatteredPSpaceHomeomorphisms
section _Consolidated_014

/-!
# The compact-open topology on homeomorphisms of scattered T₁ P-spaces

Every compact subset of a T₁ P-space is finite. This lets us apply the criterion
for continuity of the group operations on a scattered space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5661

/-- The compact-open topology on the homeomorphism group of a scattered T₁ P-space is a
 group topology. -/
theorem compact_open {X : Type*} [TopologicalSpace X] [T1Space X] [PSpace X] [ScatteredSpace X] :
    CompactOpenHomeoGroup X := by
  apply CompactOpenPermutations.of_scattered
  intro K U hK _ _
  let _ : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let _ : Finite K := PSpace.finite_of_countablyCompactSpace
  exact Or.inl (Set.toFinite K)

end TopologyByExample.OpenProblems.Solutions.TbeOp5661

end

end _Consolidated_014
