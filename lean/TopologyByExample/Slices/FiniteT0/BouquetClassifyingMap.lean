/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.IsFreeGroup
public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Homology
public import TopologyByExample.Spaces.CWWedgeLandmarks

/-!
# Maps out of bouquets representing a free fundamental group

A family of based loops defines a map out of a bouquet of circles. The
effect on fundamental groups is computed by lifting the petals to the
Cayley tree. This gives a continuous map inducing any chosen free basis
of a fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Bouquet

universe u v

variable {ι : Type u} {X : Type v} [TopologicalSpace X] {x : X}

/-- The standard path winding once along a petal, based at the common vertex. -/
def petalLoop (i : ι) : Path (center : Bouquet ι) center where
  toFun := petal i
  continuous_toFun := continuous_petal i
  source' := petal_zero i
  target' := petal_one i

/-- The Cayley-tree fundamental-group equivalence sends a positive petal to the inverse
generator, with the convention that monodromy gives a group opposite. -/
theorem fundamentalGroupMulEquiv_petal (i : ι) :
    fundamentalGroupMulEquiv (.fromPath (.mk (petalLoop i))) = (FreeGroup.of i)⁻¹ := by
  let : ContractibleSpace (CayleyTree ι) := CayleyTree.contractibleSpace
  let : SimplyConnectedSpace (CayleyTree ι) := CWComplexes.contractible_simplyConnected
  let edge : C(I, CayleyTree ι) := ⟨CayleyTree.edge 1 i, CayleyTree.continuous_edge 1 i⟩
  have hlift : CayleyTree.proj ∘ edge = petalLoop i := by
    funext t
    exact CayleyTree.proj_edge 1 i t
  have h0 : edge 0 = CayleyTree.vertex 1 := CayleyTree.edge_zero 1 i
  have h1 : edge 1 = FreeGroup.of i • CayleyTree.vertex 1 := by
    simp [edge, CayleyTree.edge_one, CayleyTree.smul_vertex]
  let b : (CayleyTree.proj (ι := ι)) ⁻¹' {center} := ⟨CayleyTree.vertex 1, rfl⟩
  have he :=
    CayleyTree.isQuotientCoveringMap_proj.fundamentalGroupToMulOpposite_apply_mk_eq
      (e := b) (g := FreeGroup.of i) hlift h0 h1
  exact congrArg (mulOppositeInvEquiv (FreeGroup ι)) he

/-- The function specified by looping along each petal. -/
@[expose] def loopValues (loops : ι → Path x x) : Bouquet ι → X
  | center => x
  | pt i r => loops i ⟨r, r.property.1.le, r.property.2.le⟩

private theorem loopValues_petal (loops : ι → Path x x) (i : ι) (t : I) :
    loopValues loops (petal i t) = loops i t := by
  by_cases ht : 0 < t.val ∧ t.val < 1
  · rw [petal_of_mem_Ioo i ht.1 ht.2]; rfl
  · rw [petal_of_not_mem_Ioo i ht]
    rcases not_and_or.mp ht with h0 | h1
    · have h : t = 0 := Subtype.ext (le_antisymm (le_of_not_gt h0) t.property.1)
      subst t
      exact (loops i).source.symm
    · have h : t = 1 := Subtype.ext (le_antisymm t.property.2 (le_of_not_gt h1))
      subst t
      exact (loops i).target.symm

/-- Map a bouquet into any based space by sending each petal along a specified loop. -/
@[expose] def mapLoops (loops : ι → Path x x) : C(Bouquet ι, X) where
  toFun := loopValues loops
  continuous_toFun := (continuous_iff _).mpr fun i ↦ by
    have h : loopValues loops ∘ petal i = loops i := funext (loopValues_petal loops i)
    rw [h]
    exact (loops i).continuous

/-- The bouquet map preserves the vertex as basepoint. -/
theorem mapLoops_center (loops : ι → Path x x) : mapLoops loops center = x := rfl

/-- On petals the bouquet map recovers the specified loops. -/
theorem mapLoops_petal (loops : ι → Path x x) (i : ι) (t : I) :
    mapLoops loops (petal i t) = loops i t :=
  loopValues_petal loops i t

/-- The induced pointed fundamental-group homomorphism sends petal classes to the specified
loop classes. -/
theorem mapOfEq_mapLoops_petal (loops : ι → Path x x) (i : ι) :
    FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
        (.fromPath (.mk (petalLoop i))) = .fromPath (.mk (loops i)) := by
  rw [FundamentalGroup.mapOfEq_apply]
  congr 1
  apply congrArg Path.Homotopic.Quotient.mk
  ext t
  exact mapLoops_petal loops i t

/-- Given a free basis of the target fundamental group, a based bouquet map induces the
chosen group isomorphism. -/
theorem exists_map_inducing_fundamentalGroup_equiv
    (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)) (hf : f center = x),
      FundamentalGroup.mapOfEq f hf = (fundamentalGroupMulEquiv.trans e).toMonoidHom := by
  classical
  have reps (i : ι) :
      ∃ l : Path x x, FundamentalGroup.fromPath (.mk l) = (e (FreeGroup.of i))⁻¹ := by
    obtain ⟨l, hl⟩ := Quotient.exists_rep ((e (FreeGroup.of i))⁻¹).asHom
    refine ⟨l, ?_⟩
    change FundamentalGroup.fromPath (.mk l) =
      FundamentalGroup.fromPath ((e (FreeGroup.of i))⁻¹).asHom
    exact congrArg FundamentalGroup.fromPath hl
  choose loops hloops using reps
  refine ⟨mapLoops loops, mapLoops_center loops, ?_⟩
  let b := fundamentalGroupMulEquiv (ι := ι)
  have h : (FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)).comp
      b.symm.toMonoidHom = e.toMonoidHom := by
    apply FreeGroup.ext_hom
    intro i
    have hp : b.symm (FreeGroup.of i) = (FundamentalGroup.fromPath (.mk (petalLoop i)))⁻¹ := by
      apply b.injective
      rw [map_inv, MulEquiv.apply_symm_apply]
      change FreeGroup.of i = (fundamentalGroupMulEquiv (.fromPath (.mk (petalLoop i))))⁻¹
      rw [fundamentalGroupMulEquiv_petal, inv_inv]
    change FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
        (b.symm (FreeGroup.of i)) = e (FreeGroup.of i)
    rw [hp, map_inv, mapOfEq_mapLoops_petal, hloops, inv_inv]
  apply MonoidHom.ext
  intro g
  have he := DFunLike.congr_fun h (b g)
  change FundamentalGroup.mapOfEq (mapLoops loops) (mapLoops_center loops)
    (b.symm (b g)) = e (b g) at he
  simpa using he

end TopologyByExample.Bouquet

namespace TopologyByExample

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- The map on cubical homotopy classes induced by a pointed continuous map. -/
def pointedHomotopyGroupMap (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (n : ℕ) :
    HomotopyGroup.Pi n X x → HomotopyGroup.Pi n Y y :=
  Quotient.map (fun l ↦ ⟨f.comp l.val, fun t ht ↦
    (congrArg f (l.property t ht)).trans h⟩) fun _ _ hl ↦ hl.map (·.compContinuousMap f)

/-- The singular-homology invariance statement for weak homotopy equivalences of
path-connected aspherical spaces. -/
def AsphericalWeakComparisonHomology : Prop :=
  ∀ (A B : Type u) [TopologicalSpace A] [TopologicalSpace B]
    [PathConnectedSpace A] [PathConnectedSpace B],
    AsphericalSpace A → AsphericalSpace B →
    ∀ f : C(A, B), (∀ z, Function.Bijective (FundamentalGroup.map f z)) →
      (∀ z n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n)) →
      ∀ (R : Type) [CommRing R] (n : ℕ),
        Function.Bijective (singularHomologyMap R f n)

/-- An isomorphism on fundamental groups transports along any change of source basepoint
by a path. -/
theorem fundamentalGroupMap_bijective_of_path (f : C(X, Y)) {x x' : X}
    (p : Path x x') (h : Function.Bijective (FundamentalGroup.map f x)) :
    Function.Bijective (FundamentalGroup.map f x') := by
  let α : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk x' :=
    (CategoryTheory.Groupoid.isoEquivHom _ _).symm ⟦p⟧
  let F := FundamentalGroupoid.map f
  let e := α.conj
  let e' := (F.mapIso α).conj
  have he : ⇑(FundamentalGroup.map f x') =
      e' ∘ FundamentalGroup.map f x ∘ e.symm := by
    funext g
    apply CategoryTheory.End.ext
    change F.map g.asHom = (e' (F.mapEnd _ (e.symm g))).asHom
    simpa only [e, e', MulEquiv.apply_symm_apply] using
      F.map_conj α (e.symm g)
  rw [he]
  exact e'.bijective.comp (h.comp e.symm.bijective)

/-- A free fundamental group of a path-connected finite space has a finite free basis. -/
theorem FiniteT0.finite_freeFundamentalGroupGenerators [Finite X] [T0Space X]
    [PathConnectedSpace X] (x : X) [IsFreeGroup (FundamentalGroup X x)] :
    Finite (IsFreeGroup.Generators (FundamentalGroup X x)) := by
  let : Module.Finite ℤ (SingularHomology ℤ X 1) := FiniteT0.moduleFinite_firstHomology
  let e := (hurewiczH1 x).symm.trans
    ((IsFreeGroup.mulEquiv (FundamentalGroup X x)).symm.abelianizationCongr.trans
      (freeGroupAbelianizationEquiv _))
  let e' : SingularHomology ℤ X 1 ≃ₗ[ℤ]
      (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) :=
    e.toAdditive.toIntLinearEquiv
  let : Module.Finite ℤ (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) :=
    Module.Finite.equiv e'
  let b : Module.Basis (IsFreeGroup.Generators (FundamentalGroup X x)) ℤ
      (IsFreeGroup.Generators (FundamentalGroup X x) →₀ ℤ) := Finsupp.basisSingleOne
  exact b.finite_index_of_rank_lt_aleph0 (Module.rank_lt_aleph0 ℤ _)

/-- A based map from the bouquet on a free basis to an aspherical space induces bijections
on the fundamental group and all the higher homotopy groups at the displayed basepoint. -/
theorem Bouquet.exists_map_with_homotopyGroup_bijective {ι : Type v} (x : X)
    (ha : AsphericalSpace X) (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)) (hf : f center = x),
      Function.Bijective (FundamentalGroup.mapOfEq f hf) ∧
        ∀ n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f hf n) := by
  obtain ⟨f, hf, he⟩ := exists_map_inducing_fundamentalGroup_equiv e
  refine ⟨f, hf, ?_, fun n hn ↦ ?_⟩
  · rw [he]
    exact (fundamentalGroupMulEquiv.trans e).bijective
  · let : Subsingleton (HomotopyGroup.Pi n (Bouquet ι) center) :=
      (asphericalSpace (ι := ι)).out center n hn
    let : Subsingleton (HomotopyGroup.Pi n X x) := ha.out x n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩

/-- For an aspherical space with a chosen free fundamental group, the bouquet comparison
induces isomorphisms on all positive homotopy groups at every source basepoint. -/
theorem Bouquet.exists_weakComparison {ι : Type v} (x : X)
    (ha : AsphericalSpace X) (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∃ (f : C(Bouquet ι, X)), f center = x ∧
      (∀ z, Function.Bijective (FundamentalGroup.map f z)) ∧
      (∀ z n, 2 ≤ n → Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n)) := by
  obtain ⟨f, hf, h₁, _⟩ := exists_map_with_homotopyGroup_bijective x ha e
  refine ⟨f, hf, fun z ↦ ?_, fun z n hn ↦ ?_⟩
  · apply fundamentalGroupMap_bijective_of_path f (PathConnectedSpace.somePath center z)
    let c := (CategoryTheory.eqToIso (congrArg FundamentalGroupoid.mk hf)).conj
    have hc : ⇑(FundamentalGroup.map f center) = c.symm ∘ FundamentalGroup.mapOfEq f hf := by
      funext g
      change _ = c.symm (c (FundamentalGroup.map f center g))
      rw [MulEquiv.symm_apply_apply]
    rw [hc]
    exact c.symm.bijective.comp h₁
  · let : Subsingleton (HomotopyGroup.Pi n (Bouquet ι) z) :=
      (asphericalSpace (ι := ι)).out z n hn
    let : Subsingleton (HomotopyGroup.Pi n X (f z)) := ha.out (f z) n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩

/-- Weak homotopy invariance would identify the homology of a path-connected
aspherical space with the homology of the bouquet on a free basis. -/
theorem Bouquet.exists_homologyEquiv_of_weakComparisonHomology
    (invariance : AsphericalWeakComparisonHomology.{u})
    [PathConnectedSpace X] {ι : Type u} (x : X) (ha : AsphericalSpace X)
    (e : FreeGroup ι ≃* FundamentalGroup X x) :
    ∀ (R : Type) [CommRing R] (n : ℕ),
      Nonempty (SingularHomology R (Bouquet ι) n ≃ₗ[R] SingularHomology R X n) := by
  obtain ⟨f, _, h₁, h₂⟩ := exists_weakComparison x ha e
  intro R _ n
  exact ⟨LinearEquiv.ofBijective _ (invariance (Bouquet ι) X asphericalSpace ha f h₁ h₂ R n)⟩

/-- Weak homotopy invariance for path-connected aspherical spaces implies the
acyclicity of a simply connected aspherical space by comparison with a point. -/
theorem acyclic_of_simplyConnected_aspherical_of_weakComparisonHomology
    (invariance : AsphericalWeakComparisonHomology.{u})
    [SimplyConnectedSpace X] (ha : AsphericalSpace X) : AcyclicSpace X := by
  let x : X := Classical.choice (inferInstance : Nonempty X)
  let f : C(PUnit.{u + 1}, X) := ContinuousMap.const _ x
  let : SimplyConnectedSpace PUnit.{u + 1} := CWComplexes.contractible_simplyConnected
  have ha' : AsphericalSpace PUnit.{u + 1} := CWComplexes.contractible_aspherical
  have h₁ (z : PUnit.{u + 1}) : Function.Bijective (FundamentalGroup.map f z) :=
    ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨1, Subsingleton.elim _ _⟩⟩
  have h₂ (z : PUnit.{u + 1}) (n : ℕ) (hn : 2 ≤ n) :
      Function.Bijective (pointedHomotopyGroupMap f (x := z) rfl n) := by
    let : Subsingleton (HomotopyGroup.Pi n PUnit.{u + 1} z) := ha'.out z n hn
    let : Subsingleton (HomotopyGroup.Pi n X (f z)) := ha.out (f z) n hn
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun _ ↦ ⟨default, Subsingleton.elim _ _⟩⟩
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  let : Subsingleton (SingularHomology ℤ PUnit.{u + 1} n) :=
    contractible_singularHomology_subsingleton ℤ hn
  exact (invariance _ X ha' ha f h₁ h₂ ℤ n).surjective.subsingleton

assert_standard_axioms FiniteT0.finite_freeFundamentalGroupGenerators
assert_standard_axioms Bouquet.exists_weakComparison
assert_standard_axioms Bouquet.exists_homologyEquiv_of_weakComparisonHomology
assert_standard_axioms acyclic_of_simplyConnected_aspherical_of_weakComparisonHomology

end TopologyByExample
