/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import Mathlib.Topology.Order.Basic

/-!
# Products with the Sierpiński space

Let `X` be a nontrivial arc connected rigid T₁ space, and give `Prop` the Sierpiński topology,
in which `{True}` is the only nontrivial open set. The product `X × Prop` is
* arc connected: two points with distinct first coordinates are joined by an arc of `X` together
  with a suitable open set of parameters on which the second coordinate is `True`, and the two
  points over a single `a : X` are joined by running out along an arc of `X` with second
  coordinate `True` and back with second coordinate `False`;
* rigid: the closed points are exactly the points `(x, False)`, so every autohomeomorphism
  restricts to an autohomeomorphism of `X`, hence fixes these points, and then it fixes the
  points `(x, True)` because it preserves specialisation;
* not semiregular: a regular open set containing `(x, True)` also contains `(x, False)`, so the
  open set of points with second coordinate `True` contains no regular open neighbourhood of
  `(x, True)`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.SierpinskiProduct

variable {X : Type*} [TopologicalSpace X]

/-- In the Sierpiński space `Prop`, the point `True` specialises to every point. -/
theorem true_specializes (p : Prop) : True ⤳ p := by
  rw [Specializes, nhds_true]
  by_cases hp : p
  · rw [eq_true hp, nhds_true]
  · rw [eq_false hp, nhds_false]
    exact le_top

/-- In `X × Prop`, the point `(x, True)` specialises to `(x, p)`. -/
theorem specializes_true (x : X) (p : Prop) : (x, True) ⤳ (x, p) :=
  specializes_prod.2 ⟨specializes_rfl, true_specializes p⟩

/-- A point of `X × Prop` over a closed point of `X` is closed exactly when its second
coordinate is `False`. -/
theorem isClosed_singleton_iff [T1Space X] (z : X × Prop) :
    IsClosed ({z} : Set (X × Prop)) ↔ ¬z.2 := by
  obtain ⟨x, p⟩ := z
  change _ ↔ ¬p
  constructor
  · intro hz hp
    have hmem : (x, False) ∈ closure ({(x, p)} : Set (X × Prop)) := by
      rw [eq_true hp]
      exact specializes_iff_mem_closure.1 (specializes_true x False)
    rw [hz.closure_eq] at hmem
    have := congrArg Prod.snd hmem
    simp only at this
    exact (this ▸ hp)
  · intro hp
    have hF : IsClosed ({False} : Set Prop) := by
      have : ({False} : Set Prop) = {True}ᶜ := by
        ext q
        simp
      rw [this]
      exact isOpen_singleton_true.isClosed_compl
    have : ({(x, p)} : Set (X × Prop)) = {x} ×ˢ {False} := by
      rw [singleton_prod_singleton, eq_false hp]
    rw [this]
    exact isClosed_singleton.prod hF

/-- The point `(x, False)` of `X × Prop` is closed. -/
theorem isClosed_singleton_false [T1Space X] (x : X) : IsClosed ({(x, False)} : Set (X × Prop)) :=
  (isClosed_singleton_iff (x, False)).2 id

/-- The second coordinate of the image of `(x, False)` under an autohomeomorphism is `False`. -/
theorem snd_apply_false [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) : ¬(h (x, False)).2 := by
  rw [← isClosed_singleton_iff, ← image_singleton, h.isClosed_image]
  exact isClosed_singleton_false x

/-- An autohomeomorphism of `X × Prop` induces a self-map of `X` on the closed points. -/
def baseMap (h : X × Prop ≃ₜ X × Prop) (x : X) : X := (h (x, False)).1

/-- An autohomeomorphism of `X × Prop` maps `(x, False)` to `(baseMap h x, False)`. -/
theorem apply_false [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) :
    h (x, False) = (baseMap h x, False) :=
  Prod.ext rfl (eq_false (snd_apply_false h x))

/-- The base map of the inverse is a right inverse of the base map. -/
theorem baseMap_symm [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) :
    baseMap h (baseMap h.symm x) = x := by
  have h1 := apply_false h.symm x
  have h2 : h (baseMap h.symm x, False) = (x, False) := by
    rw [← h1, Homeomorph.apply_symm_apply]
  exact congrArg Prod.fst ((apply_false h _).symm.trans h2)

/-- The base map of an autohomeomorphism is continuous. -/
theorem continuous_baseMap (h : X × Prop ≃ₜ X × Prop) : Continuous (baseMap h) :=
  continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))

/-- The autohomeomorphism of `X` induced by an autohomeomorphism of `X × Prop`. -/
def baseHomeomorph [T1Space X] (h : X × Prop ≃ₜ X × Prop) : X ≃ₜ X where
  toFun := baseMap h
  invFun := baseMap h.symm
  left_inv x := by
    have := baseMap_symm h.symm x
    rwa [Homeomorph.symm_symm] at this
  right_inv x := baseMap_symm h x
  continuous_toFun := continuous_baseMap h
  continuous_invFun := continuous_baseMap h.symm

/-- If `X` is a rigid T₁ space, then so is `X × Prop`. -/
theorem rigidSpace [T1Space X] [RigidSpace X] : RigidSpace (X × Prop) := by
  refine ⟨fun h ↦ ?_⟩
  have hbase : ∀ x, baseMap h x = x := fun x ↦
    DFunLike.congr_fun (RigidSpace.out (baseHomeomorph h)) x
  have hfalse : ∀ x, h (x, False) = (x, False) := fun x ↦ by rw [apply_false, hbase]
  have htrue : ∀ x, h (x, True) = (x, True) := by
    intro x
    rcases hz : h (x, True) with ⟨y, s⟩
    have hsp := (specializes_true x False).map h.continuous
    rw [hz, hfalse] at hsp
    have hyx : y = x := (specializes_prod.1 hsp).1.eq
    subst hyx
    by_cases hs : s
    · rw [eq_true hs]
    · exfalso
      have : h (y, True) = h (y, False) := by rw [hz, hfalse, eq_false hs]
      have := congrArg Prod.snd (h.injective this)
      simp only at this
      exact this ▸ trivial
  ext z
  · obtain ⟨x, p⟩ := z
    by_cases hp : p
    · rw [eq_true hp, htrue]; rfl
    · rw [eq_false hp, hfalse]; rfl
  · obtain ⟨x, p⟩ := z
    by_cases hp : p
    · rw [eq_true hp, htrue]; rfl
    · rw [eq_false hp, hfalse]; rfl

/-- `X × Prop` is not semiregular when `X` is nonempty. -/
theorem not_semiregularSpace [Nonempty X] : ¬SemiregularSpace (X × Prop) := by
  intro hX
  obtain ⟨x⟩ := ‹Nonempty X›
  have hU : IsOpen {z : X × Prop | z.2} := continuous_Prop.1 continuous_snd
  obtain ⟨R, hR, hxR, hRU⟩ :=
    hX.isTopologicalBasis.exists_subset_of_mem_open (a := (x, True)) trivial hU
  have hR' : interior (closure R) = R := hR
  set V : Set X := {y | (y, True) ∈ R}
  have hRopen : IsOpen R := hR' ▸ isOpen_interior
  have hV : IsOpen V := hRopen.preimage (continuous_id.prodMk continuous_const)
  have hsub : V ×ˢ (univ : Set Prop) ⊆ closure R := by
    rintro ⟨y, p⟩ ⟨hy, -⟩
    exact closure_mono (singleton_subset_iff.2 (show (y, True) ∈ R from hy))
      (specializes_iff_mem_closure.1 (specializes_true y p))
  have hmem : (x, False) ∈ R := by
    rw [← hR']
    exact interior_maximal hsub (hV.prod isOpen_univ) ⟨hxR, mem_univ _⟩
  exact hRU hmem

/-- The tent map `t ↦ 1 - |1 - 2t|` of the unit interval. -/
noncomputable def tent (t : I) : I :=
  ⟨1 - |1 - 2 * (t : ℝ)|, by
    have h0 := t.property.1
    have h1 := t.property.2
    constructor
    · have : |1 - 2 * (t : ℝ)| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
      linarith
    · linarith [abs_nonneg (1 - 2 * (t : ℝ))]⟩

/-- The tent map is continuous. -/
theorem continuous_tent : Continuous tent :=
  Continuous.subtype_mk (continuous_const.sub
    ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).abs)) _

/-- The point `(a, True)` of `X × Prop` is joined to `(a, False)` by an injective path. -/
theorem exists_injective_path_true_false [Nontrivial X] [InjectivelyPathConnectedSpace X] (a : X) :
    ∃ p : Path ((a, True) : X × Prop) (a, False), Function.Injective p := by
  obtain ⟨c, hc⟩ := exists_ne a
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path a c hc.symm
  have hs : Continuous fun t : I ↦ (t : ℝ) < 1 / 2 :=
    continuous_Prop.2 (isOpen_lt continuous_subtypeVal continuous_const)
  refine ⟨{ toFun := fun t ↦ (γ (tent t), (t : ℝ) < 1 / 2)
            continuous_toFun := (γ.continuous.comp continuous_tent).prodMk hs
            source' := ?_
            target' := ?_ }, ?_⟩
  · have : tent 0 = 0 := by ext; simp [tent]
    norm_num [this]
  · have : tent 1 = 0 := by ext; norm_num [tent]
    norm_num [this]
  · intro t u htu
    obtain ⟨h1, h2'⟩ := Prod.mk.inj htu
    have h2 := iff_of_eq h2'
    have h3 := congrArg Subtype.val (hγ h1)
    simp only [tent] at h3
    ext
    by_cases ht : (t : ℝ) < 1 / 2
    · have hu : (u : ℝ) < 1 / 2 := h2.1 ht
      rw [abs_of_pos (by linarith), abs_of_pos (by linarith)] at h3
      linarith
    · have hu : ¬(u : ℝ) < 1 / 2 := fun hu ↦ ht (h2.2 hu)
      rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)] at h3
      linarith

/-- If `X` is a nontrivial injectively path connected space, then so is `X × Prop`. -/
theorem injectivelyPathConnectedSpace [Nontrivial X] [InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (X × Prop) := by
  refine ⟨fun ⟨a, p⟩ ⟨b, q⟩ hne ↦ ?_⟩
  by_cases hab : a = b
  · subst hab
    have hpq : p ≠ q := fun h ↦ hne (by rw [h])
    by_cases hp : p
    · have hq : ¬q := fun hq ↦ hpq (by rw [eq_true hp, eq_true hq])
      rw [eq_true hp, eq_false hq]
      exact exists_injective_path_true_false a
    · have hq : q := by
        by_contra hq
        exact hpq (by rw [eq_false hp, eq_false hq])
      rw [eq_false hp, eq_true hq]
      obtain ⟨γ, hγ⟩ := exists_injective_path_true_false (X := X) a
      refine ⟨γ.symm, fun t u htu ↦ ?_⟩
      rw [Path.symm_apply, Path.symm_apply] at htu
      simpa using congrArg σ (hγ htu)
  · obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    have hs : Continuous fun t : I ↦ (t ≠ 0 ∨ p) ∧ (t ≠ 1 ∨ q) :=
      continuous_Prop.2 ((isOpen_ne.union isOpen_const).inter (isOpen_ne.union isOpen_const))
    refine ⟨{ toFun := fun t ↦ (γ t, (t ≠ 0 ∨ p) ∧ (t ≠ 1 ∨ q))
              continuous_toFun := γ.continuous.prodMk hs
              source' := ?_
              target' := ?_ }, ?_⟩
    · simp
    · simp
    · intro t u htu
      exact hγ (congrArg Prod.fst htu)

end TopologyByExample.SierpinskiProduct
