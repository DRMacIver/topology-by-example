/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.WeakSphere

/-!
# Torsion in a hyperconnected space

An inclusion of a union of path components induces split injections in
singular homology. Adjoining a countable dense cofinite subspace to the
antipodal quotient of the nonzero sign triples gives a hyperconnected
Noetherian space with torsion in integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory

universe u

namespace TopologyByExample.ComponentInclusion

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

noncomputable section

variable (R : Type) [CommRing R] (r : Y → X)
    (hr : ∀ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), Y)), Continuous (r ∘ s))

private def push (n : ℕ) : ConcreteChain R Y n →ₗ[R] ConcreteChain R X n :=
  Finsupp.lmapDomain R R (fun s ↦ (⟨r ∘ s, hr n s⟩ : C(StdSimplex ℝ (Fin (n + 1)), X)))

private theorem commute (n : ℕ) :
    (concreteBoundary R X n).comp (push R r hr (n + 1)) =
      (push R r hr n).comp (concreteBoundary R Y n) := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, concreteBoundary_single, map_sum, map_smul]
  rfl

private def retraction :
    concreteSingularChainComplex R Y ⟶ concreteSingularChainComplex R X where
  f n := ModuleCat.ofHom (push R r hr n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst hij
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    exact commute R r hr j

include hr in
private theorem splits (i : C(X, Y)) (hi : Function.LeftInverse r i) :
    concreteSingularChainMap R i ≫ retraction R r hr = 𝟙 _ := by
  apply HomologicalComplex.Hom.ext
  funext n
  rw [HomologicalComplex.comp_f, HomologicalComplex.id_f]
  apply ModuleCat.hom_ext
  change (push R r hr n).comp (concreteMapChain R i n) = LinearMap.id
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, concreteMapChain_single,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, LinearMap.id_apply]
  exact congrArg (fun z ↦ Finsupp.single z t) (ContinuousMap.ext (fun x ↦ hi (s x)))

include hr in
/-- A left inverse continuous on singular simplices induces a left inverse on homology. -/
theorem split_of_simplexwise (i : C(X, Y)) (hi : Function.LeftInverse r i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  refine ⟨(singularHomologyIsoConcrete R Y n).hom ≫
    HomologicalComplex.homologyMap (retraction R r hr) n ≫
    (singularHomologyIsoConcrete R X n).inv, ?_⟩
  rw [← Category.assoc, singularHomologyMap, singularHomologyIsoConcrete_naturality,
    Category.assoc, ← Category.assoc (HomologicalComplex.homologyMap _ _),
    ← HomologicalComplex.homologyMap_comp, splits R r hr i hi, HomologicalComplex.homologyMap_id,
    Category.id_comp, Iso.hom_inv_id]

end

/-- A nonempty union of path components is a direct summand on singular homology. -/
theorem split_of_components [Nonempty X] (R : Type) [CommRing R] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  classical
  let a := Classical.choice (inferInstance : Nonempty X)
  let r (y : Y) := if y ∈ range i then Function.invFun i y else a
  have hri : Function.LeftInverse r i := by
    intro x
    exact (ite_eq_left (mem_range_self _)).trans (Function.leftInverse_invFun hi.injective x)
  apply split_of_simplexwise R r _ i hri
  intro k s
  by_cases h : ∃ t, s t ∈ range i
  · obtain ⟨t, x, hx⟩ := h
    apply hi.isInducing.continuous_iff.mpr
    have he : i ∘ r ∘ s = s := by
      funext u
      have hu : s u ∈ range i :=
        hc x _ (hx.symm ▸ (PathConnectedSpace.joined t u).map s.continuous)
      simp only [Function.comp_apply, r, ite_eq_left hu]
      exact Function.invFun_eq hu
    exact he.symm ▸ s.continuous
  push Not at h
  have he : r ∘ s = fun _ ↦ a := by
    funext t
    exact ite_eq_right (h t)
  rw [he]
  exact continuous_const

/-- Torsion-free integral homology passes to any nonempty union of path components. -/
theorem torsionFree_of_components [Nonempty X] [h : TorsionFreeHomologySpace Y] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x m hm hx ↦ ?_⟩
  obtain ⟨p, hp⟩ := split_of_components ℤ i hi hc n
  have hz : singularHomologyMap ℤ i n x = 0 :=
    h.out n _ m hm (by rw [← map_nsmul, hx, map_zero])
  have he : p (singularHomologyMap ℤ i n x) = x :=
    congrArg (fun f ↦ (f : SingularHomology ℤ X n ⟶ SingularHomology ℤ X n) x) hp
  rw [hz, map_zero] at he
  exact he.symm

end TopologyByExample.ComponentInclusion

namespace TopologyByExample.CofiniteSigns

/-- The antipodal sign quotient with an extra countable dense cofinite subset. -/
inductive Space
  /-- An orbit of nonzero sign triples. -/
  | old (x : SignTriples.Space)
  /-- A point of the dense cofinite subset. -/
  | extra (n : ℕ)

open Space

instance : Nonempty Space := ⟨extra 0⟩

instance : Infinite Space := Infinite.of_injective extra (by simp [Function.Injective])

instance : Countable Space := by
  have := SignTriples.finite
  apply Function.Surjective.countable (f := Sum.elim old extra)
  rintro (x | n)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr n, rfl⟩

/-- The new points form an infinite subset. -/
theorem notFinite : ¬Finite Space := fun _ ↦ _root_.not_finite Space

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ IsOpen (old ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, hu.2.inter hv.2⟩
    rw [compl_inter]
    exact (hu.1 h.left).union (hv.1 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hU, hx⟩
      exact ((hs _ hU).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hs _ hU).2

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.1 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- The space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- The space is hyperconnected. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem finite_of_extra {s : Set Space} (h : (extra ⁻¹' s).Finite) : s.Finite := by
  have := SignTriples.finite
  refine ((finite_range old).union (h.image extra)).subset ?_
  rintro (x | n) hx
  · exact .inl ⟨x, rfl⟩
  exact .inr ⟨n, hx, rfl⟩

private theorem embedding : IsEmbedding old := by
  refine ⟨⟨TopologicalSpace.ext ?_⟩, fun _ _ h ↦ old.inj h⟩
  funext U
  apply propext
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    let V := old '' U ∪ range extra
    have he : old ⁻¹' V = U := by
      ext x
      simp [V]
    refine ⟨V, ⟨fun _ ↦ finite_of_extra ?_, he.symm ▸ hU⟩, he⟩
    simp [V, preimage_compl]
  rintro ⟨V, hV, rfl⟩
  exact hV.2

private def label : Space → CofiniteTopology ℕ
  | old _ => CofiniteTopology.of 0
  | extra n => CofiniteTopology.of (n + 1)

private theorem continuous_label : Continuous label := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · rintro ⟨x, hx⟩
    have hf := CofiniteTopology.isOpen_iff.mp hU ⟨label x, hx⟩
    have hi : Function.Injective (label ∘ extra) := by
      intro n m h
      exact Nat.succ.inj (CofiniteTopology.of.injective h)
    have : ((label ∘ extra) ⁻¹' Uᶜ).Finite := hf.preimage hi.injOn
    exact finite_of_extra this
  exact (continuous_const (y := CofiniteTopology.of 0)).isOpen_preimage _ hU

private theorem components (x : SignTriples.Space) (y : Space) (h : Joined (old x) y) :
    y ∈ range old := by
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_label)
  cases y with
  | old z => exact ⟨z, rfl⟩
  | extra n => exact (Nat.succ_ne_zero n (CofiniteTopology.of.injective he.symm)).elim

/-- The old subspace is embedded and saturated by path components. -/
theorem inclusion : IsEmbedding old ∧ ∀ x y, Joined (old x) y → y ∈ range old :=
  ⟨embedding, components⟩

/-- The integral homology of the old subspace contributes torsion. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := SignTriples.nonempty
  intro h
  exact SignTriples.not_torsionFreeHomology
    (ComponentInclusion.torsionFree_of_components ⟨old, embedding.continuous⟩ embedding components)

end TopologyByExample.CofiniteSigns
