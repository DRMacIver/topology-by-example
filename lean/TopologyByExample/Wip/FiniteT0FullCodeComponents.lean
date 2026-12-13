/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Aspherical.ComponentHomology
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# Homotopy properties over a clopen partition

Let `X` be a topological space covered by finitely many pairwise disjoint clopen sets `U i`.
A map from a connected space into `X` lands in a single `U i`, so the homotopy groups of `X` at a
point of `U i` are those of `U i`, and singular homology of `X` is the direct sum of the homology
of the pieces. Hence:

* asphericity, and the properties that every fundamental group is abelian, finite or
  torsion-free, hold for `X` exactly when they hold for every piece
  (`asphericalSpace_iff_forall_isClopen`, `abelianFundamentalGroupSpace_iff_forall_isClopen`,
  `finiteFundamentalGroupSpace_iff_forall_isClopen`,
  `torsionFreeFundamentalGroupSpace_iff_forall_isClopen`);
* torsion-free homology and trivial first homology hold for `X` exactly when they hold for every
  piece (`torsionFreeHomologySpace_iff_forall_isClopen`,
  `trivialFirstHomologySpace_iff_forall_isClopen`);
* simple connectivity, acyclicity and rational acyclicity require `X` to be path-connected: for a
  nonempty clopen set `U` they hold for `X` exactly when `U` is the whole space and they hold for
  `U` (`simplyConnectedSpace_iff_of_isClopen`, `acyclicSpace_iff_of_isClopen`,
  `rationallyAcyclicSpace_iff_of_isClopen`).

The pieces need not be connected, and empty pieces are allowed. On the empty space the first six
properties hold vacuously (its homology vanishes), while the last three fail, as each asks for a
point.

We also record that every one of these nine properties is invariant under homotopy equivalence
(`finiteFundamentalGroupSpace_iff_of_homotopyEquiv` is the one not already available).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

/-! ### Maps from connected spaces into clopen sets -/

/-- A map from a preconnected space that meets a clopen set lands in it. -/
theorem mem_of_isClopen_of_preconnected {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    {U : Set X} (hU : IsClopen U) {f : Y → X} (hf : Continuous f) {y₀ : Y} (h : f y₀ ∈ U)
    (y : Y) : f y ∈ U :=
  (isPreconnected_range hf).subset_isClopen hU ⟨f y₀, ⟨y₀, rfl⟩, h⟩ ⟨y, rfl⟩

/-- The inclusion of a subset as a continuous map. -/
def subsetIncl (U : Set X) : C(U, X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-! ### Fundamental groups -/

theorem fundamentalGroup_map_subsetIncl_injective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Injective (FundamentalGroup.map (subsetIncl U) x) := by
  let r := clopenRetraction hU x
  have hr : r (subsetIncl U x) = x := clopenRetraction_apply_subtype hU x x
  apply Function.LeftInverse.injective (g := FundamentalGroup.mapOfEq r hr)
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  rw [FundamentalGroup.mapOfEq_apply]
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast
    (by apply Path.ext; funext t; exact (clopenRetraction_apply_subtype hU x (γ t)).symm) rfl⟩

theorem fundamentalGroup_map_subsetIncl_surjective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Surjective (FundamentalGroup.map (subsetIncl U) x) := by
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  have hmem (t : I) : γ t ∈ U :=
    mem_of_isClopen_of_preconnected hU γ.continuous (y₀ := 0) (by rw [γ.source]; exact x.property) t
  let lifted : Path x x :=
    ⟨⟨fun t ↦ ⟨γ t, hmem t⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  refine ⟨FundamentalGroup.fromPath ⟦lifted⟧, ?_⟩
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext; rfl) rfl⟩

/-- The fundamental group of a clopen set at one of its points is that of the space. -/
noncomputable def clopenFundamentalGroupEquiv {U : Set X} (hU : IsClopen U) (x : U) :
    FundamentalGroup U x ≃* FundamentalGroup X x :=
  MulEquiv.ofBijective (FundamentalGroup.map (subsetIncl U) x)
    ⟨fundamentalGroup_map_subsetIncl_injective hU x,
      fundamentalGroup_map_subsetIncl_surjective hU x⟩

/-- A property of groups that is invariant under isomorphism holds at every fundamental group of
`X` exactly when it holds at every fundamental group of every piece of a clopen cover. -/
theorem forall_fundamentalGroup_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i)
    (P : ∀ (G : Type _) [Group G], Prop)
    (hP : ∀ {G H : Type _} [Group G] [Group H], G ≃* H → (P G ↔ P H)) :
    (∀ x : X, P (FundamentalGroup X x)) ↔ ∀ i, ∀ x : U i, P (FundamentalGroup (U i) x) := by
  refine ⟨fun h i x ↦ (hP (clopenFundamentalGroupEquiv (hU i) x)).mpr (h x), fun h x ↦ ?_⟩
  obtain ⟨i, hx⟩ := hcov x
  exact (hP (clopenFundamentalGroupEquiv (hU i) ⟨x, hx⟩)).mp (h i ⟨x, hx⟩)

theorem abelianFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    AbelianFundamentalGroupSpace X ↔ ∀ i, AbelianFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ ∀ a b : G, a * b = b * a) fun e ↦ by
      refine ⟨fun h a b ↦ e.symm.injective ?_, fun h a b ↦ e.injective ?_⟩ <;>
        simp only [map_mul, h]
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

theorem finiteFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    FiniteFundamentalGroupSpace X ↔ ∀ i, FiniteFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ Finite G) fun e ↦ e.toEquiv.finite_iff
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

theorem torsionFreeFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    TorsionFreeFundamentalGroupSpace X ↔ ∀ i, TorsionFreeFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ ∀ (g : G) (n : ℕ), n ≠ 0 → g ^ n = 1 → g = 1) fun e ↦ by
      refine ⟨fun h g n hn hg ↦ e.symm.injective ?_, fun h g n hn hg ↦ e.injective ?_⟩
      · rw [map_one]
        exact h _ n hn (by rw [← map_pow, hg, map_one])
      · rw [map_one]
        exact h _ n hn (by rw [← map_pow, hg, map_one])
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

/-! ### Asphericity -/

theorem asphericalSpace_of_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) (h : ∀ i, AsphericalSpace (U i)) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨i, hx⟩ := hcov x
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  have hb : (fun _ ↦ 0 : I^(Fin n)) ∈ Cube.boundary (Fin n) := ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have hp (t : I^(Fin n)) : p.val t ∈ U i :=
    mem_of_isClopen_of_preconnected (hU i) p.val.continuous (by rw [p.property _ hb]; exact hx) t
  have hq (t : I^(Fin n)) : q.val t ∈ U i :=
    mem_of_isClopen_of_preconnected (hU i) q.val.continuous (by rw [q.property _ hb]; exact hx) t
  let p' : GenLoop (Fin n) (U i) ⟨x, hx⟩ :=
    ⟨⟨fun t ↦ ⟨p.val t, hp t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  let q' : GenLoop (Fin n) (U i) ⟨x, hx⟩ :=
    ⟨⟨fun t ↦ ⟨q.val t, hq t⟩, q.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    (((h i).out ⟨x, hx⟩ n hn).elim (Quotient.mk _ p') (Quotient.mk _ q'))
  apply Quotient.sound
  exact ⟨(H.compContinuousMap (subsetIncl (U i))).cast (by ext; rfl) (by ext; rfl)⟩

theorem asphericalSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    AsphericalSpace X ↔ ∀ i, AsphericalSpace (U i) :=
  ⟨fun h i ↦ asphericalSpace_of_isClopen (hU i) h, asphericalSpace_of_forall_isClopen U hU hcov⟩

/-! ### Homology -/

private def preimageSubtypeHomeomorph {U V : Set X} (h : U ⊆ V) :
    ((↑) ⁻¹' U : Set V) ≃ₜ U where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- A property of homology modules that holds for the empty set and passes to a disjoint union
of two open sets holds for every finite union of members of a disjoint open family. (A copy of
the private induction of `Slices.FiniteT0.Aspherical.ComponentHomology`.) -/
private theorem homology_induction_iUnion {ι : Type*}
    (R : Type) [CommRing R] (n : ℕ) (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j))) (t : Finset ι)
    (P : Set X → Prop)
    (hzero : P ∅)
    (hstep : ∀ {A B W : Set X}, P A → P B →
      Nonempty ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R]
        SingularHomology R W n) → P W)
    (hpart : ∀ i ∈ t, P (part i)) : P (⋃ i ∈ t, part i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using hzero
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp [W, A, B, Finset.set_biUnion_insert]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    let eA := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph hb) n
    exact hstep (hpart i (Finset.mem_insert_self i t))
      (ih fun j hj ↦ hpart j (Finset.mem_insert_of_mem hj))
      ⟨(eA.symm.prodCongr eB.symm).trans
        (singularHomologyOpenSplit R hA' hB' hW (hAB.preimage _) n)⟩

/-- A property of homology modules that holds for the empty set, is transported along linear
equivalences and passes to products holds for `X` when it holds for every piece of a finite
clopen partition. -/
theorem singularHomology_of_forall_isClopen {ι : Type*} [Finite ι] (R : Type) [CommRing R]
    (n : ℕ) (U : ι → Set X) (hU : ∀ i, IsClopen (U i))
    (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j))) (hcov : ∀ x, ∃ i, x ∈ U i)
    (P : ∀ (M : Type _) [AddCommGroup M] [Module R M], Prop)
    (hzero : P (SingularHomology R (∅ : Set X) n))
    (hstep : ∀ {A B W : Set X}, P (SingularHomology R A n) → P (SingularHomology R B n) →
      ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R] SingularHomology R W n) →
        P (SingularHomology R W n))
    (hequiv : ∀ {W : Set X}, P (SingularHomology R W n) →
      (SingularHomology R W n ≃ₗ[R] SingularHomology R X n) → P (SingularHomology R X n))
    (h : ∀ i, P (SingularHomology R (U i) n)) : P (SingularHomology R X n) := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  have huv := homology_induction_iUnion R n U (fun i ↦ (hU i).isOpen) hd Finset.univ
    (fun S ↦ P (SingularHomology R S n)) hzero (fun hA hB ⟨e⟩ ↦ hstep hA hB e)
    (fun i _ ↦ h i)
  have hcover : (⋃ i ∈ (Finset.univ : Finset ι), U i) = univ :=
    eq_univ_of_forall fun x ↦ by simpa using hcov x
  rw [hcover] at huv
  exact hequiv huv (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n)

/-- Inclusion of a nonempty clopen set is injective on singular homology. -/
theorem singularHomologyMap_subsetIncl_injective (R : Type) [CommRing R] {U : Set X}
    (hU : IsClopen U) (x : U) (n : ℕ) :
    Function.Injective (singularHomologyMap R (subsetIncl U) n) := by
  have hcomp : (clopenRetraction hU x).comp (subsetIncl U) = ContinuousMap.id U :=
    ContinuousMap.ext fun y ↦ clopenRetraction_apply_subtype hU x y
  have he : singularHomologyMap R (subsetIncl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n = 𝟙 _ := by
    rw [← singularHomologyMap_comp, hcomp, singularHomologyMap_id]
  intro a b hab
  have h := congrArg (singularHomologyMap R (clopenRetraction hU x) n) hab
  change (singularHomologyMap R (subsetIncl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n) a =
    (singularHomologyMap R (subsetIncl U) n ≫ singularHomologyMap R (clopenRetraction hU x) n) b
    at h
  simpa [he] using h

/-- Torsion-freeness of an additive group, in the form used by `TorsionFreeHomologySpace`. -/
def AddTorsionFree' (M : Type*) [AddCommGroup M] : Prop :=
  ∀ (x : M) (k : ℕ), k ≠ 0 → k • x = 0 → x = 0

theorem AddTorsionFree'.of_injective {M N F : Type*} [AddCommGroup M] [AddCommGroup N]
    [FunLike F M N] [AddMonoidHomClass F M N] (f : F) (hf : Function.Injective f)
    (h : AddTorsionFree' N) : AddTorsionFree' M :=
  fun x k hk hx ↦ hf (by rw [map_zero]; exact h (f x) k hk (by rw [← map_nsmul, hx, map_zero]))

theorem AddTorsionFree'.of_subsingleton {M : Type*} [AddCommGroup M] [Subsingleton M] :
    AddTorsionFree' M :=
  fun _ _ _ _ ↦ Subsingleton.elim _ _

theorem AddTorsionFree'.prod {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (hM : AddTorsionFree' M) (hN : AddTorsionFree' N) : AddTorsionFree' (M × N) :=
  fun x k hk hx ↦ Prod.ext (hM x.1 k hk (congrArg Prod.fst hx))
    (hN x.2 k hk (congrArg Prod.snd hx))

theorem torsionFreeHomologySpace_iff_addTorsionFree' {Y : Type*} [TopologicalSpace Y] :
    TorsionFreeHomologySpace Y ↔ ∀ n, AddTorsionFree' (SingularHomology ℤ Y n) :=
  ⟨fun h n ↦ h.out n, fun h ↦ ⟨h⟩⟩

theorem torsionFreeHomologySpace_of_isClopen {U : Set X} (hU : IsClopen U)
    (h : TorsionFreeHomologySpace X) : TorsionFreeHomologySpace U := by
  rcases isEmpty_or_nonempty U with hU' | hne
  · exact ⟨fun n ↦ let _ := isEmpty_singularHomology_subsingleton ℤ (X := U) n
      AddTorsionFree'.of_subsingleton⟩
  · obtain ⟨x⟩ := hne
    exact ⟨fun n ↦ AddTorsionFree'.of_injective (singularHomologyMap ℤ (subsetIncl U) n).hom
      (singularHomologyMap_subsetIncl_injective ℤ hU x n) (h.out n)⟩

theorem torsionFreeHomologySpace_iff_forall_isClopen {ι : Type*} [Finite ι] (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (hcov : ∀ x, ∃ i, x ∈ U i) :
    TorsionFreeHomologySpace X ↔ ∀ i, TorsionFreeHomologySpace (U i) := by
  refine ⟨fun h i ↦ torsionFreeHomologySpace_of_isClopen (hU i) h, fun h ↦ ⟨fun n ↦ ?_⟩⟩
  refine singularHomology_of_forall_isClopen ℤ n U hU hd hcov (fun M _ _ ↦ AddTorsionFree' M)
    ?_ (fun hA hB e ↦ ?_) (fun hW e ↦ ?_) fun i ↦ (h i).out n
  · let _ := isEmpty_singularHomology_subsingleton ℤ (X := (∅ : Set X)) n
    exact AddTorsionFree'.of_subsingleton
  · exact AddTorsionFree'.of_injective e.symm e.symm.injective (hA.prod hB)
  · exact AddTorsionFree'.of_injective e.symm e.symm.injective hW

theorem trivialFirstHomologySpace_of_isClopen {U : Set X} (hU : IsClopen U)
    (h : TrivialFirstHomologySpace X) : TrivialFirstHomologySpace U := by
  rcases isEmpty_or_nonempty U with hU' | hne
  · exact ⟨isEmpty_singularHomology_subsingleton ℤ (X := U) 1⟩
  · obtain ⟨x⟩ := hne
    let _ := h.out
    exact ⟨(singularHomologyMap_subsetIncl_injective ℤ hU x 1).subsingleton⟩

theorem trivialFirstHomologySpace_iff_forall_isClopen {ι : Type*} [Finite ι] (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (hcov : ∀ x, ∃ i, x ∈ U i) :
    TrivialFirstHomologySpace X ↔ ∀ i, TrivialFirstHomologySpace (U i) := by
  refine ⟨fun h i ↦ trivialFirstHomologySpace_of_isClopen (hU i) h, fun h ↦ ⟨?_⟩⟩
  refine singularHomology_of_forall_isClopen ℤ 1 U hU hd hcov (fun M _ _ ↦ Subsingleton M)
    (isEmpty_singularHomology_subsingleton ℤ _) (fun hA hB e ↦ e.surjective.subsingleton)
    (fun hW e ↦ e.surjective.subsingleton) fun i ↦ (h i).out

/-! ### Properties asking for path-connectedness -/

/-- In a preconnected space a nonempty clopen set is everything. -/
theorem eq_univ_of_isClopen [PreconnectedSpace X] {U : Set X} (hU : IsClopen U)
    (hne : U.Nonempty) : U = univ :=
  hU.eq_univ hne

/-- A property that is invariant under homeomorphism and forces preconnectedness holds for `X`
exactly when a given nonempty clopen set is the whole space and the property holds for it. -/
theorem iff_of_isClopen_of_preconnected {U : Set X} (hU : IsClopen U) (hne : U.Nonempty)
    (P : ∀ (Y : Type _) [TopologicalSpace Y], Prop)
    (hconn : ∀ {Y : Type _} [TopologicalSpace Y], P Y → PreconnectedSpace Y)
    (hhomeo : ∀ {Y Z : Type _} [TopologicalSpace Y] [TopologicalSpace Z], (Y ≃ₜ Z) →
      (P Y ↔ P Z)) :
    P X ↔ U = univ ∧ P U := by
  constructor
  · intro h
    have := hconn h
    have hU' := eq_univ_of_isClopen hU hne
    refine ⟨hU', ?_⟩
    subst hU'
    exact (hhomeo (Homeomorph.Set.univ X)).mpr h
  · rintro ⟨rfl, h⟩
    exact (hhomeo (Homeomorph.Set.univ X)).mp h

theorem simplyConnectedSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U) (hne : U.Nonempty) :
    SimplyConnectedSpace X ↔ U = univ ∧ SimplyConnectedSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ SimplyConnectedSpace Y)
    (fun _ ↦ inferInstance) fun e ↦ e.toHomotopyEquiv.simplyConnectedSpace_iff

theorem acyclicSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U) (hne : U.Nonempty) :
    AcyclicSpace X ↔ U = univ ∧ AcyclicSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ AcyclicSpace Y)
    (fun _ ↦ CWComplexes.acyclic_connected) fun e ↦ Homeomorph.acyclicSpace_iff e

theorem rationallyAcyclicSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U)
    (hne : U.Nonempty) : RationallyAcyclicSpace X ↔ U = univ ∧ RationallyAcyclicSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ RationallyAcyclicSpace Y)
    (fun _ ↦ CWComplexes.rationallyAcyclic_connected) fun e ↦
      Homeomorph.rationallyAcyclicSpace_iff e

/-- A space with two disjoint nonempty clopen sets is not preconnected. -/
theorem not_preconnectedSpace_of_isClopen {U V : Set X} (hU : IsClopen U) (hne : U.Nonempty)
    (hV : V.Nonempty) (hd : Disjoint U V) : ¬PreconnectedSpace X := by
  intro _
  obtain ⟨v, hv⟩ := hV
  exact Set.disjoint_left.mp hd (eq_univ_of_isClopen hU hne ▸ mem_univ v) hv

/-! ### Invariance under homotopy equivalence -/

theorem finiteFundamentalGroupSpace_of_homotopyEquiv {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] (e : ContinuousMap.HomotopyEquiv Y Z) [h : FiniteFundamentalGroupSpace Z] :
    FiniteFundamentalGroupSpace Y :=
  ⟨fun y ↦ let _ := h.out (e y)
    Finite.of_injective _ (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e y).injective⟩

theorem finiteFundamentalGroupSpace_iff_of_homotopyEquiv {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] (e : ContinuousMap.HomotopyEquiv Y Z) :
    FiniteFundamentalGroupSpace Y ↔ FiniteFundamentalGroupSpace Z :=
  ⟨fun _ ↦ finiteFundamentalGroupSpace_of_homotopyEquiv e.symm,
    fun _ ↦ finiteFundamentalGroupSpace_of_homotopyEquiv e⟩

end TopologyByExample.FiniteT0
