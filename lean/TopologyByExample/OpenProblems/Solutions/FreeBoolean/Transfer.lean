/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.FreeTopology
public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Separability, Lindelöfness and chain conditions of free Boolean topological groups

Every element of the free Boolean topological group `B(X)` is the value of a word, so `B(X)` is the
union of the ranges of the continuous word maps `Xⁿ → B(X)`. Hence:

* if `X` is separable, so is `B(X)` (`FreeBoolean.separableSpace`): the values of the words in a
  countable dense set form a countable dense set;
* if every finite power `Xⁿ` is Lindelöf, so is `B(X)` (`FreeBoolean.lindelofSpace`), as a countable
  union of continuous images of Lindelöf spaces.

We also record two general facts in the form of the catalogue's predicates: a separable space has
countable cellularity (`topCellularity_le_aleph0_of_separableSpace`), and has caliber `κ` for every
type `κ` whose cardinality has uncountable cofinality (`hasCaliber_of_separableSpace`), in
particular caliber `ω₁` (`hasCaliber_omegaOne_of_separableSpace`). Indeed, if `U` assigns a
nonempty open set to every index, choose a point of a countable dense set in each `U i`; by the
pigeonhole principle a single point is chosen for a set of indices as large as `κ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

open TopologyByExample.OpenProblems

/-- A separable space has countable cellularity. -/
theorem topCellularity_le_aleph0_of_separableSpace (Z : Type u) [TopologicalSpace Z]
    [SeparableSpace Z] : topCellularity Z ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨𝒰, hopen, hdisj, rfl⟩
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Z
  have hpick (U : 𝒰) : ∃ d ∈ D, d ∈ (U : Set Z) := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty U (hopen U U.property).1 (hopen U U.property).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have hinj : Function.Injective fun U : 𝒰 ↦ (⟨f U, hfD U⟩ : D) := by
    intro U V h
    simp only [Subtype.mk.injEq] at h
    by_contra hne
    have hne' : (U : Set Z) ≠ V := fun h' ↦ hne (Subtype.ext h')
    exact Set.disjoint_left.1 (hdisj U.property V.property hne') (hfU U) (h ▸ hfU V)
  calc #𝒰 ≤ #D := mk_le_of_injective hinj
    _ ≤ ℵ₀ := mk_le_aleph0_iff.2 hDc.to_subtype

/-- A separable space has caliber `κ` for every index type `κ` whose cardinality has uncountable
cofinality. -/
theorem hasCaliber_of_separableSpace (Z : Type u) [TopologicalSpace Z] [SeparableSpace Z]
    (κ : Type) (hκ : ℵ₀ < (#κ).ord.cof) : HasCaliber Z κ := by
  intro U hU
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Z
  have hpick (i : κ) : ∃ d ∈ D, d ∈ U i := by
    obtain ⟨d, hd⟩ := hDd.inter_open_nonempty (U i) (hU i).1 (hU i).2
    exact ⟨d, hd.2, hd.1⟩
  choose f hfD hfU using hpick
  have : Countable D := hDc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let g : κ → ℕ := fun i => e ⟨f i, hfD i⟩
  have hinf : ℵ₀ ≤ #κ := hκ.le.trans (Ordinal.cof_ord_le _)
  obtain ⟨n, hn⟩ := infinite_pigeonhole_card g (#κ) le_rfl hinf (by rwa [mk_nat])
  refine ⟨g ⁻¹' {n}, le_antisymm (mk_set_le _) hn, ?_⟩
  have hne : (g ⁻¹' {n}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    rw [h] at hn
    exact absurd (hinf.trans hn) (by simp)
  obtain ⟨i₀, hi₀⟩ := hne
  refine ⟨f i₀, mem_iInter₂.2 fun i hi => ?_⟩
  have : (⟨f i, hfD i⟩ : D) = ⟨f i₀, hfD i₀⟩ := he (hi.trans hi₀.symm)
  have hfi : f i = f i₀ := congrArg Subtype.val this
  exact hfi ▸ hfU i

/-- The type `OrdinalCombinatorics.OmegaOne` of countable ordinals has cardinality `ℵ₁`. -/
theorem mk_omegaOne : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
  change #(Ordinal.omega (0 + 1)).ToType = _
  rw [mk_toType, Ordinal.card_omega, zero_add]

/-- A separable space has caliber `ω₁`. -/
theorem hasCaliber_omegaOne_of_separableSpace (Z : Type u) [TopologicalSpace Z]
    [SeparableSpace Z] : HasCaliber Z OrdinalCombinatorics.OmegaOne :=
  hasCaliber_of_separableSpace Z _ (by
    rw [mk_omegaOne, isRegular_aleph_one.cof_ord]
    exact aleph0_lt_aleph_one)

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X]

/-- The free Boolean topological group over a separable space is separable. -/
instance separableSpace [SeparableSpace X] : SeparableSpace (FreeBoolean X) := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  have : Countable D := hDc.to_subtype
  let E : Set (FreeBoolean X) :=
    ⋃ n : ℕ, range fun w : Fin n → D => word n fun i => (w i : X)
  refine ⟨⟨E, countable_iUnion fun n => countable_range _, ?_⟩⟩
  rw [dense_iff_closure_eq, eq_univ_iff_forall]
  intro g
  obtain ⟨w, hw⟩ := exists_word_eq g
  rw [← hw]
  have hsub : range (word (X := X) (support g).card) ⊆
      closure (word _ '' pi univ fun _ => D) :=
    (continuous_word _).range_subset_closure_image_dense (dense_pi _ fun _ _ => hDd)
  refine closure_mono ?_ (hsub (mem_range_self w))
  rintro _ ⟨v, hv, rfl⟩
  exact mem_iUnion.2 ⟨_, fun i => ⟨v i, hv i (mem_univ i)⟩, rfl⟩

/-- If every finite power of `X` is Lindelöf, the free Boolean topological group over `X` is
Lindelöf. -/
theorem lindelofSpace (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) :
    LindelofSpace (FreeBoolean X) := by
  rw [← isLindelof_univ_iff, ← iUnion_range_word]
  exact isLindelof_iUnion fun n => by
    have := h n
    exact isLindelof_range (continuous_word n)

/-- The free Boolean topological group over a separable space has countable cellularity. -/
theorem topCellularity_le_aleph0 [SeparableSpace X] : topCellularity (FreeBoolean X) ≤ ℵ₀ :=
  topCellularity_le_aleph0_of_separableSpace _

/-- The free Boolean topological group over a separable space has caliber `ω₁`. -/
theorem hasCaliber_omegaOne [SeparableSpace X] :
    HasCaliber (FreeBoolean X) OrdinalCombinatorics.OmegaOne :=
  hasCaliber_omegaOne_of_separableSpace _

end FreeBoolean

end TopologyByExample
