/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Spaces.CWManifoldLandmarks
import all TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# The two-pole extension

Two open extensions of a space glued along the original space form a
cover by two contractible open sets. The Mayer–Vietoris sequence shifts
positive homology up by one degree. Applied twice to the cofinite naturals
this gives a simply connected space with infinitely generated second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The union of two open extensions with their original subspaces identified. -/
inductive TwoPoleExtension (X : Type*)
  /-- An original point. -/
  | base (x : X)
  /-- One of the two new points. -/
  | pole (b : Bool)

namespace TwoPoleExtension

variable {X Y : Type*}

instance : Nonempty (TwoPoleExtension X) := ⟨pole true⟩

instance : Nontrivial (TwoPoleExtension X) := ⟨pole true, pole false, by simp⟩

instance [Countable X] : Countable (TwoPoleExtension X) := by
  apply Function.Surjective.countable (f := Sum.elim base pole)
  rintro (x | b)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr b, rfl⟩

instance [Infinite X] : Infinite (TwoPoleExtension X) :=
  Infinite.of_injective base (fun _ _ h ↦ base.inj h)

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (TwoPoleExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ b, pole b ∈ U → ∀ x, base x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun b hb x ↦ ⟨hu.2 b hb.1 x, hv.2 b hb.2 x⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro b ⟨U, hU, hb⟩ x
    exact ⟨U, hU, (hs _ hU).2 b hb x⟩

/-- The original space embeds as an open subspace. -/
theorem openEmbedding : IsOpenEmbedding (base : X → TwoPoleExtension X) := by
  have hi : Function.Injective (base : X → TwoPoleExtension X) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi
    fun U hU ↦ ⟨?_, by simp⟩
  rwa [preimage_image_eq _ hi]

private def extend (f : X → Y) : TwoPoleExtension X → TwoPoleExtension Y
  | base x => base (f x)
  | pole b => pole b

private theorem continuous_extend (f : C(X, Y)) : Continuous (extend f) :=
  continuous_def.mpr fun _ hu ↦
    ⟨hu.1.preimage f.continuous, fun b hb x ↦ hu.2 b hb (f x)⟩

/-- A homeomorphism extends by matching the two poles. -/
def congr (e : X ≃ₜ Y) : TwoPoleExtension X ≃ₜ TwoPoleExtension Y where
  toFun := extend e
  invFun := extend e.symm
  left_inv := by rintro (x | b) <;> simp [extend]
  right_inv := by rintro (y | b) <;> simp [extend]
  continuous_toFun := continuous_extend e.toContinuousMap
  continuous_invFun := continuous_extend e.symm.toContinuousMap

private def patch (X : Type*) (b : Bool) : Set (TwoPoleExtension X) := {pole (!b)}ᶜ

private theorem open_patch (b : Bool) : IsOpen (patch X b) := by
  refine ⟨?_, by simp [patch]⟩
  have he : base ⁻¹' patch X b = univ := by ext; simp [patch]
  rw [he]
  exact isOpen_univ

omit [TopologicalSpace X] in
private theorem cover : patch X false ∪ patch X true = univ := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp [patch]

omit [TopologicalSpace X] in
private theorem overlap : patch X false ∩ patch X true = range base := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp [patch]

private theorem contractible_patch (b : Bool) : ContractibleSpace (patch X b) := by
  let p : patch X b := ⟨pole b, by cases b <;> simp [patch]⟩
  refine SpecializationContractions.contractible_of_extremum p (.inl fun x ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  rcases x with ⟨x | c, hx⟩
  · exact specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp x
  have : c = b := by cases c <;> cases b <;> simp_all [patch]
  subst c
  exact specializes_rfl

/-- The two poles can be joined through any point of the nonempty original space. -/
theorem pathConnected [Nonempty X] : PathPreconnectedSpace (TwoPoleExtension X) := by
  have hp (b) : IsPathConnected (patch X b) := by
    have := contractible_patch (X := X) b
    exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hn : (patch X false ∩ patch X true).Nonempty := by
    rw [overlap]
    exact range_nonempty _
  have : PathConnectedSpace (TwoPoleExtension X) :=
    pathConnectedSpace_iff_univ.mpr ((cover (X := X)) ▸ (hp false).union (hp true) hn)
  exact inferInstance

/-- A path connected nonempty original space gives a simply connected extension. -/
theorem simplyConnected [Nonempty X] [PathPreconnectedSpace X] :
    SimplyConnectedSpace (TwoPoleExtension X) := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : PathConnectedSpace (patch X false ∩ patch X true : Set _) := by
    rw [overlap]
    exact isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range openEmbedding.continuous)
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  have : SimplyConnectedSpace (patch X false) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (patch X true) := SimplyConnectedSpace.ofContractible _
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_patch false) (open_patch true) cover

/-- Mayer–Vietoris shifts all positive singular homology up one degree. -/
theorem shifted (R : Type) [CommRing R] (X : Type*) [TopologicalSpace X]
    (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology R (TwoPoleExtension X) (n + 1) ≃ₗ[R] SingularHomology R X n) := by
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  let e := mayerVietorisIsoOfContractibleCover R (open_patch (X := X) false) (open_patch true)
    cover hn
  have he : Nonempty ((patch X false ∩ patch X true : Set _) ≃ₜ X) := by
    rw [overlap]
    exact ⟨openEmbedding.isEmbedding.toHomeomorph.symm⟩
  exact ⟨e.trans (homotopyEquivSingularHomologyEquiv R he.some.toHomotopyEquiv n)⟩

/-- Every open cover admits a subcover of at most two members, one per pole. -/
theorem pair_subcover {ι : Type*} (U : ι → Set (TwoPoleExtension X))
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ i j, U i ∪ U j = univ := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole true) : pole true ∈ ⋃ i, U i)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole false) : pole false ∈ ⋃ i, U i)
  refine ⟨i, j, eq_univ_of_forall ?_⟩
  rintro (x | _ | _)
  · exact Or.inl ((ho i).2 true hi x)
  · exact Or.inr hj
  exact Or.inl hi

/-- The two poles force compactness, irrespective of the original space. -/
theorem compact : CompactSpace (TwoPoleExtension X) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho (eq_univ_of_univ_subset hc)
  exact ⟨{i, j}, by simp [h]⟩

/-- The covering dimension is always at most one. -/
theorem dimension : DimAtMostOneSpace (TwoPoleExtension X) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho hc
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> simp
  · rcases (h.symm ▸ mem_univ x : x ∈ U i ∪ U j) with hi | hj
    · exact mem_iUnion.mpr ⟨i, by simpa [V] using hi⟩
    exact mem_iUnion.mpr ⟨j, by simpa [V] using hj⟩
  have hs : {k | x ∈ V k} ⊆ {i, j} := by
    intro k hk
    by_contra hn
    exact (show x ∉ V k from by simp [V, show ¬(k = i ∨ k = j) from hn]) hk
  apply (ncard_le_ncard hs).trans
  by_cases he : i = j
  · simp [he]
  rw [ncard_pair he]

/-- Torsion in integral homology persists when the poles are adjoined. -/
theorem torsionFree (h : TorsionFreeHomologySpace (TwoPoleExtension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have hm : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) hm
  | succ n =>
    let e := (shifted ℤ X (n + 1) (by omega)).some.symm
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Adding another pair of poles to the cofinite suspension gives infinitely
generated second homology. -/
theorem not_moduleFinite :
    ¬Module.Finite ℤ (SingularHomology ℤ (TwoPoleExtension CofiniteSuspension.Space) 2) := by
  intro h
  exact CofiniteSuspension.not_moduleFinite
    (Module.Finite.equiv (shifted ℤ CofiniteSuspension.Space 1 le_rfl).some)

/-- The extension of the cofinite suspension has infinitely generated homology. -/
theorem not_fg :
    ¬FinitelyGeneratedHomologySpace (TwoPoleExtension CofiniteSuspension.Space) :=
  fun h ↦ not_moduleFinite (h.fg 2)

end TopologyByExample.TwoPoleExtension
