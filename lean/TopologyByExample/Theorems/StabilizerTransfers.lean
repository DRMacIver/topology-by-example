/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsSplit
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.PrivatePaths
public import TopologyByExample.Theorems.ProjectionGroupSizes
import all TopologyByExample.Theorems.CountableActionsSplit

/-!
# Point stabilizers of sums, products and private extensions

A point has a nontrivial stabilizer if some homeomorphism other than the identity fixes it.
We determine when all stabilizers of a sum or product are nontrivial, under hypotheses that
make homeomorphisms respect the summands or the factors. In a private extension the two leaves
over a point can always be exchanged. We also show that a private extension of a connected
`T₁` space has a cut point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace HomeoGroups

/-! ### Sums -/

/-- If every point of a nonempty summand has a nontrivial stabilizer, so does every point of
the sum. -/
theorem sum_stabilizer_left [Nonempty X]
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∀ z : X ⊕ Y, ∃ e : X ⊕ Y ≃ₜ X ⊕ Y, e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y) := by
  have hn {e : X ≃ₜ X} (he : e ≠ Homeomorph.refl X) :
      sumMapLeft (Y := Y) e ≠ Homeomorph.refl (X ⊕ Y) := fun h ↦
    he (Homeomorph.ext fun x ↦ Sum.inl_injective
      ((sumMapLeft_inl (Y := Y) e x).symm.trans (DFunLike.congr_fun h (Sum.inl x))))
  rintro (x | y)
  · obtain ⟨e, hx, he⟩ := h x
    exact ⟨sumMapLeft e, by rw [sumMapLeft_inl, hx], hn he⟩
  · obtain ⟨e, -, he⟩ := h (Classical.arbitrary X)
    exact ⟨sumMapLeft e, sumMapLeft_inr e y, hn he⟩

/-- If neither summand is rigid then every point of the sum has a nontrivial stabilizer. -/
theorem sum_stabilizer_of_not_rigid (hX : ¬ RigidSpace X) (hY : ¬ RigidSpace Y) :
    ∀ z : X ⊕ Y, ∃ e : X ⊕ Y ≃ₜ X ⊕ Y, e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y) := by
  have hX : ∃ e : X ≃ₜ X, e ≠ Homeomorph.refl X := by
    by_contra! h
    exact hX ⟨h⟩
  have hY : ∃ e : Y ≃ₜ Y, e ≠ Homeomorph.refl Y := by
    by_contra! h
    exact hY ⟨h⟩
  rintro (x | y)
  · obtain ⟨e, he⟩ := hY
    refine ⟨sumMapRight e, sumMapRight_inl e x, fun h ↦ he (Homeomorph.ext fun y ↦ ?_)⟩
    exact Sum.inr_injective
      ((sumMapRight_inr (X := X) e y).symm.trans (DFunLike.congr_fun h (Sum.inr y)))
  · obtain ⟨e, he⟩ := hX
    refine ⟨sumMapLeft e, sumMapLeft_inr e y, fun h ↦ he (Homeomorph.ext fun x ↦ ?_)⟩
    exact Sum.inl_injective
      ((sumMapLeft_inl (Y := Y) e x).symm.trans (DFunLike.congr_fun h (Sum.inl x)))

/-- A homeomorphism fixing a point of a connected summand preserves that summand, so if the other
summand is rigid then nontrivial stabilizers in the sum restrict to the connected summand. -/
theorem stabilizer_of_sum [PreconnectedSpace X] [RigidSpace Y]
    (h : ∀ z : X ⊕ Y, ∃ e : X ⊕ Y ≃ₜ X ⊕ Y, e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y)) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  intro x
  obtain ⟨e, hx, he⟩ := h (Sum.inl x)
  have hsub (k : X ⊕ Y ≃ₜ X ⊕ Y) (hk : k (Sum.inl x) = Sum.inl x) (a : X) :
      k (Sum.inl a) ∈ range Sum.inl :=
    ((isPreconnected_range (continuous_inl (X := X) (Y := Y))).image k
      k.continuous.continuousOn).subset_isClopen ⟨isClosed_range_inl, isOpen_range_inl⟩
      ⟨_, ⟨_, ⟨x, rfl⟩, hk⟩, x, rfl⟩ (mem_image_of_mem _ ⟨a, rfl⟩)
  obtain ⟨f, g, rfl⟩ := IndependentProjection.exists_sumCongr_of_preserves e fun z ↦ by
    constructor
    · rintro ⟨a, ha⟩
      rw [← e.symm_apply_apply z, ← ha]
      exact hsub e.symm (e.symm_apply_eq.mpr hx.symm) a
    · rintro ⟨a, rfl⟩
      exact hsub e hx a
  refine ⟨f, Sum.inl_injective hx, fun hf ↦ he ?_⟩
  rw [hf, RigidSpace.out g]
  ext z
  cases z <;> rfl

private theorem stabilizer_map (i : X ≃ₜ Y)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y := by
  intro y
  obtain ⟨e, hy, he⟩ := h (i.symm y)
  refine ⟨(i.symm.trans e).trans i, ?_, fun hr ↦ he (Homeomorph.ext fun x ↦ i.injective ?_)⟩
  · change i (e (i.symm y)) = y
    rw [hy, i.apply_symm_apply]
  · have hx : i (e (i.symm (i x))) = i x := DFunLike.congr_fun hr (i x)
    rwa [i.symm_apply_apply] at hx

/-- If every point of a nonempty summand has a nontrivial stabilizer, so does every point of
the sum. -/
theorem sum_stabilizer_right [Nonempty Y]
    (h : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) :
    ∀ z : X ⊕ Y, ∃ e : X ⊕ Y ≃ₜ X ⊕ Y, e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y) :=
  stabilizer_map (Homeomorph.sumComm Y X) (sum_stabilizer_left h)

/-- If the first summand is rigid then nontrivial stabilizers in the sum restrict to a connected
second summand. -/
theorem stabilizer_of_sum_right [RigidSpace X] [PreconnectedSpace Y]
    (h : ∀ z : X ⊕ Y, ∃ e : X ⊕ Y ≃ₜ X ⊕ Y, e z = z ∧ e ≠ Homeomorph.refl (X ⊕ Y)) :
    ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y :=
  stabilizer_of_sum (stabilizer_map (Homeomorph.sumComm X Y) h)

/-! ### Products -/

/-- Nontrivial stabilizers in one factor give nontrivial stabilizers in the product. -/
theorem prod_stabilizer_left (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    ∀ z : X × Y, ∃ e : X × Y ≃ₜ X × Y, e z = z ∧ e ≠ Homeomorph.refl (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨e, hx, he⟩ := h x
  refine ⟨e.prodCongr (Homeomorph.refl Y), Prod.ext hx rfl, fun h ↦
    he (Homeomorph.ext fun x ↦ ?_)⟩
  exact congrArg Prod.fst (DFunLike.congr_fun h (x, y))

/-- Nontrivial stabilizers in one factor give nontrivial stabilizers in the product. -/
theorem prod_stabilizer_right (h : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) :
    ∀ z : X × Y, ∃ e : X × Y ≃ₜ X × Y, e z = z ∧ e ≠ Homeomorph.refl (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨e, hy, he⟩ := h y
  refine ⟨(Homeomorph.refl X).prodCongr e, Prod.ext rfl hy, fun h ↦
    he (Homeomorph.ext fun y ↦ ?_)⟩
  exact congrArg Prod.snd (DFunLike.congr_fun h (x, y))

/-- For a connected `T₀` Alexandrov factor and a connected `T₁` factor, a pair of points with
trivial stabilizers has a trivial stabilizer in the product. -/
theorem stabilizer_of_prod [Nonempty X] [Nonempty Y] [PreconnectedSpace X] [T0Space X]
    [AlexandrovDiscrete X] [T1Space Y] [PreconnectedSpace Y]
    (h : ∀ z : X × Y, ∃ e : X × Y ≃ₜ X × Y, e z = z ∧ e ≠ Homeomorph.refl (X × Y)) :
    (∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) ∨
      ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y := by
  by_contra! hn
  obtain ⟨⟨x, hx⟩, y, hy⟩ := hn
  obtain ⟨e, he, hne⟩ := h (x, y)
  obtain ⟨f, g, rfl⟩ := SplitProduct.alexandrov_splits e
  rw [hx f (congrArg Prod.fst he), hy g (congrArg Prod.snd he)] at hne
  exact hne rfl

end HomeoGroups

namespace PrivateExtension

/-- Exchange the two leaves over one point. -/
private def swap [DecidableEq X] (a : X) : PrivateExtension X → PrivateExtension X
  | base x => base x
  | leaf x i => leaf x (if x = a then !i else i)

omit [TopologicalSpace X] in
private theorem swap_swap [DecidableEq X] (a : X) (z : PrivateExtension X) :
    swap a (swap a z) = z := by
  rcases z with _ | ⟨x, i⟩
  · rfl
  by_cases h : x = a <;> simp [swap, h]

private theorem continuous_swap [DecidableEq X] (a : X) : Continuous (swap a) :=
  continuous_def.mpr fun _ ho ↦ ⟨ho.1, fun x hx _ ↦ ho.2 x hx _⟩

/-- In a private extension of a space with two points every stabilizer is nontrivial. -/
theorem stabilizer [Nontrivial X] :
    ∀ z : PrivateExtension X, ∃ e : PrivateExtension X ≃ₜ PrivateExtension X,
      e z = z ∧ e ≠ Homeomorph.refl (PrivateExtension X) := by
  classical
  intro z
  obtain ⟨a, ha⟩ := exists_ne (proj z)
  let e : PrivateExtension X ≃ₜ PrivateExtension X :=
    { toFun := swap a
      invFun := swap a
      left_inv := swap_swap a
      right_inv := swap_swap a
      continuous_toFun := continuous_swap a
      continuous_invFun := continuous_swap a }
  refine ⟨e, ?_, fun h ↦ ?_⟩
  · rcases z with _ | ⟨x, i⟩
    · rfl
    · change leaf x (if x = a then !i else i) = leaf x i
      rw [ite_eq_right (Ne.symm ha : x ≠ a)]
  · have h : leaf a (if a = a then !true else true) = leaf a true :=
      DFunLike.congr_fun h (leaf a true)
    simp at h

/-- Removing a point of the base isolates its leaves, so the private extension of a nonempty
connected `T₁` space has a cut point. -/
theorem hasCutPoint [Nonempty X] [PreconnectedSpace X] [T1Space X] :
    HasCutPoint (PrivateExtension X) where
  toPreconnectedSpace := connected_iff.mpr inferInstance
  exists_point := by
    obtain ⟨x⟩ := ‹Nonempty X›
    refine ⟨base x, fun h ↦ ?_⟩
    have ho : IsOpen {z : PrivateExtension X | z ≠ base x ∧ z ≠ leaf x true} := by
      refine ⟨?_, fun y hy i ↦ ⟨nofun, fun he ↦ hy.1 (by cases he; rfl)⟩⟩
      convert (isOpen_compl_singleton : IsOpen ({x}ᶜ : Set X)) using 1
      ext y
      simp
    obtain ⟨z, -, hz, hz'⟩ := h _ _ (open_leaf x true) ho
      (fun z hz ↦ (em (z = leaf x true)).imp_right fun hn ↦ ⟨hz, hn⟩)
      ⟨leaf x true, nofun, rfl⟩ ⟨leaf x false, nofun, nofun, by simp⟩
    exact hz'.2 hz

end PrivateExtension

end TopologyByExample
