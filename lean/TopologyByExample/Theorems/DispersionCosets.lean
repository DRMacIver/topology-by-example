/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsProduct
public import TopologyByExample.Theorems.CurveRankAbelian
import TopologyByExample.Theorems.CuratedPruningPass1

/-!
# Groups with a countable dispersion set and a nontrivial fundamental group

In such a Hausdorff group, each path component is a circle. The quotient
by the identity path component is countable and zero-dimensional. The group
is homeomorphic to the product of a circle and this quotient. Connectedness
forces a single circle, and first countability determines three types of quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.DispersionCosets

variable {X : Type*} [TopologicalSpace X] [T2Space X] [HasCountableDispersionSet X]

/-- Some basepoint has a nontrivial fundamental group. -/
def HasLoop (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ x : X, ¬Subsingleton (FundamentalGroup X x)

section Group

variable [Group X] [IsTopologicalGroup X]

/-- Any pointed circle in such a group fills its path component. -/
theorem component_circle (h : HasLoop X) (x : X) :
    Nonempty (pathComponent x ≃ₜ Circle) := by
  have : UniqueSequentialLimitsSpace X :=
    ⟨fun ha hb ↦ tendsto_nhds_unique ha hb⟩
  have : AdmitsTopologicalGroupStructure X := ⟨inferInstance, inferInstance⟩
  have : AbelianFundamentalGroupSpace X :=
    admitsTopologicalGroupStructure_abelianFundamentalGroup
  have ht : CurveRank.Test X := CurveRank.of_dispersion
  obtain ⟨z, hz⟩ := h
  obtain ⟨e, he, -⟩ := CurveRank.exists_circle ht z hz
  let f (y : X) : C(Circle, X) :=
    ⟨fun t ↦ y / e 1 * e t, continuous_const.mul e.continuous⟩
  have h1 (y : X) : f y 1 = y := div_mul_cancel _ _
  have hinj (y : X) : Injective (f y) := fun _ _ heq ↦ he (mul_left_cancel heq)
  have hmem (t : Circle) : f x t ∈ pathComponent x := by
    have hj := (PathConnectedSpace.joined 1 t).map (f x).continuous
    rw [h1] at hj
    exact hj
  have hsurj (y : pathComponent x) : y.val ∈ range (f x) := by
    have hj : Joined (f x 1) (f y.val 1) := by rw [h1, h1]; exact y.property
    rw [CurveRank.equal_of_abelian ht _ _ (hinj x) (hinj y.val) hj]
    exact ⟨1, h1 _⟩
  have hem := (((f x).continuous.subtype_mk hmem).isClosedEmbedding
    (fun _ _ heq ↦ hinj x (congrArg Subtype.val heq))).isEmbedding
  refine ⟨(hem.toHomeomorphOfSurjective fun y ↦ ?_).symm⟩
  obtain ⟨t, ht⟩ := hsurj y
  exact ⟨t, Subtype.ext ht⟩

private theorem coset_data (h : HasLoop X) :
    Nonempty (Subgroup.pathComponentOne X ≃ₜ Circle) ∧
      IsClosed (Subgroup.pathComponentOne X : Set X) ∧
      Countable (X ⧸ Subgroup.pathComponentOne X) := by
  obtain ⟨e⟩ := component_circle h 1
  have : CompactSpace (pathComponent (1 : X)) := e.symm.surjective.compactSpace e.symm.continuous
  have hc : IsCompact (pathComponent (1 : X)) := isCompact_iff_compactSpace.mpr inferInstance
  refine ⟨⟨e⟩, hc.isClosed, countable_cosets fun hn ↦ ?_⟩
  exact Circle.one_ne_neg_one (e.symm.injective (Subtype.ext
    (hn (e.symm 1).property (e.symm (-1)).property)))

/-- The quotient by the identity path component is a countable zero-dimensional
Hausdorff group. -/
theorem quotient (h : HasLoop X) :
    Countable (X ⧸ Subgroup.pathComponentOne X) ∧
      T2Space (X ⧸ Subgroup.pathComponentOne X) ∧
      ZeroDimensionalSpace (X ⧸ Subgroup.pathComponentOne X) := by
  obtain ⟨-, hc, hq⟩ := coset_data h
  exact ⟨hq, inferInstance, inferInstance⟩

/-- A circle splits off as a factor of the underlying space even if the group
has no countable neighbourhood base at the identity. -/
theorem circle_product (h : HasLoop X) :
    Nonempty (X ≃ₜ Circle × (X ⧸ Subgroup.pathComponentOne X)) := by
  obtain ⟨⟨e⟩, -, _⟩ := coset_data h
  have := e.isEmbedding.firstCountableTopology
  obtain ⟨g⟩ := product_of_compact (Subgroup.pathComponentOne X)
    (isCompact_iff_compactSpace.mpr e.symm.compactSpace)
  exact ⟨g.trans (e.prodCongr (Homeomorph.refl _))⟩

/-- Path components are connected components, since their quotient is totally
disconnected. -/
theorem component_eq (h : HasLoop X) (x : X) : pathComponent x = connectedComponent x := by
  obtain ⟨_, _, _⟩ := quotient h
  let q : X → X ⧸ Subgroup.pathComponentOne X := QuotientGroup.mk
  have hc : Continuous q := QuotientGroup.continuous_mk
  refine subset_antisymm (pathComponent_subset_component x) fun y hy ↦ ?_
  have he : q x = q y :=
    (isPreconnected_connectedComponent.image q hc.continuousOn).subsingleton
      (mem_image_of_mem _ mem_connectedComponent) (mem_image_of_mem _ hy)
  have hj : Joined (1 : X) (x⁻¹ * y) := QuotientGroup.eq.mp he
  change Joined x y
  simpa using hj.map (continuous_const.mul continuous_id : Continuous fun z : X ↦ x * z)

/-- Open path components give a discrete coset space, without any countability
assumption on local bases. -/
theorem discrete_product (h : HasLoop X) (ho : LocalHomotopy.OpenPathComponents X) :
    (∃ n : ℕ, Nonempty (X ≃ₜ Circle × Fin (n + 1))) ∨ Nonempty (X ≃ₜ Circle × ℕ) := by
  obtain ⟨⟨e⟩, _, hq⟩ := coset_data h
  let H := Subgroup.pathComponentOne X
  have : DiscreteTopology (X ⧸ H) := QuotientGroup.discreteTopology
    (show IsOpen (H : Set X) from LocalHomotopy.paths_iff.mp ho 1)
  have hs : Surjective (QuotientGroup.mk : X → X ⧸ H) := QuotientGroup.mk_surjective
  obtain ⟨f⟩ := product_of_section H ⟨surjInv hs, continuous_of_discreteTopology⟩
    (rightInverse_surjInv hs)
  rcases finite_or_infinite (X ⧸ H) with hf | hi
  · let := Fintype.ofFinite (X ⧸ H)
    obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := X ⧸ H)).ne'
    let d := (Fintype.equivFinOfCardEq hn).toHomeomorphOfDiscrete
    exact Or.inl ⟨n, ⟨f.trans (e.prodCongr d)⟩⟩
  · obtain ⟨d⟩ : Nonempty ((X ⧸ H) ≃ ℕ) := nonempty_equiv_of_countable
    exact Or.inr ⟨f.trans (e.prodCongr d.toHomeomorphOfDiscrete)⟩

/-- In a connected group the circle through the identity exhausts the group. -/
theorem connected [PreconnectedSpace X] (h : HasLoop X) : Nonempty (X ≃ₜ Circle) := by
  obtain ⟨⟨e⟩, hc, hq⟩ := coset_data h
  have he := eq_univ (Subgroup.pathComponentOne X) hc
  exact ⟨(Homeomorph.Set.univ X).symm.trans ((Homeomorph.setCongr he.symm).trans e)⟩

/-- The three product types of first countable groups with circles and a countable
dispersion set. -/
theorem products [FirstCountableTopology X] (h : HasLoop X) :
    (∃ n : ℕ, Nonempty (X ≃ₜ Circle × Fin (n + 1))) ∨
      Nonempty (X ≃ₜ Circle × ℕ) ∨ Nonempty (X ≃ₜ Circle × ℚ) := by
  obtain ⟨⟨e⟩, hc, hq⟩ := coset_data h
  exact classify (Subgroup.pathComponentOne X) hc e

end Group

variable [hg : AdmitsTopologicalGroupStructure X]

omit [T2Space X] [HasCountableDispersionSet X] [AdmitsTopologicalGroupStructure X] in
/-- Failure of finiteness anywhere gives a nontrivial loop class. -/
theorem loop_of_not_finite (h : ¬FiniteFundamentalGroupSpace X) : HasLoop X := by
  by_contra hn
  refine h ⟨fun x ↦ ?_⟩
  have : Subsingleton (FundamentalGroup X x) := by_contra fun hx ↦ hn ⟨x, hx⟩
  exact Finite.of_subsingleton

/-- The connected characterisation with a catalogue hypothesis on the fundamental group. -/
theorem circle [PreconnectedSpace X] (h : ¬FiniteFundamentalGroupSpace X) :
    Nonempty (X ≃ₜ Circle) := by
  obtain ⟨_, _⟩ := hg.out
  exact connected (loop_of_not_finite h)

/-- Outside the compact case, only two infinite products occur. -/
theorem noncompact [FirstCountableTopology X] (h : ¬FiniteFundamentalGroupSpace X)
    (hn : ¬CompactSpace X) : Nonempty (X ≃ₜ Circle × ℕ) ∨ Nonempty (X ≃ₜ Circle × ℚ) := by
  obtain ⟨_, _⟩ := hg.out
  rcases products (loop_of_not_finite h) with ⟨n, ⟨e⟩⟩ | other
  · exact (hn (e.symm.surjective.compactSpace e.symm.continuous)).elim
  · exact other

/-- Openness of connected components forces openness of path components. -/
theorem openPaths (h : ¬FiniteFundamentalGroupSpace X) (ho : LocalHomotopy.OpenComponents X) :
    LocalHomotopy.OpenPathComponents X := by
  obtain ⟨_, _⟩ := hg.out
  exact LocalHomotopy.paths_iff.mpr fun x ↦ by
    rw [component_eq (loop_of_not_finite h)]
    exact LocalHomotopy.components_iff.mp ho x

/-- Compact groups satisfying the criterion are finite sums of circles. -/
theorem compact [CompactSpace X] (h : ¬FiniteFundamentalGroupSpace X) :
    ∃ n : ℕ, Nonempty (X ≃ₜ Circle × Fin (n + 1)) := by
  obtain ⟨_, _⟩ := hg.out
  have hl := loop_of_not_finite h
  have htd : ¬TotallyDisconnectedSpace X := by
    intro htd
    obtain ⟨e⟩ := component_circle hl 1
    have hs :=
      (isPathConnected_pathComponent (x := (1 : X))).isConnected.isPreconnected.subsingleton
    exact Circle.one_ne_neg_one (e.symm.injective (Subtype.ext
      (hs (e.symm 1).property (e.symm (-1)).property)))
  have ho := openPaths h (DispersionGroups.openComponents
    (not_isMeagre_of_isOpen isOpen_univ univ_nonempty) htd)
  rcases discrete_product hl ho with hfin | hinf
  · exact hfin
  obtain ⟨e⟩ := hinf
  have : CompactSpace (Circle × ℕ) := e.surjective.compactSpace e.continuous
  have : CompactSpace ℕ :=
    (show Surjective (Prod.snd : Circle × ℕ → ℕ) from fun n ↦ ⟨(1, n), rfl⟩).compactSpace
      continuous_snd
  have : Finite ℕ := finite_of_compact_of_discrete
  exact (_root_.not_finite ℕ).elim

/-- In the noncompact case with open path components the discrete factor is infinite. -/
theorem naturals (h : ¬FiniteFundamentalGroupSpace X) (hn : ¬CompactSpace X)
    (ho : LocalHomotopy.OpenPathComponents X) : Nonempty (X ≃ₜ Circle × ℕ) := by
  obtain ⟨_, _⟩ := hg.out
  rcases discrete_product (loop_of_not_finite h) ho with ⟨n, ⟨e⟩⟩ | other
  · exact (hn (e.symm.surjective.compactSpace e.symm.continuous)).elim
  · exact other

private theorem paths_product (D : Type*) [TopologicalSpace D] [DiscreteTopology D] :
    LocalHomotopy.OpenPathComponents (Circle × D) := by
  refine LocalHomotopy.paths_iff.mpr fun ⟨z, d⟩ ↦ ?_
  rw [pathComponent_prod, show pathComponent z = univ from
    eq_univ_of_forall fun w ↦ PathConnectedSpace.joined _ w]
  exact isOpen_univ.prod (isOpen_discrete _)

/-- If the path components are not open, first countability forces the rational factor. -/
theorem rationals [FirstCountableTopology X] (h : ¬FiniteFundamentalGroupSpace X)
    (ho : ¬ LocalHomotopy.OpenPathComponents X) : Nonempty (X ≃ₜ Circle × ℚ) := by
  obtain ⟨_, _⟩ := hg.out
  rcases products (loop_of_not_finite h) with ⟨n, ⟨e⟩⟩ | d | other
  · exact (ho ((LocalHomotopy.OpenPathComponents.congr e).mpr (paths_product _))).elim
  · obtain ⟨e⟩ := d
    exact (ho ((LocalHomotopy.OpenPathComponents.congr e).mpr (paths_product _))).elim
  · exact other

end TopologyByExample.DispersionCosets
