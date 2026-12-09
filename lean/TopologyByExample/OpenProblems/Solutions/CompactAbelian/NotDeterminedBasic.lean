/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.Defs
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Analysis.Complex.Circle

/-!
# Counting characters of compact abelian groups

This file contains the two counting statements used to show that a determined compact abelian
group is metrizable.

* `secondCountableTopology_of_separating`: a compact space on which countably many continuous
  maps into second countable Hausdorff spaces separate points is second countable, because the
  combined map into the product is a continuous injection of a compact space into a Hausdorff
  space, hence an embedding. Two consequences: a countable compact Hausdorff space is second
  countable (`secondCountableTopology_of_countable`, separating points by Urysohn functions), and,
  when continuous characters separate points, a compact abelian group with countably many
  continuous characters is second countable
  (`not_countable_continuousMonoidHom_of_not_secondCountable`).
* `countable_continuousMonoidHom_of_isCompact`: if a topological abelian group `K` contains a
  countable compact set `X` and a neighbourhood `U` of `1` in the circle such that the trivial
  character is the only continuous character mapping `X` into `U`, then `K` has only countably
  many continuous characters. Restriction to `X` sends the continuous characters injectively
  into the space `C(X, Circle)` of continuous maps with the compact-open topology, which is
  second countable because `X` is; and the image is discrete, because two characters whose
  restrictions are uniformly close on `X` have a quotient mapping `X` into `U`. A discrete
  subspace of a second countable space is countable.

The second statement is the countable case of Theorem 2.2 of D. Dikranjan and D. Shakhmatov,
*Quasi-convex density and determining subgroups of compact abelian groups*, J. Math. Anal. Appl.
363 (2010), arXiv:0807.3846 (which bounds the weight of the group by the weight of such a compact
set). Their proof also restricts characters to the compact set and bounds the weight of
`C(X, Circle)`, then counts with a clopen subgroup of the image; the argument here is a
simplification of it for countable `X`, using that a discrete subspace of a second countable
space is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Topology Filter TopologicalSpace

/-- A compact space on which a countable family of continuous maps into second countable
Hausdorff spaces separates points is second countable. -/
theorem secondCountableTopology_of_separating {X : Type*} [TopologicalSpace X] [CompactSpace X]
    {ι : Type*} [Countable ι] {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, SecondCountableTopology (Y i)] [∀ i, T2Space (Y i)]
    (f : ∀ i, X → Y i) (hf : ∀ i, Continuous (f i))
    (hsep : ∀ x y, x ≠ y → ∃ i, f i x ≠ f i y) : SecondCountableTopology X := by
  let F : X → ∀ i, Y i := fun x i => f i x
  have hF : Continuous F := continuous_pi hf
  have hinj : Function.Injective F := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := hsep x y hne
    exact hi (congrFun hxy i)
  exact (hF.isClosedEmbedding hinj).isInducing.secondCountableTopology

/-- A countable compact Hausdorff space is second countable. -/
theorem secondCountableTopology_of_countable (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Countable X] : SecondCountableTopology X := by
  have key : ∀ p : {p : X × X // p.1 ≠ p.2}, ∃ g : C(X, ℝ), g p.val.1 ≠ g p.val.2 := by
    rintro ⟨⟨x, y⟩, hxy⟩
    obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (Set.disjoint_singleton.2 hxy)
    refine ⟨g, ?_⟩
    rw [hg0 (mem_singleton x), hg1 (mem_singleton y)]
    simp
  choose g hg using key
  exact secondCountableTopology_of_separating (Y := fun _ => ℝ) (fun p => g p)
    (fun p => (g p).continuous) fun x y hxy => ⟨⟨(x, y), hxy⟩, hg _⟩

/-- If continuous characters separate the points of compact Hausdorff abelian groups, a compact
Hausdorff abelian group that is not second countable has uncountably many continuous
characters. -/
theorem not_countable_continuousMonoidHom_of_not_secondCountable
    (hsep : CompactAbelianCharsSeparate) {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G] (hG : ¬ SecondCountableTopology G) :
    ¬ Countable (ContinuousMonoidHom G Circle) := by
  intro hc
  apply hG
  refine secondCountableTopology_of_separating
    (Y := fun _ : ContinuousMonoidHom G Circle => Circle) (fun χ g => χ g)
    (fun χ => χ.continuous) ?_
  intro x y hxy
  obtain ⟨χ, hχ⟩ := hsep G inferInstance inferInstance inferInstance (x * y⁻¹)
    (by rwa [Ne, mul_inv_eq_one])
  refine ⟨χ, fun h => hχ ?_⟩
  rw [map_mul, map_inv, h, mul_inv_cancel]

/-- In the circle, the distance from `a * b⁻¹` to `1` is the distance from `a` to `b`. -/
theorem circle_dist_mul_inv_one (a b : Circle) : dist (a * b⁻¹) 1 = dist a b := by
  have hb : (b : ℂ) ≠ 0 := Circle.coe_ne_zero b
  change dist ((a * b⁻¹ : Circle) : ℂ) ((1 : Circle) : ℂ) = dist (a : ℂ) b
  rw [dist_eq_norm, dist_eq_norm, Circle.coe_mul, Circle.coe_inv, Circle.coe_one]
  have : (a : ℂ) * (b : ℂ)⁻¹ - 1 = ((a : ℂ) - b) * (b : ℂ)⁻¹ := by field_simp
  rw [this, norm_mul, norm_inv, Circle.norm_coe, inv_one, mul_one]

/-- If the trivial character is the only continuous character mapping `X` into the ball of
radius `ε` about `1`, two continuous characters that are `ε`-close at every point of `X` are
equal. -/
theorem eq_of_forall_dist_lt {K : Type*} [CommGroup K] [TopologicalSpace K] {X : Set K} {ε : ℝ}
    (h : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X (Metric.ball 1 ε) → χ = 1)
    {χ ψ : ContinuousMonoidHom K Circle} (hχψ : ∀ x ∈ X, dist (χ x) (ψ x) < ε) : χ = ψ := by
  have h1 := h (χ / ψ) fun x hx => by
    change dist (χ x / ψ x) 1 < ε
    rw [div_eq_mul_inv, circle_dist_mul_inv_one]
    exact hχψ x hx
  exact div_eq_one.1 h1

/-- If a topological abelian group contains a countable compact set `X` and a neighbourhood `U`
of `1` in the circle such that only the trivial continuous character maps `X` into `U`, then it
has only countably many continuous characters. -/
theorem countable_continuousMonoidHom_of_isCompact {K : Type*} [CommGroup K]
    [TopologicalSpace K] [T2Space K] {X : Set K} (hXc : IsCompact X) (hX : X.Countable)
    {U : Set Circle} (hU : IsOpen U) (h1 : (1 : Circle) ∈ U)
    (h : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X U → χ = 1) :
    Countable (ContinuousMonoidHom K Circle) := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU 1 h1
  have h' : ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X (Metric.ball 1 ε) → χ = 1 :=
    fun χ hχ => h χ (hχ.mono_right hball)
  have : CompactSpace X := isCompact_iff_compactSpace.1 hXc
  have : Countable X := hX.to_subtype
  have : SecondCountableTopology X := secondCountableTopology_of_countable X
  let r : ContinuousMonoidHom K Circle → C(X, Circle) := fun χ =>
    χ.toContinuousMap.restrict X
  have hr : ∀ χ ψ, (∀ x : X, dist (r χ x) (r ψ x) < ε) → χ = ψ := fun χ ψ hχψ =>
    eq_of_forall_dist_lt h' fun x hx => hχψ ⟨x, hx⟩
  have hdisc : DiscreteTopology (range r) := by
    rw [discreteTopology_iff_singleton_mem_nhds]
    rintro ⟨_, χ, rfl⟩
    rw [mem_nhds_subtype]
    have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity_of_compact
      (α := X) (β := Circle)).comap (Prod.mk (r χ))
    rw [← nhds_eq_comap_uniformity] at hb
    refine ⟨_, hb.mem_of_mem (Metric.dist_mem_uniformity hε), ?_⟩
    rintro ⟨_, ψ, rfl⟩ hψ
    simp only [mem_preimage, mem_ofPred_eq] at hψ
    simp only [mem_singleton_iff]
    rw [hr χ ψ hψ]
  have : Countable (range r) := separableSpace_iff_countable.1 inferInstance
  refine Function.Injective.countable (f := fun χ => (⟨r χ, χ, rfl⟩ : range r)) ?_
  intro χ ψ hχψ
  refine hr χ ψ fun x => ?_
  have : r χ = r ψ := congrArg Subtype.val hχψ
  rw [this, dist_self]
  exact hε

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
