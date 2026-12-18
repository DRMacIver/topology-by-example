/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Algebra.Module.Equiv.Prod
public import Mathlib.Topology.Algebra.Module.Equiv.Submodule
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.WithTopology
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin010`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BanachCK.Complemented
section _Consolidated_001

/-!
# Complemented embeddings of topological vector spaces

A *complemented embedding* of `X` in `Y` is a pair of continuous linear maps `i : X → Y` and
`p : Y → X` with `p ∘ i = id`. Writing `X ◁ Y` for the existence of one, the relation is reflexive
and transitive, is implied by isomorphism, and holds between `X` and any product `X × X'`.
Conversely, `X ◁ Y` makes `Y` isomorphic to `X × ker p` (the *splitting lemma*).

Such a pair is the abstract form of the statement "`X` is isomorphic to a complemented subspace of
`Y`"; working with the pair avoids all bookkeeping about closed subspaces. It is the notion on which
the Pełczyński decomposition method (`TopologyByExample.Theorems.BanachCK.Decomposition`) is built.

## Main declarations

* `ComplementedEmbedding R X Y`: the data `i`, `p`, `p ∘ i = id`.
* `HasComplementedEmbedding R X Y`: the Prop `X ◁ Y`; `refl`, `trans`, `of_equiv`, `inl`.
* `ComplementedEmbedding.splitEquiv`: `Y ≃L[R] X × ker p`.

## References

This is the standard terminology of Banach space theory; see e.g. F. Albiac and N. J. Kalton,
*Topics in Banach Space Theory*, Chapter 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

namespace BanachCK

section Semiring

variable (R : Type*) (X Y Z : Type*) [Semiring R]
  [AddCommMonoid X] [Module R X] [TopologicalSpace X]
  [AddCommMonoid Y] [Module R Y] [TopologicalSpace Y]
  [AddCommMonoid Z] [Module R Z] [TopologicalSpace Z]

/-- A complemented embedding of `X` in `Y`: continuous linear maps `embed : X → Y` and
`proj : Y → X` with `proj ∘ embed = id`. -/
structure ComplementedEmbedding where
  /-- The embedding `X → Y`. -/
  embed : X →L[R] Y
  /-- The projection `Y → X` retracting the embedding. -/
  proj : Y →L[R] X
  /-- `proj` is a left inverse of `embed`. -/
  proj_comp_embed : proj.comp embed = ContinuousLinearMap.id R X

/-- `X ◁ Y`: `X` embeds in `Y` as a complemented subspace, i.e. there is a
`ComplementedEmbedding R X Y`. -/
def HasComplementedEmbedding : Prop := Nonempty (ComplementedEmbedding R X Y)

variable {R X Y Z}

namespace ComplementedEmbedding

theorem proj_embed (c : ComplementedEmbedding R X Y) (x : X) : c.proj (c.embed x) = x :=
  congr($(c.proj_comp_embed) x)

/-- The identity complemented embedding. -/
@[simps] def refl : ComplementedEmbedding R X X where
  embed := ContinuousLinearMap.id R X
  proj := ContinuousLinearMap.id R X
  proj_comp_embed := rfl

/-- Composition of complemented embeddings. -/
@[simps] def trans (c : ComplementedEmbedding R X Y) (d : ComplementedEmbedding R Y Z) :
    ComplementedEmbedding R X Z where
  embed := d.embed.comp c.embed
  proj := c.proj.comp d.proj
  proj_comp_embed := by
    ext x
    simp only [ContinuousLinearMap.comp_apply, proj_embed, ContinuousLinearMap.id_apply]

/-- A continuous linear equivalence is a complemented embedding. -/
@[simps] def ofEquiv (e : X ≃L[R] Y) : ComplementedEmbedding R X Y where
  embed := (e : X →L[R] Y)
  proj := (e.symm : Y →L[R] X)
  proj_comp_embed := by
    ext x
    simp only [ContinuousLinearEquiv.coe_symm_comp_coe, ContinuousLinearMap.id_apply]

/-- `X` is complemented in `X × X'`. -/
@[simps] def inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    ComplementedEmbedding R X (X × X') where
  embed := ContinuousLinearMap.inl R X X'
  proj := ContinuousLinearMap.fst R X X'
  proj_comp_embed := by
    ext x
    simp only [ContinuousLinearMap.fst_comp_inl, ContinuousLinearMap.id_apply]

end ComplementedEmbedding

namespace HasComplementedEmbedding

theorem refl : HasComplementedEmbedding R X X := ⟨ComplementedEmbedding.refl⟩

theorem trans (h : HasComplementedEmbedding R X Y) (h' : HasComplementedEmbedding R Y Z) :
    HasComplementedEmbedding R X Z :=
  h.elim fun c => h'.elim fun d => ⟨c.trans d⟩

theorem of_equiv (e : X ≃L[R] Y) : HasComplementedEmbedding R X Y := ⟨.ofEquiv e⟩

theorem inl (X' : Type*) [AddCommMonoid X'] [Module R X'] [TopologicalSpace X'] :
    HasComplementedEmbedding R X (X × X') := ⟨.inl X'⟩

end HasComplementedEmbedding

end Semiring

section Ring

variable {R : Type*} {X Y : Type*} [Ring R]
  [AddCommGroup X] [Module R X] [TopologicalSpace X] [IsTopologicalAddGroup X]
  [AddCommGroup Y] [Module R Y] [TopologicalSpace Y] [IsTopologicalAddGroup Y]

namespace ComplementedEmbedding

/-- The splitting lemma: if `X ◁ Y` through `i` and `p`, then `Y ≃L X × ker p` via
`y ↦ (p y, y - i (p y))`, with inverse `(x, k) ↦ i x + k`. -/
def splitEquiv (c : ComplementedEmbedding R X Y) : Y ≃L[R] X × LinearMap.ker (c.proj : Y →ₗ[R] X) :=
  .ofContinuousLinearMap
    (c.proj.prod
      (ContinuousLinearMap.codRestrict (ContinuousLinearMap.id R Y - c.embed.comp c.proj)
        (LinearMap.ker (c.proj : Y →ₗ[R] X)) fun y => by simp [LinearMap.mem_ker, proj_embed]))
    (c.embed.coprod (Submodule.subtypeL _))
    (by
      refine ContinuousLinearMap.ext fun ⟨x, k⟩ => ?_
      have hk : c.proj k = 0 := k.property
      refine Prod.ext ?_ (Subtype.ext ?_)
      · simp [proj_embed, hk]
      · simp [proj_embed, hk])
    (by
      ext y
      simp)

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_fst (c : ComplementedEmbedding R X Y) (y : Y) :
    (c.splitEquiv y).1 = c.proj y := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_apply_snd (c : ComplementedEmbedding R X Y) (y : Y) :
    ((c.splitEquiv y).2 : Y) = y - c.embed (c.proj y) := rfl

omit [IsTopologicalAddGroup X] in
@[simp] theorem splitEquiv_symm_apply (c : ComplementedEmbedding R X Y)
    (p : X × LinearMap.ker (c.proj : Y →ₗ[R] X)) : c.splitEquiv.symm p = c.embed p.1 + p.2 := rfl

end ComplementedEmbedding

end Ring

end BanachCK

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BrownMonotoneExtension
section _Consolidated_002

/-!
# Extending homeomorphisms by the identity

A homeomorphism of an open subspace extends over its ambient space if it fixes
the complement of a closed set contained in the subspace. This is the support
control used for radial engulfing in an increasing union of open cells.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} [TopologicalSpace X] {U K : Set X}

/-- The underlying permutation extending a subspace homeomorphism by the identity. -/
def extendEquiv (e : U ≃ₜ U) : X ≃ X := by
  classical
  exact e.toEquiv.subtypeCongr (Equiv.refl {x : X // x ∉ U})

/-- On the open subspace, the extended permutation is the given homeomorphism. -/
@[simp] theorem extendEquiv_apply_mem (e : U ≃ₜ U) (x : U) :
    extendEquiv e x = (e x : X) := by
  classical
  exact Equiv.Perm.subtypeCongr.left_apply_subtype _ _ x

/-- Outside the subspace, the extended permutation is the identity. -/
theorem extendEquiv_apply_notMem (e : U ≃ₜ U) {x : X} (hx : x ∉ U) :
    extendEquiv e x = x := by
  classical
  exact Equiv.Perm.subtypeCongr.right_apply _ _ hx

/-- Extending a homeomorphism that fixes the complement of `K` still fixes that complement. -/
theorem extendEquiv_eq_of_notMem (e : U ≃ₜ U)
    (hfix : ∀ x : U, (x : X) ∉ K → e x = x) {x : X} (hx : x ∉ K) :
    extendEquiv e x = x := by
  by_cases hxU : x ∈ U
  · simpa only [extendEquiv_apply_mem, hfix ⟨x, hxU⟩ hx] using
      extendEquiv_apply_mem e ⟨x, hxU⟩
  · exact extendEquiv_apply_notMem e hxU

/-- Support inside a closed subset of an open subspace makes extension continuous. -/
theorem continuous_extendEquiv (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) :
    Continuous (extendEquiv e) := by
  apply continuous_iff_continuousAt.2
  intro x
  by_cases hx : x ∈ U
  · have hc : ContinuousOn (extendEquiv e) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      change Continuous (fun x : U ↦ extendEquiv e x)
      simp_rw [extendEquiv_apply_mem]
      exact continuous_subtypeVal.comp e.continuous
    exact (hc x hx).continuousAt (hU.mem_nhds hx)
  · have hxK : x ∉ K := fun h ↦ hx (hKU h)
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [hK.isOpen_compl.mem_nhds hxK] with y hy
    exact extendEquiv_eq_of_notMem e hfix hy

/-- A homeomorphism with closed support in an open subspace extends by the identity. -/
def extendHomeomorph (hU : IsOpen U) (hK : IsClosed K) (hKU : K ⊆ U)
    (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x) : X ≃ₜ X where
  toEquiv := extendEquiv e
  continuous_toFun := continuous_extendEquiv hU hK hKU e hfix
  continuous_invFun := continuous_extendEquiv hU hK hKU e.symm fun x hx ↦ by
    exact e.injective (by simpa only [Homeomorph.apply_symm_apply] using (hfix x hx).symm)

/-- The extension agrees with the original map on the subspace. -/
@[simp] theorem extendHomeomorph_apply_mem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    (x : U) : extendHomeomorph hU hK hKU e hfix x = (e x : X) :=
  extendEquiv_apply_mem e x

/-- The extension fixes every point outside the prescribed support. -/
theorem extendHomeomorph_eq_of_notMem (hU : IsOpen U) (hK : IsClosed K)
    (hKU : K ⊆ U) (e : U ≃ₜ U) (hfix : ∀ x : U, (x : X) ∉ K → e x = x)
    {x : X} (hx : x ∉ K) : extendHomeomorph hU hK hKU e hfix x = x :=
  extendEquiv_eq_of_notMem e hfix hx

end TopologyByExample.BrownMonotone

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ClosedImageNormality
section _Consolidated_003

/-!
# Normality of closed images and restrictions of compact maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closed continuous surjection from a normal space has normal codomain. -/
theorem normalSpace_of_closed_continuous_surjective [NormalSpace X]
    {f : X → Y} (hc : Continuous f) (hf : IsClosedMap f) (hs : Function.Surjective f) :
    NormalSpace Y := by
  refine ⟨fun S T hS hT hd ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hSU, hTV, hUV⟩ :=
    normal_separation (hS.preimage hc) (hT.preimage hc) (hd.preimage f)
  refine ⟨kernImage f U, kernImage f V, (isClosedMap_iff_kernImage.mp hf) hU,
    (isClosedMap_iff_kernImage.mp hf) hV, ?_, ?_, ?_⟩
  · intro y hy x hxy
    exact hSU (by simpa only [mem_preimage, hxy] using hy)
  · intro y hy x hxy
    exact hTV (by simpa only [mem_preimage, hxy] using hy)
  · apply disjoint_left.mpr
    intro y hyU hyV
    obtain ⟨x, rfl⟩ := hs y
    exact Set.disjoint_left.mp hUV (hyU rfl) (hyV rfl)

/-- Restricting a closed map to the inverse image of any target subspace stays closed. -/
theorem isClosedMap_restrictPreimage {f : X → Y} (hf : IsClosedMap f) (S : Set Y) :
    IsClosedMap (S.restrictPreimage f) := by
  intro C hC
  obtain ⟨D, hD, rfl⟩ := IsInducing.subtypeVal.isClosed_iff.mp hC
  have he : S.restrictPreimage f '' (Subtype.val ⁻¹' D) = Subtype.val ⁻¹' (f '' D) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, hx, rfl⟩
    · rintro ⟨x, hx, hxy⟩
      exact ⟨⟨x, by simpa only [mem_preimage, hxy] using y.property⟩, hx, Subtype.ext hxy⟩
  rw [he]
  exact (hf D hD).preimage continuous_subtypeVal

/-- Restricting a continuous compact-domain map to a target subspace is proper. -/
theorem isProperMap_restrictPreimage_of_compact [CompactSpace X] [T2Space Y]
    {f : X → Y} (hf : Continuous f) (S : Set Y) : IsProperMap (S.restrictPreimage f) := by
  apply isProperMap_iff_isClosedMap_and_compact_fibers.mpr
  refine ⟨hf.restrictPreimage, isClosedMap_restrictPreimage hf.isClosedMap S, ?_⟩
  intro y
  have hK : IsCompact (f ⁻¹' {y.val}) := (isClosed_singleton.preimage hf).isCompact
  have hs : f ⁻¹' {y.val} ⊆ range (Subtype.val : ↥(f ⁻¹' S) → X) := by
    intro x hx
    exact ⟨⟨x, by simpa only [mem_preimage, (show f x = y.val from hx)] using y.property⟩, rfl⟩
  convert IsInducing.subtypeVal.isCompact_preimage' hK hs using 1
  ext x
  simp only [mem_preimage, mem_singleton_iff, Subtype.ext_iff]
  rfl

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactAbelian.Independent
section _Consolidated_004

/-!
# Uncountable independent families in uncountable abelian groups

An uncountable abelian group `Γ` contains an uncountable family which is independent in one of
two senses:

* `IntIndependent`: no nontrivial relation `∏ x_b ^ n_b = 1` with integer exponents holds; or
* `ModIndependent p`, for a prime `p`: every member has order dividing `p`, and in every relation
  `∏ x_b ^ n_b = 1` all exponents are divisible by `p`.

The proof is elementary. Write `T_n` for the elements killed by `n`. If some `T_n` with `n ≠ 0`
is uncountable, then some `T_p` with `p` prime is uncountable (an element of `T_(ab)` is sent by
`b`-th powers into `T_a`, and the fibres are cosets of `T_b`); `T_p` is a vector space over
`ZMod p`, and a basis of it is uncountable. Otherwise every `T_n` is countable, and a maximal
integer-independent subset `S` must be uncountable: every element has a nonzero multiple in the
span of `S`, so if `S` were countable the group would be a countable union of fibres of the maps
`x ↦ n • x` over a countable set, each fibre being a coset of a countable `T_n`.

The main result is `exists_uncountable_independent`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Submodule

universe u

/-- A family in a commutative group is independent over `ℤ`: in every relation
`∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, vanish. -/
def IntIndependent {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, n b = 0

/-- A family in a commutative group is independent modulo `p`: every member has order dividing
`p`, and in every relation `∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, are
divisible by `p`. -/
def ModIndependent (p : ℕ) {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  (∀ b, x b ^ p = 1) ∧
    ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, (p : ℤ) ∣ n b

/-- Independence over `ℤ` passes to subfamilies. -/
theorem IntIndependent.comp_injective {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : IntIndependent x) {e : C → B} (he : Function.Injective e) : IntIndependent (x ∘ e) := by
  classical
  intro s n hprod c hc
  have key := hx (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

/-- Independence modulo `p` passes to subfamilies. -/
theorem ModIndependent.comp_injective {p : ℕ} {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : ModIndependent p x) {e : C → B} (he : Function.Injective e) :
    ModIndependent p (x ∘ e) := by
  classical
  refine ⟨fun c => hx.1 (e c), fun s n hprod c hc => ?_⟩
  have key := hx.2 (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

section Additive

variable {M : Type u} [AddCommGroup M]

/-- If the elements killed by `b` form a countable set, every fibre of `x ↦ b • x` is
countable. -/
theorem countable_zsmul_fibre {b : ℤ} (hb : {x : M | b • x = 0}.Countable) (y : M) :
    {x : M | b • x = y}.Countable := by
  rcases eq_empty_or_nonempty {x : M | b • x = y} with h | ⟨x₀, hx₀⟩
  · simp only [h, countable_empty]
  · refine (hb.image (x₀ + ·)).mono ?_
    intro x hx
    refine ⟨x - x₀, ?_, add_sub_cancel x₀ x⟩
    simp only [mem_ofPred_eq] at hx hx₀ ⊢
    rw [smul_sub, hx, hx₀, sub_self]

/-- If the `a`-torsion and the `b`-torsion are countable, so is the `a * b`-torsion. -/
theorem countable_torsion_mul {a b : ℤ} (ha : {x : M | a • x = 0}.Countable)
    (hb : {x : M | b • x = 0}.Countable) : {x : M | (a * b) • x = 0}.Countable := by
  have hsub : {x : M | (a * b) • x = 0} ⊆ ⋃ y ∈ {x : M | a • x = 0}, {x | b • x = y} := by
    intro x hx
    simp only [mem_iUnion, mem_ofPred_eq] at hx ⊢
    exact ⟨b • x, by rwa [smul_smul], rfl⟩
  exact (ha.biUnion fun y _ => countable_zsmul_fibre hb y).mono hsub

/-- If the `p`-torsion is countable for every prime `p`, the `n`-torsion is countable for every
`n ≠ 0`. -/
theorem countable_torsion_of_prime (hp : ∀ p : ℕ, p.Prime → {x : M | (p : ℤ) • x = 0}.Countable)
    (n : ℕ) (hn : n ≠ 0) : {x : M | (n : ℤ) • x = 0}.Countable := by
  induction n using induction_on_primes with
  | zero => exact absurd rfl hn
  | one => simp only [Nat.cast_one, one_smul, ofPred_eq_eq_singleton, countable_singleton]
  | prime_mul p a hp' ih =>
    push_cast
    exact countable_torsion_mul (hp p hp') (ih (right_ne_zero_of_mul hn))

/-- If every torsion subgroup `T_a`, `a ≠ 0`, is countable but the group is uncountable, then
the group has an uncountable integer-independent subset. -/
theorem exists_uncountable_linearIndepOn (hM : ¬ Countable M)
    (ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable) :
    ∃ s : Set M, ¬ s.Countable ∧ LinearIndepOn ℤ id s := by
  obtain ⟨s, hs, hmax⟩ := exists_maximal_linearIndepOn ℤ (id : M → M)
  refine ⟨s, fun hsc => hM ?_, hs⟩
  have hspan : (span ℤ s : Set M).Countable := by
    have : Countable s := hsc.to_subtype
    have h := Finsupp.range_linearCombination ℤ (v := (Subtype.val : s → M))
    rw [Subtype.range_coe] at h
    rw [← h, LinearMap.coe_range]
    exact countable_range _
  rw [← Set.countable_univ_iff]
  refine ((Set.to_countable {a : ℤ | a ≠ 0}).biUnion fun a ha =>
    hspan.biUnion fun y _ => countable_zsmul_fibre (ht a ha) y).mono ?_
  intro x _
  simp only [mem_iUnion, mem_ofPred_eq, SetLike.mem_coe]
  by_cases hx : x ∈ s
  · exact ⟨1, one_ne_zero, x, subset_span hx, one_smul _ _⟩
  · obtain ⟨a, ha, hax⟩ := hmax x hx
    rw [image_id] at hax
    exact ⟨a, ha, a • x, hax, rfl⟩

/-- If the `p`-torsion of `M` is uncountable for a prime `p`, then it has an uncountable family
of elements killed by `p` whose integer relations all have coefficients divisible by `p`. -/
theorem exists_uncountable_modIndependent {p : ℕ} (hp : p.Prime)
    (hT : ¬ {x : M | (p : ℤ) • x = 0}.Countable) :
    ∃ (ι : Type u) (v : ι → M), Uncountable ι ∧ (∀ i, (p : ℤ) • v i = 0) ∧
      ∀ (s : Finset ι) (n : ι → ℤ), ∑ i ∈ s, n i • v i = 0 → ∀ i ∈ s, (p : ℤ) ∣ n i := by
  have : Fact p.Prime := ⟨hp⟩
  let V := AddSubgroup.torsionBy M (p : ℤ)
  let _ : Module (ZMod p) V := AddSubgroup.torsionBy.zmodModule
  let b := Module.Basis.ofVectorSpace (ZMod p) V
  refine ⟨_, fun i => ((b i : V) : M), ?_,
    fun i => (Submodule.mem_torsionBy_iff _ _).mp (b i).property, ?_⟩
  · rw [← not_countable_iff]
    intro hι
    apply hT
    have : Countable V := b.repr.toEquiv.countable_iff.mpr inferInstance
    refine (countable_range (Subtype.val : V → M)).mono ?_
    intro x hx
    exact ⟨⟨x, hx⟩, rfl⟩
  · intro s n hsum i hi
    have hV : ∑ j ∈ s, ((n j : ZMod p) • b j) = 0 := by
      simp_rw [Int.cast_smul_eq_zsmul]
      apply Subtype.ext
      rw [AddSubmonoidClass.coe_finsetSum]
      simpa only [AddSubgroupClass.coe_zsmul, ZeroMemClass.coe_zero] using hsum
    have hli := b.linearIndependent
    rw [linearIndependent_iff'] at hli
    have := hli s (fun j => (n j : ZMod p)) hV i hi
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp this

end Additive

/-- An uncountable commutative group contains an uncountable family which is either independent
over `ℤ`, or, for some prime `p`, independent modulo `p`. -/
theorem exists_uncountable_independent {Γ : Type u} [CommGroup Γ] (hΓ : ¬ Countable Γ) :
    ∃ (B : Type u) (x : B → Γ), Uncountable B ∧
      (IntIndependent x ∨ ∃ p : ℕ, p.Prime ∧ ModIndependent p x) := by
  let M := Additive Γ
  have hM : ¬ Countable M := hΓ
  by_cases ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable
  · obtain ⟨s, hs, hind⟩ := exists_uncountable_linearIndepOn hM ht
    refine ⟨s, fun b => Additive.toMul (b : M), ?_, Or.inl ?_⟩
    · rwa [← not_countable_iff, Set.countable_coe_iff]
    · intro t n hprod b hb
      apply linearIndependent_iff'.mp hind t n _ b hb
      have := congrArg Additive.ofMul hprod
      simpa only [id_eq, ofMul_prod, ofMul_zpow, ofMul_toMul, ofMul_one] using this
  · push Not at ht
    obtain ⟨a, ha, hau⟩ := ht
    have hn : {x : M | (a.natAbs : ℤ) • x = 0} = {x : M | a • x = 0} := by
      ext x
      rcases Int.natAbs_eq a with h | h <;> simp only [mem_ofPred_eq] <;>
        conv_rhs => rw [h]
      simp only [Nat.cast_natAbs, Int.cast_abs, Int.cast_eq, abs_zsmul_eq_zero, neg_smul,
          neg_eq_zero]
    have hp : ∃ p : ℕ, p.Prime ∧ ¬ {x : M | (p : ℤ) • x = 0}.Countable := by
      by_contra! hp
      exact hau (hn ▸ countable_torsion_of_prime hp _ (Int.natAbs_ne_zero.mpr ha))
    obtain ⟨p, hp, hpu⟩ := hp
    obtain ⟨ι, v, hι, hv, hind⟩ := exists_uncountable_modIndependent hp hpu
    refine ⟨ι, fun i => Additive.toMul (v i), hι, Or.inr ⟨p, hp, fun i => ?_, ?_⟩⟩
    · have := hv i
      apply_fun Additive.ofMul
      simpa only [ofMul_pow, ofMul_toMul, ofMul_one, natCast_zsmul] using this
    · intro t n hprod i hi
      apply hind t n _ i hi
      have := congrArg Additive.ofMul hprod
      simpa only [ofMul_prod, ofMul_zpow, ofMul_toMul, ofMul_one] using this

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedOrder
section _Consolidated_005

/-!
# Extremally disconnected linearly ordered spaces are discrete

We prove that every extremally disconnected linearly ordered topological space (LOTS) is discrete.

The proof shows that no point `x` can lie in the closure of `Iio x` (and, by order duality, of
`Ioi x`): otherwise `Iio x` has no greatest element, Zorn's lemma yields a well-ordered cofinal
subset `M ⊆ Iio x` without a greatest element, and a `Fin 4` coloring of `M` by well-founded
recursion produces two disjoint open subsets `A, B ⊆ Iio x` both cofinal in `Iio x`. Then
`x ∈ closure A ∩ closure B`, contradicting extremal disconnectedness.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private structure WellOrderedChain {X : Type*} [LinearOrder X] (x : X) where
  carrier : Set X
  sub_Iio : carrier ⊆ Iio x
  wf : Set.IsWF carrier

private instance {X : Type*} [LinearOrder X] {x : X} : Preorder (WellOrderedChain x) where
  le S T := S.carrier ⊆ T.carrier ∧ ∀ s ∈ S.carrier, ∀ t ∈ T.carrier, t ∉ S.carrier → s < t
  le_refl S := ⟨Subset.rfl, fun _ _ _ ht hnt ↦ (hnt ht).elim⟩
  le_trans S T U hST hTU := by
    refine ⟨hST.1.trans hTU.1, fun s hs u hu hnu ↦ ?_⟩
    by_cases huT : u ∈ T.carrier
    · exact hST.2 s hs u huT hnu
    · exact hTU.2 s (hST.1 hs) u hu huT

private theorem exists_cofinal_isWF {X : Type*} [LinearOrder X] (x : X) :
    ∃ M : Set X, M ⊆ Iio x ∧ Set.IsWF M ∧ ∀ y < x, ∃ m ∈ M, y ≤ m := by
  have hzorn : ∃ M : WellOrderedChain x, ∀ T : WellOrderedChain x, M ≤ T → T ≤ M := by
    apply zorn_le (α := WellOrderedChain x)
    intro c hc
    let U : Set X := ⋃ S ∈ c, S.carrier
    have hU_sub : U ⊆ Iio x := by
      rintro y hy
      rcases mem_iUnion₂.mp hy with ⟨S, _, hyS⟩
      exact S.sub_Iio hyS
    have hU_wf : Set.IsWF U := by
      rw [Set.isWF_iff_no_descending_seq]
      intro f hfa hf
      rcases mem_iUnion₂.mp (hf 0) with ⟨S, hSc, h0S⟩
      have hfS : ∀ n, f n ∈ S.carrier := by
        intro n
        rcases mem_iUnion₂.mp (hf n) with ⟨T, hTc, hnT⟩
        rcases hc.total hSc hTc with hST | hTS
        · by_contra hnS
          have hlt : f 0 < f n := hST.2 (f 0) h0S (f n) hnT hnS
          have hle : f n ≤ f 0 := hfa.antitone (Nat.zero_le n)
          exact not_lt_of_ge hle hlt
        · exact hTS.1 hnT
      exact (Set.isWF_iff_no_descending_seq.mp S.wf) f hfa hfS
    refine ⟨⟨U, hU_sub, hU_wf⟩, fun S hSc ↦ ?_⟩
    refine ⟨subset_biUnion_of_mem hSc, fun s hs u hu hnu ↦ ?_⟩
    rcases mem_iUnion₂.mp hu with ⟨T, hTc, huT⟩
    rcases hc.total hSc hTc with hST | hTS
    · exact hST.2 s hs u huT hnu
    · exact (hnu (hTS.1 huT)).elim
  rcases hzorn with ⟨M, hMmax⟩
  refine ⟨M.carrier, M.sub_Iio, M.wf, fun y hy ↦ ?_⟩
  by_contra h
  push Not at h
  let M' : WellOrderedChain x := {
    carrier := insert y M.carrier
    sub_Iio := insert_subset hy M.sub_Iio
    wf := M.wf.insert y
  }
  have hMM' : M ≤ M' := by
    refine ⟨subset_insert y M.carrier, fun s hs t ht hnt ↦ ?_⟩
    rcases mem_insert_iff.mp ht with rfl | htM
    · exact h s hs
    · exact (hnt htM).elim
  have hM'M := hMmax M' hMM'
  have hyM : y ∈ M.carrier := hM'M.1 (mem_insert y M.carrier)
  exact lt_irrefl y (h y hyM)

private theorem not_mem_closure_Iio {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [ExtremallyDisconnected X] (x : X) :
    x ∉ closure (Iio x) := by
  classical
  intro hx
  have hIio_ne : (Iio x).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    rw [h, closure_empty] at hx
    exact hx
  have hno_max : ∀ y < x, ∃ z < x, y < z := by
    intro y hy
    by_contra h
    push Not at h
    have hopen : IsOpen (Ioi y) := isOpen_Ioi
    have hxU : x ∈ Ioi y := hy
    obtain ⟨z, hzU, hzI⟩ := mem_closure_iff.mp hx (Ioi y) hopen hxU
    exact not_lt_of_ge (h z hzI) hzU
  obtain ⟨M, hMsub, hMwf, hMcof⟩ := exists_cofinal_isWF x
  have hM_no_max : ∀ m ∈ M, ∃ n ∈ M, m < n := by
    intro m hm
    obtain ⟨z, hzx, hmz⟩ := hno_max m (hMsub hm)
    obtain ⟨n, hnM, hzn⟩ := hMcof z hzx
    exact ⟨n, hnM, lt_of_lt_of_le hmz hzn⟩
  have hwf : WellFounded ((· < ·) : M → M → Prop) := hMwf
  let succ : M → M := fun m ↦
    hwf.min {n : M | m < n} (by
      obtain ⟨n, hnM, hmn⟩ := hM_no_max m.val m.property
      exact ⟨⟨n, hnM⟩, hmn⟩)
  have hlt_succ : ∀ m : M, m < succ m := fun m ↦
    hwf.min_mem {n : M | m < n} _
  have hsucc_le : ∀ {m n : M}, m < n → succ m ≤ n := fun {m n} hmn ↦
    le_of_not_gt (hwf.not_lt_min {k : M | m < k} hmn)
  have hsucc_inj : Function.Injective succ := by
    intro a b hab
    rcases lt_trichotomy a b with h | rfl | h
    · have h1 : succ a ≤ b := hsucc_le h
      have h2 : b < succ b := hlt_succ b
      rw [← hab] at h2
      exact (not_lt_of_ge h1 h2).elim
    · rfl
    · have h1 : succ b ≤ a := hsucc_le h
      have h2 : a < succ a := hlt_succ a
      rw [hab] at h2
      exact (not_lt_of_ge h1 h2).elim
  let color : M → Fin 4 := hwf.fix fun m ih ↦
    if h : ∃ p : M, succ p = m then
      ih h.choose (lt_of_lt_of_eq (hlt_succ h.choose) h.choose_spec) + 1
    else 0
  have hcolor_succ : ∀ p : M, color (succ p) = color p + 1 := by
    intro p
    change hwf.fix _ (succ p) = _
    rw [WellFounded.fix_eq]
    have hex : ∃ q : M, succ q = succ p := ⟨p, rfl⟩
    simp only [hex, ↓reduceDIte]
    have hq : hex.choose = p := hsucc_inj hex.choose_spec
    rw [hq]
  let A : Set X := ⋃ (m : M) (_ : color m = 0), Ioo (m : X) (succ (succ m) : X)
  let B : Set X := ⋃ (m : M) (_ : color m = 2), Ioo (m : X) (succ (succ m) : X)
  have hA_open : IsOpen A := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hB_open : IsOpen B := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hstep : ∀ {a b : M}, a < b → color a ≠ color b →
      (color a = 0 ∨ color a = 2) → (color b = 0 ∨ color b = 2) →
      succ (succ a) ≤ b := by
    intro a b hab _ ha hb
    have h1 : succ a ≤ b := hsucc_le hab
    rcases eq_or_lt_of_le h1 with h1eq | h1lt
    · exfalso
      rw [← h1eq, hcolor_succ] at hb
      rcases ha with ha | ha <;> rw [ha] at hb <;> revert hb <;> decide
    · exact hsucc_le h1lt
  have hAB_disj : Disjoint A B := by
    rw [Set.disjoint_left]
    intro z hzA hzB
    rcases mem_iUnion₂.mp hzA with ⟨a, ha0, hza1, hza2⟩
    rcases mem_iUnion₂.mp hzB with ⟨b, hb2, hzb1, hzb2⟩
    rcases lt_trichotomy a b with hab | rfl | hba
    · have hle : (succ (succ a) : X) ≤ b :=
        hstep hab (by rw [ha0, hb2]; decide) (Or.inl ha0) (Or.inr hb2)
      exact not_lt_of_ge (hle.trans hzb1.le) hza2
    · rw [ha0] at hb2; revert hb2; decide
    · have hle : (succ (succ b) : X) ≤ a :=
        hstep hba (by rw [ha0, hb2]; decide) (Or.inr hb2) (Or.inl ha0)
      exact not_lt_of_ge (hle.trans hza1.le) hzb2
  have hA_cof : ∀ y < x, ∃ a ∈ A, y < a := by
    intro y hy
    obtain ⟨z, hzx, hyz⟩ := hno_max y hy
    obtain ⟨m, hmM, hzm⟩ := hMcof z hzx
    let m0 : M := ⟨m, hmM⟩
    have h4 : ∃ k : M, m0 ≤ k ∧ color k = 0 := by
      have hc0 := hcolor_succ m0
      have hc1 := hcolor_succ (succ m0)
      have hc2 := hcolor_succ (succ (succ m0))
      have hle1 : m0 ≤ succ m0 := (hlt_succ m0).le
      have hle2 : m0 ≤ succ (succ m0) := hle1.trans (hlt_succ _).le
      have hle3 : m0 ≤ succ (succ (succ m0)) := hle2.trans (hlt_succ _).le
      match hc : color m0 with
      | 0 => exact ⟨m0, le_rfl, hc⟩
      | 1 => exact ⟨succ (succ (succ m0)), hle3, by rw [hc2, hc1, hc0, hc]; decide⟩
      | 2 => exact ⟨succ (succ m0), hle2, by rw [hc1, hc0, hc]; decide⟩
      | 3 => exact ⟨succ m0, hle1, by rw [hc0, hc]; decide⟩
    obtain ⟨k, hmk, hk0⟩ := h4
    refine ⟨(succ k : X), mem_iUnion₂.mpr ⟨k, hk0, hlt_succ k, hlt_succ (succ k)⟩, ?_⟩
    exact lt_of_lt_of_le hyz (hzm.trans (hmk.trans (hlt_succ k).le))
  have hB_cof : ∀ y < x, ∃ b ∈ B, y < b := by
    intro y hy
    obtain ⟨z, hzx, hyz⟩ := hno_max y hy
    obtain ⟨m, hmM, hzm⟩ := hMcof z hzx
    let m0 : M := ⟨m, hmM⟩
    have h4 : ∃ k : M, m0 ≤ k ∧ color k = 2 := by
      have hc0 := hcolor_succ m0
      have hc1 := hcolor_succ (succ m0)
      have hc2 := hcolor_succ (succ (succ m0))
      have hle1 : m0 ≤ succ m0 := (hlt_succ m0).le
      have hle2 : m0 ≤ succ (succ m0) := hle1.trans (hlt_succ _).le
      have hle3 : m0 ≤ succ (succ (succ m0)) := hle2.trans (hlt_succ _).le
      match hc : color m0 with
      | 0 => exact ⟨succ (succ m0), hle2, by rw [hc1, hc0, hc]; decide⟩
      | 1 => exact ⟨succ m0, hle1, by rw [hc0, hc]; decide⟩
      | 2 => exact ⟨m0, le_rfl, hc⟩
      | 3 => exact ⟨succ (succ (succ m0)), hle3, by rw [hc2, hc1, hc0, hc]; decide⟩
    obtain ⟨k, hmk, hk2⟩ := h4
    refine ⟨(succ k : X), mem_iUnion₂.mpr ⟨k, hk2, hlt_succ k, hlt_succ (succ k)⟩, ?_⟩
    exact lt_of_lt_of_le hyz (hzm.trans (hmk.trans (hlt_succ k).le))
  have hA_sub : A ⊆ Iio x := by
    intro z hz
    rcases mem_iUnion₂.mp hz with ⟨a, _, _, hza2⟩
    exact lt_trans hza2 (hMsub (succ (succ a)).property)
  have hB_sub : B ⊆ Iio x := by
    intro z hz
    rcases mem_iUnion₂.mp hz with ⟨b, _, _, hzb2⟩
    exact lt_trans hzb2 (hMsub (succ (succ b)).property)
  have hxA : x ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hIio_ne
    obtain ⟨a, haA, hla⟩ := hA_cof l hlx
    exact ⟨a, hIoc ⟨hla, (hA_sub haA).le⟩, haA⟩
  have hxB : x ∈ closure B := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hIio_ne
    obtain ⟨b, hbB, hlb⟩ := hB_cof l hlx
    exact ⟨b, hIoc ⟨hlb, (hB_sub hbB).le⟩, hbB⟩
  have hclA_open : IsOpen (closure A) := ExtremallyDisconnected.open_closure A hA_open
  have hdisj1 : Disjoint (closure A) B := hAB_disj.closure_left hB_open
  have hdisj2 : Disjoint (closure A) (closure B) := hdisj1.closure_right hclA_open
  exact Set.disjoint_left.mp hdisj2 hxA hxB

/-- Every extremally disconnected linearly ordered topological space is discrete. -/
theorem discreteTopology_of_extremallyDisconnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ExtremallyDisconnected X] : DiscreteTopology X := by
  have : ExtremallyDisconnected Xᵒᵈ :=
    ⟨fun U hU ↦ ExtremallyDisconnected.open_closure (X := X) U hU⟩
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hIio_cl : IsClosed (Iio x) := by
    rw [← closure_eq_iff_isClosed]
    apply Subset.antisymm _ subset_closure
    intro y hy
    have hle : y ≤ x := isClosed_Iic.closure_subset (closure_mono Iio_subset_Iic_self hy)
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact (not_mem_closure_Iio y hy).elim
    · exact hlt
  have hIoi_cl : IsClosed (Ioi x) := by
    have h : (OrderDual.toDual x) ∉ closure (Iio (OrderDual.toDual x)) :=
      not_mem_closure_Iio (X := Xᵒᵈ) (OrderDual.toDual x)
    rw [← closure_eq_iff_isClosed]
    apply Subset.antisymm _ subset_closure
    intro y hy
    have hge : x ≤ y := isClosed_Ici.closure_subset (closure_mono Ioi_subset_Ici_self hy)
    rcases eq_or_lt_of_le hge with rfl | hlt
    · exact (h hy).elim
    · exact hlt
  have heq : ({x} : Set X) = (Iio x)ᶜ ∩ (Ioi x)ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, mem_Iio, mem_Ioi, not_lt]
    exact ⟨fun h ↦ h ▸ ⟨le_rfl, le_rfl⟩, fun ⟨h1, h2⟩ ↦ le_antisymm h2 h1⟩
  rw [heq]
  exact hIio_cl.isOpen_compl.inter hIoi_cl.isOpen_compl

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.GreedyAverage
section _Consolidated_006

/-!
# Running averages of greedy zero-one sequences

Let `s n` be real targets converging to `t ∈ [0, 1]`, and let `S : ℕ → ℝ` be an accumulator
which, from some index `N` on, grows by one when `S n ≤ s n * n` and is otherwise unchanged.
For positive `n` the condition says that the running average `S n / n` is at most the target
`s n`; so when `S n` counts the ones among the first `n` terms of a zero-one sequence, the
sequence is built greedily from `N` on, after an arbitrary finite prefix. The running average
`S n / n` then converges to `t`, whatever the value of `S N`.

## Main results

* `TopologyByExample.GreedyAverage.exists_le_mul_add`: for every `c > t`, eventually
  `S n ≤ c * n + C` for some constant `C`.
* `TopologyByExample.GreedyAverage.exists_mul_sub_le`: for every `c < t`, eventually
  `c * n - C ≤ S n` for some constant `C`.
* `TopologyByExample.GreedyAverage.tendsto_div`: the running average `S n / n` converges to `t`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Filter Topology
namespace TopologyByExample.GreedyAverage

variable {s S : ℕ → ℝ} {t : ℝ} {N : ℕ}

/-- Let `s n → t` with `0 ≤ t`, and let `S` grow by one from `N` on exactly when
`S n ≤ s n * n`, and otherwise stay unchanged. Then for every `c > t` there is a constant `C`
with `S n ≤ c * n + C` for all large `n`. -/
theorem exists_le_mul_add (hs : Tendsto s atTop (𝓝 t)) (ht0 : 0 ≤ t)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) {c : ℝ} (hc : t < c) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, S n ≤ c * n + C := by
  obtain ⟨K₀, hK₀⟩ := eventually_atTop.mp (hs.eventually (eventually_lt_nhds hc))
  set K := max N K₀
  refine ⟨max 1 (S K - c * K), eventually_atTop.mpr ⟨K, fun n hn ↦ ?_⟩⟩
  have hC := le_max_left (1 : ℝ) (S K - c * K)
  induction n, hn using Nat.le_induction with
  | base => linarith [le_max_right (1 : ℝ) (S K - c * K)]
  | succ n hn ih =>
    have hsn := hK₀ n ((le_max_right _ _).trans hn)
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have he : c * ((n : ℝ) + 1) = c * n + c := by ring
    rw [hS n ((le_max_left _ _).trans hn)]
    push_cast
    split_ifs with h
    · have : s n * n ≤ c * n := mul_le_mul_of_nonneg_right hsn.le hn0
      linarith
    · linarith

/-- Let `s n → t` with `t ≤ 1`, and let `S` grow by one from `N` on exactly when
`S n ≤ s n * n`, and otherwise stay unchanged. Then for every `c < t` there is a constant `C`
with `c * n - C ≤ S n` for all large `n`. -/
theorem exists_mul_sub_le (hs : Tendsto s atTop (𝓝 t)) (ht1 : t ≤ 1)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) {c : ℝ} (hc : c < t) :
    ∃ C : ℝ, ∀ᶠ n : ℕ in atTop, c * n - C ≤ S n := by
  obtain ⟨K₀, hK₀⟩ := eventually_atTop.mp (hs.eventually (eventually_gt_nhds hc))
  set K := max N K₀
  refine ⟨max 1 (c * K - S K), eventually_atTop.mpr ⟨K, fun n hn ↦ ?_⟩⟩
  have hC := le_max_left (1 : ℝ) (c * K - S K)
  induction n, hn using Nat.le_induction with
  | base => linarith [le_max_right (1 : ℝ) (c * K - S K)]
  | succ n hn ih =>
    have hsn := hK₀ n ((le_max_right _ _).trans hn)
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have he : c * ((n : ℝ) + 1) = c * n + c := by ring
    rw [hS n ((le_max_left _ _).trans hn)]
    push_cast
    split_ifs with h
    · linarith
    · have : c * n ≤ s n * n := mul_le_mul_of_nonneg_right hsn.le hn0
      linarith

/-- **Running averages of greedy zero-one sequences.** Let `s n → t` with `0 ≤ t ≤ 1`, and let
`S : ℕ → ℝ` grow by one from `N` on exactly when `S n ≤ s n * n` (for positive `n`: when the
running average `S n / n` is at most the target `s n`), and otherwise stay unchanged. Then the
running average `S n / n` converges to `t`. -/
theorem tendsto_div (hs : Tendsto s atTop (𝓝 t)) (ht0 : 0 ≤ t) (ht1 : t ≤ 1)
    (hS : ∀ n ≥ N, S (n + 1) = if S n ≤ s n * n then S n + 1 else S n) :
    Tendsto (fun n : ℕ ↦ S n / n) atTop (𝓝 t) := by
  refine tendsto_order.mpr ⟨fun a ha ↦ ?_, fun b hb ↦ ?_⟩
  · obtain ⟨C, hC⟩ := exists_mul_sub_le hs ht1 hS (show (a + t) / 2 < t by linarith)
    have hsmall := (tendsto_const_div_atTop_nhds_zero_nat C).eventually
      (eventually_lt_nhds (show (0 : ℝ) < (a + t) / 2 - a by linarith))
    filter_upwards [hC, hsmall, eventually_gt_atTop 0] with n hn hCn hpos
    have hn' : (0 : ℝ) < n := by exact_mod_cast hpos
    rw [div_lt_iff₀ hn'] at hCn
    rw [lt_div_iff₀ hn']
    have := sub_mul ((a + t) / 2) a (n : ℝ)
    linarith
  · obtain ⟨C, hC⟩ := exists_le_mul_add hs ht0 hS (show t < (t + b) / 2 by linarith)
    have hsmall := (tendsto_const_div_atTop_nhds_zero_nat C).eventually
      (eventually_lt_nhds (show (0 : ℝ) < b - (t + b) / 2 by linarith))
    filter_upwards [hC, hsmall, eventually_gt_atTop 0] with n hn hCn hpos
    have hn' : (0 : ℝ) < n := by exact_mod_cast hpos
    rw [div_lt_iff₀ hn'] at hCn
    rw [div_lt_iff₀ hn']
    have := sub_mul b ((t + b) / 2) (n : ℝ)
    linarith

end TopologyByExample.GreedyAverage

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.KappaDowker.Defs
section _Consolidated_007

/-!
# κ-Dowker families

A family `D` of subsets of a topological space indexed by a preorder `ι` is a *κ-Dowker family*
(for `ι` of order type `κ`) if it is decreasing, consists of closed sets, has empty intersection,
and cannot be expanded to open sets with empty intersection: whenever `D i ⊆ U i` with every
`U i` open, the sets `U i` have a common point. A normal space carrying such a family indexed by
the initial ordinal of `κ` is a *κ-Dowker space*; for `κ = ℵ₀` these are exactly the Dowker
spaces (normal spaces that are not countably paracompact).

## Main definitions

* `TopologyByExample.KappaDowker.IsKappaDowkerFamily`: the defining property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.KappaDowker

/-- A decreasing family of closed sets with empty intersection whose every open expansion has
nonempty intersection. -/
def IsKappaDowkerFamily {ι Y : Type*} [Preorder ι] [TopologicalSpace Y] (D : ι → Set Y) :
    Prop :=
  Antitone D ∧ (∀ i, IsClosed (D i)) ∧ ⋂ i, D i = ∅ ∧
    ∀ U : ι → Set Y, (∀ i, IsOpen (U i)) → (∀ i, D i ⊆ U i) → (⋂ i, U i).Nonempty

end TopologyByExample.KappaDowker

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.KappaDowker.Params
section _Consolidated_008

/-!
# Cardinal parameters for Rudin's κ-Dowker spaces

Rudin's construction of a κ-Dowker space uses a strictly increasing family `(λ_α)_{α < κ}` of
regular cardinals above `κ` with `λ_α ^ κ = λ_α`. This file packages these requirements as the
structure `Params κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.KappaDowker

/-- The coordinate index type of the construction: the initial ordinal of `κ`, as a type. -/
abbrev Idx (κ : Cardinal.{0}) : Type := κ.ord.ToType

/-- Cardinal data for Rudin's κ-Dowker space: an infinite cardinal `κ` and a strictly increasing
family of regular cardinals `λ_α > κ`, indexed by `α < κ`, with `λ_α ^ κ = λ_α`. -/
structure Params (κ : Cardinal.{0}) where
  /-- The cardinal `λ_α`. -/
  lam : Idx κ → Cardinal.{0}
  /-- `κ` is infinite. -/
  aleph0_le : ℵ₀ ≤ κ
  /-- The cardinals increase strictly. -/
  lam_strictMono : StrictMono lam
  /-- Each `λ_α` is regular. -/
  lam_isRegular : ∀ α, (lam α).IsRegular
  /-- Each `λ_α` is above `κ`. -/
  lt_lam : ∀ α, κ < lam α
  /-- `λ_α ^ κ = λ_α`. -/
  lam_power : ∀ α, lam α ^ κ = lam α

/-- The stage index type of length `κ⁺` used for transfinite refinements. -/
abbrev Stage (κ : Cardinal.{0}) : Type := (Order.succ κ).ord.ToType

namespace Params

variable {κ : Cardinal.{0}} (P : Params κ)

/-- The regular index type of length `λ_α` used for chains. -/
abbrev Index (α : Idx κ) : Type := (P.lam α).ord.ToType

/-- The top value `λ_α` of the `α`th coordinate, as an ordinal. -/
noncomputable def top (α : Idx κ) : Ordinal.{0} := (P.lam α).ord

end Params

end TopologyByExample.KappaDowker

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.Morita.Balogh.KappaClosure
section _Consolidated_009

/-!
# Closure of size `κ` under finitary operations

Let `κ` be an infinite cardinal. A set of size at most `κ` can be enlarged to a set of size at
most `κ` that is closed under at most `κ` operations, each of which assigns a set of size at most
`κ` to every finite set. The closed set is the union of an increasing sequence: each round adds
the values of all operations on all finite subsets of the previous round.

Such closures replace the elementary submodels of size `κ` used in set-theoretic topology. In
Z. Balogh, *Nonshrinking open covers and K. Morita's duality conjectures*, Topology Appl. 115
(2001) 333–341, the argument passes to an elementary submodel of size `κ`; each use of
elementarity there amounts to closure under one explicitly chosen operation, so it suffices to
close a set of size `κ` under the operations needed.

The structure follows the countable version
`TopologyByExample.ScreenableDowker.exists_countable_closed`
(`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Closure`), adapted here to an arbitrary
infinite cardinal.

## Main results

* `TopologyByExample.Morita.Balogh.exists_kappa_closed`: closure under finitary operations.
* `TopologyByExample.Morita.Balogh.exists_kappa_closed_unary`: closure under unary operations.
* `TopologyByExample.Morita.Balogh.exists_kappa_closed_binary`: closure under binary operations.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Morita.Balogh

universe u

variable {α ι : Type u}

/-- A union of at most `κ` sets, each of size at most `κ`, has size at most `κ`. -/
theorem mk_iUnion_le_of_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {β : Type u} (f : β → Set α)
    (hβ : #β ≤ κ) (hf : ∀ b, #(f b) ≤ κ) : #(⋃ b, f b) ≤ κ :=
  (mk_iUnion_le f).trans <|
    (mul_le_mul' hβ (ciSup_le' hf)).trans (mul_eq_self hκ).le

/-- The finite subsets of a set of size at most `κ` are at most `κ` in number. -/
theorem mk_finset_subset_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {M : Set α} (hM : #M ≤ κ) :
    #{F : Finset α // (F : Set α) ⊆ M} ≤ κ := by
  classical
  have hinj : Function.Injective
      fun F : {F : Finset α // (F : Set α) ⊆ M} ↦ F.val.subtype (· ∈ M) := by
    intro F G h
    apply Subtype.ext
    rw [← Finset.subtype_map_of_mem (p := (· ∈ M)) fun x hx ↦ F.property hx,
      ← Finset.subtype_map_of_mem (p := (· ∈ M)) fun x hx ↦ G.property hx]
    exact congrArg (Finset.map (Function.Embedding.subtype _)) h
  have hsurj : Function.Surjective fun l : List M ↦ l.toFinset := fun s ↦
    ⟨s.toList, Finset.toList_toFinset s⟩
  calc #{F : Finset α // (F : Set α) ⊆ M} ≤ #(Finset M) := mk_le_of_injective hinj
    _ ≤ #(List M) := mk_le_of_surjective hsurj
    _ ≤ max ℵ₀ #M := mk_list_le_max _
    _ ≤ κ := max_le hκ hM

/-- One round of closure: add the values of all operations on finite subsets. -/
def kappaStep (op : ι → Finset α → Set α) (M : Set α) : Set α :=
  M ∪ ⋃ (p : ι × {F : Finset α // (F : Set α) ⊆ M}), op p.1 p.2.val

/-- The iterated rounds of closure. -/
def kappaIter (op : ι → Finset α → Set α) (S : Set α) : ℕ → Set α
  | 0 => S
  | k + 1 => kappaStep op (kappaIter op S k)

theorem kappaIter_mono (op : ι → Finset α → Set α) (S : Set α) :
    Monotone (kappaIter op S) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left

theorem mk_kappaIter_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → Finset α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i F, #(op i F) ≤ κ) {S : Set α} (hS : #S ≤ κ) (k : ℕ) :
    #(kappaIter op S k) ≤ κ := by
  induction k with
  | zero => exact hS
  | succ k ih =>
    refine (mk_union_le _ _).trans (add_le_of_le hκ ih ?_)
    refine mk_iUnion_le_of_le hκ _ ?_ fun p ↦ hop p.1 p.2.val
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hι (mk_finset_subset_le hκ ih)).trans (mul_eq_self hκ).le

/-- **Closure of size `κ`.** For an infinite cardinal `κ`, a set `S` of size at most `κ` lies in
a set `M` of size at most `κ` that is closed under each of at most `κ` operations assigning a
set of size at most `κ` to every finite set. -/
theorem exists_kappa_closed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → Finset α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i F, #(op i F) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i (F : Finset α), (F : Set α) ⊆ M → op i F ⊆ M := by
  classical
  refine ⟨⋃ k, kappaIter op S k, subset_iUnion (kappaIter op S) 0, ?_, fun i F hF ↦ ?_⟩
  · rw [← (Equiv.ulift.{u} (α := ℕ)).surjective.iUnion_comp]
    exact mk_iUnion_le_of_le hκ _ (mk_le_aleph0.trans hκ) fun k ↦
      mk_kappaIter_le hκ op hι hop hS _
  have hk : ∃ k, (F : Set α) ⊆ kappaIter op S k := by
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp only [Finset.coe_empty, empty_subset]⟩
    | insert a F _ ih =>
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hF (Finset.mem_coe.2 (Finset.mem_insert_self a F)))
      obtain ⟨k, hk⟩ := ih fun x hx ↦ hF (by simp [hx])
      refine ⟨max j k, fun x hx ↦ ?_⟩
      simp only [Finset.coe_insert, mem_insert_iff, Finset.mem_coe] at hx
      rcases hx with rfl | hx
      · exact kappaIter_mono op S (le_max_left j k) hj
      · exact kappaIter_mono op S (le_max_right j k) (hk hx)
  obtain ⟨k, hk⟩ := hk
  intro x hx
  exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_iUnion.2 ⟨(i, ⟨F, hk⟩), hx⟩)⟩

/-- Closure of size `κ` under at most `κ` unary operations, each with values of size at most
`κ`. -/
theorem exists_kappa_closed_unary {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i a, #(op i a) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i, ∀ a ∈ M, op i a ⊆ M := by
  classical
  let op' : ι → Finset α → Set α := fun i F ↦ ⋃ a : F, op i a
  have hop' : ∀ i F, #(op' i F) ≤ κ := fun i F ↦
    mk_iUnion_le_of_le hκ _ ((lt_aleph0_of_finite _).le.trans hκ) fun a ↦ hop i a
  obtain ⟨M, hSM, hM, hcl⟩ := exists_kappa_closed hκ op' hι hop' hS
  refine ⟨M, hSM, hM, fun i a ha x hx ↦ hcl i {a} (by simpa using ha) ?_⟩
  exact mem_iUnion.2 ⟨⟨a, Finset.mem_singleton_self a⟩, hx⟩

/-- Closure of size `κ` under at most `κ` binary operations, each with values of size at most
`κ`. -/
theorem exists_kappa_closed_binary {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → α → α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i a b, #(op i a b) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i, ∀ a ∈ M, ∀ b ∈ M, op i a b ⊆ M := by
  classical
  let op' : ι → Finset α → Set α := fun i F ↦ ⋃ p : F × F, op i p.1 p.2
  have hop' : ∀ i F, #(op' i F) ≤ κ := fun i F ↦
    mk_iUnion_le_of_le hκ _ ((lt_aleph0_of_finite _).le.trans hκ) fun p ↦ hop i _ _
  obtain ⟨M, hSM, hM, hcl⟩ := exists_kappa_closed hκ op' hι hop' hS
  refine ⟨M, hSM, hM, fun i a ha b hb x hx ↦ hcl i {a, b} ?_ ?_⟩
  · simp only [Finset.coe_insert, Finset.coe_singleton, insert_subset_iff, ha,
      singleton_subset_iff, hb, and_self]
  · exact mem_iUnion.2 ⟨(⟨a, by simp⟩, ⟨b, by simp⟩), hx⟩

end TopologyByExample.Morita.Balogh

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.Morita.HurewiczScheme
section _Consolidated_010

/-!
# A closed copy of the Baire space in a nowhere locally compact closed set

Let `X` be a complete metric space and `K ⊆ X` a nonempty closed set which is nowhere locally
compact: `K ∩ closedBall x r` is not compact for every `x ∈ K` and `r > 0`. Then there is a
closed embedding of the Baire space `ℕ → ℕ` (product topology) into `X`
(`TopologyByExample.Morita.HurewiczScheme.exists_isClosedEmbedding`).

The proof is a Cantor scheme. Since `K ∩ closedBall x r` is complete but not compact, it is not
totally bounded, so it contains an infinite `ε`-separated sequence (`exists_separated_seq`). A
single `choose` fixes, for every centre `x` and radius `r`, such a sequence `p x r` and its
separation constant `ε x r`. A node is a pair (centre, radius); its `i`-th child has centre
`p c (r / 2) i` and radius `min (ε c (r / 2) / 4) (r / 2)`. Along `f : ℕ → ℕ` the nodes are
nested closed balls of radii at most `2⁻ⁿ`, and the embedding sends `f` to the limit of their
centres. Distinct children have closed balls at distance at least `ε / 2`, which gives
injectivity and, together with completeness, that the map is closed. This is our own
reconstruction of the standard argument.

No source for this argument was read; the theorem is in the spirit of Hurewicz's classical
theorem that a Polish space which is not `σ`-compact contains a closed copy of the irrationals.
This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Morita.HurewiczScheme

variable {X : Type*} [MetricSpace X] {K : Set X}

/-- A complete, nowhere locally compact closed set contains, inside each closed ball around one
of its points, an infinite separated sequence. -/
theorem exists_separated_seq [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) {x : X} (hx : x ∈ K) {r : ℝ}
    (hr : 0 < r) : ∃ ε > 0, ∃ p : ℕ → X, (∀ i, p i ∈ K ∧ dist (p i) x ≤ r) ∧
      Pairwise fun i j => ε ≤ dist (p i) (p j) := by
  have hcpl : IsComplete (K ∩ closedBall x r) := (hK.inter isClosed_closedBall).isComplete
  have htb : ¬ TotallyBounded (K ∩ closedBall x r) := fun h =>
    hnc x hx r hr (isCompact_iff_totallyBounded_isComplete.2 ⟨h, hcpl⟩)
  rw [Metric.totallyBounded_iff] at htb
  push Not at htb
  obtain ⟨ε, hε, hnot⟩ := htb
  obtain ⟨p, hp, hsep⟩ := exists_seq_of_forall_finset_exists (fun y => y ∈ K ∩ closedBall x r)
    (fun a b => ε ≤ dist a b) fun s _ => by
      obtain ⟨y, hy, hys⟩ := not_subset.1 (hnot s s.finite_toSet)
      refine ⟨y, hy, fun a ha => ?_⟩
      simp only [mem_iUnion, mem_ball, Finset.mem_coe, exists_prop, not_exists, not_and,
        not_lt] at hys
      rw [dist_comm]
      exact hys a ha
  refine ⟨ε, hε, p, fun i => ⟨(hp i).1, (hp i).2⟩, fun i j hij => ?_⟩
  rcases lt_or_gt_of_ne hij with h | h
  · exact hsep i j h
  · rw [dist_comm]
    exact hsep j i h

variable (K) in
/-- The data of the scheme: for every centre `x ∈ K` and radius `r > 0`, a sequence of points
of `K ∩ closedBall x r` which is `ε x r`-separated. -/
def Spec (ε : X → ℝ → ℝ) (p : X → ℝ → ℕ → X) : Prop :=
  ∀ x r, x ∈ K → 0 < r → 0 < ε x r ∧ (∀ i, p x r i ∈ K ∧ dist (p x r i) x ≤ r) ∧
    Pairwise fun i j => ε x r ≤ dist (p x r i) (p x r j)

/-- Scheme data exist for a complete, nowhere locally compact closed set. -/
theorem exists_spec [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) :
    ∃ ε p, Spec K ε p := by
  have : ∀ (x : X) (r : ℝ), ∃ ε : ℝ, ∃ q : ℕ → X, x ∈ K → 0 < r → 0 < ε ∧
      (∀ i, q i ∈ K ∧ dist (q i) x ≤ r) ∧ Pairwise fun i j => ε ≤ dist (q i) (q j) := by
    intro x r
    by_cases h : x ∈ K ∧ 0 < r
    · obtain ⟨ε, hε, q, hq, hs⟩ := exists_separated_seq hK hnc h.1 h.2
      exact ⟨ε, q, fun _ _ => ⟨hε, hq, hs⟩⟩
    · exact ⟨0, fun _ => x, fun hx hr => absurd ⟨hx, hr⟩ h⟩
  choose ε p hp using this
  exact ⟨ε, p, hp⟩

variable (ε : X → ℝ → ℝ) (p : X → ℝ → ℕ → X)

/-- The `i`-th child of the node `c = (centre, radius)`. -/
noncomputable def step (c : X × ℝ) (i : ℕ) : X × ℝ :=
  (p c.1 (c.2 / 2) i, min (ε c.1 (c.2 / 2) / 4) (c.2 / 2))

/-- The nodes along the branch `f`. -/
noncomputable def orbit (x₀ : X) (f : ℕ → ℕ) : ℕ → X × ℝ
  | 0 => (x₀, 1)
  | n + 1 => step ε p (orbit x₀ f n) (f n)

/-- The map from the Baire space: the limit of the centres along the branch. -/
noncomputable def emb (x₀ : X) (f : ℕ → ℕ) : X :=
  haveI : Nonempty X := ⟨x₀⟩
  limUnder atTop fun n => (orbit ε p x₀ f n).1

variable {ε p}

section Step

variable (hp : Spec K ε p) {c : X × ℝ} (hc : c.1 ∈ K) (hr : 0 < c.2)
include hp hc hr

/-- A child of a valid node is valid, with at most half the radius. -/
theorem step_valid (i : ℕ) :
    (step ε p c i).1 ∈ K ∧ 0 < (step ε p c i).2 ∧ (step ε p c i).2 ≤ c.2 / 2 := by
  obtain ⟨hε, hq, -⟩ := hp c.1 (c.2 / 2) hc (half_pos hr)
  exact ⟨(hq i).1, lt_min (by positivity) (half_pos hr), min_le_right _ _⟩

/-- The centre of a child lies within half the radius of the parent centre. -/
theorem dist_step_le (i : ℕ) : dist (step ε p c i).1 c.1 ≤ c.2 / 2 :=
  ((hp c.1 (c.2 / 2) hc (half_pos hr)).2.1 i).2

/-- A child's closed ball lies in its parent's closed ball. -/
theorem closedBall_step_subset (i : ℕ) :
    closedBall (step ε p c i).1 (step ε p c i).2 ⊆ closedBall c.1 c.2 :=
  closedBall_subset_closedBall' (by
    linarith [(step_valid hp hc hr i).2.2, dist_step_le hp hc hr i])

/-- Points of the closed balls of two distinct children are at distance at least `ε / 2`. -/
theorem le_dist_of_mem_step {i j : ℕ} (hij : i ≠ j) {z w : X}
    (hz : z ∈ closedBall (step ε p c i).1 (step ε p c i).2)
    (hw : w ∈ closedBall (step ε p c j).1 (step ε p c j).2) :
    ε c.1 (c.2 / 2) / 2 ≤ dist z w := by
  have hs := (hp c.1 (c.2 / 2) hc (half_pos hr)).2.2 hij
  have hz' : dist z (step ε p c i).1 ≤ ε c.1 (c.2 / 2) / 4 :=
    (mem_closedBall.1 hz).trans (min_le_left _ _)
  have hw' : dist w (step ε p c j).1 ≤ ε c.1 (c.2 / 2) / 4 :=
    (mem_closedBall.1 hw).trans (min_le_left _ _)
  have := dist_triangle4 (step ε p c i).1 z w (step ε p c j).1
  simp only [step] at hs hz' hw' this
  rw [dist_comm] at hz'
  linarith

end Step

variable {x₀ : X}

/-- Along any branch the nodes are valid, with the `n`-th radius at most `2⁻ⁿ`. -/
theorem orbit_valid (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) (n : ℕ) :
    (orbit ε p x₀ f n).1 ∈ K ∧ 0 < (orbit ε p x₀ f n).2 ∧ (orbit ε p x₀ f n).2 ≤ (1 / 2) ^ n := by
  induction n with
  | zero => exact ⟨hx₀, one_pos, by simp only [orbit, one_div, pow_zero, Std.le_refl]⟩
  | succ n ih =>
    obtain ⟨h1, h2, h3⟩ := step_valid hp ih.1 ih.2.1 (f n)
    refine ⟨h1, h2, h3.trans ?_⟩
    rw [pow_succ]
    linarith [ih.2.2]

/-- Along any branch the closed balls are nested. -/
theorem orbit_subset (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) {n m : ℕ} (h : n ≤ m) :
    closedBall (orbit ε p x₀ f m).1 (orbit ε p x₀ f m).2 ⊆
      closedBall (orbit ε p x₀ f n).1 (orbit ε p x₀ f n).2 := by
  induction m, h using Nat.le_induction with
  | base => exact Subset.rfl
  | succ m _ ih =>
    exact (closedBall_step_subset hp (orbit_valid hp hx₀ f m).1 (orbit_valid hp hx₀ f m).2.1
      (f m)).trans ih

omit [MetricSpace X] in
/-- The `n`-th node of a branch depends only on its first `n` entries. -/
theorem orbit_congr {f g : ℕ → ℕ} {n : ℕ} (h : ∀ i < n, f i = g i) :
    orbit ε p x₀ f n = orbit ε p x₀ g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [orbit]
    rw [ih fun i hi => h i (Nat.lt_succ_of_lt hi), h n (Nat.lt_succ_self n)]

/-- Along any branch the centres form a Cauchy sequence. -/
theorem cauchySeq_orbit (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) :
    CauchySeq fun n => (orbit ε p x₀ f n).1 := by
  refine cauchySeq_of_le_geometric_two (C := 1) fun n => ?_
  have h := orbit_valid hp hx₀ f n
  have h2 := dist_step_le hp h.1 h.2.1 (f n)
  rw [dist_comm]
  change dist (step ε p (orbit ε p x₀ f n) (f n)).1 _ ≤ _
  have : (1 / 2 : ℝ) ^ n / 2 = 1 / 2 / 2 ^ n := by rw [div_pow, one_pow]; ring
  linarith [h.2.2]

/-- Along any branch the centres converge to the image of the branch. -/
theorem tendsto_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) :
    Tendsto (fun n => (orbit ε p x₀ f n).1) atTop (𝓝 (emb ε p x₀ f)) :=
  tendsto_nhds_limUnder (cauchySeq_tendsto_of_complete (cauchySeq_orbit hp hx₀ f))

/-- The image of a branch lies in each closed ball along it. -/
theorem emb_mem [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) (n : ℕ) :
    emb ε p x₀ f ∈ closedBall (orbit ε p x₀ f n).1 (orbit ε p x₀ f n).2 :=
  isClosed_closedBall.mem_of_tendsto (tendsto_emb hp hx₀ f) (eventually_atTop.2 ⟨n, fun _ hm =>
    orbit_subset hp hx₀ f hm (mem_closedBall_self (orbit_valid hp hx₀ f _).2.1.le)⟩)

/-- The images of two branches first differing at `n` are at distance at least `ε / 2` for the
scheme constant at the `n`-th node. -/
theorem le_dist_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) {f g : ℕ → ℕ} {n : ℕ}
    (h : ∀ i < n, f i = g i) (hn : f n ≠ g n) :
    ε (orbit ε p x₀ f n).1 ((orbit ε p x₀ f n).2 / 2) / 2 ≤ dist (emb ε p x₀ f) (emb ε p x₀ g) := by
  have hv := orbit_valid hp hx₀ f n
  have hf := emb_mem hp hx₀ f (n + 1)
  have hg := emb_mem hp hx₀ g (n + 1)
  simp only [orbit] at hf hg
  rw [← orbit_congr h] at hg
  exact le_dist_of_mem_step hp hv.1 hv.2.1 hn hf hg

/-- The map from the Baire space is injective. -/
theorem injective_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    Function.Injective (emb ε p x₀) := by
  intro f g hfg
  by_contra hne
  have hex : ∃ n, f n ≠ g n := by
    by_contra h
    push Not at h
    exact hne (funext h)
  classical
  have h := le_dist_emb hp hx₀ (n := Nat.find hex) (fun i hi => by
    by_contra h'
    exact Nat.find_min hex hi h') (Nat.find_spec hex)
  have hv := orbit_valid hp hx₀ f (Nat.find hex)
  have hε := (hp _ _ hv.1 (half_pos hv.2.1)).1
  rw [hfg, dist_self] at h
  linarith

/-- The map from the Baire space is continuous. -/
theorem continuous_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    Continuous (emb ε p x₀) := by
  refine continuous_iff_continuousAt.2 fun f => Metric.tendsto_nhds.2 fun δ hδ => ?_
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (by norm_num : (1 / 2 : ℝ) < 1)
  have hev : ∀ᶠ g in 𝓝 f, ∀ i ∈ Finset.range n, g i = f i := by
    rw [eventually_all_finset]
    intro i _
    have h1 : ∀ᶠ k in 𝓝 (f i), k = f i := by simp only [nhds_discrete, eventually_pure]
    exact ((continuous_apply i).tendsto f).eventually h1
  filter_upwards [hev] with g hg
  have hcong : orbit ε p x₀ g n = orbit ε p x₀ f n :=
    orbit_congr fun i hi => hg i (Finset.mem_range.2 hi)
  have h1 := emb_mem hp hx₀ g n
  have h2 := emb_mem hp hx₀ f n
  rw [hcong, mem_closedBall] at h1
  rw [mem_closedBall] at h2
  have := dist_triangle_right (emb ε p x₀ g) (emb ε p x₀ f) (orbit ε p x₀ f n).1
  linarith [(orbit_valid hp hx₀ f n).2.2]

/-- If the images of a sequence converge, then the sequence converges in the Baire space. -/
theorem exists_tendsto_of_tendsto_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K)
    {fs : ℕ → ℕ → ℕ} {z : X} (hz : Tendsto (fun k => emb ε p x₀ (fs k)) atTop (𝓝 z)) :
    ∃ f, Tendsto fs atTop (𝓝 f) := by
  have key : ∀ n, ∃ N, ∀ k ≥ N, ∀ i < n, fs k i = fs N i := by
    intro n
    induction n with
    | zero => exact ⟨0, fun _ _ _ h => absurd h (Nat.not_lt_zero _)⟩
    | succ n ih =>
      obtain ⟨N, hN⟩ := ih
      have hv := orbit_valid hp hx₀ (fs N) n
      have hε := (hp _ _ hv.1 (half_pos hv.2.1)).1
      obtain ⟨N', hN'⟩ := Metric.tendsto_atTop.1 hz _ (div_pos hε (by norm_num : (0 : ℝ) < 4))
      set M := max N N'
      have hagree : ∀ k ≥ M, ∀ i < n, fs k i = fs M i := fun k hk i hi => by
        rw [hN k ((le_max_left _ _).trans hk) i hi, hN M (le_max_left _ _) i hi]
      refine ⟨M, fun k hk i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact hagree k hk i hi
      · by_contra hne
        have hsep := le_dist_emb hp hx₀ (hagree k hk) hne
        have hcong : orbit ε p x₀ (fs k) i = orbit ε p x₀ (fs N) i :=
          orbit_congr fun j hj => hN k ((le_max_left _ _).trans hk) j hj
        rw [hcong] at hsep
        have h1 := hN' k ((le_max_right _ _).trans hk)
        have h2 := hN' M (le_max_right _ _)
        have := dist_triangle_right (emb ε p x₀ (fs k)) (emb ε p x₀ (fs M)) z
        linarith
  choose N hN using key
  refine ⟨fun i => fs (N (i + 1)) i, tendsto_pi_nhds.2 fun i => ?_⟩
  rw [nhds_discrete, tendsto_pure]
  exact eventually_atTop.2 ⟨N (i + 1), fun k hk => hN (i + 1) k hk i (Nat.lt_succ_self i)⟩

/-- The map from the Baire space is closed. -/
theorem isClosedMap_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    IsClosedMap (emb ε p x₀) := by
  intro C hC
  refine isClosed_of_closure_subset fun z hz => ?_
  obtain ⟨x, hxC, hxz⟩ := mem_closure_iff_seq_limit.1 hz
  choose fs hfsC hfs using hxC
  have hz' : Tendsto (fun k => emb ε p x₀ (fs k)) atTop (𝓝 z) := by
    simpa only [hfs] using hxz
  obtain ⟨f, hf⟩ := exists_tendsto_of_tendsto_emb hp hx₀ hz'
  refine ⟨f, hC.mem_of_tendsto hf (Eventually.of_forall hfsC), ?_⟩
  exact tendsto_nhds_unique (((continuous_emb hp hx₀).tendsto f).comp hf) hz'

/-- A nonempty closed nowhere locally compact subset of a complete metric space contains a
closed copy of the Baire space. -/
theorem exists_isClosedEmbedding [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) (hx₀ : x₀ ∈ K) :
    ∃ e : (ℕ → ℕ) → X, IsClosedEmbedding e := by
  obtain ⟨ε, p, hp⟩ := exists_spec hK hnc
  exact ⟨emb ε p x₀, .of_continuous_injective_isClosedMap (continuous_emb hp hx₀)
    (injective_emb hp hx₀) (isClosedMap_emb hp hx₀)⟩

end TopologyByExample.Morita.HurewiczScheme

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.ProductRealBaire
section _Consolidated_011

/-!
# Baire property of products of real lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
public section
noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ProductRealBaire
variable {ι : Type*}

/-- A cylinder with compact coordinate restrictions of nonempty interior. -/
structure Box (ι : Type*) where
  /-- Coordinates on which the cylinder imposes a restriction. -/
  support : Finset ι
  /-- Compact sets with nonempty interior supplying the coordinate restrictions. -/
  compact : ι → PositiveCompacts ℝ

/-- The allowed values of a coordinate. -/
def Box.coord (B : Box ι) (i : ι) : Set ℝ :=
  by
    classical
    exact if i ∈ B.support then B.compact i else univ
/-- The closed cylinder. -/
def Box.carrier (B : Box ι) : Set (ι → ℝ) := {x | ∀ i, x i ∈ B.coord i}
/-- The open cylinder obtained by taking coordinate interiors. -/
def Box.core (B : Box ι) : Set (ι → ℝ) :=
  {x | ∀ i ∈ B.support, x i ∈ interior (B.compact i : Set ℝ)}

/-- The core is open. -/
theorem Box.isOpen_core (B : Box ι) : IsOpen B.core := by
  classical
  have h := isOpen_biInter_finset (s := B.support)
    (f := fun i ↦ (fun x : ι → ℝ ↦ x i) ⁻¹' interior (B.compact i : Set ℝ))
    (fun i _ ↦ isOpen_interior.preimage (continuous_apply (A := fun _ : ι ↦ ℝ) i))
  convert h using 1
  ext x
  simp only [core, mem_ofPred_eq, mem_iInter, mem_preimage]
/-- The core is nonempty. -/
theorem Box.core_nonempty (B : Box ι) : B.core.Nonempty := by
  choose x hx using fun i ↦ (B.compact i).interior_nonempty
  exact ⟨x, fun i _ ↦ hx i⟩
/-- The core lies in the closed cylinder. -/
theorem Box.core_subset (B : Box ι) : B.core ⊆ B.carrier := by
  classical
  intro x hx i
  by_cases hi : i ∈ B.support
  · simpa only [coord, hi, ↓reduceIte, SetLike.mem_coe] using interior_subset (hx i hi)
  · simp only [coord, hi, ↓reduceIte, mem_univ]

/-- Every nonempty open set contains such a cylinder. -/
theorem exists_box {U : Set (ι → ℝ)} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ B : Box ι, B.carrier ⊆ U := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨F, A, hA, hAU⟩ := isOpen_pi_iff.mp hU x hx
  have hK (i : ι) : ∃ K : PositiveCompacts ℝ, i ∈ F → (K : Set ℝ) ⊆ A i := by
    by_cases hi : i ∈ F
    · obtain ⟨K, hK⟩ := (hA i hi).1.exists_positiveCompacts_closure_subset ⟨x i, (hA i hi).2⟩
      exact ⟨K, fun _ ↦ subset_closure.trans hK⟩
    · obtain ⟨K, _⟩ := (isOpen_univ : IsOpen (univ : Set ℝ)).exists_positiveCompacts_closure_subset
        ⟨0, mem_univ _⟩
      exact ⟨K, fun h ↦ (hi h).elim⟩
  choose K hK using hK
  refine ⟨⟨F, K⟩, fun y hy ↦ hAU fun i hi ↦ hK i hi ?_⟩
  have hyi : y i ∈ (if i ∈ F then (K i : Set ℝ) else univ) := hy i
  split_ifs at hyi with h
  · exact hyi
  · exact (h hi).elim

/-- Each coordinate restriction is closed. -/
theorem Box.isClosed_coord (B : Box ι) (i : ι) : IsClosed (B.coord i) := by
  classical
  unfold Box.coord
  split_ifs
  · exact (B.compact i).isCompact.isClosed
  · exact isClosed_univ
/-- Inclusion of cylinders entails inclusion of each coordinate restriction. -/
theorem Box.coord_mono {A B : Box ι} (h : A.carrier ⊆ B.carrier) (i : ι) :
    A.coord i ⊆ B.coord i := by
  classical
  obtain ⟨x, hx⟩ := A.core_nonempty.mono A.core_subset
  intro t ht
  have hy : Function.update x i t ∈ A.carrier := by
    intro j
    by_cases hj : j = i
    · subst j
      simpa only [Function.update_self] using ht
    · simpa only [Function.update_of_ne hj] using hx j
  simpa only [Function.update_self] using h hy i

/-- A decreasing sequence of compact-coordinate cylinders has a point in common. -/
theorem nonempty_iInter (B : ℕ → Box ι) (h : Antitone (fun n ↦ (B n).carrier)) :
    (⋂ n, (B n).carrier).Nonempty := by
  classical
  have hcoord (i : ι) : (⋂ n, (B n).coord i).Nonempty := by
    have ha : Antitone (fun n ↦ (B n).coord i) := fun n m hnm ↦ Box.coord_mono (h hnm) i
    by_cases hi : ∃ m, i ∈ (B m).support
    · obtain ⟨m, hm⟩ := hi
      have hc : IsCompact ((B m).coord i) := by
        simpa only [Box.coord, hm, ↓reduceIte] using ((B m).compact i).isCompact
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
        (fun n ↦ (B (n + m)).coord i)
        (fun n ↦ ha (by omega))
        (fun n ↦ by
          obtain ⟨y, hy⟩ := (B (n + m)).core_nonempty.mono (B (n + m)).core_subset
          exact ⟨y i, hy i⟩)
        (by simpa only [zero_add] using hc) (fun n ↦ (B (n + m)).isClosed_coord i)
      refine ⟨x, mem_iInter.mpr fun n ↦ ha (Nat.le_add_right n m) ?_⟩
      exact mem_iInter.mp hx n
    · refine ⟨0, mem_iInter.mpr fun n ↦ ?_⟩
      simp only [Box.coord, show i ∉ (B n).support from fun hn ↦ hi ⟨n, hn⟩, ↓reduceIte, mem_univ]
  choose x hx using hcoord
  exact ⟨x, mem_iInter.mpr fun n i ↦ mem_iInter.mp (hx i) n⟩

/-- An arbitrary product of real lines is a Baire space. -/
theorem baireSpace : BaireSpace (ι → ℝ) := by
  classical
  constructor
  intro U ho hd
  apply dense_iff_inter_open.mpr
  intro O hO hOne
  obtain ⟨B₀, hB₀⟩ := exists_box hO hOne
  have step (n : ℕ) (B : Box ι) : ∃ C : Box ι, C.carrier ⊆ B.core ∩ U n :=
    exists_box (B.isOpen_core.inter (ho n))
      ((hd n).inter_open_nonempty _ B.isOpen_core B.core_nonempty)
  choose next hnext using step
  let B : ℕ → Box ι := Nat.rec B₀ next
  have hs (n : ℕ) : (B (n + 1)).carrier ⊆ (B n).core ∩ U n := hnext n (B n)
  have ha : Antitone (fun n ↦ (B n).carrier) := antitone_nat_of_succ_le
    fun n ↦ (hs n).trans (inter_subset_left.trans (B n).core_subset)
  obtain ⟨x, hx⟩ := nonempty_iInter B ha
  exact ⟨x, hB₀ (mem_iInter.mp hx 0), mem_iInter.mpr fun n ↦ (hs n (mem_iInter.mp hx (n+1))).2⟩
end TopologyByExample.ProductRealBaire

end
end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.Towers
section _Consolidated_012

/-!
# Almost inclusion and towers

A set `s` is *almost contained* in a set `t`, written `s ⊆* t`, if `s \ t` is finite. A
*pseudo-intersection* of a family of sets is a set almost contained in each member of the family.

A *tower* (on `ℕ`) is a family `T : ι → Set ℕ` of infinite sets, indexed by a preorder, which is
strictly almost decreasing (for `i ≤ j` we have `T j ⊆* T i`, and for `i < j` the difference
`T i \ T j` is infinite) and has no infinite pseudo-intersection. Indexed by a well order, these are
exactly the towers of the set-theoretic literature, which are sets of infinite subsets of `ℕ`
well ordered by reverse almost inclusion with no infinite pseudo-intersection; there, distinct
members are never equal modulo finite sets, which is our strictness condition.

## Main definitions

* `TopologyByExample.AlmostSubset s t`, notation `s ⊆* t` (scoped in `TopologyByExample`):
  `s \ t` is finite.
* `TopologyByExample.IsTower T`: `T` is a tower.

## Main statements

* `TopologyByExample.exists_infinite_forall_almostSubset`: a countable directed almost decreasing
  family of infinite subsets of `ℕ` has an infinite pseudo-intersection (the diagonal lemma).
* `TopologyByExample.IsTower.exists_forall_lt_of_countable`: every countable set of indices of a
  tower indexed by a linear order is bounded above, strictly.
* `TopologyByExample.IsTower.comp`: restricting a tower along a strictly monotone map with cofinal
  range gives a tower.

## References

* E. K. van Douwen, *The integers and topology*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, sections 3 and 5.

## Tags

almost inclusion, pseudo-intersection, tower, tower number

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Cardinal Ordinal

namespace TopologyByExample

/-! ### Almost inclusion -/

section AlmostSubset

variable {α : Type*} {s t u : Set α}

/-- The set `s` is *almost contained* in `t`, written `s ⊆* t`, if `s \ t` is finite. -/
def AlmostSubset (s t : Set α) : Prop :=
  (s \ t).Finite

@[inherit_doc] scoped infix:50 " ⊆* " => AlmostSubset

/-- Unfolding almost inclusion. -/
theorem almostSubset_iff : s ⊆* t ↔ (s \ t).Finite :=
  Iff.rfl

/-- Almost inclusion is eventual inclusion along the cofinite filter. -/
theorem almostSubset_iff_eventuallyLE : s ⊆* t ↔ s ≤ᶠ[cofinite] t := by
  rw [EventuallySubset, eventually_cofinite, almostSubset_iff]
  exact Iff.of_eq (congrArg _ (ext fun x ↦ by simp only [Set.mem_sdiff, not_imp, mem_ofPred_eq]))

/-- `s` fails to be almost contained in `t` iff `s \ t` is infinite. -/
theorem not_almostSubset_iff : ¬s ⊆* t ↔ (s \ t).Infinite :=
  Iff.rfl

/-- Inclusion implies almost inclusion. -/
theorem almostSubset_of_subset (h : s ⊆ t) : s ⊆* t := by
  simp only [almostSubset_iff, sdiff_eq_empty.2 h, finite_empty]

/-- Almost inclusion is reflexive. -/
@[refl, simp]
theorem AlmostSubset.refl (s : Set α) : s ⊆* s :=
  almostSubset_of_subset subset_rfl

/-- Almost inclusion is reflexive. -/
theorem AlmostSubset.rfl : s ⊆* s :=
  AlmostSubset.refl s

/-- A finite set is almost contained in every set. -/
theorem _root_.Set.Finite.almostSubset (hs : s.Finite) (t : Set α) : s ⊆* t :=
  hs.sdiff

/-- Almost inclusion is transitive. -/
theorem AlmostSubset.trans (hst : s ⊆* t) (htu : t ⊆* u) : s ⊆* u :=
  (hst.union htu).subset fun x hx ↦ by by_cases hxt : x ∈ t <;> simp_all

/-- Almost inclusion followed by inclusion is almost inclusion. -/
theorem AlmostSubset.trans_subset (hst : s ⊆* t) (htu : t ⊆ u) : s ⊆* u :=
  hst.trans (almostSubset_of_subset htu)

/-- Inclusion followed by almost inclusion is almost inclusion. -/
theorem AlmostSubset.subset_trans (hst : s ⊆ t) (htu : t ⊆* u) : s ⊆* u :=
  (almostSubset_of_subset hst).trans htu

/-- If an infinite set is almost contained in `t`, then `t` is infinite. -/
theorem AlmostSubset.infinite (hst : s ⊆* t) (hs : s.Infinite) : t.Infinite := fun ht ↦
  hs <| (hst.union ht).subset fun x hx ↦ by by_cases hxt : x ∈ t <;> simp_all

/-- If `s` is almost contained in `t` and `s \ u` is infinite, then so is `t \ u`. -/
theorem AlmostSubset.infinite_sdiff (hst : s ⊆* t) (hs : (s \ u).Infinite) :
    (t \ u).Infinite :=
  AlmostSubset.infinite (s := s \ u) (hst.subset fun _ hx ↦
    ⟨hx.1.1, fun hxt ↦ hx.2 ⟨hxt, hx.1.2⟩⟩) hs

/-- A set almost contained in each of finitely many sets is almost contained in their
intersection. -/
theorem almostSubset_biInter {ι : Type*} {I : Set ι} (hI : I.Finite) {t : ι → Set α}
    (h : ∀ i ∈ I, s ⊆* t i) : s ⊆* ⋂ i ∈ I, t i := by
  refine (hI.biUnion h).subset fun x hx ↦ ?_
  simp only [Set.mem_sdiff, mem_iInter, not_forall] at hx
  obtain ⟨hxs, i, hi, hxi⟩ := hx
  exact mem_biUnion hi ⟨hxs, hxi⟩

end AlmostSubset

/-! ### The diagonal lemma -/

/-- **Diagonal lemma**, sequential form: if every finite intersection `⋂ k ≤ n, T k` is infinite,
then the sequence `T` has an infinite pseudo-intersection. -/
theorem exists_infinite_forall_almostSubset_of_nat {T : ℕ → Set ℕ}
    (hT : ∀ n, (⋂ k ≤ n, T k).Infinite) : ∃ S : Set ℕ, S.Infinite ∧ ∀ n, S ⊆* T n := by
  choose x hx hxn using fun n ↦ (hT n).exists_gt n
  refine ⟨range x, infinite_of_forall_exists_gt fun b ↦ ⟨x b, mem_range_self b, hxn b⟩,
    fun n ↦ ?_⟩
  refine ((finite_Iio n).image x).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨k, mem_Iio.2 (not_le.1 fun hnk ↦ hk ?_), rfl⟩
  exact mem_iInter₂.1 (hx k) n hnk

/-- **Diagonal lemma**: a countable, directed, almost decreasing family of infinite subsets of
`ℕ` has an infinite pseudo-intersection. -/
theorem exists_infinite_forall_almostSubset {ι : Type*} [Preorder ι] [IsDirectedOrder ι]
    [Countable ι] {T : ι → Set ℕ} (hinf : ∀ i, (T i).Infinite)
    (hT : ∀ ⦃i j⦄, i ≤ j → T j ⊆* T i) : ∃ S : Set ℕ, S.Infinite ∧ ∀ i, S ⊆* T i := by
  classical
  rcases isEmpty_or_nonempty ι with hι | hι
  · exact ⟨univ, infinite_univ, isEmptyElim⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  obtain ⟨S, hS, hST⟩ := exists_infinite_forall_almostSubset_of_nat (T := T ∘ e) fun n ↦ by
    obtain ⟨u, hu⟩ := ((Finset.range (n + 1)).image e).exists_le
    refine AlmostSubset.infinite ?_ (hinf u)
    refine almostSubset_biInter (finite_Iic n) fun k hk ↦ hT (hu _ ?_)
    exact Finset.mem_image_of_mem e (Finset.mem_range.2 (Nat.lt_succ_of_le hk))
  refine ⟨S, hS, fun i ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he i
  exact hST n

/-! ### Towers -/

/-- A *tower* on `ℕ` is a family `T : ι → Set ℕ` of infinite sets which is strictly almost
decreasing (`T j ⊆* T i` for `i ≤ j`, and `T i \ T j` is infinite for `i < j`) and has no infinite
pseudo-intersection: no infinite set is almost contained in every `T i`.

The *tower number* `𝔱` is the least length of a tower indexed by an ordinal, see
`TopologyByExample.towerNumber`. -/
structure IsTower {ι : Type*} [Preorder ι] (T : ι → Set ℕ) : Prop where
  /-- Every member of a tower is infinite. -/
  infinite (i : ι) : (T i).Infinite
  /-- A tower is almost decreasing. -/
  almostSubset_of_le ⦃i j : ι⦄ : i ≤ j → T j ⊆* T i
  /-- A tower is strictly almost decreasing: a later member misses infinitely many points of an
  earlier one. -/
  infinite_sdiff_of_lt ⦃i j : ι⦄ : i < j → (T i \ T j).Infinite
  /-- A tower has no infinite pseudo-intersection. -/
  exists_not_almostSubset (S : Set ℕ) : S.Infinite → ∃ i, ¬S ⊆* T i

namespace IsTower

variable {ι κ : Type*} {T : ι → Set ℕ}

section Preorder

variable [Preorder ι]

/-- Every infinite set has infinitely many points outside some member of a tower. -/
theorem exists_infinite_sdiff (hT : IsTower T) {S : Set ℕ} (hS : S.Infinite) :
    ∃ i, (S \ T i).Infinite :=
  hT.exists_not_almostSubset S hS

/-- The complements of the members of a tower are almost increasing. -/
theorem compl_almostSubset_compl (hT : IsTower T) {i j : ι} (hij : i ≤ j) :
    (T i)ᶜ ⊆* (T j)ᶜ := by
  rw [almostSubset_iff, compl_sdiff_compl]
  exact hT.almostSubset_of_le hij

/-- The complements of the members of a tower are strictly almost increasing. -/
theorem infinite_compl_sdiff_compl (hT : IsTower T) {i j : ι} (hij : i < j) :
    ((T j)ᶜ \ (T i)ᶜ).Infinite := by
  rw [compl_sdiff_compl]
  exact hT.infinite_sdiff_of_lt hij

/-- Every infinite set meets the complement of some member of a tower in an infinite set. -/
theorem exists_infinite_inter_compl (hT : IsTower T) {S : Set ℕ} (hS : S.Infinite) :
    ∃ i, (S ∩ (T i)ᶜ).Infinite := by
  simpa only [sdiff_eq] using hT.exists_infinite_sdiff hS

/-- Restricting a tower along a strictly monotone map with cofinal range gives a tower. -/
theorem comp [PartialOrder κ] (hT : IsTower T) {f : κ → ι} (hf : StrictMono f)
    (hcof : IsCofinal (range f)) : IsTower (T ∘ f) where
  infinite k := hT.infinite (f k)
  almostSubset_of_le _ _ h := hT.almostSubset_of_le (hf.monotone h)
  infinite_sdiff_of_lt _ _ h := hT.infinite_sdiff_of_lt (hf h)
  exists_not_almostSubset S hS := by
    obtain ⟨i, hi⟩ := hT.exists_not_almostSubset S hS
    obtain ⟨_, ⟨k, rfl⟩, hik⟩ := hcof i
    exact ⟨k, fun hk ↦ hi (hk.trans (hT.almostSubset_of_le hik))⟩

/-- Reindexing a tower along an order isomorphism gives a tower. -/
theorem comp_orderIso [PartialOrder κ] (hT : IsTower T) (e : κ ≃o ι) : IsTower (T ∘ e) :=
  hT.comp e.strictMono (by rw [e.surjective.range_eq]; exact .univ)

/-- Restricting a tower to a cofinal set of indices gives a tower. -/
theorem comp_subtype {ι : Type*} [PartialOrder ι] {T : ι → Set ℕ} (hT : IsTower T) {s : Set ι}
    (hs : IsCofinal s) : IsTower fun i : s ↦ T i :=
  hT.comp (Subtype.strictMono_coe _) (by simpa using hs)

end Preorder

section LinearOrder

variable [LinearOrder ι]

/-- No countable set of indices of a tower is cofinal. -/
theorem not_isCofinal_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) :
    ¬IsCofinal s := by
  intro hcof
  have : Countable s := hs.to_subtype
  obtain ⟨S, hS, hST⟩ := exists_infinite_forall_almostSubset (T := fun j : s ↦ T j)
    (fun j ↦ hT.infinite j) (fun _ _ hjk ↦ hT.almostSubset_of_le hjk)
  obtain ⟨i, hi⟩ := hT.exists_not_almostSubset S hS
  obtain ⟨j, hjs, hij⟩ := hcof i
  exact hi ((hST ⟨j, hjs⟩).trans (hT.almostSubset_of_le hij))

/-- Every countable set of indices of a tower is strictly bounded above. -/
theorem exists_forall_lt_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) :
    ∃ i, ∀ j ∈ s, j < i :=
  not_isCofinal_iff.1 (hT.not_isCofinal_of_countable hs)

/-- Every countable set of indices of a tower is bounded above. -/
theorem bddAbove_of_countable (hT : IsTower T) {s : Set ι} (hs : s.Countable) : BddAbove s :=
  BddAbove.of_not_isCofinal (hT.not_isCofinal_of_countable hs)

/-- A tower has uncountably many members. -/
theorem uncountable (hT : IsTower T) : Uncountable ι := by
  rw [← not_countable_iff]
  intro h
  obtain ⟨i, hi⟩ := hT.exists_forall_lt_of_countable (countable_univ (α := ι))
  exact lt_irrefl i (hi i trivial)

/-- A tower has no last member. -/
theorem noMaxOrder (hT : IsTower T) : NoMaxOrder ι where
  exists_gt i := by
    by_contra! h
    obtain ⟨j, hj⟩ := hT.exists_not_almostSubset (T i) (hT.infinite i)
    exact hj (hT.almostSubset_of_le (h j))

/-- The complement of a member of a tower other than the first is infinite. -/
theorem infinite_compl_of_lt (hT : IsTower T) {i j : ι} (hij : i < j) : (T j)ᶜ.Infinite := by
  refine (hT.infinite_sdiff_of_lt hij).mono fun x hx ↦ ?_
  rw [Set.mem_sdiff] at hx
  exact hx.2

/-- The members of a tower are pairwise distinct. -/
theorem injective (hT : IsTower T) : Injective T := by
  intro i j hij
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact hT.infinite_sdiff_of_lt h (by simp [hij])
  · exact hT.infinite_sdiff_of_lt h (by simp [hij])

/-- A tower has at most continuum many members. -/
theorem mk_le_continuum {ι : Type*} [LinearOrder ι] {T : ι → Set ℕ} (hT : IsTower T) :
    #ι ≤ 𝔠 := by
  have := lift_mk_le_lift_mk_of_injective hT.injective
  simpa only [ge_iff_le, Cardinal.lift_uzero, mk_set, mk_eq_aleph0, two_power_aleph0,
      lift_continuum] using this

end LinearOrder

end IsTower

/-! ### Existence of towers -/

/-- Every infinite set `s` has an infinite subset `t` with `s \ t` infinite. -/
theorem exists_infinite_subset_infinite_sdiff {α : Type*} {s : Set α} (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ (s \ t).Infinite := by
  set e := hs.natEmbedding s
  refine ⟨range fun n ↦ (e (2 * n) : α), ?_, infinite_range_of_injective ?_,
    (infinite_range_of_injective (f := fun n ↦ (e (2 * n + 1) : α)) ?_).mono ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact (e _).property
  · intro m n h
    have := e.injective (Subtype.ext h)
    omega
  · intro m n h
    have := e.injective (Subtype.ext h)
    omega
  · rintro _ ⟨n, rfl⟩
    refine ⟨(e _).property, ?_⟩
    rintro ⟨m, hm⟩
    have := e.injective (Subtype.ext hm)
    omega

namespace TowerExistence

/-- A family of sets has an infinite pseudo-intersection. -/
def HasPseudoIntersection (F : Set (Set ℕ)) : Prop :=
  ∃ S : Set ℕ, S.Infinite ∧ ∀ A ∈ F, S ⊆* A

open scoped Classical in
/-- An infinite set almost contained in every member of `F`, and missing infinitely many points
of each, if `F` has an infinite pseudo-intersection (and `∅` otherwise). -/
noncomputable def step (F : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection F then
    (exists_infinite_subset_infinite_sdiff h.choose_spec.1).choose
  else ∅

/-- If `F` has an infinite pseudo-intersection, `step F` is infinite, almost contained in each
member of `F`, and misses infinitely many points of each. -/
theorem step_spec {F : Set (Set ℕ)} (h : HasPseudoIntersection F) :
    (step F).Infinite ∧ ∀ A ∈ F, step F ⊆* A ∧ (A \ step F).Infinite := by
  obtain ⟨hsub, hinf, hdiff⟩ := (exists_infinite_subset_infinite_sdiff h.choose_spec.1).choose_spec
  simp only [step, h, ↓reduceDIte]
  exact ⟨hinf, fun A hA ↦ ⟨(almostSubset_of_subset hsub).trans (h.choose_spec.2 A hA),
    (h.choose_spec.2 A hA).infinite_sdiff hdiff⟩⟩

/-- The transfinite sequence `seq o = step {seq p | p < o}`. -/
noncomputable def seq : Ordinal.{0} → Set ℕ :=
  wellFounded_lt.fix fun o IH ↦ step {A | ∃ p, ∃ h : p < o, IH p h = A}

/-- The defining equation of `seq`. -/
theorem seq_eq (o : Ordinal.{0}) : seq o = step (seq '' Iio o) := by
  unfold seq
  rw [WellFounded.fix_eq]
  congr 1
  ext A
  simp only [mem_ofPred_eq, mem_image, mem_Iio]
  constructor <;> rintro ⟨p, hp, rfl⟩ <;> exact ⟨p, hp, rfl⟩

/-- If the sets `seq p` for `p < o` have an infinite pseudo-intersection, then `seq o` is infinite
and strictly almost below each of them. -/
theorem seq_spec {o : Ordinal.{0}} (h : HasPseudoIntersection (seq '' Iio o)) :
    (seq o).Infinite ∧ ∀ p < o, seq o ⊆* seq p ∧ (seq p \ seq o).Infinite := by
  rw [seq_eq o]
  obtain ⟨h1, h2⟩ := step_spec h
  exact ⟨h1, fun p hp ↦ h2 _ (mem_image_of_mem _ hp)⟩

end TowerExistence

open TowerExistence in
/-- **Towers exist**: some ordinal indexes a tower. The tower is built by transfinite recursion,
choosing at each stage an infinite set strictly almost below all earlier ones, as long as they
have an infinite pseudo-intersection; the recursion must stop, since it would otherwise give an
injection of the ordinals into `Set ℕ`. -/
theorem exists_isTower_toType : ∃ o : Ordinal.{0}, ∃ T : o.ToType → Set ℕ, IsTower T := by
  have hex' : ∃ o, ¬HasPseudoIntersection (seq '' Iio o) := by
    by_contra! h
    refine not_injective_of_ordinal seq fun p q hpq ↦ ?_
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact ((seq_spec (h q)).2 p hlt).2 (by simp [hpq])
    · exact ((seq_spec (h p)).2 q hlt).2 (by simp [hpq])
  have hex : {o | ¬HasPseudoIntersection (seq '' Iio o)}.Nonempty :=
    ⟨hex'.choose, by simpa only [mem_ofPred_eq] using hex'.choose_spec⟩
  set o := wellFounded_lt.min _ hex
  have ho : ¬HasPseudoIntersection (seq '' Iio o) := by simpa using wellFounded_lt.min_mem _ hex
  have hlt (p) (hp : p < o) : HasPseudoIntersection (seq '' Iio p) := by
    by_contra h
    exact wellFounded_lt.not_lt_min _ (x := p) (by simpa only [mem_ofPred_eq] using h) hp
  have key {i j : o.ToType} (hij : i < j) :
      seq (ToType.mk.symm j) ⊆* seq (ToType.mk.symm i) ∧
        (seq (ToType.mk.symm i) \ seq (ToType.mk.symm j)).Infinite :=
    (seq_spec (hlt _ (ToType.mk.symm j).property)).2 _ (ToType.mk.symm.strictMono hij)
  refine ⟨o, fun i ↦ seq (ToType.mk.symm i),
    ⟨fun i ↦ (seq_spec (hlt _ (ToType.mk.symm i).property)).1, fun i j hij ↦ ?_,
      fun i j hij ↦ (key hij).2, fun S hS ↦ ?_⟩⟩
  · rcases hij.eq_or_lt with rfl | hij
    · exact .rfl
    · exact (key hij).1
  · by_contra! H
    refine ho ⟨S, hS, ?_⟩
    rintro _ ⟨p, hp, rfl⟩
    simpa only [OrderIso.symm_apply_apply] using H (ToType.mk ⟨p, hp⟩)

end TopologyByExample

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.WithTopology
section _Consolidated_013

/-!
# Instances for `WithTopology`

Mathlib's type synonym `WithTopology X t` is `X` with the topology `t`. Mathlib transfers
finiteness and infiniteness to it; this file adds countability and nontriviality, both through the
equivalence `WithTopology.equiv`.

## Main statements

* `WithTopology.instCountable`, `WithTopology.instNontrivial`.

## Tags

type synonym, topology, countable, nontrivial

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-- A copy of a countable type with any topology is countable. -/
instance WithTopology.instCountable {X : Type*} [Countable X] (t : TopologicalSpace X) :
    Countable (WithTopology X t) :=
  (WithTopology.equiv X t).injective.countable

/-- A copy of a nontrivial type with any topology is nontrivial. -/
instance WithTopology.instNontrivial {X : Type*} [Nontrivial X] (t : TopologicalSpace X) :
    Nontrivial (WithTopology X t) :=
  (WithTopology.equiv X t).nontrivial

end
end _Consolidated_013
