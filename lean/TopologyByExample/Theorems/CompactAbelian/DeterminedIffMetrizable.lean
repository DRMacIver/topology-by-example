/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Real.Pi.Bounds
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
public import Mathlib.Topology.Algebra.Group.CompactOpen
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin049

/-!
# `TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactAbelian.DualDiscrete
section _Consolidated_001

/-!
# The character group of a compact abelian group is discrete

Write `H` for the open right half-plane `Re z > 0`, viewed as an open subset of the unit circle.
The basic estimate of this file is that a point `z` of the circle with `z ^ j ∈ H` for every
`1 ≤ j ≤ m` satisfies `‖z - 1‖ ≤ π / (2 m)`: writing `z = exp (i θ)` with `θ ∈ (-π, π]`, if
`|θ| > π / (2 m)` then the least `j` with `j |θ| ≥ π / 2` is at most `m` and has
`j |θ| < 3π / 2`, so that `Re (z ^ j) = cos (j θ) ≤ 0`. In particular a subgroup of the circle
contained in `H` is trivial.

Consequently, if a topological abelian group `X` contains a compact set `K` such that the only
continuous character mapping `K` into `H` is the trivial one, then the set of characters mapping
`K` into `H` is an open set of the compact-open topology equal to the singleton of the trivial
character, and the character group is discrete. For a compact group one may take `K` to be the
whole group, so the character group of a compact abelian group is discrete (for
`ContinuousMonoidHom G Circle` this is Mathlib's instance for `PontryaginDual`). These are
standard facts of Pontryagin duality; the arguments here are elementary and written for this
project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real

/-- The points of the unit circle in the open right half-plane `Re z > 0`. -/
def halfPlane : Set Circle := {z | 0 < (z : ℂ).re}

/-- The open right half-plane is open in the circle. -/
theorem isOpen_halfPlane : IsOpen halfPlane :=
  isOpen_lt continuous_const (Complex.continuous_re.comp continuous_subtypeVal)

/-- `1` lies in the open right half-plane. -/
theorem one_mem_halfPlane : (1 : Circle) ∈ halfPlane := by
  simp [halfPlane]

/-- If `z ^ j` lies in the open right half-plane for every `1 ≤ j ≤ m`, then
`‖z - 1‖ ≤ π / (2 m)`. -/
theorem norm_sub_one_le_of_pow_mem_halfPlane (z : Circle) {m : ℕ} (hm : 1 ≤ m)
    (h : ∀ j : ℕ, 1 ≤ j → j ≤ m → z ^ j ∈ halfPlane) :
    ‖(z : ℂ) - 1‖ ≤ π / (2 * m) := by
  set θ := Complex.arg (z : ℂ) with hθ
  have hz : Circle.exp θ = z := Circle.exp_arg z
  have hθpi : |θ| ≤ π := abs_le.2 ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hnorm : ‖(z : ℂ) - 1‖ ≤ |θ| := by
    rw [← hz, Circle.coe_exp, mul_comm]
    exact Real.norm_exp_I_mul_ofReal_sub_one_le
  refine hnorm.trans ?_
  by_contra hlt
  push Not at hlt
  have hpos : 0 < |θ| := lt_trans (by positivity) hlt
  set a : ℝ := π / (2 * |θ|) with ha
  have ha0 : 0 < a := by positivity
  set j : ℕ := ⌈a⌉₊ with hj
  have hj1 : 1 ≤ j := Nat.one_le_iff_ne_zero.2 (Nat.ceil_pos.2 ha0).ne'
  have ham : a ≤ m := by
    rw [ha, div_le_iff₀ (by positivity)]
    rw [div_lt_iff₀ (by positivity)] at hlt
    linarith
  have hjm : j ≤ m := Nat.ceil_le.2 ham
  have hle : a ≤ j := Nat.le_ceil a
  have hlt' : (j : ℝ) < a + 1 := Nat.ceil_lt_add_one ha0.le
  have h1 : π / 2 ≤ j * |θ| := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have h2 : j * |θ| ≤ π + π / 2 := by
    have : a * |θ| = π / 2 := by rw [ha]; field_simp
    nlinarith
  have hre : ((z ^ j : Circle) : ℂ).re = Real.cos (j * |θ|) := by
    rw [← hz, ← Circle.exp_natCast_mul, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
    rcases abs_choice θ with h | h <;> rw [h]
    rw [mul_neg, Real.cos_neg]
  have := h j hj1 hjm
  simp only [halfPlane, mem_ofPred_eq, hre] at this
  linarith [Real.cos_nonpos_of_pi_div_two_le_of_le h1 h2]

/-- A point of the circle all of whose positive powers lie in the open right half-plane is
`1`. -/
theorem eq_one_of_forall_pow_mem_halfPlane (z : Circle)
    (h : ∀ j : ℕ, 1 ≤ j → z ^ j ∈ halfPlane) : z = 1 := by
  by_contra hne
  have hc : 0 < ‖(z : ℂ) - 1‖ := by
    rw [norm_pos_iff, sub_ne_zero]
    exact fun h' => hne (Circle.coe_eq_one.1 h')
  obtain ⟨m, hm⟩ := exists_nat_gt (π / (2 * ‖(z : ℂ) - 1‖))
  have hm1 : 1 ≤ m := by
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp only [CharP.cast_eq_zero] at hm
      exact absurd hm (not_lt.2 (by positivity))
    · exact h0
  have hle := norm_sub_one_le_of_pow_mem_halfPlane z hm1 (fun j hj _ => h j hj)
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm1
  rw [div_lt_iff₀ (by positivity)] at hm
  rw [le_div_iff₀ (by positivity)] at hle
  linarith

/-- A homomorphism into the circle whose image lies in the open right half-plane is trivial. -/
theorem eq_one_of_forall_mem_halfPlane {X F : Type*} [Monoid X] [FunLike F X Circle]
    [MonoidHomClass F X Circle] (f : F) (h : ∀ x, f x ∈ halfPlane) (x : X) : f x = 1 :=
  eq_one_of_forall_pow_mem_halfPlane (f x) fun j _ => by
    rw [← map_pow]
    exact h _

/-- The continuous characters of `X` are discrete in the compact-open topology as soon as some
compact set `K` has the property that the trivial character is the only one mapping `K` into the
open right half-plane. -/
theorem discreteTopology_continuousMonoidHom_of_isCompact {X : Type*} [Monoid X]
    [TopologicalSpace X] {K : Set X} (hK : IsCompact K)
    (h : ∀ φ : ContinuousMonoidHom X Circle, MapsTo φ K halfPlane → φ = 1) :
    DiscreteTopology (ContinuousMonoidHom X Circle) := by
  apply discreteTopology_of_isOpen_singleton_one
  have hset : ({1} : Set (ContinuousMonoidHom X Circle)) =
      ContinuousMonoidHom.toContinuousMap ⁻¹' {f : C(X, Circle) | MapsTo f K halfPlane} := by
    ext φ
    simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
    constructor
    · rintro rfl x _
      exact one_mem_halfPlane
    · exact h φ
  rw [hset]
  exact (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous.isOpen_preimage _
    (ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_halfPlane)

/-- The continuous characters of a compact group form a discrete group (Mathlib's instance for
`PontryaginDual`). -/
theorem discreteTopology_continuousMonoidHom_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (ContinuousMonoidHom G Circle) :=
  inferInstanceAs (DiscreteTopology (PontryaginDual G))

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactAbelian.CharDualDiscrete
section _Consolidated_002

/-!
# The character group `CharDual` of a compact abelian group is discrete

The character group `CharDual X` is the group of continuous characters of `X` as a subtype of
`C(X, Circle)`. It is identified here with `ContinuousMonoidHom X Circle`, and discreteness of
the latter for compact `X` is transferred to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Real
open TopologyByExample.OpenProblems

/-- An element of the character group `CharDual X`, as a continuous monoid
homomorphism. -/
def charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : TopologyByExample.CharDual X) : ContinuousMonoidHom X Circle where
  toFun := χ.val
  map_one' := by
    have h := χ.property 1 1
    rw [mul_one] at h
    exact (mul_eq_left.1 h.symm)
  map_mul' := χ.property
  continuous_toFun := χ.val.continuous

/-- Evaluation of `charDualToHom`. -/
@[simp]
theorem charDualToHom_apply {X : Type*} [CommGroup X] [TopologicalSpace X]
    (χ : TopologyByExample.CharDual X) (x : X) : charDualToHom χ x = χ.val x :=
  rfl

/-- `charDualToHom` is continuous. -/
theorem continuous_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Continuous (charDualToHom (X := X)) :=
  (ContinuousMonoidHom.isInducing_toContinuousMap X Circle).continuous_iff.2
    continuous_subtypeVal

/-- `charDualToHom` is injective. -/
theorem injective_charDualToHom {X : Type*} [CommGroup X] [TopologicalSpace X] :
    Function.Injective (charDualToHom (X := X)) := by
  intro χ ψ h
  apply Subtype.ext
  ext x
  exact congrArg (fun φ : ContinuousMonoidHom X Circle => (φ x : ℂ)) h

/-- If the continuous characters of `X` are discrete, so is `CharDual X`. -/
theorem discreteTopology_charDual_of_discrete {X : Type*} [CommGroup X] [TopologicalSpace X]
    [DiscreteTopology (ContinuousMonoidHom X Circle)] :
    DiscreteTopology (TopologyByExample.CharDual X) := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro χ
  have : ({χ} : Set (TopologyByExample.CharDual X)) = charDualToHom ⁻¹' {charDualToHom χ} := by
    ext ψ
    simp only [mem_singleton_iff, mem_preimage]
    exact ⟨fun h => h ▸ rfl, fun h => injective_charDualToHom h⟩
  rw [this]
  exact continuous_charDualToHom.isOpen_preimage _ (isOpen_discrete _)

/-- The character group `CharDual G` of a compact abelian group, with the compact-open topology,
is discrete. -/
theorem discreteTopology_charDual_of_compactSpace (G : Type*) [CommGroup G]
    [TopologicalSpace G] [CompactSpace G] :
    DiscreteTopology (TopologyByExample.CharDual G) :=
  haveI := discreteTopology_continuousMonoidHom_of_compactSpace G
  discreteTopology_charDual_of_discrete

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDeterminedTransfer
section _Consolidated_003

/-!
# A determined compact group yields a small determining compact set in its quotients

Let `G` be a compact abelian group which is determined: for every dense subgroup `D'` of `G`,
restriction of characters from `G` to `D'` is a homeomorphism of character groups (with the
compact-open topologies). Let `f : G → K` be a continuous surjective homomorphism onto a
Hausdorff abelian group and `D` a dense subgroup of `K`. Then there are a compact set `X ⊆ D`
and a neighbourhood `U` of `1` in the circle such that the trivial character is the only
continuous character of `K` mapping `X` into `U`
(`exists_isCompact_forall_mapsTo_eq_one`).

The proof: the preimage `D' = f⁻¹(D)` is dense in `G` (`dense_comap_of_surjective`; the image
under `f` of the closure of `D'` is compact, hence closed, and contains `D`, so it is all of
`K`, and the closure of `D'` contains the kernel of `f`). The character group of the compact
group `G` is discrete, so, restriction to `D'` being an open bijection, the trivial character of
`D'` is isolated among the characters of `D'`. The compact-open topology on `C(D', Circle)` is
the topology of uniform convergence on compact sets, so there are a compact set `C ⊆ D'` and
`ε > 0` such that every character of `D'` that is `ε`-close to `1` on `C` is trivial. Then
`X = f(C)` and `U` the open ball of radius `ε` about `1` work: a character `χ` of `K` mapping
`X` into `U` gives a character `χ ∘ f` of `D'` that is trivial, hence trivial on the dense
set `D'` of `G`, hence trivial on `G`, and `χ` is trivial because `f` is surjective.

In the proof of Corollary 2.6 of D. Dikranjan and D. Shakhmatov, *Quasi-convex density and
determining subgroups of compact abelian groups*, J. Math. Anal. Appl. 363 (2010),
arXiv:0807.3846, this step is done with their Fact 1.8 (a continuous homomorphic image of a
determined compact abelian group is determined) and their Fact 1.6 (a subgroup determining a
compact abelian group contains a compact quasi-convexly dense set). The argument above does not
pass determinedness to the quotient; it works with the dense preimage `f⁻¹(D)` instead, and is
written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Topology Filter TopologyByExample.OpenProblems

/-- If `G` is a determined compact abelian group, `f : G → K` a continuous surjective
homomorphism onto a Hausdorff abelian group and `D` a dense subgroup of `K`, then some compact
`X ⊆ D` and some open neighbourhood `U` of `1` in the circle are such that the only continuous
character of `K` mapping `X` into `U` is the trivial one. -/
theorem exists_isCompact_forall_mapsTo_eq_one {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) {K : Type} [CommGroup K]
    [TopologicalSpace K] [T2Space K] (f : ContinuousMonoidHom G K)
    (hf : Function.Surjective f) (D : Subgroup K) (hD : Dense (D : Set K)) :
    ∃ X : Set K, X ⊆ D ∧ IsCompact X ∧ ∃ U : Set Circle, IsOpen U ∧ (1 : Circle) ∈ U ∧
      ∀ χ : ContinuousMonoidHom K Circle, MapsTo χ X U → χ = 1 := by
  obtain ⟨hTG, -, hdet⟩ := hG
  set D' : Subgroup G := D.comap (f : G →* K)
  have hD' : Dense (D' : Set G) := dense_comap_of_surjective f hf D hD
  obtain ⟨-, -, hopen⟩ := hdet D' hD'
  have := discreteTopology_charDual_of_compactSpace G
  let tG : TopologyByExample.CharDual G := ⟨1, fun x y => by simp⟩
  have ho := hopen {tG} (isOpen_discrete _)
  rw [image_singleton] at ho
  obtain ⟨W, hW, hWeq⟩ := isOpen_induced_iff.1 ho
  set e : C(D', Circle) := ⟨fun d => tG.val d.val, tG.val.continuous.comp continuous_subtypeVal⟩
  have he : e ∈ W := by
    have : (⟨e, fun x y => tG.property x.val y.val⟩ : TopologyByExample.CharDual D') ∈
        Subtype.val ⁻¹' W := by
      rw [hWeq]
      rfl
    exact this
  have hb := (ContinuousMap.hasBasis_compactConvergenceUniformity
    (α := D') (β := Circle)).comap (Prod.mk e)
  rw [← nhds_eq_comap_uniformity] at hb
  obtain ⟨⟨C, V⟩, ⟨hC, hV⟩, hsub⟩ := hb.mem_iff.1 (hW.mem_nhds he)
  obtain ⟨ε, hε, hεV⟩ := Metric.mem_uniformity_dist.1 hV
  refine ⟨f '' (Subtype.val '' C), ?_, (hC.image continuous_subtypeVal).image f.continuous,
    Metric.ball 1 ε, Metric.isOpen_ball, Metric.mem_ball_self hε, ?_⟩
  · rintro _ ⟨_, ⟨⟨g, hg⟩, -, rfl⟩, rfl⟩
    exact Subgroup.mem_comap.1 hg
  intro χ hχ
  let ψ : TopologyByExample.CharDual D' :=
    ⟨⟨fun d => χ (f d.val), (χ.continuous.comp f.continuous).comp continuous_subtypeVal⟩,
      fun x y => by simp⟩
  have hψW : ψ ∈ Subtype.val ⁻¹' W := by
    refine hsub ?_
    intro x hx
    refine hεV ?_
    have hx' := hχ ⟨x.val, ⟨x, hx, rfl⟩, rfl⟩
    rw [Metric.mem_ball, dist_comm] at hx'
    exact hx'
  rw [hWeq, mem_singleton_iff] at hψW
  have hD'one : ∀ d : D', χ (f d.val) = 1 := fun d =>
    congrArg (fun φ : TopologyByExample.CharDual D' => φ.val d) hψW
  have hclosed : IsClosed {g : G | χ (f g) = 1} :=
    isClosed_eq (χ.continuous.comp f.continuous) continuous_const
  have hall : ∀ g : G, χ (f g) = 1 := fun g =>
    closure_minimal (fun d hd => hD'one ⟨d, hd⟩) hclosed (hD' g)
  refine ContinuousMonoidHom.ext fun k => ?_
  obtain ⟨g, rfl⟩ := hf k
  exact hall g

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDeterminedBasic
section _Consolidated_004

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

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CompactAbelian.NotDetermined
section _Consolidated_005

/-!
# A determined compact abelian group is metrizable

This file proves that a compact abelian group which is determined (restriction of characters
to any dense subgroup is a homeomorphism of character groups) is second countable, hence of
weight below `ℵ₁` (`secondCountable_of_isDetermined`, `topWeight_lt_aleph_one_of_isDetermined`).
Two inputs are taken as hypotheses, as they are proved separately:

* `CompactAbelianCharsSeparate`: continuous characters separate the points of compact
  Hausdorff abelian groups;
* `SeparableQuotientStatement`: a compact Hausdorff abelian group with uncountably many
  continuous characters has a compact Hausdorff quotient that still has uncountably many
  continuous characters and contains a countable dense subgroup.

The argument: if `G` is not second countable, it has uncountably many continuous characters
(characters separate points). Take a quotient `f : G → K` as above, with a countable dense
subgroup `D`. Since `G` is determined, some compact `X ⊆ D` and some neighbourhood `U` of `1`
in the circle are such that only the trivial character of `K` maps `X` into `U`. But `X` is
countable, so `K` has only countably many continuous characters, a contradiction.

This follows D. Dikranjan and D. Shakhmatov, *Quasi-convex density and determining subgroups
of compact abelian groups*, J. Math. Anal. Appl. 363 (2010), arXiv:0807.3846, Theorem 2.2 and
Corollaries 2.4–2.6. (As recalled there, Comfort, Raczkowski and Trigos-Arrieta proved that
determined compact abelian groups are metrizable under the Continuum Hypothesis, and Hernández,
Macario and Trigos-Arrieta removed that assumption; Corollary 2.6 of Dikranjan and Shakhmatov
gives another proof.) Departures: only the
countable case of their Theorem 2.2 is used; determinedness is not passed to the quotient
(their Fact 1.8) but transferred through the dense preimage of `D`; and the reduction to a
quotient with a countable dense subgroup, which they obtain from the structure theory of compact
abelian groups, is proved by an elementary argument elsewhere (`exists_separableQuotient`) and
taken here as a hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set TopologicalSpace TopologyByExample.OpenProblems

/-- Every compact Hausdorff abelian group with uncountably many continuous characters maps
continuously onto a compact Hausdorff abelian group that has a countable dense subgroup and
still has uncountably many continuous characters. -/
def SeparableQuotientStatement : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G], IsTopologicalGroup G → CompactSpace G →
    T2Space G → ¬ Countable (ContinuousMonoidHom G Circle) →
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧ ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle)

/-- A determined compact abelian group is second countable, given that continuous characters
separate points of compact abelian groups and that compact abelian groups with uncountably many
characters have quotients with a countable dense subgroup and uncountably many characters. -/
theorem secondCountable_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) :
    SecondCountableTopology G := by
  have hTG := hG.1
  have hT2 := hG.2.1
  by_contra hnot
  have hunc := not_countable_continuousMonoidHom_of_not_secondCountable hsep hnot
  obtain ⟨K, _, _, -, -, _, f, hf, ⟨D, hDc, hDd⟩, hK⟩ :=
    hquot G hTG inferInstance hT2 hunc
  obtain ⟨X, hXD, hXc, U, hU, h1, hX⟩ := exists_isCompact_forall_mapsTo_eq_one hG f hf D hDd
  exact hK (countable_continuousMonoidHom_of_isCompact hXc (hDc.mono hXD) hU h1 hX)

/-- A determined compact abelian group has weight below `ℵ₁`, under the same hypotheses as
`secondCountable_of_isDetermined`. -/
theorem topWeight_lt_aleph_one_of_isDetermined (hsep : CompactAbelianCharsSeparate)
    (hquot : SeparableQuotientStatement) {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (hG : TopologyByExample.IsDeterminedAbelianGroup G) :
    topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) :=
  topWeight_lt_aleph_one_iff.2 (secondCountable_of_isDetermined hsep hquot hG)

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDeterminedExtend
section _Consolidated_006

/-!
# Extending characters from a dense subgroup

A continuous character `ψ` of a dense subgroup `D` of an abelian topological group `G` extends
uniquely to a continuous character of `G`. For the group uniformity of `G` (left and right
uniformities agree since `G` is commutative) the character `ψ` is uniformly continuous, being a
homomorphism continuous at `1`; the circle is compact, hence complete; so `ψ` extends
continuously along the dense uniform inclusion `D → G`. The extension is multiplicative because
the set of pairs on which it is multiplicative is closed and contains the dense set `D × D`.

This is a standard fact; the proof is written for this project.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology

/-- A continuous character of a dense subgroup of an abelian topological group extends to a
continuous character of the whole group. -/
theorem exists_extend_of_dense {G : Type*} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] {D : Subgroup G} (hD : Dense (D : Set G))
    (ψ : ContinuousMonoidHom D Circle) :
    ∃ χ : ContinuousMonoidHom G Circle, ∀ d : D, χ d = ψ d := by
  let : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have : IsUniformGroup G := isUniformGroup_of_commGroup
  have hψ : UniformContinuous ψ := uniformContinuous_of_continuousAt_one ψ
    ψ.continuous.continuousAt
  have he : IsUniformInducing (Subtype.val : D → G) := isUniformInducing_val _
  have hdense : DenseRange (Subtype.val : D → G) := hD.denseRange_subtypeVal
  set f := (he.isDenseInducing hdense).extend ψ with hf
  have hfc : Continuous f := (uniformContinuous_uniformly_extend he hdense hψ).continuous
  have hfd : ∀ d : D, f d = ψ d := uniformly_extend_of_ind he hdense hψ
  have hmul : ∀ x y : G, f (x * y) = f x * f y := by
    intro x y
    refine hdense.induction_on₂ (p := fun x y => f (x * y) = f x * f y) ?_ ?_ x y
    · exact isClosed_eq (hfc.comp continuous_mul)
        ((hfc.comp continuous_fst).mul (hfc.comp continuous_snd))
    · intro a b
      change f ((a * b : D) : G) = f a * f b
      rw [hfd, hfd, hfd, map_mul]
  have hone : f 1 = 1 := by
    have := hfd 1
    rwa [map_one] at this
  exact ⟨{ toFun := f, map_one' := hone, map_mul' := hmul, continuous_toFun := hfc }, hfd⟩

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDeterminedDual
section _Consolidated_007

/-!
# The character group of a dense subgroup of a compact metrizable abelian group is discrete

Let `G` be a compact first-countable abelian group and `D` a dense subgroup. We construct a
compact subset `L` of `D` such that the trivial character is the only continuous character of
`D` mapping `L` into the open right half-plane `H`; by the criterion of `DualDiscrete`, the
character group of `D` is then discrete in the compact-open topology.

Construction. Take a neighbourhood sequence `U n` of `1` with `U 0 = G` that is eventually
inside every neighbourhood of `1`. Put `m n = 2 ^ (n + 2)` and let `W n` be the set of `x` with
`x ^ j ∈ U n` for `j ≤ m n`. Choose neighbourhoods `Y n` with `Y n / Y n ⊆ W (n + 1)` and put
`V n = ⋂_{k < n} (Y k ∩ U (k + 1))`, so that `V 0 = G`, `V n * V (n + 1)⁻¹ ⊆ W n` and `V n` is
eventually inside every neighbourhood of `1`. By compactness and density there are finite sets
`F n ⊆ D` containing `1` with `G = ⋃_{f ∈ F n} f V n`. The set `L` consists of `1` and the
powers `e ^ j`, `1 ≤ j ≤ m n`, of the elements `e = f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`)
that lie in `W n`. The `n`-th level of `L` is finite and contained in `U n`, so `L` is compact.

If a continuous character `ψ` of `D` maps `L` into `H`, extend it to a continuous character
`χ` of `G`. Every `e` as above has `‖χ e - 1‖ ≤ π / 2 ^ (n + 3)`. Given `g ∈ G`, choose
`f n ∈ F n` with `g ∈ f n * V n`, starting from `f 0 = 1`; then `(f n)⁻¹ f (n + 1)` is such an
`e`, so `‖χ (f n) - 1‖ ≤ π / 4`, and choosing `n` with `‖χ - 1‖ < 1 - π / 4` on `V n` gives
`‖χ g - 1‖ < 1`, so `χ g ∈ H`. Thus `χ` maps `G` into `H` and is trivial, hence so is `ψ`.

This is a direct argument for the compact case written for this project; it is not taken from
the literature and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Filter Topology Real

/-- On the circle, `‖z w - 1‖ ≤ ‖z - 1‖ + ‖w - 1‖`. -/
theorem norm_mul_sub_one_le (z w : Circle) :
    ‖((z * w : Circle) : ℂ) - 1‖ ≤ ‖(z : ℂ) - 1‖ + ‖(w : ℂ) - 1‖ := by
  have : ((z * w : Circle) : ℂ) - 1 = (z : ℂ) * ((w : ℂ) - 1) + ((z : ℂ) - 1) := by
    push_cast; ring
  rw [this]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, Circle.norm_coe, one_mul, add_comm]

/-- A point of the circle at distance less than `1` from `1` lies in the open right
half-plane. -/
theorem mem_halfPlane_of_norm_sub_one_lt (z : Circle) (h : ‖(z : ℂ) - 1‖ < 1) :
    z ∈ halfPlane := by
  simp only [halfPlane, mem_ofPred_eq]
  by_contra hle
  push Not at hle
  have h1 : |((z : ℂ) - 1).re| ≤ ‖(z : ℂ) - 1‖ := Complex.abs_re_le_norm _
  rw [Complex.sub_re, Complex.one_re, abs_of_nonpos (by linarith)] at h1
  linarith

/-- If `u` is indexed by a sigma type with finite fibres and its `n`-th fibre is eventually
inside every neighbourhood of `x`, then `insert x (range u)` is compact. -/
theorem isCompact_insert_range_sigma {X : Type*} [TopologicalSpace X] {κ : ℕ → Type*}
    [∀ n, Finite (κ n)] (x : X) (u : (Σ n, κ n) → X)
    (hu : ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, ∀ k, u ⟨n, k⟩ ∈ N) :
    IsCompact (insert x (range u)) := by
  apply Filter.Tendsto.isCompact_insert_range_of_cofinite
  intro N hN
  obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hu N hN)
  rw [mem_map, mem_cofinite]
  refine ((finite_Iio n₀).sigma fun _ _ => toFinite (univ : Set (κ _))).subset ?_
  rintro ⟨n, k⟩ hnk
  simp only [mem_compl_iff, mem_preimage] at hnk
  simp only [mem_sigma_iff, mem_Iio, mem_univ, and_true]
  by_contra h
  push Not at h
  exact hnk (hn₀ n h k)

/-- In a first-countable space, a sequence of neighbourhoods of `x` starting with the whole
space and eventually inside every neighbourhood of `x`. -/
theorem exists_nhds_seq_univ {X : Type*} [TopologicalSpace X] [FirstCountableTopology X]
    (x : X) : ∃ U : ℕ → Set X, U 0 = univ ∧ (∀ n, U n ∈ 𝓝 x) ∧
      ∀ N ∈ 𝓝 x, ∀ᶠ n in atTop, U n ⊆ N := by
  obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
  refine ⟨fun n => Nat.casesOn n univ B, rfl, ?_, ?_⟩
  · rintro (_ | n)
    · exact univ_mem
    · exact hB.mem n
  · intro N hN
    obtain ⟨i, -, hi⟩ := hB.toHasBasis.mem_iff.1 hN
    rw [eventually_atTop]
    refine ⟨i + 1, fun n hn => ?_⟩
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
    exact (hB.antitone (by omega : i ≤ k)).trans hi

/-- Telescoping estimate. Suppose every `g` lies in `f * V n` for some `f ∈ F n`, with
`V 0` everything and `1 ∈ F 0`, that `V n * (V (n + 1))⁻¹ ⊆ W n`, and that every quotient
`f⁻¹ f'` (`f ∈ F n`, `f' ∈ F (n + 1)`) lying in `W n` is moved by `χ` by at most
`π / 2 ^ (n + 3)`. Then every `g` lies in some `f * V n` with `‖χ f - 1‖ ≤ π/4 - π/2^(n+2)`. -/
theorem exists_mem_chain_bound {G FF : Type*} [Group G] [FunLike FF G Circle]
    [MonoidHomClass FF G Circle] (χ : FF) (V W F : ℕ → Set G) (hV0 : V 0 = univ)
    (hF0 : (1 : G) ∈ F 0) (hF : ∀ n g, ∃ f ∈ F n, f⁻¹ * g ∈ V n)
    (hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n)
    (hE : ∀ n, ∀ f ∈ F n, ∀ f' ∈ F (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3))
    (g : G) (n : ℕ) :
    ∃ f ∈ F n, f⁻¹ * g ∈ V n ∧ ‖(χ f : ℂ) - 1‖ ≤ π / 4 - π / 2 ^ (n + 2) := by
  induction n with
  | zero => exact ⟨1, hF0, by simp [hV0], by norm_num⟩
  | succ n ih =>
    obtain ⟨f, hf, hfg, hfb⟩ := ih
    obtain ⟨f', hf', hf'g⟩ := hF (n + 1) g
    have hw : f⁻¹ * f' ∈ W n := by
      have := hVW n _ _ hfg hf'g
      simpa [mul_assoc] using this
    refine ⟨f', hf', hf'g, ?_⟩
    have h1 := hE n f hf f' hf' hw
    have hff : f' = f * (f⁻¹ * f') := by group
    have h2 : ‖(χ f' : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * f') : ℂ) - 1‖ := by
      conv_lhs => rw [hff, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : π / 2 ^ (n + 2) = 2 * (π / 2 ^ (n + 3)) := by
      rw [pow_succ _ (n + 2)]; field_simp
    have h4 : π / 2 ^ (n + 1 + 2) = π / 2 ^ (n + 3) := by ring_nf
    rw [h4]
    linarith

variable {G : Type*} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a compact group, for a dense subgroup `D` and a neighbourhood `N` of `1`, finitely many
translates `f N` with `f ∈ D` (one of them `1 N`) cover the group. -/
theorem exists_finset_cover [CompactSpace G] {D : Subgroup G} (hD : Dense (D : Set G))
    {N : Set G} (hN : N ∈ 𝓝 (1 : G)) :
    ∃ F : Finset D, (1 : D) ∈ F ∧ ∀ g : G, ∃ f ∈ F, (f : G)⁻¹ * g ∈ N := by
  classical
  have hO : IsOpen (interior N) := isOpen_interior
  have h1O : (1 : G) ∈ interior N := mem_interior_iff_mem_nhds.2 hN
  have hopen : ∀ d : D, IsOpen {g : G | (d : G)⁻¹ * g ∈ interior N} :=
    fun d => hO.preimage (continuous_const.mul continuous_id)
  have hcover : (univ : Set G) ⊆ ⋃ d : D, {g : G | (d : G)⁻¹ * g ∈ interior N} := by
    intro g _
    have hW : IsOpen {x : G | x⁻¹ * g ∈ interior N} :=
      hO.preimage (continuous_id.inv.mul continuous_const)
    obtain ⟨x, hxD, hxW⟩ := hD.exists_mem_open hW ⟨g, by simpa using h1O⟩
    exact mem_iUnion.2 ⟨⟨x, hxD⟩, hxW⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover _ hopen hcover
  refine ⟨insert 1 t, Finset.mem_insert_self _ _, fun g => ?_⟩
  obtain ⟨d, hd, hdg⟩ := mem_iUnion₂.1 (ht (mem_univ g))
  exact ⟨d, Finset.mem_insert_of_mem hd, interior_subset hdg⟩

/-- The continuous characters of a dense subgroup of a compact first-countable abelian group
form a discrete group in the compact-open topology. -/
theorem discreteTopology_continuousMonoidHom_of_dense [CompactSpace G]
    [FirstCountableTopology G] {D : Subgroup G} (hD : Dense (D : Set G)) :
    DiscreteTopology (ContinuousMonoidHom D Circle) := by
  classical
  obtain ⟨U, hU0, hUn, hUt⟩ := exists_nhds_seq_univ (1 : G)
  set m : ℕ → ℕ := fun n => 2 ^ (n + 2) with hm
  set W : ℕ → Set G := fun n => {x | ∀ j : ℕ, j ≤ m n → x ^ j ∈ U n} with hW
  have hWn : ∀ n, W n ∈ 𝓝 (1 : G) := by
    intro n
    have hj : ∀ j : ℕ, ∀ᶠ x in 𝓝 (1 : G), x ^ j ∈ U n := fun j =>
      ((continuous_pow j).tendsto' 1 1 (one_pow j)).eventually_mem (hUn n)
    have h' : ∀ᶠ x in 𝓝 (1 : G), ∀ j ∈ Finset.range (m n + 1), x ^ j ∈ U n :=
      (eventually_all_finset _).2 fun j _ => hj j
    filter_upwards [h'] with x hx j hjm
    exact hx j (Finset.mem_range.2 (Nat.lt_succ_of_le hjm))
  have hW0 : W 0 = univ := by
    ext x
    simp [hW, hU0]
  choose Y hYn hY using fun n => exists_nhds_split_inv (hWn (n + 1))
  set V : ℕ → Set G := fun n => ⋂ k ∈ Finset.range n, (Y k ∩ U (k + 1)) with hV
  have hV0 : V 0 = univ := by simp [hV]
  have hVn : ∀ n, V n ∈ 𝓝 (1 : G) := fun n =>
    (biInter_finset_mem (Finset.range n)).2 fun k _ => inter_mem (hYn k) (hUn (k + 1))
  have hVsub : ∀ n k, k < n → V n ⊆ Y k ∩ U (k + 1) := fun n k hk =>
    biInter_subset_of_mem (Finset.mem_coe.2 (Finset.mem_range.2 hk))
  have hVW : ∀ n a b, a ∈ V n → b ∈ V (n + 1) → a * b⁻¹ ∈ W n := by
    rintro (_ | n) a b ha hb
    · rw [hW0]
      exact mem_univ _
    · have := hY n a (hVsub _ n (by omega) ha).1 b (hVsub _ n (by omega) hb).1
      rwa [div_eq_mul_inv] at this
  have hVt : ∀ N ∈ 𝓝 (1 : G), ∀ᶠ n in atTop, V n ⊆ N := by
    intro N hN
    obtain ⟨n₀, hn₀⟩ := eventually_atTop.1 (hUt N hN)
    rw [eventually_atTop]
    exact ⟨n₀ + 1, fun n hn =>
      (hVsub n n₀ (by omega)).trans (inter_subset_right.trans (hn₀ _ (by omega)))⟩
  choose F hF1 hF using fun n => exists_finset_cover hD (hVn n)
  let κ : ℕ → Type _ := fun n => (F n) × (F (n + 1)) × Fin (m n)
  let e : (Σ n, κ n) → D := fun i => ((i.2.1 : D))⁻¹ * (i.2.2.1 : D)
  let u : (Σ n, κ n) → D := fun i =>
    if ((e i : D) : G) ∈ W i.1 then e i ^ ((i.2.2.2 : ℕ) + 1) else 1
  have hu : ∀ i, ((u i : D) : G) ∈ U i.1 := by
    intro i
    by_cases h : ((e i : D) : G) ∈ W i.1
    · simp only [u, h, ↓reduceIte, SubgroupClass.coe_pow]
      exact h _ i.2.2.2.isLt
    · simp only [u, h, ↓reduceIte, OneMemClass.coe_one]
      exact mem_of_mem_nhds (hUn _)
  have hK : IsCompact (insert (1 : D) (range u)) := by
    apply isCompact_insert_range_sigma
    intro N hN
    obtain ⟨N', hN', hN'N⟩ := (mem_nhds_subtype _ _ _).1 hN
    filter_upwards [hUt N' hN'] with n hn k
    exact hN'N (hn (hu ⟨n, k⟩))
  apply discreteTopology_continuousMonoidHom_of_isCompact hK
  intro φ hφ
  obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD φ
  let Fs : ℕ → Set G := fun n => Subtype.val '' (F n : Set D)
  have hE : ∀ n, ∀ f ∈ Fs n, ∀ f' ∈ Fs (n + 1), f⁻¹ * f' ∈ W n →
      ‖(χ (f⁻¹ * f') : ℂ) - 1‖ ≤ π / 2 ^ (n + 3) := by
    rintro n _ ⟨d, hd, rfl⟩ _ ⟨d', hd', rfl⟩ hw
    have hpow : ∀ j : ℕ, 1 ≤ j → j ≤ m n → χ ((d : G)⁻¹ * d') ^ j ∈ halfPlane := by
      intro j hj1 hjm
      let i : Σ n, κ n := ⟨n, ⟨d, hd⟩, ⟨d', hd'⟩, ⟨j - 1, by omega⟩⟩
      have hui : u i = ((d : D)⁻¹ * d') ^ j := by
        have hj' : j - 1 + 1 = j := by omega
        have hw' : ((e i : D) : G) ∈ W n := by simpa [e, i] using hw
        simp only [u, hw', ↓reduceIte, e, i, hj']
      have := hφ (mem_insert_of_mem _ (mem_range_self i))
      rw [hui, ← hχ] at this
      simpa using this
    have := norm_sub_one_le_of_pow_mem_halfPlane _ (Nat.one_le_two_pow : 1 ≤ m n) hpow
    have hmn : ((m n : ℕ) : ℝ) = 2 ^ (n + 2) := by simp [hm]
    rw [hmn] at this
    calc _ ≤ π / (2 * 2 ^ (n + 2)) := this
      _ = π / 2 ^ (n + 3) := by ring_nf
  have hset : {x : G | ‖(χ x : ℂ) - 1‖ < 1 - π / 4} ∈ 𝓝 (1 : G) := by
    apply IsOpen.mem_nhds
    · exact isOpen_lt (continuous_norm.comp
        ((continuous_subtypeVal.comp χ.continuous).sub continuous_const)) continuous_const
    · simp only [mem_ofPred_eq, map_one, Circle.coe_one, sub_self, norm_zero]
      linarith [pi_lt_four]
  obtain ⟨n, hn⟩ := (hVt _ hset).exists
  have hall : ∀ g : G, χ g ∈ halfPlane := by
    intro g
    obtain ⟨f, _, hfg, hfb⟩ := exists_mem_chain_bound χ V W Fs hV0
      ⟨1, hF1 0, rfl⟩ (fun n g => by
        obtain ⟨f, hf, hfg⟩ := hF n g
        exact ⟨f, ⟨f, hf, rfl⟩, hfg⟩) hVW hE g n
    have hgf : g = f * (f⁻¹ * g) := by group
    have h1 := hn hfg
    simp only [mem_ofPred_eq] at h1
    have h2 : ‖(χ g : ℂ) - 1‖ ≤ ‖(χ f : ℂ) - 1‖ + ‖(χ (f⁻¹ * g) : ℂ) - 1‖ := by
      conv_lhs => rw [hgf, map_mul]
      exact norm_mul_sub_one_le _ _
    have h3 : 0 < π / 2 ^ (n + 2) := by positivity
    exact mem_halfPlane_of_norm_sub_one_lt _ (by linarith)
  ext d
  rw [← hχ d, eq_one_of_forall_mem_halfPlane χ hall]
  rfl

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.CompactAbelian.MetrizableDetermined
section _Consolidated_008

/-!
# Compact metrizable abelian groups are determined

A Hausdorff abelian topological group `G` is *determined* (in the sense of
`IsDeterminedAbelianGroup`) if for every dense subgroup `D` the restriction map from the
character group of `G` to that of `D`, both with the compact-open topology, is bijective,
continuous and open. We prove that every compact Hausdorff first-countable (in particular every
compact metrizable, or second-countable) abelian group is determined:

* the restriction is injective because two continuous maps into the circle that agree on a dense
  set are equal;
* it is surjective because a continuous character of `D` extends to `G`
  (`exists_extend_of_dense`);
* it is continuous and open because both character groups are discrete
  (`discreteTopology_charDual_of_compactSpace` and
  `discreteTopology_continuousMonoidHom_of_dense`).

That metrizable abelian groups are determined is due to M. J. Chasco (Arch. Math. 70 (1998)) and,
independently, L. Außenhofer (Dissertationes Math. 384 (1999)); neither paper was read for this
file. The proof here is a direct argument for the compact case written for this project, not
taken from those papers, and it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Function TopologyByExample.OpenProblems

/-- Every compact Hausdorff first-countable abelian topological group is determined. -/
theorem isDeterminedAbelianGroup_of_firstCountable {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CompactSpace G] [FirstCountableTopology G] :
    TopologyByExample.IsDeterminedAbelianGroup G := by
  refine ⟨inferInstance, inferInstance, fun D hD => ?_⟩
  have := discreteTopology_charDual_of_compactSpace G
  have : DiscreteTopology (ContinuousMonoidHom D Circle) :=
    discreteTopology_continuousMonoidHom_of_dense hD
  have : DiscreteTopology (TopologyByExample.CharDual D) := discreteTopology_charDual_of_discrete
  intro res
  refine ⟨⟨?_, ?_⟩, continuous_of_discreteTopology, fun s _ => isOpen_discrete _⟩
  · intro χ₁ χ₂ h
    have hval : ∀ d : D, χ₁.val d = χ₂.val d := fun d =>
      congrArg (fun ψ : TopologyByExample.CharDual D => ψ.val d) h
    have hfun : (χ₁.val : G → Circle) = χ₂.val :=
      Continuous.ext_on hD χ₁.val.continuous χ₂.val.continuous fun x hx => hval ⟨x, hx⟩
    exact Subtype.ext (ContinuousMap.ext (congrFun hfun))
  · intro ψ
    obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD (charDualToHom ψ)
    refine ⟨⟨χ.toContinuousMap, map_mul χ⟩, Subtype.ext (ContinuousMap.ext fun d => ?_)⟩
    exact hχ d

/-- Every compact Hausdorff second-countable (equivalently, metrizable) abelian topological group
is determined. -/
theorem isDeterminedAbelianGroup_of_secondCountable {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G]
    [SecondCountableTopology G] :
    TopologyByExample.IsDeterminedAbelianGroup G :=
  isDeterminedAbelianGroup_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
section _Consolidated_009

/-!
# A compact abelian group is determined if and only if it has countable weight

A compact Hausdorff abelian topological group `G` is *determined* (every dense subgroup `D`
induces, by restriction, a topological isomorphism between the character groups of `G` and of
`D`) exactly when its weight is countable, that is, when `G` is metrizable.

* Countable weight gives determinedness: `isDeterminedAbelianGroup_of_secondCountable`.
* Conversely, a determined compact abelian group of uncountable weight would have uncountably
  many continuous characters (they separate points, by the abelian case of the Peter–Weyl
  theorem `compactAbelianCharsSeparate`), hence a quotient with a countable dense subgroup and
  uncountably many characters (`exists_separableQuotient`); a determining countable subgroup of
  that quotient would force it to have only countably many characters
  (`secondCountable_of_isDetermined`).

The converse direction is due to S. Hernández, S. Macario and F. J. Trigos-Arrieta (J. Math.
Anal. Appl. 2008), after W. W. Comfort, S. U. Raczkowski and F. J. Trigos-Arrieta proved it under
the continuum hypothesis; the proof here follows the short proof of D. Dikranjan and
D. Shakhmatov (arXiv:0807.3846, Corollary 2.6), with their use of the structure theory of compact
abelian groups replaced by an elementary argument of this project's own. The direct direction is
due to M. J. Chasco and to L. Außenhofer; the proof here is a direct argument for the compact
case written for this project, not taken from their papers. Of these sources only the paper of
Dikranjan and Shakhmatov was read; the papers of Hernández, Macario and Trigos-Arrieta, of
Chasco and of Außenhofer were not. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open TopologyByExample.OpenProblems

/-- The hypothesis form of `exists_separableQuotient`, discharged by it. -/
theorem separableQuotientStatement : SeparableQuotientStatement :=
  fun _ _ _ _ h2 _ hG => by
    have := h2
    exact exists_separableQuotient compactAbelianCharsSeparate hG

/-- **A compact Hausdorff abelian group is determined iff its weight is countable.** -/
theorem isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G] :
    TopologyByExample.IsDeterminedAbelianGroup G ↔
      topWeight G < (Cardinal.aleph 1 : Cardinal.{0}) := by
  constructor
  · exact topWeight_lt_aleph_one_of_isDetermined compactAbelianCharsSeparate
      separableQuotientStatement
  · intro h
    have : SecondCountableTopology G := topWeight_lt_aleph_one_iff.mp h
    exact isDeterminedAbelianGroup_of_secondCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_009
