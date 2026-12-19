/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Autohomeomorphisms of a cofinite-point extension

Let `X` be a nonempty Hausdorff space without isolated points, and let `E(X)` be its cofinite-point
extension (`CofinitePoint X`). The new point is the only point of `E(X)` that cannot be separated
from any point by disjoint open sets: a neighbourhood of the new point is cofinite, while a
nonempty open subset of `X` is infinite. So every autohomeomorphism of `E(X)` fixes the new
point and restricts to an autohomeomorphism of `X`, and every autohomeomorphism of `X` extends.
Consequently

* `E(X)` is rigid, or has a finite, countable, abelian or torsion homeomorphism group, exactly
  when `X` does, and has finitely many orbits exactly when `X` does;
* `E(X)` has the homeomorphism fixed-point property, and has no open orbit; it is not
  homogeneous, bihomogeneous, strongly 2-homogeneous, uniquely homogeneous or strongly locally
  homogeneous, and admits no topological group structure;
* `E(X)` is countable dense homogeneous exactly when `X` is not separable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

namespace CofinitePoint

variable {X : Type*} [TopologicalSpace X]

theorem isOpen_iff' {W : Set (CofinitePoint X)} :
    IsOpen W ↔ IsOpen (base ⁻¹' W) ∧ (point ∈ W → Wᶜ.Finite) := Iff.rfl

omit [TopologicalSpace X] in
theorem range_base : range (base : X → CofinitePoint X) = {point}ᶜ := by
  ext z
  cases z <;> simp

omit [TopologicalSpace X] in
theorem base_injective' : Injective (base : X → CofinitePoint X) := fun _ _ ↦ base.inj

/-- In a `T₁` space without isolated points, every nonempty open set is infinite. -/
theorem infinite_of_isOpen [T1Space X] (hX : ¬HasIsolatedPoint X) {U : Set X}
    (hU : IsOpen U) (hne : U.Nonempty) : U.Infinite := by
  intro hfin
  obtain ⟨x, hx⟩ := hne
  refine hX ⟨⟨x, ?_⟩⟩
  have hc : IsClosed (U \ {x}) := (hfin.subset sdiff_subset).isClosed
  rw [← sdiff_sdiff_cancel_left (singleton_subset_iff.2 hx)]
  exact hU.sdiff hc

/-- A point that meets every point in every pair of their neighbourhoods. -/
def Unseparated {Y : Type*} [TopologicalSpace Y] (z : Y) : Prop :=
  ∀ w : Y, ∀ U V : Set Y, IsOpen U → IsOpen V → z ∈ U → w ∈ V → (U ∩ V).Nonempty

theorem Unseparated.map {Y : Type*} [TopologicalSpace Y] {z : Y} (hz : Unseparated z)
    (h : Y ≃ₜ Y) : Unseparated (h z) := by
  intro w U V hU hV hzU hwV
  obtain ⟨y, hyU, hyV⟩ := hz (h.symm w) (h ⁻¹' U) (h ⁻¹' V) (hU.preimage h.continuous)
    (hV.preimage h.continuous) hzU (by simpa using hwV)
  exact ⟨h y, hyU, hyV⟩

/-- Over a `T₁` space without isolated points, the new point is unseparated. -/
theorem unseparated_point [T1Space X] (hX : ¬HasIsolatedPoint X) :
    Unseparated (point : CofinitePoint X) := by
  intro w U V hU hV hpU hwV
  cases w with
  | point => exact ⟨point, hpU, hwV⟩
  | base x =>
    have hinf : (base ⁻¹' V).Infinite :=
      infinite_of_isOpen hX (isOpen_iff'.1 hV).1 ⟨x, hwV⟩
    have hfin : (base ⁻¹' Uᶜ : Set X).Finite :=
      ((isOpen_iff'.1 hU).2 hpU).preimage base_injective'.injOn
    obtain ⟨y, hyV, hyU⟩ := (hinf.sdiff hfin).nonempty
    exact ⟨base y, by simpa using hyU, hyV⟩

/-- Over a nontrivial Hausdorff space, no point of the original space is unseparated. -/
theorem not_unseparated_base [T2Space X] [Nontrivial X] (x : X) :
    ¬Unseparated (base x : CofinitePoint X) := by
  intro h
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hy.symm
  obtain ⟨z, hzU, hzV⟩ := h (base y) (base '' U) (base '' V) (openEmbedding.isOpenMap _ hU)
    (openEmbedding.isOpenMap _ hV) ⟨x, hxU, rfl⟩ ⟨y, hyV, rfl⟩
  obtain ⟨a, ha, rfl⟩ := hzU
  obtain ⟨b, hb, hab⟩ := hzV
  obtain rfl := base_injective' hab
  exact Set.disjoint_left.1 hUV ha hb

/-! ### Extending maps -/

omit [TopologicalSpace X] in
/-- The self-map of the extension induced by a self-map, fixing the new point. -/
def extendMap (g : X → X) : CofinitePoint X → CofinitePoint X
  | point => point
  | base x => base (g x)

omit [TopologicalSpace X] in
theorem extendMap_injective {g : X → X} (hinj : Injective g) : Injective (extendMap g) := by
  rintro (_ | a) (_ | b) h
  · rfl
  · cases h
  · cases h
  · exact congrArg base (hinj (base.inj h))

theorem continuous_extendMap {g : X → X} (hg : Continuous g) (hinj : Injective g) :
    Continuous (extendMap g) := by
  refine continuous_def.2 fun W hW ↦ isOpen_iff'.2 ⟨?_, fun hp ↦ ?_⟩
  · exact (isOpen_iff'.1 hW).1.preimage hg
  · exact ((isOpen_iff'.1 hW).2 hp).preimage (extendMap_injective hinj).injOn

/-- The extension of an autohomeomorphism of `X` to `E(X)`, fixing the new point. -/
def extendHomeo (f : X ≃ₜ X) : CofinitePoint X ≃ₜ CofinitePoint X where
  toFun := extendMap f
  invFun := extendMap f.symm
  left_inv z := by cases z <;> simp [extendMap]
  right_inv z := by cases z <;> simp [extendMap]
  continuous_toFun := continuous_extendMap f.continuous f.injective
  continuous_invFun := continuous_extendMap f.symm.continuous f.symm.injective

@[simp]
theorem extendHomeo_point (f : X ≃ₜ X) : extendHomeo f point = point := rfl

@[simp]
theorem extendHomeo_base (f : X ≃ₜ X) (x : X) : extendHomeo f (base x) = base (f x) := rfl

theorem extendHomeo_injective : Injective (extendHomeo (X := X)) := fun f g h ↦
  Homeomorph.ext fun x ↦ by
    simpa using congrArg (fun e : CofinitePoint X ≃ₜ CofinitePoint X ↦ e (base x)) h

theorem extendHomeo_trans (f g : X ≃ₜ X) :
    extendHomeo (f.trans g) = (extendHomeo f).trans (extendHomeo g) :=
  Homeomorph.ext fun z ↦ by cases z <;> rfl

theorem extendHomeo_refl : extendHomeo (Homeomorph.refl X) = Homeomorph.refl _ :=
  Homeomorph.ext fun z ↦ by cases z <;> rfl

theorem extendHomeo_symm (f : X ≃ₜ X) : extendHomeo f.symm = (extendHomeo f).symm :=
  Homeomorph.ext fun z ↦ by cases z <;> rfl

theorem iterate_extendHomeo (f : X ≃ₜ X) (x : X) (k : ℕ) :
    (extendHomeo f)^[k] (base x) = base (f^[k] x) := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply', ih, iterate_succ_apply']; rfl

/-- An autohomeomorphism of `E(X)` fixing the new point extends one of `X`. -/
theorem exists_eq_extendHomeo (h : CofinitePoint X ≃ₜ CofinitePoint X) (hp : h point = point) :
    ∃ f : X ≃ₜ X, h = extendHomeo f := by
  have hr : h '' range (base : X → CofinitePoint X) = range base := by
    rw [range_base, h.image_compl, image_singleton, hp]
  let e : X ≃ₜ range (base : X → CofinitePoint X) := openEmbedding.isEmbedding.toHomeomorph
  let f : X ≃ₜ X := e.trans ((h.image (range _)).trans ((Homeomorph.setCongr hr).trans e.symm))
  have hf : ∀ x, base (f x) = h (base x) := fun x ↦
    congrArg Subtype.val (e.apply_symm_apply
      (Homeomorph.setCongr hr (h.image (range (base : X → CofinitePoint X)) (e x))))
  refine ⟨f, Homeomorph.ext fun z ↦ ?_⟩
  cases z with
  | point => exact hp
  | base x => exact (hf x).symm

/-! ### Reflection along the extension (no hypothesis on `X`) -/

theorem rigidSpace_of_extension [hE : RigidSpace (CofinitePoint X)] : RigidSpace X :=
  ⟨fun _ ↦ extendHomeo_injective ((hE.out _).trans extendHomeo_refl.symm)⟩

theorem finiteHomeomorphismGroup_of_extension [hE : FiniteHomeomorphismGroup (CofinitePoint X)] :
    FiniteHomeomorphismGroup X :=
  have := hE.out
  ⟨Finite.of_injective _ extendHomeo_injective⟩

theorem countableHomeomorphismGroup_of_extension
    [hE : CountableHomeomorphismGroup (CofinitePoint X)] : CountableHomeomorphismGroup X :=
  have := hE.out
  ⟨extendHomeo_injective.countable⟩

theorem abelianHomeomorphismGroup_of_extension
    [hE : AbelianHomeomorphismGroup (CofinitePoint X)] : AbelianHomeomorphismGroup X :=
  ⟨fun f g ↦ extendHomeo_injective (by rw [extendHomeo_trans, extendHomeo_trans, hE.out])⟩

theorem torsionHomeomorphismGroup_of_extension
    [hE : TorsionHomeomorphismGroup (CofinitePoint X)] : TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨n, hn, hf⟩ := hE.out (extendHomeo f)
  refine ⟨n, hn, funext fun x ↦ base_injective' ?_⟩
  rw [← iterate_extendHomeo, hf]
  rfl

/-! ### The new point is fixed -/

section Fix

variable [T2Space X] [Nonempty X] (hX : ¬HasIsolatedPoint X)
include hX

/-- A nonempty `T₁` space without isolated points is infinite. -/
theorem infinite_of_not_hasIsolatedPoint : Infinite X :=
  infinite_univ_iff.1 (infinite_of_isOpen hX isOpen_univ univ_nonempty)

/-- Every autohomeomorphism of `E(X)` fixes the new point. -/
theorem apply_point (h : CofinitePoint X ≃ₜ CofinitePoint X) : h point = point := by
  have := infinite_of_not_hasIsolatedPoint hX
  cases hp : h point with
  | point => rfl
  | base x =>
    have hu := (unseparated_point (X := X) hX).map h
    rw [hp] at hu
    exact absurd hu (not_unseparated_base x)

theorem extendHomeo_surjective : Surjective (extendHomeo (X := X)) := fun h ↦
  let ⟨f, hf⟩ := exists_eq_extendHomeo h (apply_point hX h)
  ⟨f, hf.symm⟩

theorem rigidSpace_iff : RigidSpace (CofinitePoint X) ↔ RigidSpace X := by
  refine ⟨fun _ ↦ rigidSpace_of_extension, fun hR ↦ ⟨fun h ↦ ?_⟩⟩
  obtain ⟨f, rfl⟩ := extendHomeo_surjective hX h
  rw [hR.out f, extendHomeo_refl]

theorem finiteHomeomorphismGroup_iff :
    FiniteHomeomorphismGroup (CofinitePoint X) ↔ FiniteHomeomorphismGroup X := by
  refine ⟨fun _ ↦ finiteHomeomorphismGroup_of_extension, fun hF ↦ ?_⟩
  have := hF.out
  exact ⟨Finite.of_surjective _ (extendHomeo_surjective hX)⟩

theorem countableHomeomorphismGroup_iff :
    CountableHomeomorphismGroup (CofinitePoint X) ↔ CountableHomeomorphismGroup X := by
  refine ⟨fun _ ↦ countableHomeomorphismGroup_of_extension, fun hC ↦ ?_⟩
  have := hC.out
  exact ⟨(extendHomeo_surjective hX).countable⟩

theorem abelianHomeomorphismGroup_iff :
    AbelianHomeomorphismGroup (CofinitePoint X) ↔ AbelianHomeomorphismGroup X := by
  refine ⟨fun _ ↦ abelianHomeomorphismGroup_of_extension, fun hA ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨f, rfl⟩ := extendHomeo_surjective hX a
  obtain ⟨g, rfl⟩ := extendHomeo_surjective hX b
  rw [← extendHomeo_trans, ← extendHomeo_trans, hA.out]

theorem torsionHomeomorphismGroup_iff :
    TorsionHomeomorphismGroup (CofinitePoint X) ↔ TorsionHomeomorphismGroup X := by
  refine ⟨fun _ ↦ torsionHomeomorphismGroup_of_extension, fun hT ↦ ⟨fun a ↦ ?_⟩⟩
  obtain ⟨f, rfl⟩ := extendHomeo_surjective hX a
  obtain ⟨n, hn, hf⟩ := hT.out f
  refine ⟨n, hn, funext fun z ↦ ?_⟩
  cases z with
  | point => exact iterate_fixed (extendHomeo_point f) n
  | base x => rw [iterate_extendHomeo, hf]; rfl

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty (CofinitePoint X) :=
  ⟨fun h ↦ ⟨point, apply_point hX h⟩⟩

/-- The orbit of the new point is the new point alone. -/
theorem orbit_point :
    {y : CofinitePoint X | ∃ h : CofinitePoint X ≃ₜ CofinitePoint X, h point = y} = {point} := by
  ext y
  constructor
  · rintro ⟨h, rfl⟩
    exact apply_point hX h
  · rintro rfl
    exact ⟨Homeomorph.refl _, rfl⟩

/-- Some point of the original space lies in a given open set containing the new point. -/
theorem exists_base_mem {W : Set (CofinitePoint X)} (hW : IsOpen W) (hp : point ∈ W) :
    ∃ x, base x ∈ W := by
  have := infinite_of_not_hasIsolatedPoint hX
  by_contra! hall
  exact infinite_univ ((((isOpen_iff'.1 hW).2 hp).preimage base_injective'.injOn).subset
    fun x _ ↦ hall x)

theorem not_openOrbitsSpace : ¬OpenOrbitsSpace (CofinitePoint X) := by
  rintro ⟨ho⟩
  have hpo : IsOpen ({point} : Set (CofinitePoint X)) := orbit_point hX ▸ ho point
  obtain ⟨x, hx⟩ := exists_base_mem hX hpo rfl
  cases hx

theorem not_stronglyLocallyHomogeneousSpace :
    ¬StronglyLocallyHomogeneousSpace (CofinitePoint X) := by
  rintro ⟨hs⟩
  obtain ⟨U, hU, hpU, -, htr⟩ := hs point univ isOpen_univ trivial
  obtain ⟨x, hx⟩ := exists_base_mem hX hU hpU
  obtain ⟨h, hh, -⟩ := htr point hpU (base x) hx
  rw [apply_point hX h] at hh
  cases hh

theorem not_homogeneousSpace : ¬HomogeneousSpace (CofinitePoint X) := fun ⟨hh⟩ ↦ by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨h, hx⟩ := hh point (base x)
  rw [apply_point hX h] at hx
  cases hx

theorem not_bihomogeneousSpace : ¬BihomogeneousSpace (CofinitePoint X) := fun _ ↦
  not_homogeneousSpace hX PolishSpaces.bihomogeneous_homogeneous

theorem not_stronglyTwoHomogeneousSpace : ¬StronglyTwoHomogeneousSpace (CofinitePoint X) :=
  fun _ ↦ not_bihomogeneousSpace hX HomeoGroups.stronglyTwoHomogeneous_bihomogeneous

theorem not_uniquelyHomogeneousSpace : ¬UniquelyHomogeneousSpace (CofinitePoint X) := fun _ ↦
  not_homogeneousSpace hX HomeoGroups.uniquelyHomogeneous_homogeneous

theorem not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure (CofinitePoint X) := fun _ ↦
  not_bihomogeneousSpace hX PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous

theorem finitelyManyOrbitsSpace_iff :
    FinitelyManyOrbitsSpace (CofinitePoint X) ↔ FinitelyManyOrbitsSpace X := by
  simp only [finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨S, hS, hcov⟩
    refine ⟨base ⁻¹' S, hS.preimage base_injective'.injOn, fun x ↦ ?_⟩
    obtain ⟨s, hs, h, hh⟩ := hcov (base x)
    obtain ⟨f, rfl⟩ := extendHomeo_surjective hX h
    cases s with
    | point => simp at hh
    | base y => exact ⟨y, hs, f, by simpa using hh⟩
  · rintro ⟨S, hS, hcov⟩
    refine ⟨insert point (base '' S), (hS.image _).insert _, fun z ↦ ?_⟩
    cases z with
    | point => exact ⟨point, mem_insert _ _, Homeomorph.refl _, rfl⟩
    | base x =>
      obtain ⟨s, hs, f, hf⟩ := hcov x
      exact ⟨base s, mem_insert_of_mem _ ⟨s, hs, rfl⟩, extendHomeo f, by simp [hf]⟩

/-- The image of a dense subset of `X` is dense in `E(X)`. -/
theorem dense_image_base {D : Set X} (hD : Dense D) :
    Dense (base '' D : Set (CofinitePoint X)) := by
  rw [dense_iff_inter_open]
  rintro W hW ⟨z, hz⟩
  have : ∃ x, base x ∈ W := by
    cases z with
    | base x => exact ⟨x, hz⟩
    | point => exact exists_base_mem hX hW hz
  obtain ⟨x, hx⟩ := this
  obtain ⟨y, hyW, hyD⟩ := hD.inter_open_nonempty (base ⁻¹' W) (isOpen_iff'.1 hW).1 ⟨x, hx⟩
  exact ⟨base y, hyW, y, hyD, rfl⟩

theorem not_countableDenseHomogeneousSpace [SeparableSpace X] :
    ¬CountableDenseHomogeneousSpace (CofinitePoint X) := by
  rintro ⟨hc⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have hd := dense_image_base hX hDd
  obtain ⟨h, hh⟩ := hc _ _ (hDc.image base) hd ((hDc.image base).insert point)
    (hd.mono (subset_insert _ _))
  have hmem : point ∈ h '' (base '' D) := hh ▸ mem_insert _ _
  obtain ⟨_, ⟨d, -, rfl⟩, hd'⟩ := hmem
  exact absurd (h.injective (hd'.trans (apply_point hX h).symm)) (by simp)

end Fix

/-- Over a non-separable space, the extension is not separable, so it is vacuously countable dense
homogeneous. -/
theorem countableDenseHomogeneousSpace_of_not_separable (hs : ¬SeparableSpace X) :
    CountableDenseHomogeneousSpace (CofinitePoint X) :=
  ⟨fun D₁ _ h₁ hd₁ _ _ ↦ absurd (separable_iff.1 ⟨⟨D₁, h₁, hd₁⟩⟩) hs⟩

/-! ### The compact-open topology -/

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

/-- The autohomeomorphisms mapping a compact set into an open set form an open set. -/
theorem isOpen_setOf_mapsTo {Y : Type*} [TopologicalSpace Y] {K U : Set Y} (hK : IsCompact K)
    (hU : IsOpen U) : IsOpen {h : Y ≃ₜ Y | MapsTo h K U} :=
  (ContinuousMap.isOpen_setOfPred_mapsTo hK hU).preimage continuous_induced_dom

/-- Over a `T₁` space, `h (base b) = base c` is an open condition on autohomeomorphisms of
`E(X)`. -/
theorem isOpen_setOf_apply_base [T1Space X] (b c : X) :
    IsOpen {h : CofinitePoint X ≃ₜ CofinitePoint X | h (base b) = base c} := by
  have hK : IsCompact ({base b}ᶜ : Set (CofinitePoint X)) := compact_of_mem (by simp)
  have hpre : base ⁻¹' ({base c}ᶜ : Set (CofinitePoint X)) = {c}ᶜ := by
    ext
    simp
  have hU : IsOpen ({base c}ᶜ : Set (CofinitePoint X)) :=
    isOpen_iff'.2 ⟨hpre ▸ isOpen_compl_singleton, fun _ ↦ by simp⟩
  convert isOpen_setOf_mapsTo hK hU using 1
  ext h
  constructor
  · intro hb z hz hzc
    exact hz (h.injective (hzc.trans hb.symm))
  · intro hm
    by_contra hne
    have hz : h.symm (base c) ≠ base b := fun e ↦ hne (by
      change h (base b) = base c
      rw [← e, h.apply_symm_apply])
    exact hm hz (h.apply_symm_apply _)

theorem mapsTo_extendHomeo_image_iff (f : X ≃ₜ X) (K U : Set X) :
    MapsTo (extendHomeo f) (base '' K) (base '' U) ↔ MapsTo f K U := by
  constructor
  · intro h x hx
    obtain ⟨y, hy, hxy⟩ := h ⟨x, hx, rfl⟩
    exact base_injective' (hxy.trans (extendHomeo_base f x)) ▸ hy
  · rintro h _ ⟨x, hx, rfl⟩
    exact ⟨f x, h hx, rfl⟩

theorem mapsTo_extendHomeo_iff_of_point_notMem (f : X ≃ₜ X) {K U : Set (CofinitePoint X)}
    (hK : point ∉ K) : MapsTo (extendHomeo f) K U ↔ MapsTo f (base ⁻¹' K) (base ⁻¹' U) := by
  constructor
  · intro hm x hx
    exact hm hx
  · intro hm z hz
    cases z with
    | point => exact absurd hz hK
    | base x => exact hm hz

theorem mapsTo_iff_of_point_mem (h : CofinitePoint X ≃ₜ CofinitePoint X) (hp : h point = point)
    {K U : Set (CofinitePoint X)} (hU : point ∈ U) :
    MapsTo h K U ↔ ∀ f, base f ∉ U → ∃ b, base b ∉ K ∧ h (base b) = base f := by
  constructor
  · intro hm f hf
    cases hz : h.symm (base f) with
    | point =>
      have : base f = point := by rw [← h.apply_symm_apply (base f), hz, hp]
      cases this
    | base b =>
      refine ⟨b, fun hb ↦ hf ?_, ?_⟩
      · have := hm hb
        rwa [← hz, h.apply_symm_apply] at this
      · rw [← hz, h.apply_symm_apply]
  · intro hc z hz
    by_contra hzU
    cases hhz : h z with
    | point => exact hzU (hhz ▸ hU)
    | base f =>
      obtain ⟨b, hb, hbf⟩ := hc f (hhz ▸ hzU)
      exact hb (h.injective (hbf.trans hhz.symm) ▸ hz)

theorem isCompact_preimage_base {K : Set (CofinitePoint X)} (hK : IsCompact K) (hp : point ∉ K) :
    IsCompact (base ⁻¹' K) := by
  refine (openEmbedding.isInducing.isCompact_preimage_iff ?_).2 hK
  rintro (_ | x) hx
  · exact absurd hx hp
  · exact ⟨x, rfl⟩

section Restrict

variable [T2Space X] [Nonempty X] (hX : ¬HasIsolatedPoint X)
include hX

/-- The restriction of an autohomeomorphism of `E(X)` to `X`. -/
noncomputable def restrictHomeo (h : CofinitePoint X ≃ₜ CofinitePoint X) : X ≃ₜ X :=
  (extendHomeo_surjective hX h).choose

theorem extendHomeo_restrictHomeo (h : CofinitePoint X ≃ₜ CofinitePoint X) :
    extendHomeo (restrictHomeo hX h) = h :=
  (extendHomeo_surjective hX h).choose_spec

theorem trans_eq_extendHomeo (h₁ h₂ : CofinitePoint X ≃ₜ CofinitePoint X) :
    h₁.trans h₂ = extendHomeo ((restrictHomeo hX h₁).trans (restrictHomeo hX h₂)) := by
  rw [extendHomeo_trans, extendHomeo_restrictHomeo, extendHomeo_restrictHomeo]

theorem symm_eq_extendHomeo (h : CofinitePoint X ≃ₜ CofinitePoint X) :
    h.symm = extendHomeo (restrictHomeo hX h).symm := by
  rw [extendHomeo_symm, extendHomeo_restrictHomeo]

theorem exists_apply_base (h : CofinitePoint X ≃ₜ CofinitePoint X) (b : X) :
    ∃ a, h (base b) = base a := by
  rw [← extendHomeo_restrictHomeo hX h]
  exact ⟨_, rfl⟩

theorem continuous_restrictHomeo : Continuous (restrictHomeo hX) := by
  rw [continuous_induced_rng]
  refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
  have heq : {h | MapsTo ((Homeomorph.toContinuousMap ∘ restrictHomeo hX) h) K U} =
      {h : CofinitePoint X ≃ₜ CofinitePoint X | MapsTo h (base '' K) (base '' U)} := by
    ext h
    change MapsTo (restrictHomeo hX h) K U ↔ MapsTo h (base '' K) (base '' U)
    rw [← mapsTo_extendHomeo_image_iff, extendHomeo_restrictHomeo]
  rw [heq]
  exact isOpen_setOf_mapsTo (hK.image openEmbedding.continuous) (openEmbedding.isOpenMap _ hU)

/-- If the homeomorphism group of a nonempty Hausdorff space without isolated points is a
topological group in the compact-open topology, so is that of its cofinite-point extension. -/
theorem compactOpenHomeoGroup [hC : CompactOpenHomeoGroup X] :
    CompactOpenHomeoGroup (CofinitePoint X) := by
  have hcomp : Continuous fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2 := hC.continuous_comp
  have hsymm : Continuous fun f : X ≃ₜ X ↦ f.symm := hC.continuous_symm
  have hR := continuous_restrictHomeo hX
  refine ⟨?_, ?_⟩
  · rw [continuous_induced_rng]
    refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    by_cases hKp : point ∈ K
    · by_cases hUp : point ∈ U
      · have heq :
            {p : (CofinitePoint X ≃ₜ CofinitePoint X) × (CofinitePoint X ≃ₜ CofinitePoint X) |
            MapsTo ((Homeomorph.toContinuousMap ∘ fun p ↦ p.1.trans p.2) p) K U} =
            ⋂ f ∈ (base ⁻¹' Uᶜ : Set X), ⋃ b ∈ (base ⁻¹' Kᶜ : Set X), ⋃ a,
              (Prod.fst ⁻¹' {h : CofinitePoint X ≃ₜ CofinitePoint X | h (base b) = base a}) ∩
              (Prod.snd ⁻¹' {h : CofinitePoint X ≃ₜ CofinitePoint X | h (base a) = base f}) := by
          ext p
          change MapsTo (p.1.trans p.2) K U ↔ _
          rw [mapsTo_iff_of_point_mem _ (apply_point hX _) hUp]
          simp only [mem_iInter, mem_iUnion, mem_inter_iff, mem_preimage, mem_compl_iff,
            Homeomorph.trans_apply, exists_prop]
          refine forall_congr' fun f ↦ imp_congr_right fun _ ↦ exists_congr fun b ↦
            and_congr_right fun _ ↦ ?_
          obtain ⟨a, ha⟩ := exists_apply_base hX p.1 b
          refine ⟨fun hb ↦ ⟨a, ha, ha ▸ hb⟩, ?_⟩
          rintro ⟨a', ha', hb⟩
          rw [ha']
          exact hb
        rw [heq]
        refine Set.Finite.isOpen_biInter
          (((isOpen_iff'.1 hU).2 hUp).preimage base_injective'.injOn) fun f _ ↦
          isOpen_biUnion fun b _ ↦ isOpen_iUnion fun a ↦ ?_
        exact ((isOpen_setOf_apply_base b a).preimage continuous_fst).inter
          ((isOpen_setOf_apply_base a f).preimage continuous_snd)
      · convert isOpen_empty using 1
        refine eq_empty_of_forall_notMem fun p hp ↦ hUp ?_
        have : (p.1.trans p.2) point ∈ U := hp hKp
        rwa [apply_point hX] at this
    · have heq : {p : (CofinitePoint X ≃ₜ CofinitePoint X) × (CofinitePoint X ≃ₜ CofinitePoint X) |
          MapsTo ((Homeomorph.toContinuousMap ∘ fun p ↦ p.1.trans p.2) p) K U} =
          (fun p ↦ (restrictHomeo hX p.1).trans (restrictHomeo hX p.2)) ⁻¹'
            {g | MapsTo g (base ⁻¹' K) (base ⁻¹' U)} := by
        ext p
        change MapsTo (p.1.trans p.2) K U ↔
          MapsTo ((restrictHomeo hX p.1).trans (restrictHomeo hX p.2)) _ _
        rw [trans_eq_extendHomeo hX p.1 p.2, mapsTo_extendHomeo_iff_of_point_notMem _ hKp]
      rw [heq]
      exact (isOpen_setOf_mapsTo (isCompact_preimage_base hK hKp) (isOpen_iff'.1 hU).1).preimage
        (hcomp.comp (hR.prodMap hR))
  · rw [continuous_induced_rng]
    refine ContinuousMap.continuous_compactOpen.2 fun K hK U hU ↦ ?_
    by_cases hKp : point ∈ K
    · by_cases hUp : point ∈ U
      · have heq : {h : CofinitePoint X ≃ₜ CofinitePoint X |
            MapsTo ((Homeomorph.toContinuousMap ∘ fun h ↦ h.symm) h) K U} =
            ⋂ f ∈ (base ⁻¹' Uᶜ : Set X), ⋃ b ∈ (base ⁻¹' Kᶜ : Set X),
              {h : CofinitePoint X ≃ₜ CofinitePoint X | h (base f) = base b} := by
          ext h
          change MapsTo h.symm K U ↔ _
          rw [mapsTo_iff_of_point_mem _ (by rw [Homeomorph.symm_apply_eq, apply_point hX]) hUp]
          simp only [mem_iInter, mem_iUnion, mem_preimage, mem_compl_iff, mem_ofPred_eq,
            exists_prop, Homeomorph.symm_apply_eq]
          exact forall_congr' fun f ↦ imp_congr_right fun _ ↦ exists_congr fun b ↦
            and_congr_right fun _ ↦ eq_comm
        rw [heq]
        exact Set.Finite.isOpen_biInter
          (((isOpen_iff'.1 hU).2 hUp).preimage base_injective'.injOn) fun f _ ↦
          isOpen_biUnion fun b _ ↦ isOpen_setOf_apply_base f b
      · convert isOpen_empty using 1
        refine eq_empty_of_forall_notMem fun h hh ↦ hUp ?_
        have : h.symm point ∈ U := hh hKp
        rwa [apply_point hX] at this
    · have heq : {h : CofinitePoint X ≃ₜ CofinitePoint X |
          MapsTo ((Homeomorph.toContinuousMap ∘ fun h ↦ h.symm) h) K U} =
          (fun h ↦ (restrictHomeo hX h).symm) ⁻¹' {g | MapsTo g (base ⁻¹' K) (base ⁻¹' U)} := by
        ext h
        change MapsTo h.symm K U ↔ MapsTo (restrictHomeo hX h).symm _ _
        rw [symm_eq_extendHomeo hX h, mapsTo_extendHomeo_iff_of_point_notMem _ hKp]
      rw [heq]
      exact (isOpen_setOf_mapsTo (isCompact_preimage_base hK hKp) (isOpen_iff'.1 hU).1).preimage
        (hsymm.comp hR)

end Restrict

end CompactOpen

end CofinitePoint

end TopologyByExample
