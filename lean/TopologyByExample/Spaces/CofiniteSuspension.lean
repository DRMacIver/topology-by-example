/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BouquetCore
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Spaces.CWWedgeBase
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Theorems.CWComplexExclusionsBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SpecializationContractions
import TopologyByExample.Theorems.TinyBundle041
import Mathlib.Tactic.TypeStar

/-!
# A Noetherian space with infinitely generated fundamental group

Two path connected open sets whose intersection has infinitely many
path components give an obstruction to finite generation of first homology.
We apply it to two copies of the excluded point extension of the cofinite
naturals glued along their common open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A path connected space whose fundamental group at a point is finitely generated
has finitely generated first homology. -/
theorem moduleFinite_firstHomology_of_fg_pi1 [PathConnectedSpace X] (x : X)
    [Group.FG (FundamentalGroup X x)] : Module.Finite ℤ (SingularHomology ℤ X 1) := by
  let H := SingularHomology ℤ X 1
  let f := (hurewiczH1 x).toMonoidHom.comp (Group.Abelianization.of : FundamentalGroup X x →* _)
  have hf : Function.Surjective f :=
    (hurewiczH1 x).surjective.comp (Group.Abelianization.surjective_of _)
  have hfg : AddGroup.FG H := AddGroup.fg_iff_mul_fg.mpr (Group.fg_of_surjective hf)
  have hm : H.isModule = AddCommGroup.toIntModule (↑H : Type _) := Subsingleton.elim _ _
  exact hm.symm ▸ Module.Finite.iff_addGroup_fg.mpr hfg

/-- An open cover by two path connected sets with infinitely many path components
in the overlap forces infinitely generated first homology. -/
theorem not_moduleFinite_firstHomology_of_infinite_inter
    (R : Type) [CommRing R] [Nontrivial R] [IsNoetherianRing R] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (h : U ∪ V = univ)
    [PathConnectedSpace U] [PathConnectedSpace V] [Infinite (ZerothHomotopy (U ∩ V : Set X))] :
    ¬Module.Finite R (SingularHomology R X 1) := by
  intro hfin
  let f := mayerVietorisBoundary R hu hv h 0
  let g := mayerVietorisIn R U V 0
  have hu' : Module.Finite R (SingularHomology R U 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv R).symm
  have hv' : Module.Finite R (SingularHomology R V 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv R).symm
  have hex : Function.Exact f g.rangeRestrict := by
    intro y
    rw [Subtype.ext_iff]
    exact mayerVietoris_exact_left R hu hv h 0 y
  have hs : Function.Surjective g.rangeRestrict := by
    rintro ⟨_, a, rfl⟩
    exact ⟨a, rfl⟩
  have : Module.Finite R (SingularHomology R (U ∩ V : Set X) 0) := Module.Finite.of_exact hex hs
  have : Finite (ZerothHomotopy (U ∩ V : Set X)) :=
    (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp R (U ∩ V : Set X)))).resolve_left
        (not_subsingleton R)
  exact _root_.not_finite (ZerothHomotopy (U ∩ V : Set X))

namespace CofiniteSuspension

/-- The cofinite naturals with two excluded points. -/
inductive Space
  /-- One of the two poles. -/
  | pole (b : Bool)
  /-- A point of the equator. -/
  | equator (n : ℕ)

open Space

instance : Countable Space := by
  apply Function.Surjective.countable (f := Sum.elim pole equator)
  rintro (b | n)
  · exact ⟨.inl b, rfl⟩
  exact ⟨.inr n, rfl⟩

instance : Nonempty Space := ⟨pole true⟩

instance : Infinite Space := Infinite.of_injective equator (by simp [Function.Injective])

/-- The equator contains infinitely many points. -/
theorem notFinite : ¬Finite Space := fun _ ↦ _root_.not_finite Space

/-- The complement of the opposite pole. -/
def patch (b : Bool) : Set Space := {pole (!b)}ᶜ

private theorem pole_mem (b : Bool) : pole b ∈ patch b := by
  cases b <;> simp [patch]

private theorem equator_mem (b : Bool) (n : ℕ) : equator n ∈ patch b := by
  simp [patch]

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ ∀ b, pole b ∈ U → patch b ⊆ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, fun b hb ↦ subset_inter (hu.2 b hb.1) (hv.2 b hb.2)⟩
    rw [compl_inter]
    exact (hu.1 h.left).union (hv.1 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hU, hx⟩
      exact ((hs _ hU).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rintro b ⟨U, hU, hb⟩
    exact ((hs U hU).2 b hb).trans (subset_sUnion_of_mem hU)

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.1 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- Every subspace is compact. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- Any two nonempty open sets meet. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem patch_open (b : Bool) : IsOpen (patch b) := by
  refine ⟨fun _ ↦ by simp [patch], fun c hc ↦ ?_⟩
  have : c = b := by cases c <;> cases b <;> simp_all [patch]
  exact this ▸ Subset.rfl

private theorem patch_connected (b : Bool) : IsPathConnected (patch b) := by
  refine ⟨pole b, pole_mem _, fun x hx ↦ ?_⟩
  have h : x ⤳ pole b := specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp hx
  exact (h.joinedIn hx (pole_mem _)).symm

private theorem cover : patch true ∪ patch false = univ := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | equator n => simp [patch]

/-- Both patches are path connected and have nonempty intersection. -/
theorem pathConnected : PathPreconnectedSpace Space := by
  have : PathConnectedSpace Space := pathConnectedSpace_iff_univ.mpr
    (cover ▸ (patch_connected true).union (patch_connected false)
      ⟨equator 0, equator_mem _ _, equator_mem _ _⟩)
  exact inferInstance

private abbrev overlap : Set Space := patch true ∩ patch false

private theorem overlap_t1 : T1Space overlap := by
  constructor
  intro x
  obtain ⟨n, hn⟩ : ∃ n, x.val = equator n := by
    rcases x with ⟨b | n, hx⟩
    · cases b <;> simp [overlap, patch] at hx
    exact ⟨n, rfl⟩
  let F : Set Space := {equator n, pole true, pole false}
  have ho : IsOpen Fᶜ := by
    refine ⟨fun _ ↦ by simp [F], fun b hb ↦ ?_⟩
    cases b <;> simp [F] at hb
  have he : ({x} : Set overlap) = Subtype.val ⁻¹' F := by
    ext y
    have h₁ : y.val ≠ pole true := y.property.2
    have h₂ : y.val ≠ pole false := y.property.1
    simp [F, ← hn, Subtype.ext_iff, h₁, h₂]
  rw [he]
  exact (isOpen_compl_iff.mp ho).preimage continuous_subtypeVal

private theorem overlap_infinite : Infinite (ZerothHomotopy overlap) := by
  have := overlap_t1
  let f (n : ℕ) : overlap := ⟨equator n, equator_mem _ _, equator_mem _ _⟩
  apply Infinite.of_injective (fun n ↦ ZerothHomotopy.mk (f n))
  intro n m h
  have he : f n = f m := TotallyPathDisconnectedSpace.eq_of_joined _ _ (Quotient.exact h)
  exact equator.inj (congrArg Subtype.val he)

/-- The first integral singular homology group is not finitely generated. -/
theorem not_moduleFinite : ¬Module.Finite ℤ (SingularHomology ℤ Space 1) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (patch_connected true)
  have := isPathConnected_iff_pathConnectedSpace.mp (patch_connected false)
  have := overlap_infinite
  exact not_moduleFinite_firstHomology_of_infinite_inter ℤ (patch_open true)
    (patch_open false) cover

/-- The fundamental group is not finitely generated. -/
theorem not_fg_pi1 : ¬FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := pathConnected
  have : PathConnectedSpace Space := PathPreconnectedSpace.pathConnectedSpace
  have := h.out (pole true)
  exact not_moduleFinite (moduleFinite_firstHomology_of_fg_pi1 (pole true))

/-- Total integral homology is not finitely generated. -/
theorem not_fg_homology : ¬FinitelyGeneratedHomologySpace Space :=
  fun h ↦ not_moduleFinite (h.fg 1)

/-- The first integral homology group is nonzero. -/
theorem not_trivial : ¬TrivialFirstHomologySpace Space := by
  intro h
  have := h.out
  exact not_moduleFinite Module.Finite.of_finite

end TopologyByExample.CofiniteSuspension
