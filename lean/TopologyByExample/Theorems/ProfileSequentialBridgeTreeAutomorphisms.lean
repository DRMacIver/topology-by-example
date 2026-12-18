/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequentialBridgeTreeLabels
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Autohomeomorphisms of the sequential bridge tree

A permutation of the index set that moves only countably many indices preserves the fixed
uniform ultrafilter. It acts on every binary cube by permuting coordinates, fixing the centre and
sending each principal mark to the mark of the image index, and so induces an autohomeomorphism
of the whole tree that permutes the apexes. Transpositions give a rigidity failure, non-unique
point-transitivity and a non-commutative group, and a permutation with an infinite orbit gives an
autohomeomorphism of infinite order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.SequentialBridgeTree

attribute [local instance] Classical.propDecidable

/-- A permutation of the indices that preserves the fixed ultrafilter. -/
def UltraInv (σ : Equiv.Perm I) : Prop := ∀ A : Set I, σ ⁻¹' A ∈ ultra ↔ A ∈ ultra

/-- Permuting the coordinates of the cube. -/
def cubeMap (σ : Equiv.Perm I) (x : Cube) : Cube := fun A ↦ x (σ ⁻¹' A)

theorem continuous_cubeMap (σ : Equiv.Perm I) : Continuous (cubeMap σ) :=
  continuous_pi fun _ ↦ continuous_apply _

theorem cubeMap_centre {σ : Equiv.Perm I} (h : UltraInv σ) : cubeMap σ centre = centre := by
  funext A
  rw [Bool.eq_iff_iff]
  change centre (σ ⁻¹' A) = true ↔ centre A = true
  rw [centre_eq_true, centre_eq_true, h]

theorem cubeMap_mark (σ : Equiv.Perm I) (i : I) : cubeMap σ (mark i) = mark (σ i) := by
  funext A
  rw [Bool.eq_iff_iff]
  change mark i (σ ⁻¹' A) = true ↔ mark (σ i) A = true
  rw [mark_eq_true, mark_eq_true]
  rfl

theorem bad_cubeMap (σ : Equiv.Perm I) {x : Cube} (h : Bad x) : Bad (cubeMap σ x) := by
  obtain ⟨A, hA⟩ := h
  refine ⟨σ.symm ⁻¹' A, ?_⟩
  have h1 : σ ⁻¹' (σ.symm ⁻¹' A) = A := by ext; simp
  have h2 : σ ⁻¹' (σ.symm ⁻¹' A)ᶜ = Aᶜ := by ext; simp
  change x (σ ⁻¹' (σ.symm ⁻¹' A)) = x (σ ⁻¹' (σ.symm ⁻¹' A)ᶜ)
  rw [h1, h2]
  exact hA

theorem used_cubeMap {σ : Equiv.Perm I} (h : UltraInv σ) {x : Cube} (hx : Used x) :
    Used (cubeMap σ x) := by
  rcases hx with rfl | ⟨i, rfl⟩ | hb
  · exact Or.inl (cubeMap_centre h)
  · exact Or.inr (Or.inl ⟨σ i, cubeMap_mark σ i⟩)
  · exact Or.inr (Or.inr (bad_cubeMap σ hb))

theorem cubeMap_symm_cubeMap (σ : Equiv.Perm I) (x : Cube) :
    cubeMap σ.symm (cubeMap σ x) = x := by
  funext A
  change x (σ ⁻¹' (σ.symm ⁻¹' A)) = x A
  congr 1
  ext; simp

/-- The ultrafilter is preserved by the inverse permutation. -/
theorem UltraInv.symm {σ : Equiv.Perm I} (h : UltraInv σ) : UltraInv σ.symm := by
  intro A
  have hA : σ ⁻¹' (σ.symm ⁻¹' A) = A := by ext; simp
  rw [← h (σ.symm ⁻¹' A), hA]

/-- A permutation fixing a large set of indices preserves the ultrafilter. -/
theorem ultraInv_of_fixed {σ : Equiv.Perm I} (h : {i | σ i = i} ∈ ultra) : UltraInv σ := by
  intro A
  constructor
  · intro hA
    refine mem_of_superset (inter_mem hA h) ?_
    rintro i ⟨hi, hf⟩
    change σ i ∈ A at hi
    rwa [hf] at hi
  · intro hA
    refine mem_of_superset (inter_mem hA h) ?_
    rintro i ⟨hi, hf⟩
    change σ i ∈ A
    rwa [hf]

/-- A permutation moving only countably many indices preserves the ultrafilter. -/
theorem ultraInv_of_countable {σ : Equiv.Perm I} (h : {i | σ i ≠ i}.Countable) : UltraInv σ :=
  ultraInv_of_fixed (mem_ultra_of_countable_compl (by simpa [compl_ofPred] using h))

theorem ultraInv_swap (i j : I) : UltraInv (Equiv.swap i j) := by
  apply ultraInv_of_countable
  refine (Set.toFinite {i, j}).countable.mono ?_
  intro k hk
  by_contra hn
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
  exact hk (Equiv.swap_apply_of_ne_of_ne hn.1 hn.2)

/-- The induced map on the tree. -/
def autoMap (σ : Equiv.Perm I) : SequentialBridgeTree → SequentialBridgeTree
  | apex i => apex (σ i)
  | child w z => child (autoMap σ w) ⟨cubeMap σ z.val, bad_cubeMap σ z.property⟩

theorem autoMap_point {σ : Equiv.Perm I} (h : UltraInv σ) (w : SequentialBridgeTree) {x : Cube}
    (hx : Used x) : autoMap σ (point w x) = point (autoMap σ w) (cubeMap σ x) := by
  rcases hx with rfl | ⟨i, rfl⟩ | hb
  · rw [point_centre, cubeMap_centre h, point_centre]
  · rw [point_mark, cubeMap_mark, point_mark]
    rfl
  · rw [point_bad _ hb, point_bad _ (bad_cubeMap σ hb)]
    rfl

theorem continuous_autoMap {σ : Equiv.Perm I} (h : UltraInv σ) : Continuous (autoMap σ) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr ?_
  intro w x hx hw u hu ht
  have hw' : point (autoMap σ w) (cubeMap σ x) ∈ U := by
    rw [← autoMap_point h w hx]
    exact hw
  have key := isOpen_iff.mp hU (autoMap σ w) (cubeMap σ x) (used_cubeMap h hx) hw'
    (fun n ↦ cubeMap σ (u n)) (fun n ↦ bad_cubeMap σ (hu n))
    (((continuous_cubeMap σ).tendsto x).comp ht)
  refine key.mono fun n hn ↦ ?_
  change autoMap σ (point w (u n)) ∈ U
  rw [autoMap_point h w (Or.inr (Or.inr (hu n)))]
  exact hn

theorem autoMap_symm_autoMap (σ : Equiv.Perm I) (w : SequentialBridgeTree) :
    autoMap σ.symm (autoMap σ w) = w := by
  induction w with
  | apex i => simp [autoMap]
  | child w z ih =>
    simp only [autoMap, ih]
    exact congrArg (child w) (Subtype.ext (cubeMap_symm_cubeMap σ z.val))

/-- The autohomeomorphism of the tree induced by an ultrafilter-preserving permutation of the
indices. -/
def autoHomeo (σ : Equiv.Perm I) (h : UltraInv σ) :
    SequentialBridgeTree ≃ₜ SequentialBridgeTree where
  toFun := autoMap σ
  invFun := autoMap σ.symm
  left_inv := autoMap_symm_autoMap σ
  right_inv := by
    intro w
    simpa using autoMap_symm_autoMap σ.symm w
  continuous_toFun := continuous_autoMap h
  continuous_invFun := continuous_autoMap h.symm

@[simp] theorem autoHomeo_apex {σ : Equiv.Perm I} (h : UltraInv σ) (i : I) :
    autoHomeo σ h (apex i) = apex (σ i) := rfl

/-- Every permutation of the indices moving only countably many of them is induced by an
autohomeomorphism of the tree permuting the apexes accordingly. -/
theorem exists_homeo_apex {σ : Equiv.Perm I} (h : {i | σ i ≠ i}.Countable) :
    ∃ g : SequentialBridgeTree ≃ₜ SequentialBridgeTree, ∀ i, g (apex i) = apex (σ i) :=
  ⟨autoHomeo σ (ultraInv_of_countable h), fun _ ↦ rfl⟩

/-- Indices `(a, 0)`, `(a, 1)`, `(a, 2)` for a fixed countable ordinal `a`. -/
def idx (n : ℕ) : I :=
  ((ultra.nonempty_of_mem (univ_mem : (univ : Set I) ∈ ultra)).some.fst, n)

theorem idx_injective : Function.Injective idx := fun _ _ h ↦ congrArg Prod.snd h

theorem not_rigidSpace : ¬RigidSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  have := congrArg (fun f : SequentialBridgeTree ≃ₜ SequentialBridgeTree ↦ f (apex (idx 0)))
    (h (autoHomeo _ (ultraInv_swap (idx 0) (idx 1))))
  simp only [autoHomeo_apex, Equiv.swap_apply_left, Homeomorph.refl_apply, id] at this
  exact idx_injective.ne (by norm_num : (1 : ℕ) ≠ 0) (apex_injective this)

theorem not_uniquelyHomogeneousSpace : ¬UniquelyHomogeneousSpace SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨g, -, hg⟩ := h (apex (idx 2)) (apex (idx 2))
  have h1 : autoHomeo _ (ultraInv_swap (idx 0) (idx 1)) = g := by
    apply hg
    rw [autoHomeo_apex, Equiv.swap_apply_of_ne_of_ne
      (idx_injective.ne (by norm_num)) (idx_injective.ne (by norm_num))]
  have h2 : Homeomorph.refl SequentialBridgeTree = g := hg _ rfl
  have := congrArg (fun f : SequentialBridgeTree ≃ₜ SequentialBridgeTree ↦ f (apex (idx 0)))
    (h1.trans h2.symm)
  simp only [autoHomeo_apex, Equiv.swap_apply_left, Homeomorph.refl_apply, id] at this
  exact idx_injective.ne (by norm_num : (1 : ℕ) ≠ 0) (apex_injective this)

theorem not_abelianHomeomorphismGroup :
    ¬AbelianHomeomorphismGroup SequentialBridgeTree := by
  rintro ⟨h⟩
  have := congrArg (fun f : SequentialBridgeTree ≃ₜ SequentialBridgeTree ↦ f (apex (idx 0)))
    (h (autoHomeo _ (ultraInv_swap (idx 0) (idx 1))) (autoHomeo _ (ultraInv_swap (idx 1) (idx 2))))
  simp only [Homeomorph.trans_apply, autoHomeo_apex, Equiv.swap_apply_left,
    Equiv.swap_apply_of_ne_of_ne (idx_injective.ne (by norm_num : 0 ≠ 1))
      (idx_injective.ne (by norm_num : 0 ≠ 2))] at this
  exact idx_injective.ne (by norm_num : (2 : ℕ) ≠ 1) (apex_injective this)

theorem not_countableHomeomorphismGroup :
    ¬CountableHomeomorphismGroup SequentialBridgeTree := by
  rintro ⟨h⟩
  let f (j : I) : SequentialBridgeTree ≃ₜ SequentialBridgeTree :=
    autoHomeo _ (ultraInv_swap (idx 0) j)
  have hf : Function.Injective f := by
    intro j j' e
    have := congrArg (fun g : SequentialBridgeTree ≃ₜ SequentialBridgeTree ↦ g (apex (idx 0))) e
    simpa [f] using this
  have : Countable I := hf.countable
  exact notMem_ultra_of_countable Set.countable_univ univ_mem

theorem not_finiteHomeomorphismGroup :
    ¬FiniteHomeomorphismGroup SequentialBridgeTree := by
  rintro ⟨h⟩
  exact not_countableHomeomorphismGroup ⟨Finite.to_countable⟩

/-! ### An autohomeomorphism of infinite order -/

/-- A bijection of the integers into the indices. -/
def zidx (n : ℤ) : I := ((idx 0).fst, Equiv.intEquivNat n)

theorem zidx_injective : Function.Injective zidx := by
  intro m n h
  exact Equiv.intEquivNat.injective (congrArg Prod.snd h)

/-- A permutation of the indices shifting an embedded copy of `ℤ`. -/
def shiftPerm : Equiv.Perm I := by
  classical
  exact (Equiv.addRight (1 : ℤ)).extendDomain (Equiv.ofInjective zidx zidx_injective)

theorem shiftPerm_zidx (n : ℤ) : shiftPerm (zidx n) = zidx (n + 1) := by
  have := Equiv.Perm.extendDomain_apply_image (Equiv.addRight (1 : ℤ))
    (Equiv.ofInjective zidx zidx_injective) n
  simpa [shiftPerm] using this

theorem shiftPerm_of_notMem {i : I} (hi : i ∉ range zidx) : shiftPerm i = i := by
  classical
  exact Equiv.Perm.extendDomain_apply_not_subtype _ _ hi

theorem ultraInv_shiftPerm : UltraInv shiftPerm := by
  apply ultraInv_of_countable
  refine (countable_range zidx).mono fun i hi ↦ ?_
  by_contra hn
  exact hi (shiftPerm_of_notMem hn)

theorem shiftPerm_iterate (m : ℕ) : shiftPerm^[m] (zidx 0) = zidx m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih, shiftPerm_zidx]
    simp

theorem autoHomeo_iterate {σ : Equiv.Perm I} (h : UltraInv σ) (m : ℕ) (i : I) :
    (autoHomeo σ h)^[m] (apex i) = apex (σ^[m] i) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

theorem not_torsionHomeomorphismGroup :
    ¬TorsionHomeomorphismGroup SequentialBridgeTree := by
  rintro ⟨h⟩
  obtain ⟨n, hn, he⟩ := h (autoHomeo _ ultraInv_shiftPerm)
  have := congrFun he (apex (zidx 0))
  change (autoHomeo _ ultraInv_shiftPerm)^[n] (apex (zidx 0)) = apex (zidx 0) at this
  rw [autoHomeo_iterate, shiftPerm_iterate] at this
  have := zidx_injective (apex_injective this)
  omega

end TopologyByExample.SequentialBridgeTree

end
