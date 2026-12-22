/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.IndiscreteProductGroup
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreTorsion
public import TopologyByExample.Theorems.ArtinianInflationActions
public import TopologyByExample.Theorems.ArtinianProductUniform
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.QuotientLifts
import TopologyByExample.Theorems.RigidT0
import TopologyByExample.Operators.ProductTransfers
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import all TopologyByExample.Theorems.DoubleRecognition
import all TopologyByExample.Theorems.FiberBounds
import all TopologyByExample.Theorems.InseparableActions
import Mathlib.Tactic.TypeStar

/-!
# Homeomorphism groups after adding indistinguishable points

We relate the homeomorphisms of an indiscrete product `X × I`, and of a
single-point indiscrete blow-up of `X`, to those of `X`.

The common tool is a map `p : Y → X` which is inducing and surjective, such
that every homeomorphism of `Y` is shadowed, up to indistinguishability, by a
homeomorphism of `X`. This holds for every such map onto a T₀ space, and for
the projection from a product with a finite indiscrete space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Topology Set SeparationQuotient

namespace TopologyByExample.IndiscreteHomeo

universe u v

/-! ### Shadowing homeomorphisms -/

section Shadow

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {p : Y → X}

/-- Every homeomorphism of `Y` agrees, up to indistinguishability and along `p`,
with a homeomorphism of `X`. -/
def Shadows (p : Y → X) : Prop :=
  ∀ h : Y ≃ₜ Y, ∃ g : X ≃ₜ X, ∀ y, Inseparable (g (p y)) (p (h y))

/-- A homeomorphism of `Y` descends along an inducing surjection onto a T₀
space, and the descent keeps its support. -/
theorem descend [T0Space X] (hp : IsInducing p) (hs : Surjective p) (h : Y ≃ₜ Y) :
    ∃ g : X ≃ₜ X, (∀ y, g (p y) = p (h y)) ∧
      ∀ U : Set X, (∀ y, p y ∉ U → h y = y) → ∀ x, x ∉ U → g x = x := by
  obtain ⟨s, hr⟩ := hs.hasRightInverse
  have hc : Continuous s := hp.continuous_iff.mpr (continuous_id.congr fun x ↦ (hr x).symm)
  have commute (f : Y ≃ₜ Y) (y : Y) : p (f (s (p y))) = p (f y) := by
    have hi : Inseparable (s (p y)) y :=
      hp.inseparable_iff.mp (inseparable_iff_eq.mpr (hr (p y)))
    exact inseparable_iff_eq.mp ((hi.map f.continuous).map hp.continuous)
  have cancel (f : Y ≃ₜ Y) (x : X) : p (f.symm (s (p (f (s x))))) = x := by
    rw [commute, f.symm_apply_apply, hr]
  refine ⟨{ toFun := p ∘ h ∘ s
            invFun := p ∘ h.symm ∘ s
            left_inv := cancel h
            right_inv := cancel h.symm
            continuous_toFun := hp.continuous.comp (h.continuous.comp hc)
            continuous_invFun := hp.continuous.comp (h.symm.continuous.comp hc) },
    commute h, fun U hU x hx ↦ ?_⟩
  change p (h (s x)) = x
  rw [hU (s x) (by rwa [hr]), hr]

/-- Over a T₀ space every inducing surjection shadows homeomorphisms. -/
theorem shadows_of_t0 [T0Space X] (hp : IsInducing p) (hs : Surjective p) : Shadows p := by
  intro h
  obtain ⟨g, hg, -⟩ := descend hp hs h
  exact ⟨g, fun y ↦ .of_eq (hg y)⟩

private theorem exists_apply (hsh : Shadows p) (h : Y ≃ₜ Y) (a : Y) :
    ∃ g : X ≃ₜ X, g (p a) = p (h a) := by
  classical
  obtain ⟨g, hg⟩ := hsh h
  obtain ⟨f, hf⟩ := DoubleRecognition.swap (hg a)
  refine ⟨g.trans f, ?_⟩
  rw [Homeomorph.trans_apply, hf, Equiv.swap_apply_left]

/-- Homogeneity is reflected. -/
theorem homogeneous_of_shadows (hs : Surjective p) (hsh : Shadows p) [HomogeneousSpace Y] :
    HomogeneousSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hs x
  obtain ⟨b, rfl⟩ := hs y
  obtain ⟨h, rfl⟩ := HomogeneousSpace.out a b
  exact exists_apply hsh h a

/-- Bihomogeneity is reflected. -/
theorem bihomogeneous_of_shadows (hs : Surjective p) (hsh : Shadows p) [BihomogeneousSpace Y] :
    BihomogeneousSpace X := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  by_cases hxy : Inseparable x y
  · obtain ⟨f, hf⟩ := DoubleRecognition.swap hxy
    exact ⟨f, by rw [hf, Equiv.swap_apply_left], by rw [hf, Equiv.swap_apply_right]⟩
  obtain ⟨a, rfl⟩ := hs x
  obtain ⟨b, rfl⟩ := hs y
  obtain ⟨h, ha, hb⟩ := BihomogeneousSpace.out a b
  obtain ⟨g, hg⟩ := hsh h
  have h1 : Inseparable (g (p a)) (p b) := ha ▸ hg a
  have h2 : Inseparable (g (p b)) (p a) := hb ▸ hg b
  obtain ⟨s, hs'⟩ := DoubleRecognition.swap h1
  obtain ⟨t, ht⟩ := DoubleRecognition.swap h2
  have n1 : g (p b) ≠ g (p a) := g.injective.ne fun e ↦ hxy (.of_eq e.symm)
  have n2 : g (p b) ≠ p b := fun e ↦ hxy (e ▸ h2).symm
  have n3 : p b ≠ p a := fun e ↦ hxy (.of_eq e.symm)
  refine ⟨g.trans (s.trans t), ?_, ?_⟩
  · rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hs', Equiv.swap_apply_left, ht,
      Equiv.swap_apply_of_ne_of_ne n2.symm n3]
  · rw [Homeomorph.trans_apply, Homeomorph.trans_apply, hs',
      Equiv.swap_apply_of_ne_of_ne n1 n2, ht, Equiv.swap_apply_left]

/-- Openness of the homeomorphism orbits is reflected. -/
theorem openOrbits_of_shadows (hp : IsInducing p) (hs : Surjective p) (hsh : Shadows p)
    [OpenOrbitsSpace Y] : OpenOrbitsSpace X := by
  refine ⟨fun x ↦ isOpen_iff_forall_mem_open.mpr ?_⟩
  rintro z ⟨g, hg⟩
  obtain ⟨a, rfl⟩ := hs z
  refine ⟨p '' {y | ∃ h : Y ≃ₜ Y, h a = y}, ?_, ?_, ⟨a, ⟨Homeomorph.refl Y, rfl⟩, rfl⟩⟩
  · rintro _ ⟨y, ⟨h, rfl⟩, rfl⟩
    obtain ⟨f, hf⟩ := exists_apply hsh h a
    exact ⟨g.trans f, by rw [Homeomorph.trans_apply, hg, hf]⟩
  obtain ⟨V, hVo, hV⟩ := hp.isOpen_iff.mp (OpenOrbitsSpace.out a)
  rw [← hV, image_preimage_eq V hs]
  exact hVo

/-- Having finitely many homeomorphism orbits is reflected. -/
theorem finitelyManyOrbits_of_shadows (hs : Surjective p) (hsh : Shadows p)
    [FinitelyManyOrbitsSpace Y] : FinitelyManyOrbitsSpace X := by
  obtain ⟨S, hS, hc⟩ := (finitelyManyOrbitsSpace_iff_exists_finite_set (X := Y)).mp ‹_›
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨p '' S, hS.image p, fun x ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hs x
  obtain ⟨s, hsS, h, rfl⟩ := hc a
  exact ⟨p s, mem_image_of_mem p hsS, exists_apply hsh h s⟩

/-- Strong local homogeneity is reflected to a T₀ space. -/
theorem stronglyLocallyHomogeneous_of_inducing [T0Space X] (hp : IsInducing p)
    (hs : Surjective p) [StronglyLocallyHomogeneousSpace Y] :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hx ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hs x
  obtain ⟨U, hUo, haU, hUW, hU⟩ :=
    StronglyLocallyHomogeneousSpace.out a (p ⁻¹' W) (hW.preimage hp.continuous) hx
  obtain ⟨V, hVo, rfl⟩ := hp.isOpen_iff.mp hUo
  refine ⟨V, hVo, haU, fun z hz ↦ ?_, fun b hb c hc ↦ ?_⟩
  · obtain ⟨y, rfl⟩ := hs z
    exact hUW hz
  obtain ⟨b', rfl⟩ := hs b
  obtain ⟨c', rfl⟩ := hs c
  obtain ⟨h, hbc, hfix⟩ := hU b' hb c' hc
  obtain ⟨g, hg, hsupp⟩ := descend hp hs h
  exact ⟨g, by rw [hg, hbc], hsupp V hfix⟩

end Shadow

/-! ### Indiscrete products -/

section Product

variable {X : Type u} {I : Type v} [TopologicalSpace X] [TopologicalSpace I]
  [IndiscreteTopology I]

private theorem partners (x : X) (i j : I) : Inseparable (x, i) (x, j) :=
  (Inseparable.refl x).prod
    (TopologicalSpace.indiscrete_iff_forall_inseparable.mp inferInstance i j)

private theorem isInducing_fst : IsInducing (Prod.fst : X × I → X) :=
  isInducing_fst_of_indiscreteTopology

/-- The permutation of the indiscrete coordinate interchanging two points. -/
private def flip [DecidableEq I] (i j : I) : I ≃ₜ I :=
  ⟨Equiv.swap i j, continuous_of_indiscreteTopology, continuous_of_indiscreteTopology⟩

private theorem exists_lift (g : X ≃ₜ X) (x : X) (i j : I) :
    ∃ h : X × I ≃ₜ X × I, h (x, i) = (g x, j) := by
  classical
  exact ⟨g.prodCongr (flip i j), Prod.ext rfl (Equiv.swap_apply_left i j)⟩

/-- A product with a nontrivial indiscrete space with countably many
homeomorphisms is finite. -/
theorem finite_of_countable [Nontrivial I] [CountableHomeomorphismGroup (X × I)] :
    Finite (X × I) := by
  refine finite_univ_iff.mp ((HomeoGroups.finite_inseparable_points (X := X × I)).subset
    fun a _ ↦ ?_)
  obtain ⟨j, hj⟩ := exists_ne a.snd
  exact ⟨(a.fst, j), fun h ↦ hj (congrArg Prod.snd h), partners a.fst a.snd j⟩

/-- An infinite indiscrete factor over a nonempty base gives uncountably many
homeomorphisms. -/
theorem not_countable [Nonempty X] [Infinite I] : ¬ CountableHomeomorphismGroup (X × I) := by
  intro _
  have := finite_of_countable (X := X) (I := I)
  obtain ⟨x⟩ := ‹Nonempty X›
  have : Finite I := Finite.of_injective (fun i : I ↦ (x, i)) fun _ _ h ↦ congrArg Prod.snd h
  exact not_finite I

omit [IndiscreteTopology I] in
/-- A torsion homeomorphism group of a product with a nonempty space passes to
the base. -/
theorem torsion_reflects [Nonempty I] [TorsionHomeomorphismGroup (X × I)] :
    TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨n, hn, h⟩ := TorsionHomeomorphismGroup.out (f.prodCongr (Homeomorph.refl I))
  refine ⟨n, hn, funext fun x ↦ ?_⟩
  obtain ⟨i⟩ := ‹Nonempty I›
  have hsemi : Semiconj (Prod.fst : X × I → X) (f.prodCongr (Homeomorph.refl I)) f :=
    fun _ ↦ rfl
  have := hsemi.iterate_right n (x, i)
  rw [h] at this
  exact this.symm

/-- With an infinite indiscrete factor all point stabilizers are nontrivial. -/
theorem stabilizers [Infinite I] (a : X × I) :
    ∃ f : X × I ≃ₜ X × I, f a = a ∧ f ≠ Homeomorph.refl _ := by
  classical
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset {a.snd}
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset {a.snd, j}
  rw [Finset.mem_singleton] at hj
  rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
  refine ⟨(Homeomorph.refl X).prodCongr (flip j k), ?_, fun h ↦ ?_⟩
  · exact Prod.ext rfl (Equiv.swap_apply_of_ne_of_ne (Ne.symm hj) (Ne.symm hk.left))
  · have := congrArg (fun e : X × I ≃ₜ X × I ↦ (e (a.fst, j)).snd) h
    exact hk.right ((Equiv.swap_apply_left j k).symm.trans this)

/-- A compact-open topological homeomorphism group of a product with a nonempty
indiscrete space passes to the base. -/
theorem compactOpen_reflects [Nonempty I] [CompactOpenHomeoGroup (X × I)] :
    CompactOpenHomeoGroup X := by
  obtain ⟨i⟩ := ‹Nonempty I›
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let : TopologicalSpace (X × I ≃ₜ X × I) := compactOpenHomeoTopology (X × I)
  let up (g : X ≃ₜ X) : X × I ≃ₜ X × I := g.prodCongr (Homeomorph.refl I)
  let π : C(X × I, X) := ⟨Prod.fst, continuous_fst⟩
  let σ : C(X, X × I) := ⟨fun x ↦ (x, i), by fun_prop⟩
  have hup : Continuous up := by
    rw [continuous_induced_rng]
    apply (ContinuousMap.isInducing_postcomp (X := X × I) π isInducing_fst).continuous_iff.mpr
    have hg : Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) :=
      continuous_induced_dom
    exact ((ContinuousMap.continuous_precomp π).comp hg).congr fun _ ↦
      ContinuousMap.ext fun _ ↦ rfl
  have down : Continuous fun h : X × I ≃ₜ X × I ↦ π.comp (h.toContinuousMap.comp σ) := by
    have hh : Continuous (Homeomorph.toContinuousMap : (X × I ≃ₜ X × I) → _) :=
      continuous_induced_dom
    exact (ContinuousMap.continuous_postcomp π).comp
      ((ContinuousMap.continuous_precomp σ).comp hh)
  constructor
  · rw [continuous_induced_rng]
    exact (down.comp (CompactOpenHomeoGroup.continuous_comp.comp (hup.prodMap hup))).congr
      fun _ ↦ ContinuousMap.ext fun _ ↦ rfl
  · rw [continuous_induced_rng]
    exact (down.comp (CompactOpenHomeoGroup.continuous_symm.comp hup)).congr
      fun _ ↦ ContinuousMap.ext fun _ ↦ rfl

/-- Indiscrete products preserve homogeneity. -/
theorem homogeneous_prod [HomogeneousSpace X] : HomogeneousSpace (X × I) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨g, hg⟩ := HomogeneousSpace.out a.fst b.fst
  obtain ⟨h, hh⟩ := exists_lift g a.fst a.snd b.snd
  exact ⟨h, hh.trans (by rw [hg])⟩

/-- Indiscrete products preserve bihomogeneity. -/
theorem bihomogeneous_prod [BihomogeneousSpace X] : BihomogeneousSpace (X × I) := by
  classical
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨g, h1, h2⟩ := BihomogeneousSpace.out a.fst b.fst
  refine ⟨g.prodCongr (flip a.snd b.snd), ?_, ?_⟩
  · exact Prod.ext h1 (Equiv.swap_apply_left _ _)
  · exact Prod.ext h2 (Equiv.swap_apply_right _ _)

/-- Indiscrete products preserve openness of homeomorphism orbits. -/
theorem openOrbits_prod [OpenOrbitsSpace X] : OpenOrbitsSpace (X × I) := by
  refine ⟨fun a ↦ isOpen_iff_forall_mem_open.mpr ?_⟩
  rintro b ⟨h, hh⟩
  refine ⟨Prod.fst ⁻¹' {y | ∃ g : X ≃ₜ X, g b.fst = y}, ?_,
    (OpenOrbitsSpace.out b.fst).preimage continuous_fst, ⟨Homeomorph.refl X, rfl⟩⟩
  rintro c ⟨g, hg⟩
  obtain ⟨k, hk⟩ := exists_lift g b.fst b.snd c.snd
  refine ⟨h.trans k, ?_⟩
  rw [Homeomorph.trans_apply, hh, hk, hg]

/-- Indiscrete products preserve strong local homogeneity. -/
theorem stronglyLocallyHomogeneous_prod [StronglyLocallyHomogeneousSpace X] :
    StronglyLocallyHomogeneousSpace (X × I) := by
  classical
  refine ⟨fun a W hW ha ↦ ?_⟩
  obtain ⟨V, hVo, rfl⟩ := (isInducing_fst (X := X) (I := I)).isOpen_iff.mp hW
  obtain ⟨U, hUo, haU, hUV, hU⟩ := StronglyLocallyHomogeneousSpace.out a.fst V hVo ha
  refine ⟨Prod.fst ⁻¹' U, hUo.preimage continuous_fst, haU, preimage_mono hUV,
    fun b hb c hc ↦ ?_⟩
  obtain ⟨g, hg, hfix⟩ := hU b.fst hb c.fst hc
  obtain ⟨f, hf⟩ := DoubleRecognition.swap (partners c.fst b.snd c.snd)
  refine ⟨(g.prodCongr (Homeomorph.refl I)).trans f, ?_, fun z hz ↦ ?_⟩
  · have e : g.prodCongr (Homeomorph.refl I) b = (c.fst, b.snd) := Prod.ext hg rfl
    rw [Homeomorph.trans_apply, e, hf, Equiv.swap_apply_left]
  · have e : g.prodCongr (Homeomorph.refl I) z = z := Prod.ext (hfix z.fst hz) rfl
    have hc' : c.fst ∈ U := hc
    rw [Homeomorph.trans_apply, e, hf, Equiv.swap_apply_of_ne_of_ne
      (fun h : z = (c.fst, b.snd) ↦ hz (show z.fst ∈ U by rw [h]; exact hc'))
      (fun h : z = (c.fst, c.snd) ↦ hz (show z.fst ∈ U by rw [h]; exact hc'))]

/-- Indiscrete products preserve having finitely many homeomorphism orbits. -/
theorem finitelyManyOrbits_prod [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (X × I) := by
  rcases isEmpty_or_nonempty I with _ | ⟨⟨i⟩⟩
  · exact finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
      ⟨∅, finite_empty, fun a ↦ isEmptyElim a.snd⟩
  obtain ⟨S, hS, hc⟩ := (finitelyManyOrbitsSpace_iff_exists_finite_set (X := X)).mp ‹_›
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨(fun x ↦ (x, i)) '' S, hS.image _, fun a ↦ ?_⟩
  obtain ⟨s, hs, g, hg⟩ := hc a.fst
  obtain ⟨h, hh⟩ := exists_lift g s i a.snd
  exact ⟨(s, i), ⟨s, hs, rfl⟩, h, hh.trans (by rw [hg])⟩

/-- Over a T₀ space an indiscrete product reflects homogeneity. -/
theorem homogeneous_of_prod [T0Space X] [Nonempty I] [HomogeneousSpace (X × I)] :
    HomogeneousSpace X :=
  homogeneous_of_shadows Prod.fst_surjective
    (shadows_of_t0 (isInducing_fst (I := I)) Prod.fst_surjective)

/-- Over a T₀ space an indiscrete product reflects bihomogeneity. -/
theorem bihomogeneous_of_prod [T0Space X] [Nonempty I] [BihomogeneousSpace (X × I)] :
    BihomogeneousSpace X :=
  bihomogeneous_of_shadows Prod.fst_surjective
    (shadows_of_t0 (isInducing_fst (I := I)) Prod.fst_surjective)

/-- Over a T₀ space an indiscrete product reflects openness of orbits. -/
theorem openOrbits_of_prod [T0Space X] [Nonempty I] [OpenOrbitsSpace (X × I)] :
    OpenOrbitsSpace X :=
  openOrbits_of_shadows (isInducing_fst (I := I)) Prod.fst_surjective
    (shadows_of_t0 isInducing_fst Prod.fst_surjective)

/-- Over a T₀ space an indiscrete product reflects having finitely many orbits. -/
theorem finitelyManyOrbits_of_prod [T0Space X] [Nonempty I]
    [FinitelyManyOrbitsSpace (X × I)] : FinitelyManyOrbitsSpace X :=
  finitelyManyOrbits_of_shadows Prod.fst_surjective
    (shadows_of_t0 (isInducing_fst (I := I)) Prod.fst_surjective)

/-- Over a T₀ space an indiscrete product reflects strong local homogeneity. -/
theorem stronglyLocallyHomogeneous_of_prod [T0Space X] [Nonempty I]
    [StronglyLocallyHomogeneousSpace (X × I)] : StronglyLocallyHomogeneousSpace X :=
  stronglyLocallyHomogeneous_of_inducing (isInducing_fst (I := I)) Prod.fst_surjective

end Product

/-! ### Finite indiscrete factors, with no separation assumption -/

section FiniteFactor

variable {X : Type u} {I : Type u} [TopologicalSpace X] [TopologicalSpace I]
  [IndiscreteTopology I] [Finite I] [Nonempty I]

omit [TopologicalSpace I] [IndiscreteTopology I] in
private theorem nonempty_equiv_of_prod {A B : Type u} (e : Nonempty (A × I ≃ B × I)) :
    Nonempty (A ≃ B) := by
  obtain ⟨e⟩ := e
  obtain ⟨i⟩ := ‹Nonempty I›
  have hI : Nat.card I ≠ 0 := Nat.card_ne_zero.mpr ⟨inferInstance, inferInstance⟩
  rcases finite_or_infinite A with hA | hA
  · have : Finite B := by
      have : Finite (B × I) := Finite.of_equiv _ e
      exact Finite.of_injective (fun b : B ↦ (b, i)) fun _ _ h ↦ congrArg Prod.fst h
    have h := Nat.card_congr e
    rw [Nat.card_prod, Nat.card_prod] at h
    exact ⟨(Finite.card_eq.mp (Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hI) h)).some⟩
  have : Infinite B := by
    refine not_finite_iff_infinite.mp fun _ ↦ ?_
    have : Finite (A × I) := Finite.of_equiv _ e.symm
    have : Finite A := Finite.of_injective (fun a : A ↦ (a, i)) fun _ _ h ↦ congrArg Prod.fst h
    exact not_finite A
  have key (C : Type u) [Infinite C] : Cardinal.mk (C × I) = Cardinal.mk C := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    exact Cardinal.mul_eq_left (Cardinal.aleph0_le_mk C)
      (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_mk C)) (Cardinal.mk_ne_zero I)
  exact Cardinal.eq.mp ((key A).symm.trans ((Cardinal.mk_congr e).trans (key B)))

/-- Homeomorphisms of a product with a finite indiscrete space are shadowed by
homeomorphisms of the base, whatever the base. -/
theorem shadows_finite : Shadows (Prod.fst : X × I → X) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  have hfst {a b : X × I} : Inseparable a b ↔ Inseparable a.fst b.fst :=
    (isInducing_fst (X := X) (I := I)).inseparable_iff.symm
  let F : SeparationQuotient (X × I) ≃ₜ SeparationQuotient X :=
    { toFun := lift (mk ∘ Prod.fst) fun _ _ hab ↦ mk_eq_mk.mpr (hfst.mp hab)
      invFun := lift (fun x ↦ mk (x, i)) fun _ _ hab ↦ mk_eq_mk.mpr (hfst.mpr hab)
      left_inv := surjective_mk.forall.mpr fun a ↦ mk_eq_mk.mpr (hfst.mpr (.refl a.fst))
      right_inv := surjective_mk.forall.mpr fun _ ↦ rfl
      continuous_toFun := continuous_lift (continuous_mk.comp continuous_fst)
      continuous_invFun := continuous_lift (continuous_mk.comp (by fun_prop)) }
  let e := F.symm.trans ((QuotientLifts.descend h).trans F)
  have fibre (x : X) : Nonempty ({y : X × I // mk y = mk (x, i)} ≃
      {z : X // mk z = mk x} × I) := by
    refine ⟨(Equiv.subtypeEquivRight fun y ↦ ?_).trans
      (Equiv.prodSubtypeFstEquivSubtypeProd (p := fun z : X ↦ mk z = mk x))⟩
    rw [mk_eq_mk, mk_eq_mk, hfst]
  have he : QuotientLifts.Preserves e := by
    intro q
    obtain ⟨x, rfl⟩ := surjective_mk q
    obtain ⟨d⟩ := QuotientLifts.preserves_descend h (mk (x, i))
    obtain ⟨a⟩ := fibre x
    obtain ⟨b⟩ := fibre (h (x, i)).fst
    have hb : mk (h (x, i)) = mk ((h (x, i)).fst, i) := mk_eq_mk.mpr (hfst.mpr (.refl _))
    exact nonempty_equiv_of_prod (I := I)
      ⟨a.symm.trans (d.trans ((Equiv.subtypeEquivRight fun y ↦ by
        rw [QuotientLifts.descend_mk, hb]).trans b))⟩
  obtain ⟨g, hg⟩ := (QuotientLifts.lift_iff e).mpr he
  refine ⟨g, fun ⟨x, j⟩ ↦ ?_⟩
  have h1 : Inseparable (g x) (h (x, i)).fst :=
    mk_eq_mk.mp (congrArg (fun k : SeparationQuotient X ≃ₜ SeparationQuotient X ↦ k (mk x)) hg)
  exact h1.trans (hfst.mp ((partners x i j).map h.continuous))

/-- A product with a finite indiscrete space reflects homogeneity. -/
theorem homogeneous_of_finite_prod [HomogeneousSpace (X × I)] : HomogeneousSpace X :=
  homogeneous_of_shadows Prod.fst_surjective (shadows_finite (I := I))

/-- A product with a finite indiscrete space reflects bihomogeneity. -/
theorem bihomogeneous_of_finite_prod [BihomogeneousSpace (X × I)] : BihomogeneousSpace X :=
  bihomogeneous_of_shadows Prod.fst_surjective (shadows_finite (I := I))

/-- A product with a finite indiscrete space reflects openness of orbits. -/
theorem openOrbits_of_finite_prod [OpenOrbitsSpace (X × I)] : OpenOrbitsSpace X :=
  openOrbits_of_shadows (isInducing_fst (I := I)) Prod.fst_surjective shadows_finite

/-- A product with a finite indiscrete space reflects having finitely many orbits. -/
theorem finitelyManyOrbits_of_finite_prod [FinitelyManyOrbitsSpace (X × I)] :
    FinitelyManyOrbitsSpace X :=
  finitelyManyOrbits_of_shadows Prod.fst_surjective (shadows_finite (I := I))

end FiniteFactor

/-- If the indiscrete double has countably many homeomorphisms, the space is finite. -/
theorem finite_of_countable_double {X : Type u} [TopologicalSpace X]
    [CountableHomeomorphismGroup (IndiscreteDouble X)] : Finite X := by
  refine (IndiscreteProd.finite_base (X := X) (I := IndiscreteBool.{u})).resolve_right fun _ ↦ ?_
  exact Bool.false_ne_true (congrArg IndiscreteBool.val
    (Subsingleton.elim (⟨false⟩ : IndiscreteBool.{u}) ⟨true⟩))

/-! ### Single-point blow-ups by an indiscrete fibre -/

section BlowUpBy

open SinglePointBlowUpBy

variable {X I : Type u} [TopologicalSpace X]

private theorem dup_partners (h : Nonempty X) (i j : I) :
    Inseparable (dup h i : SinglePointBlowUpBy X I) (dup h j) :=
  isInducing_retract.inseparable_iff.mp (.refl _)

/-- An infinite blown-up fibre gives uncountably many homeomorphisms, two which
do not commute and one of infinite order. -/
theorem blowUp_infinite_actions [Nonempty X] [Infinite I] :
    (¬ CountableHomeomorphismGroup (SinglePointBlowUpBy X I)) ∧
      (¬ AbelianHomeomorphismGroup (SinglePointBlowUpBy X I)) ∧
      ¬ TorsionHomeomorphismGroup (SinglePointBlowUpBy X I) := by
  have hX : Nonempty X := inferInstance
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have hn : ¬ Finite (HomeoGroups.Fiber (𝓝 (dup hX i : SinglePointBlowUpBy X I))) := by
    intro h
    let f : I → HomeoGroups.Fiber (𝓝 (dup hX i : SinglePointBlowUpBy X I)) :=
      fun j ↦ ⟨dup hX j, dup_partners hX j i⟩
    have : Finite I := Finite.of_injective f fun _ _ he ↦ (dup.inj (congrArg Subtype.val he))
    exact not_finite I
  exact ⟨fun _ ↦ hn (HomeoGroups.finite_fiber _),
    fun _ ↦ hn (HomeoGroups.finite_fiber_abelian _),
    fun _ ↦ hn (HomeoGroups.finite_fiber_torsion _)⟩

/-- With an infinite blown-up fibre all point stabilizers are nontrivial. -/
theorem blowUp_stabilizers [Infinite I] (a : SinglePointBlowUpBy X I) :
    ∃ f : SinglePointBlowUpBy X I ≃ₜ SinglePointBlowUpBy X I,
      f a = a ∧ f ≠ Homeomorph.refl _ := by
  classical
  have hX : Nonempty X := by
    cases a with
    | dup h _ => exact h
    | of x => exact ⟨x⟩
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  have pick (s : Finset (SinglePointBlowUpBy X I)) : ∃ j : I, dup hX j ∉ s := by
    have hinj : Injective (fun j : I ↦ (dup hX j : SinglePointBlowUpBy X I)) :=
      fun _ _ h ↦ dup.inj h
    obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (s.preimage _ hinj.injOn)
    exact ⟨j, fun h ↦ hj (Finset.mem_preimage.mpr h)⟩
  obtain ⟨j, hj⟩ := pick {a}
  obtain ⟨k, hk⟩ := pick {a, dup hX j}
  rw [Finset.mem_singleton] at hj
  rw [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
  obtain ⟨f, hf⟩ := DoubleRecognition.swap (dup_partners hX j k)
  refine ⟨f, ?_, fun h ↦ hk.right ?_⟩
  · rw [hf, Equiv.swap_apply_of_ne_of_ne (Ne.symm hj) (Ne.symm hk.left)]
  · have := hf (dup hX j)
    rw [h, Equiv.swap_apply_left] at this
    exact this.symm

/-- Over a T₀ space a blow-up preserves having a compact-open topological
homeomorphism group. -/
theorem blowUp_compactOpen [T0Space X] [CompactOpenHomeoGroup X] :
    CompactOpenHomeoGroup (SinglePointBlowUpBy X I) :=
  compactOpenHomeoGroup_of_inducing_surjection isInducing_retract retract_surjective

/-- A homogeneous blow-up of a T₀ space has a base with at most one point. -/
theorem subsingleton_of_homogeneous_blowUp [T0Space X] [Infinite I]
    [HomogeneousSpace (SinglePointBlowUpBy X I)] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  have hX : Nonempty X := ⟨x⟩
  have h : IndiscreteFibres (fun z : X ↦ Cardinal.mk
      {w : SinglePointBlowUpBy X I // retract w = z}) retract :=
    ⟨isInducing_retract, retract_surjective, fun _ ↦ rfl⟩
  have size := (h.homogeneous_iff.mp inferInstance).right
  have big : Nontrivial {w : SinglePointBlowUpBy X I // retract w = Classical.choice hX} := by
    obtain ⟨i, j, hij⟩ := exists_pair_ne I
    exact ⟨⟨dup hX i, rfl⟩, ⟨dup hX j, rfl⟩,
      fun e ↦ hij (dup.inj (congrArg Subtype.val e))⟩
  have only (z : X) : z = Classical.choice hX := by
    by_contra hz
    have one : Subsingleton {w : SinglePointBlowUpBy X I // retract w = z} := by
      have key (w : SinglePointBlowUpBy X I) (hw : retract w = z) : w = of z := by
        cases w with
        | dup _ _ => exact absurd hw.symm hz
        | of v => exact congrArg of hw
      exact ⟨fun a b ↦ Subtype.ext
        ((key a.val a.property).trans (key b.val b.property).symm)⟩
    obtain ⟨e⟩ := Cardinal.eq.mp (size (Classical.choice hX) z)
    exact not_subsingleton _ (e.injective.subsingleton)
  exact (only x).trans (only y).symm

/-- Over a T₀ space a blow-up reflects openness of orbits. -/
theorem openOrbits_of_blowUp [T0Space X] [OpenOrbitsSpace (SinglePointBlowUpBy X I)] :
    OpenOrbitsSpace X :=
  openOrbits_of_shadows (isInducing_retract (I := I)) retract_surjective
    (shadows_of_t0 isInducing_retract retract_surjective)

/-- Over a T₀ space a blow-up reflects having finitely many orbits. -/
theorem finitelyManyOrbits_of_blowUp [T0Space X]
    [FinitelyManyOrbitsSpace (SinglePointBlowUpBy X I)] : FinitelyManyOrbitsSpace X :=
  finitelyManyOrbits_of_shadows retract_surjective
    (shadows_of_t0 (isInducing_retract (I := I)) retract_surjective)

/-- Over a T₀ space a blow-up reflects strong local homogeneity. -/
theorem stronglyLocallyHomogeneous_of_blowUp [T0Space X]
    [StronglyLocallyHomogeneousSpace (SinglePointBlowUpBy X I)] :
    StronglyLocallyHomogeneousSpace X :=
  stronglyLocallyHomogeneous_of_inducing (isInducing_retract (I := I)) retract_surjective

end BlowUpBy

/-! ### The blow-up by one extra point -/

section BlowUpOne

open SinglePointBlowUp

variable {X : Type u} [TopologicalSpace X]

/-- Over a T₀ space the one-point blow-up preserves having a compact-open
topological homeomorphism group. -/
theorem one_compactOpen [T0Space X] [CompactOpenHomeoGroup X] :
    CompactOpenHomeoGroup (SinglePointBlowUp X) :=
  compactOpenHomeoGroup_of_inducing_surjection isInducing_retract retract_surjective

/-- Over a T₀ space the one-point blow-up reflects openness of orbits. -/
theorem openOrbits_of_one [T0Space X] [OpenOrbitsSpace (SinglePointBlowUp X)] :
    OpenOrbitsSpace X :=
  openOrbits_of_shadows isInducing_retract retract_surjective
    (shadows_of_t0 isInducing_retract retract_surjective)

/-- Over a T₀ space the one-point blow-up reflects having finitely many orbits. -/
theorem finitelyManyOrbits_of_one [T0Space X]
    [FinitelyManyOrbitsSpace (SinglePointBlowUp X)] : FinitelyManyOrbitsSpace X :=
  finitelyManyOrbits_of_shadows retract_surjective
    (shadows_of_t0 isInducing_retract retract_surjective)

/-- Over a T₀ space the one-point blow-up reflects strong local homogeneity. -/
theorem stronglyLocallyHomogeneous_of_one [T0Space X]
    [StronglyLocallyHomogeneousSpace (SinglePointBlowUp X)] :
    StronglyLocallyHomogeneousSpace X :=
  stronglyLocallyHomogeneous_of_inducing isInducing_retract retract_surjective

/-- A homeomorphism of the blow-up fixing the added point restricts to the base. -/
private theorem restrict (h : Nonempty X) (f : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X)
    (hf : f (dup h) = dup h) : ∃ g : X ≃ₜ X, ∀ x, f (of x) = of (g x) := by
  have key (e : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X) (he : e (dup h) = dup h) :
      ∃ g : X → X, Continuous g ∧ ∀ x, e (of x) = of (g x) := by
    have hx (x : X) : ∃ y, e (of x) = of y := by
      cases hc : e (of x) with
      | dup _ => exact nomatch e.injective (hc.trans he.symm)
      | of y => exact ⟨y, rfl⟩
    choose g hg using hx
    refine ⟨g, isEmbedding_of.continuous_iff.mpr ?_, hg⟩
    exact (e.continuous.comp continuous_of).congr hg
  obtain ⟨g, gc, hg⟩ := key f hf
  obtain ⟨g', gc', hg'⟩ := key f.symm (by rw [f.symm_apply_eq, hf])
  refine ⟨{ toFun := g, invFun := g', continuous_toFun := gc, continuous_invFun := gc'
            left_inv := fun x ↦ of_injective ?_
            right_inv := fun x ↦ of_injective ?_ }, hg⟩
  · rw [← hg', ← hg, f.symm_apply_apply]
  · rw [← hg, ← hg', f.apply_symm_apply]

private theorem code [CountableHomeomorphismGroup X] (h : Nonempty X) :
    ∃ (S : Set (SinglePointBlowUp X)) (c : (SinglePointBlowUp X ≃ₜ SinglePointBlowUp X) →
      S × (X ≃ₜ X)), S.Finite ∧ Injective c := by
  let S : Set (SinglePointBlowUp X) :=
    range fun f : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X ↦ f (dup h)
  have hS : S.Finite := by
    refine (((HomeoGroups.finite_inseparable_points (X := X)).union
      (finite_singleton (Classical.choice h))).image of |>.union
        (finite_singleton (dup h))).subset ?_
    rintro _ ⟨f, rfl⟩
    have h0 : Inseparable (dup h) (of (Classical.choice h)) :=
      isInducing_retract.inseparable_iff.mp (.refl _)
    have h1 := h0.map f.continuous
    have h2 : f (of (Classical.choice h)) ≠ f (dup h) := f.injective.ne fun e ↦ nomatch e
    change f (dup h) ∈ _
    generalize f (of (Classical.choice h)) = b at h1 h2
    generalize f (dup h) = a at h1 h2 ⊢
    cases a with
    | dup _ => exact Or.inr rfl
    | of x =>
      refine Or.inl (mem_image_of_mem of ?_)
      have h3 := h1.map (continuous_retract (X := X))
      cases b with
      | dup _ =>
        by_cases hx : x = Classical.choice h
        · exact Or.inr hx
        exact Or.inl ⟨_, Ne.symm hx, h3⟩
      | of y => exact Or.inl ⟨y, fun e ↦ h2 (congrArg of e), h3⟩
  choose k hk using fun a : S ↦ a.property
  let a (f : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X) : S := ⟨f (dup h), f, rfl⟩
  have hfix (f : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X) :
      (f.trans (k (a f)).symm) (dup h) = dup h := by
    rw [Homeomorph.trans_apply, (k (a f)).symm_apply_eq]
    exact (hk (a f)).symm
  choose g hg using fun f ↦ restrict h (f.trans (k (a f)).symm) (hfix f)
  refine ⟨S, fun f ↦ (a f, g f), hS, fun f f' e ↦ ?_⟩
  have ea : a f = a f' := congrArg Prod.fst e
  have eg : g f = g f' := congrArg Prod.snd e
  have hr : f.trans (k (a f)).symm = f'.trans (k (a f')).symm := by
    refine Homeomorph.ext fun z ↦ ?_
    cases z with
    | dup h' => exact (hfix f).trans (hfix f').symm
    | of x => rw [hg, hg, eg]
  refine Homeomorph.ext fun z ↦ (k (a f)).symm.injective ?_
  have := congrArg (fun q : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X ↦ q z) hr
  rw [ea] at this ⊢
  exact this

private theorem empty_finite (h : ¬ Nonempty X) :
    Finite (SinglePointBlowUp X ≃ₜ SinglePointBlowUp X) := by
  have : IsEmpty (SinglePointBlowUp X) := ⟨fun z ↦ by
    cases z with
    | dup h' => exact h h'
    | of x => exact h ⟨x⟩⟩
  exact Finite.of_injective (fun _ ↦ ()) fun f g _ ↦ Homeomorph.ext fun z ↦ isEmptyElim z

/-- The one-point blow-up preserves having countably many homeomorphisms. -/
theorem one_countable [CountableHomeomorphismGroup X] :
    CountableHomeomorphismGroup (SinglePointBlowUp X) := by
  constructor
  by_cases h : Nonempty X
  · obtain ⟨S, c, hS, hc⟩ := code h
    have := hS.to_subtype
    have : Countable (X ≃ₜ X) := CountableHomeomorphismGroup.out
    exact hc.countable
  have := empty_finite h
  infer_instance

/-- The one-point blow-up preserves having finitely many homeomorphisms. -/
theorem one_finite [FiniteHomeomorphismGroup X] :
    FiniteHomeomorphismGroup (SinglePointBlowUp X) := by
  constructor
  by_cases h : Nonempty X
  · have : Finite (X ≃ₜ X) := FiniteHomeomorphismGroup.out
    have : CountableHomeomorphismGroup X := ⟨inferInstance⟩
    obtain ⟨S, c, hS, hc⟩ := code h
    have := hS.to_subtype
    exact Finite.of_injective c hc
  exact empty_finite h

/-- The number of points of the blow-up over a point of the base. -/
private noncomputable abbrev size (x : X) : Cardinal :=
  Cardinal.mk {w : SinglePointBlowUp X // retract w = x}

private theorem fibres : IndiscreteFibres (size (X := X)) retract :=
  ⟨isInducing_retract, retract_surjective, fun _ ↦ rfl⟩

omit [TopologicalSpace X] in
private theorem size_of_ne (h : Nonempty X) {x : X} (hx : x ≠ Classical.choice h) :
    size x = 1 := by
  refine Cardinal.eq_one_iff_unique.mpr ⟨⟨fun a b ↦ Subtype.ext ?_⟩, ⟨⟨of x, rfl⟩⟩⟩
  have key (w : SinglePointBlowUp X) (hw : retract w = x) : w = of x := by
    cases w with
    | dup _ => exact absurd hw.symm hx
    | of v => exact congrArg of hw
  exact (key a.val a.property).trans (key b.val b.property).symm

omit [TopologicalSpace X] in
private theorem size_choice (h : Nonempty X) : size (Classical.choice h) = 2 := by
  refine Cardinal.mk_eq_two_iff.mpr ⟨⟨dup h, rfl⟩, ⟨of (Classical.choice h), rfl⟩,
    fun e ↦ (nomatch congrArg Subtype.val e), eq_univ_of_forall fun w ↦ ?_⟩
  obtain ⟨w, hr⟩ := w
  cases w with
  | dup _ => exact Or.inl rfl
  | of v => exact Or.inr (Subtype.ext (congrArg of hr))

omit [TopologicalSpace X] in
private theorem eq_choice (h : Nonempty X) {x : X} (hx : size x ≠ 1) :
    x = Classical.choice h := by
  by_contra hn
  exact hx (size_of_ne h hn)

private theorem fixes (h : Nonempty X) (d : X ≃ₜ X) (hd : ∀ x, size x = size (d x)) :
    d (Classical.choice h) = Classical.choice h := by
  refine eq_choice h ?_
  rw [← hd, size_choice h]
  norm_num

/-- A homogeneous one-point blow-up of a T₀ space has a base with at most one
point. -/
theorem subsingleton_of_homogeneous_one [T0Space X]
    [HomogeneousSpace (SinglePointBlowUp X)] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  have h : Nonempty X := ⟨x⟩
  have same := ((fibres (X := X)).homogeneous_iff.mp inferInstance).right
  have only (z : X) : z = Classical.choice h := by
    refine eq_choice h ?_
    rw [same z (Classical.choice h), size_choice h]
    norm_num
  exact (only x).trans (only y).symm

/-- Over a T₀ space the one-point blow-up preserves commutativity of the
homeomorphism group. -/
theorem one_abelian [T0Space X] [AbelianHomeomorphismGroup X] :
    AbelianHomeomorphismGroup (SinglePointBlowUp X) := by
  refine (IndiscreteFibres.abelian_iff (fibres (X := X))).mpr
    ⟨fun d f _ _ ↦ AbelianHomeomorphismGroup.out d f, fun x hx ↦ ?_⟩
  have h : Nonempty X := ⟨x⟩
  obtain rfl := eq_choice h hx
  exact ⟨size_choice h, fixes h⟩

/-- Over a T₀ space the one-point blow-up preserves torsion of the
homeomorphism group. -/
theorem one_torsion [T0Space X] [TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (SinglePointBlowUp X) := by
  refine (IndiscreteFibres.torsion_iff (fibres (X := X))).mpr
    ⟨⟨2, fun x ↦ ?_⟩, fun d _ ↦ TorsionHomeomorphismGroup.out d⟩
  have h : Nonempty X := ⟨x⟩
  by_cases hx : x = Classical.choice h
  · rw [hx, size_choice h]
    norm_num
  · rw [size_of_ne h hx]
    norm_num

/-- The one-point blow-up of a nonempty rigid space has a point fixed by no
nonidentity homeomorphism. -/
theorem one_trivial_stabilizer [Nonempty X] [RigidSpace X] :
    ¬ ∀ p : SinglePointBlowUp X,
      ∃ e : SinglePointBlowUp X ≃ₜ SinglePointBlowUp X, e p = p ∧ e ≠ Homeomorph.refl _ := by
  have : T0Space X := RigidT0.t0Space_of_rigidSpace
  have h : Nonempty X := inferInstance
  have hn : ¬ T0Space (SinglePointBlowUp X) := by
    intro _
    have hi : Inseparable (dup h) (of (Classical.choice h)) :=
      isInducing_retract.inseparable_iff.mp (.refl _)
    exact nomatch hi.eq
  exact ((fibres (X := X)).trivial_stabilizer_iff hn).mpr
    ⟨fun d _ ↦ RigidSpace.out d, _, size_choice h, fun z hz ↦ size_of_ne h hz⟩

end BlowUpOne

end TopologyByExample.IndiscreteHomeo
