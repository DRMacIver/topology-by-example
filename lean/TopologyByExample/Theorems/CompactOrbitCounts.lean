/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Operators.DuplicateTransfers

/-!
# Finite orbit counts from isolated points and lifted actions

If only finitely many points are nonisolated, the specializations of each
isolated point to those exceptional points give a finite classification
sufficient for moving one isolated point to another. We also lift actions
to Alexandroff duplicates and one-point compactifications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace HomeoGroups

private theorem move_of_same_trace (N : Set X)
    (ho : ∀ x ∉ N, IsOpen ({x} : Set X)) {x y : X} (hx : x ∉ N) (hy : y ∉ N)
    (he : ∀ z ∈ N, x ⤳ z ↔ y ⤳ z) : ∃ e : X ≃ₜ X, e x = y := by
  classical
  have hc : Continuous (Equiv.swap x y : X → X) := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z ∈ N
    · have hfix : Equiv.swap x y z = z :=
        Equiv.swap_apply_of_ne_of_ne (by rintro rfl; contradiction) (by rintro rfl; contradiction)
      rw [ContinuousAt, hfix]
      apply tendsto_nhds.mpr
      intro U hu hzU
      by_cases ht : x ⤳ z
      · filter_upwards [hu.mem_nhds hzU] with w hw
        change Equiv.swap x y w ∈ U
        by_cases hwx : w = x
        · rw [hwx, Equiv.swap_apply_left]
          exact ((he z hz).mp ht).mem_open hu hzU
        by_cases hwy : w = y
        · rw [hwy, Equiv.swap_apply_right]
          exact ht.mem_open hu hzU
        rwa [Equiv.swap_apply_of_ne_of_ne hwx hwy]
      have hn : ¬ y ⤳ z := mt (he z hz).mpr ht
      obtain ⟨V,hv,hzv,hxv⟩ := not_specializes_iff_exists_open.mp ht
      obtain ⟨W,hw,hzw,hyw⟩ := not_specializes_iff_exists_open.mp hn
      filter_upwards [hu.mem_nhds hzU, hv.mem_nhds hzv, hw.mem_nhds hzw] with a ha av aw
      change Equiv.swap x y a ∈ U
      rwa [Equiv.swap_apply_of_ne_of_ne (show a ≠ x from fun h ↦ hxv (h ▸ av))
        (show a ≠ y from fun h ↦ hyw (h ▸ aw))]
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (ho z hz), tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  exact ⟨⟨Equiv.swap x y, hc, by simpa [Equiv.symm_swap] using hc⟩, Equiv.swap_apply_left _ _⟩

/-- Finitely many exceptional points suffice, without a separation assumption. -/
theorem finite_orbits_of_finite_exceptions (N : Set X) (hn : N.Finite)
    (ho : ∀ x ∉ N, IsOpen ({x} : Set X)) : FinitelyManyOrbitsSpace X := by
  classical
  have : Finite N := hn.to_subtype
  let code : X → N ⊕ Set N := fun x ↦
    if h : x ∈ N then .inl ⟨x,h⟩ else .inr {z | x ⤳ z.val}
  have same {x y : X} (h : code x = code y) : ∃ e : X ≃ₜ X, e x = y := by
    unfold code at h
    split_ifs at h with hx hy hy
    · exact ⟨Homeomorph.refl _, congrArg Subtype.val (Sum.inl.inj h)⟩
    · exact move_of_same_trace N ho hx hy fun z hz ↦
        Set.ext_iff.mp (Sum.inr.inj h) ⟨z,hz⟩
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ code q.out) ?_⟩
  intro q r h
  have he : Quotient.mk (homeoOrbitSetoid X) q.out = Quotient.mk _ r.out :=
    Quotient.sound (same h)
  simpa using he

/-- In an almost discrete space the isolated points fall into at most two orbits. -/
theorem finite_orbits_of_almostDiscrete [AlmostDiscreteSpace X] : FinitelyManyOrbitsSpace X := by
  obtain ⟨p,_,ho⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  exact finite_orbits_of_finite_exceptions {p} (finite_singleton p) ho

end HomeoGroups

namespace OnePointActions

/-- The new point can be added to a finite set of orbit representatives. -/
theorem finiteOrbits [FinitelyManyOrbitsSpace X] : FinitelyManyOrbitsSpace (OnePoint X) := by
  obtain ⟨S,hs,he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨insert OnePoint.infty (OnePoint.some '' S), (hs.image _).insert _, ?_⟩
  intro x
  induction x using OnePoint.rec with
  | infty => exact ⟨_,mem_insert _ _,Homeomorph.refl _,rfl⟩
  | coe x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_,mem_insert_of_mem _ (mem_image_of_mem _ h),e.onePointCongr,rfl⟩

theorem almostDiscrete (h : DiscreteTopology X) (hi : ¬ Finite X) :
    AlmostDiscreteSpace (OnePoint X) := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  exact FortSpaces.almostDiscreteSpace

end OnePointActions

namespace AlexandroffDuplicate

private def liftEquiv (e : X ≃ₜ X) : Equiv (AlexandroffDuplicate X) (AlexandroffDuplicate X) :=
  Equiv.prodCongr e.toEquiv (Equiv.refl Bool)

private theorem continuous_lift (e : X ≃ₜ X) : Continuous (liftEquiv e) := by
  have he (y : X) : liftEquiv e ⁻¹' {outer y} = {outer (e.symm y)} := by
    ext z
    exact (liftEquiv e).eq_symm_apply.symm
  refine continuous_generateFrom_iff.mpr ?_
  rintro s ((⟨U,hU,rfl⟩ | ⟨y,rfl⟩) | ⟨y,rfl⟩)
  · exact isOpen_fst_preimage (hU.preimage e.continuous)
  · change IsOpen (liftEquiv e ⁻¹' {outer y})
    rw [he]
    exact isOpen_singleton_outer _
  · change IsOpen (liftEquiv e ⁻¹' {outer y}ᶜ)
    rw [preimage_compl, he]
    exact isOpen_compl_singleton_outer _

/-- Apply a base homeomorphism on both layers. -/
def liftHomeo (e : X ≃ₜ X) : AlexandroffDuplicate X ≃ₜ AlexandroffDuplicate X :=
  ⟨liftEquiv e, continuous_lift e, continuous_lift e.symm⟩

theorem finiteOrbits [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (AlexandroffDuplicate X) := by
  obtain ⟨S,hs,he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨inner '' S ∪ outer '' S, (hs.image _).union (hs.image _), ?_⟩
  intro p
  induction p using induction with
  | inner x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_, .inl (mem_image_of_mem _ h), liftHomeo e, rfl⟩
  | outer x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_, .inr (mem_image_of_mem _ h), liftHomeo e, rfl⟩

theorem reflectHFPP (h : HomeomorphismFixedPointProperty (AlexandroffDuplicate X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨z,hz⟩ := h.out (liftHomeo e)
  exact ⟨fst z, congrArg fst hz⟩

theorem discrete_of_openOrbits (ht : T1Space X)
    (h : OpenOrbitsSpace (AlexandroffDuplicate X)) : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨W,hw,hs⟩ := mem_nhds_inner_iff.mp
    ((h.out (inner x)).mem_nhds ⟨Homeomorph.refl _,rfl⟩)
  by_cases hx : ∃ y ∈ W, y ≠ x
  · obtain ⟨y,hy,hne⟩ := hx
    obtain ⟨e,he⟩ := hs (outer y) hy (mt outer_inj.mp hne)
    have hi := (isOpen_singleton_outer y).preimage (e.continuous.comp continuous_inner)
    have heq : (e ∘ inner) ⁻¹' {outer y} = {x} := by
      ext t
      simp [← he]
    rwa [heq] at hi
  push Not at hx
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ (show y = x from hy).symm ▸
    mem_of_superset hw (fun _ ha ↦ hx _ ha)

end AlexandroffDuplicate

namespace HomeoGroups

/-- Extending all homeomorphisms along an injection detects constraints
on the original action. -/
structure ExtendsAction (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The injection of points. -/
  i : X → Y
  /-- Injectivity. -/
  inj : Function.Injective i
  /-- A choice of extension. -/
  lift : (X ≃ₜ X) → (Y ≃ₜ Y)
  /-- The extension agrees with the original on the image. -/
  comm : ∀ f : X ≃ₜ X, Function.Semiconj i f (lift f)

namespace ExtendsAction

variable {Y : Type*} [TopologicalSpace Y] (a : ExtendsAction X Y)
include a

theorem injective : Function.Injective a.lift := by
  intro f g h
  ext x
  exact a.inj (((a.comm f) x).trans (h.symm ▸ ((a.comm g) x).symm))

theorem rigid (h : RigidSpace Y) : RigidSpace X := by
  refine ⟨fun f ↦ ?_⟩
  ext x
  exact a.inj (((a.comm f) x).trans (congrArg (fun e : Y ≃ₜ Y ↦ e (a.i x)) (h.out _)))

theorem finiteGroup (h : FiniteHomeomorphismGroup Y) : FiniteHomeomorphismGroup X :=
  have := h.out
  ⟨Finite.of_injective _ a.injective⟩

theorem countableGroup (h : CountableHomeomorphismGroup Y) : CountableHomeomorphismGroup X :=
  have := h.out
  ⟨a.injective.countable⟩

theorem abelian (h : AbelianHomeomorphismGroup Y) : AbelianHomeomorphismGroup X := by
  refine ⟨fun f g ↦ ?_⟩
  ext x
  apply a.inj
  change a.i (g (f x)) = a.i (f (g x))
  rw [a.comm g, a.comm f, a.comm f, a.comm g]
  exact congrArg (fun e : Y ≃ₜ Y ↦ e (a.i x)) (h.out (a.lift f) (a.lift g))

theorem torsion (h : TorsionHomeomorphismGroup Y) : TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨n,hn,he⟩ := h.out (a.lift f)
  exact ⟨n,hn,funext fun x ↦ a.inj (((a.comm f).iterate_right n x).trans (congrFun he (a.i x)))⟩

end ExtendsAction

/-- Lifting an action by fixing infinity. -/
def onePointExtension (X : Type*) [TopologicalSpace X] : ExtendsAction X (OnePoint X) :=
  ⟨OnePoint.some,OnePoint.coe_injective,Homeomorph.onePointCongr,fun _ _ ↦ rfl⟩

/-- Lifting an action to the two layers of an Alexandroff duplicate. -/
def duplicateExtension (X : Type*) [TopologicalSpace X] :
    ExtendsAction X (AlexandroffDuplicate X) :=
  ⟨AlexandroffDuplicate.inner,AlexandroffDuplicate.innerEmbedding.injective,
    AlexandroffDuplicate.liftHomeo,fun _ _ ↦ rfl⟩

end HomeoGroups

namespace AlexandroffDuplicate

open Cardinal

omit [TopologicalSpace X] in
private theorem le_duplicate : #X ≤ #(AlexandroffDuplicate X) :=
  mk_le_of_injective (show Function.Injective (inner : X → AlexandroffDuplicate X)
    from fun _ _ h ↦ inner_inj.mp h)

omit [TopologicalSpace X] in
private theorem le_bound {κ : Cardinal} (h : ℵ₀ ≤ κ) :
    #(AlexandroffDuplicate X) ≤ κ ↔ #X ≤ κ := by
  refine ⟨fun he ↦ le_duplicate.trans he,fun hx ↦ ?_⟩
  change #(X × Bool) ≤ κ
  rw [mk_prod, lift_uzero, mk_bool, lift_ofNat]
  exact (mul_le_mul' hx ((show 2 < ℵ₀ from ofNat_lt_aleph0).le.trans h)).trans_eq (mul_eq_self h)

omit [TopologicalSpace X] in
theorem leContinuum_iff : #(AlexandroffDuplicate X) ≤ 𝔠 ↔ #X ≤ 𝔠 :=
  le_bound aleph0_le_continuum

omit [TopologicalSpace X] in
theorem ltContinuum_iff : #(AlexandroffDuplicate X) < 𝔠 ↔ #X < 𝔠 := by
  refine ⟨fun h ↦ le_duplicate.trans_lt h,fun hx ↦ ?_⟩
  exact (le_bound (X := X) (κ := max ℵ₀ (#X)) (le_max_left _ _)).mpr
    (le_max_right _ _) |>.trans_lt (max_lt aleph0_lt_continuum hx)

omit [TopologicalSpace X] in
theorem eqContinuum_iff : #(AlexandroffDuplicate X) = 𝔠 ↔ #X = 𝔠 := by
  rw [le_antisymm_iff,le_antisymm_iff (a := #X), leContinuum_iff,
    ← not_lt (a := #(AlexandroffDuplicate X)), ltContinuum_iff,not_lt]

omit [TopologicalSpace X] in
theorem lePowerContinuum_iff : #(AlexandroffDuplicate X) ≤ 2 ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  le_bound (aleph0_le_continuum.trans (cantor _).le)

end AlexandroffDuplicate

end TopologyByExample
