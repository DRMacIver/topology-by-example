/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Instances.Irrational
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.General.Bundle03
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.Polish.Bundle03
public import TopologyByExample.Spaces.TsabanDSpace.Bundle01
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle03
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# `TopologyByExample.Spaces.General.Bundle12`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CccComplexSpace
section _Consolidated_001

/-!
# Chain-condition complexes and non-metrizable ccc Corson compacta

A family `𝒞` of finite subsets of `E` is a *ccc complex* (`IsCccComplex`) when it is closed under
subsets, contains every singleton, every uncountable subfamily has two distinct members lying in
a common member, and every set all of whose finite subsets belong to `𝒞` is countable.

The subsets of `E` all of whose finite subsets belong to `𝒞` form a closed subspace
`CccComplexSpace 𝒞` of the Cantor cube `E → Bool`. When `E` is uncountable this is a Corson
compact space with the countable chain condition in which the constant function `false` is not
a `G_δ` point, so the space is neither first countable, nor perfectly normal, nor metrizable.
Conversely every non-metrizable Corson compact space with the countable chain condition gives a
ccc complex on an uncountable set. Spaces of this kind are used by Leiderman, Spadaro and
Todorcevic in their study of ccc Corson compacta without a dense metrizable subspace, from which
it follows that the existence of a non-metrizable Corson compact space with the countable chain
condition is equivalent to the failure of Martin's axiom at `ℵ₁`.

## Main results

* `IsCccComplex.corsonCompactSpace`, `IsCccComplex.ccc_space`,
  `IsCccComplex.not_isGδ_singleton_zero`: the properties of `CccComplexSpace 𝒞`.
* `existsCccComplex_iff_not_metrizableSpace`, `existsCccComplex_iff_not_perfectlyNormalSpace`,
  `existsCccComplex_iff_not_firstCountableTopology`: the existence of a ccc complex on an
  uncountable type is equivalent to the existence of a Corson compact space with the countable
  chain condition that is not metrizable (not perfectly normal, not first countable).

## References

* A. Leiderman, S. Spadaro, S. Todorcevic, *Dense metrizable subspaces in powers of Corson
  compacta*, Proc. Amer. Math. Soc. 150 (2022), 3177–3187 (arXiv:2403.15799).
* S. Todorčević, B. Veličković, *Martin's axiom and partitions*, Compositio Math. 63 (1987),
  391–408.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.CorsonCcc

universe u

/-- A family of finite subsets of `E` that is closed under subsets, contains the singletons, has
the countable chain condition (every uncountable subfamily has two distinct members contained in
a common member), and has no uncountable set all of whose finite subsets are members. -/
structure IsCccComplex {E : Type u} (𝒞 : Set (Finset E)) : Prop where
  /-- Subsets of members are members. -/
  hereditary : ∀ ⦃F G : Finset E⦄, G ∈ 𝒞 → F ⊆ G → F ∈ 𝒞
  /-- Singletons are members. -/
  singleton_mem : ∀ e : E, {e} ∈ 𝒞
  /-- Every uncountable subfamily has two distinct members contained in a common member. -/
  ccc : ∀ 𝒜 : Set (Finset E), 𝒜 ⊆ 𝒞 → ¬ 𝒜.Countable →
    ∃ F ∈ 𝒜, ∃ G ∈ 𝒜, F ≠ G ∧ ∃ K ∈ 𝒞, F ⊆ K ∧ G ⊆ K
  /-- A set all of whose finite subsets are members is countable. -/
  countable_of_homogeneous :
    ∀ B : Set E, (∀ F : Finset E, (F : Set E) ⊆ B → F ∈ 𝒞) → B.Countable

/-- There is a ccc complex on an uncountable type. -/
def ExistsCccComplex : Prop :=
  ∃ (E : Type) (𝒞 : Set (Finset E)), Uncountable E ∧ IsCccComplex 𝒞

/-- The pullback of a ccc complex along an injection is a ccc complex. -/
theorem IsCccComplex.comap {E : Type u} {E' : Type*} {𝒞 : Set (Finset E)} (h : IsCccComplex 𝒞)
    (f : E' ↪ E) : IsCccComplex {F : Finset E' | F.map f ∈ 𝒞} where
  hereditary F G hG hFG := h.hereditary hG (Finset.map_subset_map.2 hFG)
  singleton_mem a := by simpa using h.singleton_mem (f a)
  ccc 𝒜 h𝒜 hc := by
    classical
    have hinj : Function.Injective fun F : Finset E' ↦ F.map f := Finset.map_injective _
    obtain ⟨F, ⟨F', hF', rfl⟩, G, ⟨G', hG', rfl⟩, hne, K, hK, hFK, hGK⟩ :=
      h.ccc ((fun F : Finset E' ↦ F.map f) '' 𝒜)
        (by rintro _ ⟨F, hF, rfl⟩; exact h𝒜 hF)
        (fun hcount ↦ hc (countable_of_injective_of_countable_image hinj.injOn hcount))
    refine ⟨F', hF', G', hG', fun hFG ↦ hne (by rw [hFG]), F' ∪ G', ?_,
      Finset.subset_union_left, Finset.subset_union_right⟩
    change (F' ∪ G').map f ∈ 𝒞
    rw [Finset.map_union]
    exact h.hereditary hK (Finset.union_subset hFK hGK)
  countable_of_homogeneous B hB := by
    classical
    have hc : (f '' B).Countable := by
      refine h.countable_of_homogeneous _ fun F hF ↦ ?_
      obtain ⟨F', hF'B, rfl⟩ := Finset.subset_set_image_iff.1 hF
      have := hB F' hF'B
      change F'.map f ∈ 𝒞 at this
      rwa [Finset.map_eq_image] at this
    exact countable_of_injective_of_countable_image f.injective.injOn hc

/-! ### The space of homogeneous sets -/

section CccComplexSpace

variable {E : Type u} (𝒞 : Set (Finset E))

/-- The characteristic functions of the sets all of whose finite subsets belong to `𝒞`. -/
def cccComplexCarrier : Set (E → Bool) :=
  {x | ∀ F : Finset E, (∀ e ∈ F, x e = true) → F ∈ 𝒞}

/-- The space of sets all of whose finite subsets belong to `𝒞`, as a subspace of the Cantor
cube `E → Bool`. -/
abbrev CccComplexSpace : Type u := ↥(cccComplexCarrier 𝒞)

theorem isClosed_cccComplexCarrier : IsClosed (cccComplexCarrier 𝒞) := by
  have h : cccComplexCarrier 𝒞 =
      ⋂ F : Finset E, ⋂ (_ : F ∉ 𝒞), ⋃ e ∈ F, (fun x : E → Bool ↦ x e) ⁻¹' {false} := by
    ext x
    simp only [cccComplexCarrier, mem_ofPred_eq, mem_iInter, mem_iUnion, mem_preimage,
      mem_singleton_iff, exists_prop]
    refine ⟨fun hx F hF ↦ ?_, fun hx F hF ↦ ?_⟩
    · by_contra hne
      push Not at hne
      exact hF (hx F fun e he ↦ by simpa using hne e he)
    · by_contra hFC
      obtain ⟨e, he, hfalse⟩ := hx F hFC
      rw [hF e he] at hfalse
      exact Bool.noConfusion hfalse
  rw [h]
  refine isClosed_iInter fun F ↦ isClosed_iInter fun _ ↦ ?_
  exact F.finite_toSet.isClosed_biUnion fun e _ ↦
    (isClosed_discrete _).preimage (continuous_apply e)

instance : CompactSpace (CccComplexSpace 𝒞) :=
  isCompact_iff_compactSpace.1 (isClosed_cccComplexCarrier 𝒞).isCompact

variable {𝒞}

/-- Every open set of `CccComplexSpace 𝒞` contains, around each of its points, all the points
that agree with it on some finite set of coordinates. -/
theorem CccComplexSpace.exists_finset_of_isOpen {s : Set (CccComplexSpace 𝒞)} (hs : IsOpen s)
    {x : CccComplexSpace 𝒞} (hx : x ∈ s) :
    ∃ I : Finset E, ∀ y : CccComplexSpace 𝒞, (∀ i ∈ I, y.val i = x.val i) → y ∈ s := by
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hs
  obtain ⟨I, v, hv, hsub⟩ := isOpen_pi_iff.1 ht x.val hx
  refine ⟨I, fun y hy ↦ hsub fun i hi ↦ ?_⟩
  rw [hy i hi]
  exact (hv i hi).2

/-- The characteristic function of a finite member of a hereditary family is a point of the
space. -/
theorem indicator_mem_cccComplexCarrier
    (hher : ∀ ⦃F G : Finset E⦄, G ∈ 𝒞 → F ⊆ G → F ∈ 𝒞) {K : Finset E} (hK : K ∈ 𝒞)
    {x : E → Bool} (hx : ∀ e, x e = true → e ∈ K) : x ∈ cccComplexCarrier 𝒞 :=
  fun _ hF ↦ hher hK fun e he ↦ hx e (hF e he)

end CccComplexSpace

/-! ### Properties of the space of a ccc complex -/

namespace IsCccComplex

/-- The space of a ccc complex is Corson compact. -/
theorem corsonCompactSpace {E : Type u} {𝒞 : Set (Finset E)} (h : IsCccComplex 𝒞) :
    CorsonCompactSpace (CccComplexSpace 𝒞) := by
  let g : Bool → ℝ := fun b ↦ if b then 1 else 0
  have hg : Function.Injective g := by
    intro a b hab
    cases a <;> cases b <;> simp [g] at hab ⊢
  let ψ : CccComplexSpace 𝒞 → (E → ℝ) := fun x γ ↦ g (x.val γ)
  have hψc : Continuous ψ := continuous_pi fun γ ↦
    (continuous_of_discreteTopology (f := g)).comp
      ((continuous_apply γ).comp continuous_subtypeVal)
  have hψi : Function.Injective ψ := fun x y hxy ↦
    Subtype.ext (funext fun γ ↦ hg (congrFun hxy γ))
  refine ⟨inferInstance, inferInstance, E, ψ, (hψc.isClosedEmbedding hψi).isEmbedding, fun x ↦ ?_⟩
  have hc : {γ | x.val γ = true}.Countable :=
    h.countable_of_homogeneous _ fun F hF ↦ x.property F fun e he ↦ hF he
  refine hc.mono ?_
  intro γ hγ
  by_contra hne
  have hfalse : x.val γ = false := by simpa using hne
  exact hγ (by simp [ψ, g, hfalse])

/-- The space of a ccc complex has the countable chain condition. -/
theorem ccc_space {E : Type} {𝒞 : Set (Finset E)} (h : IsCccComplex 𝒞)
    (S : Set (Set (CccComplexSpace 𝒞))) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  classical
  by_contra hSc
  have hpick : ∀ s : S, ∃ (x : CccComplexSpace 𝒞) (I : Finset E), x ∈ s.val ∧
      ∀ y : CccComplexSpace 𝒞, (∀ i ∈ I, y.val i = x.val i) → y ∈ s.val := fun s ↦ by
    obtain ⟨x, hx⟩ := (hS s.val s.property).2
    obtain ⟨I, hI⟩ := CccComplexSpace.exists_finset_of_isOpen (hS s.val s.property).1 hx
    exact ⟨x, I, hx, hI⟩
  choose pt I hpt hI using hpick
  have huniv : ℵ₁ ≤ #(univ : Set S) := by
    rw [Cardinal.mk_univ]
    by_contra hlt
    exact hSc (Cardinal.le_aleph0_iff_set_countable.1 (Cardinal.lt_aleph_one_iff.1 (not_le.1 hlt)))
  obtain ⟨T, -, hTcard, R, hR, hpair⟩ :=
    Morita.exists_deltaSystem Cardinal.isRegular_aleph_one Cardinal.aleph0_lt_aleph_one huniv I
  have hTc : ¬ T.Countable := fun hc ↦ hTcard.not_gt
    (Cardinal.lt_aleph_one_iff.2 (Cardinal.le_aleph0_iff_set_countable.2 hc))
  -- stabilise the values on the root
  let r : S → (R → Bool) := fun a i ↦ (pt a).val i.val
  obtain ⟨ρ, hρ⟩ : ∃ ρ : R → Bool, ¬ {a | a ∈ T ∧ r a = ρ}.Countable := by
    by_contra hall
    push Not at hall
    refine hTc ((countable_iUnion hall).mono fun a ha ↦ ?_)
    exact mem_iUnion.2 ⟨r a, ha, rfl⟩
  set T' : Set S := {a | a ∈ T ∧ r a = ρ} with hT'
  let Fs : S → Finset E := fun a ↦ (I a).filter fun i ↦ (pt a).val i = true
  have hFs : ∀ a, Fs a ∈ 𝒞 := fun a ↦
    (pt a).property _ fun e he ↦ (Finset.mem_filter.1 he).2
  obtain ⟨a, ha, b, hb, hab, K, hK, haK, hbK⟩ :
      ∃ a ∈ T', ∃ b ∈ T', a ≠ b ∧ ∃ K ∈ 𝒞, Fs a ⊆ K ∧ Fs b ⊆ K := by
    by_cases hinj : InjOn Fs T'
    · obtain ⟨F, ⟨a, ha, rfl⟩, G, ⟨b, hb, rfl⟩, hne, K, hK, haK, hbK⟩ :=
        h.ccc (Fs '' T') (by rintro _ ⟨a, -, rfl⟩; exact hFs a)
          (fun hc ↦ hρ (countable_of_injective_of_countable_image hinj hc))
      exact ⟨a, ha, b, hb, fun hab ↦ hne (by rw [hab]), K, hK, haK, hbK⟩
    · simp only [InjOn, not_forall] at hinj
      obtain ⟨a, ha, b, hb, hFab, hab⟩ := hinj
      exact ⟨a, ha, b, hb, hab, Fs a, hFs a, subset_rfl, hFab ▸ subset_rfl⟩
  -- the common point
  let y : E → Bool := fun i ↦ decide (i ∈ Fs a ∨ i ∈ Fs b)
  have hy : y ∈ cccComplexCarrier 𝒞 := by
    refine indicator_mem_cccComplexCarrier h.hereditary hK fun e he ↦ ?_
    rcases of_decide_eq_true he with he | he
    · exact haK he
    · exact hbK he
  have hroot : ∀ {c d : S}, c ∈ T' → d ∈ T' → c ≠ d → ∀ i ∈ I c, i ∈ I d →
      (pt c).val i = (pt d).val i := by
    intro c d hc hd hcd i hic hid
    have hiR : i ∈ R := by
      by_contra hiR
      exact Finset.disjoint_left.1 (hpair hc.1 hd.1 hcd)
        (Finset.mem_sdiff.2 ⟨hic, hiR⟩) (Finset.mem_sdiff.2 ⟨hid, hiR⟩)
    have h1 := congrFun hc.2 ⟨i, hiR⟩
    have h2 := congrFun hd.2 ⟨i, hiR⟩
    exact h1.trans h2.symm
  have hagree : ∀ {c d : S}, c ∈ T' → d ∈ T' → c ≠ d →
      ∀ i ∈ I c, decide (i ∈ Fs c ∨ i ∈ Fs d) = (pt c).val i := by
    intro c d hc hd hcd i hic
    cases hci : (pt c).val i
    · refine decide_eq_false ?_
      rintro (hi | hi)
      · have := (Finset.mem_filter.1 hi).2
        rw [hci] at this
        exact Bool.noConfusion this
      · have hid := (Finset.mem_filter.1 hi).1
        have := (Finset.mem_filter.1 hi).2
        rw [← hroot hc hd hcd i hic hid, hci] at this
        exact Bool.noConfusion this
    · exact decide_eq_true (Or.inl (Finset.mem_filter.2 ⟨hic, hci⟩))
  have hya : (⟨y, hy⟩ : CccComplexSpace 𝒞) ∈ a.val := hI a _ fun i hi ↦ hagree ha hb hab i hi
  have hyb : (⟨y, hy⟩ : CccComplexSpace 𝒞) ∈ b.val := hI b _ fun i hi ↦ by
    have := hagree hb ha (Ne.symm hab) i hi
    simpa [y, or_comm] using this
  have hne : a.val ≠ b.val := fun hval ↦ hab (Subtype.ext hval)
  exact Set.disjoint_left.1 (hd a.property b.property hne) hya hyb

/-- The constant function `false` is a point of the space of a ccc complex on a nonempty type. -/
theorem zero_mem {E : Type u} [Nonempty E] {𝒞 : Set (Finset E)} (h : IsCccComplex 𝒞) :
    (fun _ : E ↦ false) ∈ cccComplexCarrier 𝒞 := by
  classical
  obtain ⟨e⟩ := ‹Nonempty E›
  exact indicator_mem_cccComplexCarrier h.hereditary (h.singleton_mem e) fun _ hx ↦
    Bool.noConfusion hx

/-- In the space of a ccc complex on an uncountable type the empty set is not a `G_δ` point. -/
theorem not_isGδ_singleton_zero {E : Type u} [Uncountable E] {𝒞 : Set (Finset E)}
    (h : IsCccComplex 𝒞) :
    ¬ IsGδ ({⟨fun _ ↦ false, h.zero_mem⟩} : Set (CccComplexSpace 𝒞)) := by
  classical
  rintro ⟨T, hTo, hTc, hT⟩
  set z : CccComplexSpace 𝒞 := ⟨fun _ ↦ false, h.zero_mem⟩ with hz
  have hzT : ∀ t ∈ T, z ∈ t := fun t ht ↦ by
    have : z ∈ ⋂₀ T := hT ▸ mem_singleton z
    exact mem_sInter.1 this t ht
  have hpick : ∀ t ∈ T, ∃ I : Finset E,
      ∀ y : CccComplexSpace 𝒞, (∀ i ∈ I, y.val i = z.val i) → y ∈ t :=
    fun t ht ↦ CccComplexSpace.exists_finset_of_isOpen (hTo t ht) (hzT t ht)
  choose! I hI using hpick
  have hcount : (⋃ t ∈ T, (I t : Set E)).Countable :=
    hTc.biUnion fun t _ ↦ (I t).countable_toSet
  obtain ⟨e, he⟩ : ∃ e : E, e ∉ ⋃ t ∈ T, (I t : Set E) := by
    by_contra hall
    push Not at hall
    exact not_countable (α := E) (countable_univ_iff.1 (hcount.mono fun e _ ↦ hall e))
  let y : E → Bool := fun i ↦ decide (i = e)
  have hy : y ∈ cccComplexCarrier 𝒞 :=
    indicator_mem_cccComplexCarrier h.hereditary (h.singleton_mem e) fun i hi ↦
      Finset.mem_singleton.2 (of_decide_eq_true hi)
  have hyT : (⟨y, hy⟩ : CccComplexSpace 𝒞) ∈ ⋂₀ T := mem_sInter.2 fun t ht ↦ hI t ht _ fun i hi ↦ by
    refine decide_eq_false fun hie ↦ he ?_
    exact mem_iUnion₂.2 ⟨t, ht, hie ▸ hi⟩
  rw [← hT, mem_singleton_iff] at hyT
  have := congrFun (congrArg Subtype.val hyT) e
  simp [y, hz] at this

/-- The space of a ccc complex on an uncountable type is not first countable. -/
theorem not_firstCountableTopology {E : Type u} [Uncountable E] {𝒞 : Set (Finset E)}
    (h : IsCccComplex 𝒞) : ¬ FirstCountableTopology (CccComplexSpace 𝒞) := fun _ ↦
  h.not_isGδ_singleton_zero (IsGδ.singleton _)

/-- The space of a ccc complex on an uncountable type is not perfectly normal. -/
theorem not_perfectlyNormalSpace {E : Type u} [Uncountable E] {𝒞 : Set (Finset E)}
    (h : IsCccComplex 𝒞) : ¬ PerfectlyNormalSpace (CccComplexSpace 𝒞) := fun _ ↦
  h.not_isGδ_singleton_zero (PerfectlyNormalSpace.closed_gdelta isClosed_singleton)

/-- The space of a ccc complex on an uncountable type is not metrizable. -/
theorem not_metrizableSpace {E : Type u} [Uncountable E] {𝒞 : Set (Finset E)}
    (h : IsCccComplex 𝒞) : ¬ MetrizableSpace (CccComplexSpace 𝒞) := fun _ ↦
  h.not_firstCountableTopology inferInstance

end IsCccComplex

/-! ### From a space to a complex -/

/-- A Corson compact space with the countable chain condition that is not metrizable gives a ccc
complex on an uncountable type: finitely many coordinates form a member when the corresponding
open sets `{x | 1 / (n + 1) < |x γ|}` have a common point. -/
theorem existsCccComplex_of_corsonCompactSpace {X : Type} [TopologicalSpace X]
    [hC : CorsonCompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hnm : ¬ MetrizableSpace X) : ExistsCccComplex := by
  classical
  obtain ⟨hK, hT2, Γ, e, he, hsupp⟩ := hC.out
  -- the coordinates that are active somewhere form an uncountable set
  let Γ' : Set Γ := {γ : Γ | ∃ x : X, e x γ ≠ 0}
  have hΓ' : ¬ Γ'.Countable := by
    intro hcnt
    refine hnm ?_
    have hzero : ∀ (x : X) (γ : Γ), γ ∉ Γ' → e x γ = 0 := fun x γ hγ ↦ by
      by_contra hne; exact hγ ⟨x, hne⟩
    let g : X → (Γ' → ℝ) := fun x γ ↦ e x γ.val
    let extMap : (Γ' → ℝ) → (Γ → ℝ) := fun v γ ↦ if h : γ ∈ Γ' then v ⟨γ, h⟩ else 0
    have hext_cont : Continuous extMap := by
      refine continuous_pi fun γ ↦ ?_
      by_cases hγ : γ ∈ Γ'
      · simpa [extMap, hγ] using (continuous_apply (⟨γ, hγ⟩ : Γ') : Continuous fun v : Γ' → ℝ ↦ _)
      · simpa [extMap, hγ] using (continuous_const : Continuous fun _ : Γ' → ℝ ↦ (0 : ℝ))
    have hcomp : extMap ∘ g = e := by
      funext x γ
      by_cases hγ : γ ∈ Γ'
      · simp [extMap, g, hγ]
      · simp [extMap, hγ, hzero x γ hγ]
    have hg_cont : Continuous g :=
      continuous_pi fun γ ↦ (continuous_apply γ.val).comp he.continuous
    have hg_ind : IsInducing g := .of_comp hg_cont hext_cont (by rw [hcomp]; exact he.isInducing)
    have : Countable Γ' := hcnt.to_subtype
    have : SecondCountableTopology (Γ' → ℝ) := inferInstance
    have : SecondCountableTopology X := hg_ind.secondCountableTopology
    exact metrizableSpace_of_t3_secondCountable X
  -- fix a uniform lower bound
  let Γn : ℕ → Set Γ := fun n ↦ {γ : Γ | ∃ x : X, 1 / ((n : ℝ) + 1) < |e x γ|}
  obtain ⟨n, hn⟩ : ∃ n, ¬ (Γn n).Countable := by
    by_contra hall
    push Not at hall
    refine hΓ' ((countable_iUnion hall).mono ?_)
    rintro γ ⟨x, hx⟩
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hx)
    exact mem_iUnion.2 ⟨n, x, hn⟩
  let E : Type := ↥(Γn n)
  have hEunc : Uncountable E := ⟨fun hc ↦ hn (countable_coe_iff.1 hc)⟩
  let U : E → Set X := fun γ ↦ {x : X | 1 / ((n : ℝ) + 1) < |e x γ.val|}
  let K : E → Set X := fun γ ↦ {x : X | 1 / ((n : ℝ) + 1) ≤ |e x γ.val|}
  have hUo : ∀ γ, IsOpen (U γ) := fun γ ↦
    isOpen_lt continuous_const (((continuous_apply γ.val).comp he.continuous).abs)
  have hKc : ∀ γ, IsClosed (K γ) := fun γ ↦
    isClosed_le continuous_const (((continuous_apply γ.val).comp he.continuous).abs)
  have hUK : ∀ γ, U γ ⊆ K γ := fun γ _ (hx : _ < _) ↦ le_of_lt hx
  let W : Finset E → Set X := fun F ↦ ⋂ γ ∈ F, U γ
  have hWo : ∀ F, IsOpen (W F) := fun F ↦ isOpen_biInter_finset fun γ _ ↦ hUo γ
  have hWunion : ∀ F G, W (F ∪ G) = W F ∩ W G := fun F G ↦ by
    ext x
    simp only [W, mem_iInter, Finset.mem_union, mem_inter_iff]
    exact ⟨fun h ↦ ⟨fun γ hγ ↦ h γ (Or.inl hγ), fun γ hγ ↦ h γ (Or.inr hγ)⟩,
      fun h γ hγ ↦ hγ.elim (h.1 γ) (h.2 γ)⟩
  let 𝒞 : Set (Finset E) := {F | (W F).Nonempty}
  refine ⟨E, 𝒞, hEunc, ?_, ?_, ?_, ?_⟩
  · intro F G hG hFG
    exact hG.mono (biInter_subset_biInter_left fun γ hγ ↦ hFG hγ)
  · intro γ
    obtain ⟨x, hx⟩ := γ.property
    exact ⟨x, by simpa [W, U] using hx⟩
  · intro 𝒜 h𝒜 hunc
    by_cases hinj : InjOn W 𝒜
    · have hnd : ¬ (W '' 𝒜).PairwiseDisjoint id := fun hd ↦
        hunc (countable_of_injective_of_countable_image hinj
          (hccc (W '' 𝒜) (by rintro _ ⟨F, hF, rfl⟩; exact ⟨hWo F, h𝒜 hF⟩) hd))
      simp only [PairwiseDisjoint, Set.Pairwise, not_forall] at hnd
      obtain ⟨_, ⟨F, hF, rfl⟩, _, ⟨G, hG, rfl⟩, hne, hndisj⟩ := hnd
      refine ⟨F, hF, G, hG, fun hFG ↦ hne (by rw [hFG]), F ∪ G, ?_,
        Finset.subset_union_left, Finset.subset_union_right⟩
      change (W (F ∪ G)).Nonempty
      rw [hWunion]
      exact not_disjoint_iff_nonempty_inter.1 hndisj
    · simp only [InjOn, not_forall] at hinj
      obtain ⟨F, hF, G, hG, hWFG, hne⟩ := hinj
      refine ⟨F, hF, G, hG, hne, F ∪ G, ?_, Finset.subset_union_left, Finset.subset_union_right⟩
      change (W (F ∪ G)).Nonempty
      rw [hWunion, ← hWFG, inter_self]
      exact h𝒜 hF
  · intro B hB
    have hne : (univ ∩ ⋂ γ : B, K γ.val).Nonempty := by
      refine isCompact_univ.inter_iInter_nonempty (fun γ : B ↦ K γ.val) (fun γ ↦ hKc γ.val)
        fun t ↦ ?_
      let F : Finset E := t.image Subtype.val
      have hFB : (F : Set E) ⊆ B := by
        intro γ hγ
        obtain ⟨β, _, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hγ)
        exact β.property
      obtain ⟨x, hx⟩ := hB F hFB
      refine ⟨x, mem_univ x, mem_iInter₂.2 fun γ hγ ↦ hUK γ.val ?_⟩
      exact mem_iInter₂.1 hx γ.val (Finset.mem_image_of_mem Subtype.val hγ)
    obtain ⟨x, -, hx⟩ := hne
    have hsub : B ⊆ (fun γ : E ↦ γ.val) ⁻¹' {γ : Γ | e x γ ≠ 0} := by
      intro γ hγ
      have hle : 1 / ((n : ℝ) + 1) ≤ |e x γ.val| := mem_iInter.1 hx ⟨γ, hγ⟩
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
      exact abs_pos.1 (hpos.trans_le hle)
    exact ((hsupp x).preimage Subtype.val_injective).mono hsub

/-- The property of a topological space that every family of pairwise disjoint nonempty open
sets is countable, in the form used by the statements below. -/
abbrev TopologicalCcc (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- There is a ccc complex on an uncountable type exactly when there is a Corson compact space
with the countable chain condition that is not metrizable. -/
theorem existsCccComplex_iff_not_metrizableSpace :
    ExistsCccComplex ↔ ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ MetrizableSpace X := by
  constructor
  · rintro ⟨E, 𝒞, hE, h⟩
    exact ⟨CccComplexSpace 𝒞, inferInstance, h.corsonCompactSpace, h.ccc_space,
      h.not_metrizableSpace⟩
  · rintro ⟨X, _, hC, hccc, hnm⟩
    exact existsCccComplex_of_corsonCompactSpace hccc hnm

/-- There is a ccc complex on an uncountable type exactly when there is a Corson compact space
with the countable chain condition that is not perfectly normal. -/
theorem existsCccComplex_iff_not_perfectlyNormalSpace :
    ExistsCccComplex ↔ ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ PerfectlyNormalSpace X := by
  constructor
  · rintro ⟨E, 𝒞, hE, h⟩
    exact ⟨CccComplexSpace 𝒞, inferInstance, h.corsonCompactSpace, h.ccc_space,
      h.not_perfectlyNormalSpace⟩
  · rintro ⟨X, _, hC, hccc, hnp⟩
    exact existsCccComplex_of_corsonCompactSpace hccc fun _ ↦ hnp inferInstance

/-- There is a ccc complex on an uncountable type exactly when there is a Corson compact space
with the countable chain condition that is not first countable. -/
theorem existsCccComplex_iff_not_firstCountableTopology :
    ExistsCccComplex ↔ ∃ (X : Type) (_ : TopologicalSpace X),
      CorsonCompactSpace X ∧ TopologicalCcc X ∧ ¬ FirstCountableTopology X := by
  constructor
  · rintro ⟨E, 𝒞, hE, h⟩
    exact ⟨CccComplexSpace 𝒞, inferInstance, h.corsonCompactSpace, h.ccc_space,
      h.not_firstCountableTopology⟩
  · rintro ⟨X, _, hC, hccc, hnf⟩
    exact existsCccComplex_of_corsonCompactSpace hccc fun _ ↦ hnf inferInstance

end TopologyByExample.CorsonCcc

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.LambdaCovering
section _Consolidated_002

/-!
# The countable paracompactness obstruction for Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- Λ is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_countablyCompactSpace
    countablyCompactSpace_of_pseudocompact_of_countablyParacompact

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.LambdaMetacompactness
section _Consolidated_003

/-!
# Countable metacompactness of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

instance : CountablyMetacompactSpace GillmanJerisonLambda := by
  let F : ℕ → Set GillmanJerisonLambda
    | 0 => (range real)ᶜ
    | n + 1 => real '' Icc (-(n : ℝ)) n
  have hc (n : ℕ) : IsClosed (F n) := by
    cases n with
    | zero => exact isOpen_range_real.isClosed_compl
    | succ n => exact (isCompact_Icc.image continuous_real).isClosed
  have hk (n : ℕ) : IsCountablyCompact (F n) := by
    cases n with
    | zero => exact isCountablyCompact_remainder
    | succ n => exact (isCompact_Icc.image continuous_real).isCountablyCompact
  apply countablyMetacompactSpace_of_closed_countablyCompact_cover F hc hk
  apply eq_univ_of_forall
  intro p
  by_cases hp : p ∈ range real
  · obtain ⟨x, rfl⟩ := hp
    obtain ⟨n, hn⟩ := exists_nat_gt |x|
    exact mem_iUnion.2 ⟨n + 1, x, abs_le.1 hn.le, rfl⟩
  · exact mem_iUnion.2 ⟨0, hp⟩

end TopologyByExample.GillmanJerisonLambda

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.MisraPart01
section _Consolidated_004

/-!
# Misra's spaces and related constructions (part 1)

Consolidated module combining the following components:
- `MisraE0`: Misra's Hausdorff semiregular P-space
- `MisraAttachment`: Continuous maps and the attachment step in Misra's construction
- `MisraAttachmentTopology`: Topology of the Misra adjunction
- `MisraAllPairs`: Iterated all-pairs attachment of Misra's E₀
- `MisraLimitTopology`: Hausdorffness of the all-pairs Misra limit

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Misra's Hausdorff semiregular P-space -/

section
open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The points of Misra's space E₀. -/
inductive MisraE0
  | apex (side : Bool)
  | row (α : OmegaOne)
  | cell (side : Bool) (α β : OmegaOne)

namespace MisraE0

/-- A set contains a cocountable part of one row of one sheet. -/
def RowLarge (U : Set MisraE0) (s : Bool) (α : OmegaOne) : Prop :=
  {β : OmegaOne | cell s α β ∉ U}.Countable

/-- Enlarging a row-large set preserves row largeness. -/
theorem RowLarge.mono {U V : Set MisraE0} {s : Bool} {α : OmegaOne}
    (h : RowLarge U s α) (hUV : U ⊆ V) : RowLarge V s α := by
  apply Set.Countable.mono (s₂ := {β : OmegaOne | cell s α β ∉ U}) ?_ h
  intro β hn hmem
  exact hn (hUV hmem)

/-- Intersections of two row-large sets are row-large. -/
theorem RowLarge.inter {U V : Set MisraE0} {s : Bool} {α : OmegaOne}
    (hU : RowLarge U s α) (hV : RowLarge V s α) : RowLarge (U ∩ V) s α := by
  apply (hU.union hV).mono
  intro β h
  simp only [mem_union, mem_ofPred_eq, mem_inter_iff] at *
  tauto

/-- Countable intersections preserve row largeness. -/
theorem RowLarge.iInter {ι : Type*} [Countable ι] {U : ι → Set MisraE0}
    {s : Bool} {α : OmegaOne} (h : ∀ i, RowLarge (U i) s α) :
    RowLarge (⋂ i, U i) s α := by
  have heq : {β : OmegaOne | cell s α β ∉ ⋂ i, U i} =
      ⋃ i, {β : OmegaOne | cell s α β ∉ U i} := by
    ext β
    simp
  rw [RowLarge, heq]
  exact countable_iUnion h

/-- The neighbourhood conditions for an open set. -/
def OpenCondition (U : Set MisraE0) : Prop :=
  (∀ α, row α ∈ U → ∀ s, RowLarge U s α) ∧
  (∀ s, apex s ∈ U → ∃ δ : OmegaOne, ∀ α, δ < α → RowLarge U s α)

instance : TopologicalSpace MisraE0 where
  IsOpen := OpenCondition
  isOpen_univ := by
    have h (s : Bool) (α : OmegaOne) : RowLarge univ s α := by
      simp [RowLarge]
    exact ⟨fun α _ s ↦ h s α, fun s _ ↦ ⟨⊥, fun α _ ↦ h s α⟩⟩
  isOpen_inter := by
    intro U V hU hV
    constructor
    · intro α hα s
      exact (hU.1 α hα.1 s).inter (hV.1 α hα.2 s)
    · intro s hs
      obtain ⟨δ, hδ⟩ := hU.2 s hs.1
      obtain ⟨ε, hε⟩ := hV.2 s hs.2
      exact ⟨max δ ε, fun α hα ↦
        (hδ α (lt_of_le_of_lt (le_max_left _ _) hα)).inter
          (hε α (lt_of_le_of_lt (le_max_right _ _) hα))⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · intro α hα s
      obtain ⟨U, hUS, hαU⟩ := hα
      exact (hS U hUS).1 α hαU s |>.mono (subset_sUnion_of_mem hUS)
    · intro s hs
      obtain ⟨U, hUS, hsU⟩ := hs
      obtain ⟨δ, hδ⟩ := (hS U hUS).2 s hsU
      exact ⟨δ, fun α hα ↦ (hδ α hα).mono (subset_sUnion_of_mem hUS)⟩

/-- The defined topology is exactly the row and apex neighbourhood condition. -/
theorem isOpen_iff (U : Set MisraE0) : IsOpen U ↔ OpenCondition U := Iff.rfl

/-- Countable intersections of open subsets are open. -/
theorem isOpen_iInter_countable {ι : Type*} [Countable ι] (U : ι → Set MisraE0)
    (hU : ∀ i, IsOpen (U i)) : IsOpen (⋂ i, U i) := by
  constructor
  · intro α hα s
    exact RowLarge.iInter fun i ↦ (hU i).1 α (mem_iInter.1 hα i) s
  · intro s hs
    choose δ hδ using fun i ↦ (hU i).2 s (mem_iInter.1 hs i)
    obtain ⟨ε, hε⟩ := OmegaOne.bddAbove_of_countable (countable_range δ)
    refine ⟨ε, fun α hα ↦ RowLarge.iInter fun i ↦ ?_⟩
    exact hδ i α (lt_of_le_of_lt (hε (mem_range_self i)) hα)

instance : PSpace MisraE0 where
  isOpen_of_isGδ U hU := by
    obtain ⟨V, hVo, rfl⟩ := hU.eq_iInter_nat
    exact isOpen_iInter_countable V hVo

instance : Nonempty MisraE0 := ⟨apex false⟩

/-- Every cell is isolated. -/
theorem isOpen_singleton_cell (s : Bool) (α β : OmegaOne) :
    IsOpen ({cell s α β} : Set MisraE0) := by
  constructor <;> simp

/-- Deleting any one point leaves a row-large set in every row. -/
theorem rowLarge_compl_singleton (x : MisraE0) (s : Bool) (α : OmegaOne) :
    RowLarge {x}ᶜ s α := by
  have hinj : Function.Injective (cell s α) := fun _ _ h ↦ (cell.inj h).2.2
  unfold RowLarge
  convert (countable_singleton x).preimage hinj using 1
  ext β
  simp

instance : T1Space MisraE0 where
  t1 x := isOpen_compl_iff.1 (show IsOpen {x}ᶜ from
    ⟨fun α _ s ↦ rowLarge_compl_singleton x s α,
      fun s _ ↦ ⟨⊥, fun α _ ↦ rowLarge_compl_singleton x s α⟩⟩)

/-- A neighbourhood consisting of an entire row in both sheets and its row point. -/
def rowNhd (α : OmegaOne) : Set MisraE0 :=
  {row α} ∪ {x | ∃ s β, x = cell s α β}

/-- A neighbourhood of an apex containing all cells above a fixed row. -/
def apexNhd (s : Bool) (δ : OmegaOne) : Set MisraE0 :=
  {apex s} ∪ {x | ∃ α β, δ < α ∧ x = cell s α β}

/-- Whole-row neighbourhoods are open. -/
theorem isOpen_rowNhd (α : OmegaOne) : IsOpen (rowNhd α) := by
  constructor
  · intro γ hγ s
    have hγα : γ = α := by simpa [rowNhd] using hγ
    subst γ
    simp [RowLarge, rowNhd]
  · simp [rowNhd]

/-- Apex tail neighbourhoods are open. -/
theorem isOpen_apexNhd (s : Bool) (δ : OmegaOne) : IsOpen (apexNhd s δ) := by
  constructor
  · simp [apexNhd]
  · intro t ht
    have hts : t = s := by simpa [apexNhd] using ht
    subst t
    refine ⟨δ, fun α hα ↦ ?_⟩
    simp [RowLarge, apexNhd, hα]

/-- Distinct rows have disjoint whole-row neighbourhoods. -/
theorem disjoint_rowNhd {α γ : OmegaOne} (h : α ≠ γ) :
    Disjoint (rowNhd α) (rowNhd γ) := by
  apply disjoint_left.2
  intro x hx hy
  cases x <;> simp_all [rowNhd]
  aesop

/-- A tail above a row misses that whole row. -/
theorem disjoint_apexNhd_rowNhd (s : Bool) (α : OmegaOne) :
    Disjoint (apexNhd s α) (rowNhd α) := by
  apply disjoint_left.2
  intro x hx hy
  cases x <;> simp_all [rowNhd, apexNhd]
  aesop

/-- Neighbourhoods on different sheets are disjoint. -/
theorem disjoint_apexNhd {s t : Bool} (h : s ≠ t) (δ ε : OmegaOne) :
    Disjoint (apexNhd s δ) (apexNhd t ε) := by
  apply disjoint_left.2
  intro x hx hy
  cases x <;> simp_all [apexNhd]

instance : T2Space MisraE0 where
  t2 x y hxy := by
    cases x with
    | cell s α β =>
      exact ⟨{cell s α β}, {cell s α β}ᶜ, isOpen_singleton_cell s α β,
        isClosed_singleton.isOpen_compl, rfl, hxy.symm, disjoint_compl_right⟩
    | apex s =>
      cases y with
      | cell t α β =>
        exact ⟨{cell t α β}ᶜ, {cell t α β}, isClosed_singleton.isOpen_compl,
          isOpen_singleton_cell t α β, hxy, rfl, disjoint_compl_left⟩
      | apex t =>
        refine ⟨apexNhd s ⊥, apexNhd t ⊥, isOpen_apexNhd s ⊥,
          isOpen_apexNhd t ⊥, ?_, ?_, disjoint_apexNhd (fun h ↦ hxy (congrArg apex h)) _ _⟩
        · simp [apexNhd]
        · simp [apexNhd]
      | row α =>
        refine ⟨apexNhd s α, rowNhd α, isOpen_apexNhd s α, isOpen_rowNhd α,
          ?_, ?_, disjoint_apexNhd_rowNhd s α⟩
        · simp [apexNhd]
        · simp [rowNhd]
    | row α =>
      cases y with
      | cell t γ β =>
        exact ⟨{cell t γ β}ᶜ, {cell t γ β}, isClosed_singleton.isOpen_compl,
          isOpen_singleton_cell t γ β, hxy, rfl, disjoint_compl_left⟩
      | apex t =>
        refine ⟨rowNhd α, apexNhd t α, isOpen_rowNhd α, isOpen_apexNhd t α,
          ?_, ?_, (disjoint_apexNhd_rowNhd t α).symm⟩
        · simp [rowNhd]
        · simp [apexNhd]
      | row γ =>
        refine ⟨rowNhd α, rowNhd γ, isOpen_rowNhd α, isOpen_rowNhd γ,
          ?_, ?_, disjoint_rowNhd (fun h ↦ hxy (congrArg row h))⟩
        · simp [rowNhd]
        · simp [rowNhd]

/-- Two cocountable subsets of the same uncountable row meet. -/
theorem RowLarge.exists_mem_inter {U V : Set MisraE0} {s : Bool} {α : OmegaOne}
    (hU : RowLarge U s α) (hV : RowLarge V s α) :
    ∃ β, cell s α β ∈ U ∧ cell s α β ∈ V := by
  classical
  by_contra h
  push Not at h
  apply not_countable_univ (α := OmegaOne)
  apply (hU.union hV).mono
  intro β _
  by_cases hβ : cell s α β ∈ U
  · exact Or.inr (h β hβ)
  · exact Or.inl hβ

/-- A row-large set accumulates at the corresponding row point. -/
theorem row_mem_closure {U : Set MisraE0} {s : Bool} {α : OmegaOne}
    (hU : RowLarge U s α) : row α ∈ closure U := by
  apply mem_closure_iff.2
  intro V hV hαV
  obtain ⟨β, hβU, hβV⟩ := hU.exists_mem_inter (hV.1 α hαV s)
  exact ⟨cell s α β, hβV, hβU⟩

/-- An open apex neighbourhood accumulates at every row point above some ordinal. -/
theorem exists_tail_rows_mem_closure {U : Set MisraE0} {s : Bool}
    (hU : IsOpen U) (hs : apex s ∈ U) :
    ∃ δ : OmegaOne, ∀ α, δ < α → row α ∈ closure U := by
  obtain ⟨δ, hδ⟩ := hU.2 s hs
  exact ⟨δ, fun α hα ↦ row_mem_closure (hδ α hα)⟩

/-- The two apex points cannot have neighbourhoods with disjoint closures. -/
theorem not_t25Space : ¬T25Space MisraE0 := by
  intro h
  let := h
  obtain ⟨U, haU, hU, V, hbV, hV, hUV⟩ :=
    exists_open_nhds_disjoint_closure (show apex false ≠ apex true by simp)
  obtain ⟨δ, hδ⟩ := exists_tail_rows_mem_closure hU haU
  obtain ⟨ε, hε⟩ := exists_tail_rows_mem_closure hV hbV
  obtain ⟨α, hα⟩ := exists_gt (max δ ε)
  exact disjoint_left.1 hUV
    (hδ α (lt_of_le_of_lt (le_max_left _ _) hα))
    (hε α (lt_of_le_of_lt (le_max_right _ _) hα))

/-- An isolated cell belongs to a closure exactly when it belongs to the set. -/
theorem cell_mem_closure_iff (s : Bool) (α β : OmegaOne) (U : Set MisraE0) :
    cell s α β ∈ closure U ↔ cell s α β ∈ U := by
  refine ⟨fun h ↦ ?_, fun h ↦ subset_closure h⟩
  have hne := mem_closure_iff.1 h _ (isOpen_singleton_cell s α β) (mem_singleton _)
  simpa only [singleton_inter_nonempty] using hne

/-- A whole row together with its row point is closed. -/
theorem isClosed_rowNhd (α : OmegaOne) : IsClosed (rowNhd α) := by
  apply isOpen_compl_iff.1
  constructor
  · intro γ hγ s
    have hne : γ ≠ α := by simpa [rowNhd] using hγ
    simp [RowLarge, rowNhd, hne]
  · intro s _
    refine ⟨α, fun γ hγ ↦ ?_⟩
    have hne : γ ≠ α := ne_of_gt hγ
    simp [RowLarge, rowNhd, hne]

/-- Intersecting an open row-point neighbourhood with its whole row gives a clopen set. -/
theorem isClopen_row_inter {U : Set MisraE0} {α : OmegaOne}
    (hU : IsOpen U) (hα : row α ∈ U) : IsClopen (U ∩ rowNhd α) := by
  refine ⟨isClosed_of_closure_subset ?_, hU.inter (isOpen_rowNhd α)⟩
  intro x hx
  have hr : x ∈ rowNhd α := (closure_minimal inter_subset_right (isClosed_rowNhd α)) hx
  cases x with
  | apex s => simp [rowNhd] at hr
  | row γ =>
    have heq : γ = α := by simpa [rowNhd] using hr
    subst γ
    exact ⟨hα, hr⟩
  | cell s γ β => exact (cell_mem_closure_iff s γ β _).1 hx

/-- The portion of a neighbourhood on one sheet, together with that sheet's apex. -/
def apexPart (s : Bool) (U : Set MisraE0) : Set MisraE0 :=
  {x | match x with
    | apex t => t = s
    | row _ => False
    | cell t _ _ => t = s ∧ x ∈ U}

/-- The single-sheet portion of an apex neighbourhood is open. -/
theorem isOpen_apexPart {s : Bool} {U : Set MisraE0}
    (hU : IsOpen U) (hs : apex s ∈ U) : IsOpen (apexPart s U) := by
  constructor
  · simp [apexPart]
  · intro t ht
    have hts : t = s := ht
    subst t
    obtain ⟨δ, hδ⟩ := hU.2 s hs
    refine ⟨δ, fun α hα ↦ ?_⟩
    simpa only [RowLarge, apexPart, mem_ofPred_eq, true_and] using hδ α hα

/-- The opposite apex is not in the closure of a single-sheet portion. -/
theorem apex_not_mem_closure_apexPart {s t : Bool} (hst : t ≠ s) (U : Set MisraE0) :
    apex t ∉ closure (apexPart s U) := by
  intro h
  obtain ⟨x, hx, hy⟩ := mem_closure_iff.1 h _ (isOpen_apexNhd t ⊥)
    (show apex t ∈ apexNhd t ⊥ by simp [apexNhd])
  cases x <;> simp_all [apexNhd, apexPart]

/-- A row point cannot be interior to the closure of a single-sheet portion. -/
theorem row_not_mem_interior_closure_apexPart (s : Bool) (α : OmegaOne)
    (U : Set MisraE0) : row α ∉ interior (closure (apexPart s U)) := by
  intro h
  have hopen : IsOpen (interior (closure (apexPart s U))) := isOpen_interior
  have hlarge := hopen.1 α h (!s)
  have hall : RowLarge univ (!s) α := by simp [RowLarge]
  obtain ⟨β, hβ, _⟩ := hlarge.exists_mem_inter hall
  have hc := (cell_mem_closure_iff (!s) α β _).1 (interior_subset hβ)
  simp [apexPart] at hc

/-- The single-sheet portion of an apex neighbourhood is regular open. -/
theorem isRegularOpen_apexPart {s : Bool} {U : Set MisraE0}
    (hU : IsOpen U) (hs : apex s ∈ U) : IsRegularOpen (apexPart s U) := by
  apply isRegularOpen_iff.2
  apply Subset.antisymm
  · intro x hx
    cases x with
    | cell t α β => exact (cell_mem_closure_iff t α β _).1 (interior_subset hx)
    | row α => exact (row_not_mem_interior_closure_apexPart s α U hx).elim
    | apex t =>
      by_cases hts : t = s
      · exact hts
      · exact (apex_not_mem_closure_apexPart hts U (interior_subset hx)).elim
  · exact interior_maximal subset_closure (isOpen_apexPart hU hs)

instance : SemiregularSpace MisraE0 := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsRegularOpen.isOpen hs)
    fun x U hx hU ↦ ?_
  cases x with
  | cell s α β =>
    exact ⟨{cell s α β}, TopologyByExample.IsClopen.isRegularOpen
      ⟨isClosed_singleton, isOpen_singleton_cell s α β⟩,
      mem_singleton _, singleton_subset_iff.2 hx⟩
  | row α =>
    exact ⟨U ∩ rowNhd α, TopologyByExample.IsClopen.isRegularOpen (isClopen_row_inter hU hx),
      ⟨hx, by simp [rowNhd]⟩, inter_subset_left⟩
  | apex s =>
    refine ⟨apexPart s U, isRegularOpen_apexPart hU hx, rfl, ?_⟩
    intro y hy
    cases y with
    | apex t => exact (show t = s from hy) ▸ hx
    | row α => exact hy.elim
    | cell t α β => exact hy.2

/-- Every non-apex point has clopen refinements of its open neighbourhoods. -/
theorem exists_isClopen_subset_of_ne_apex {x : MisraE0}
    (hx : ∀ s, x ≠ apex s) {U : Set MisraE0} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ V : Set MisraE0, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  cases x with
  | apex s => exact (hx s rfl).elim
  | row α =>
    exact ⟨U ∩ rowNhd α, isClopen_row_inter hU hxU,
      ⟨hxU, by simp [rowNhd]⟩, inter_subset_left⟩
  | cell s α β =>
    exact ⟨{cell s α β}, ⟨isClosed_singleton, isOpen_singleton_cell s α β⟩,
      mem_singleton _, singleton_subset_iff.2 hxU⟩

/-- A row neighbourhood with a common set of omitted column indices. -/
def rowTail (α : OmegaOne) (C : Set OmegaOne) : Set MisraE0 :=
  {row α} ∪ {x | ∃ s β, β ∉ C ∧ x = cell s α β}

/-- Deleting countably many indices from a row neighbourhood leaves it open. -/
theorem isOpen_rowTail (α : OmegaOne) {C : Set OmegaOne} (hC : C.Countable) :
    IsOpen (rowTail α C) := by
  constructor
  · intro γ hγ s
    have heq : γ = α := by simpa [rowTail] using hγ
    subst γ
    have hbad : {β : OmegaOne | cell s α β ∉ rowTail α C} = C := by
      ext β
      cases s <;> simp [rowTail]
    unfold RowLarge
    rw [hbad]
    exact hC
  · simp [rowTail]

end MisraE0
end TopologyByExample
end

/-! ## Continuous maps and the attachment step in Misra's construction -/

section
open Set Topology

namespace TopologyByExample.MisraE0

/-- A continuous map to a first-countable T₁ space identifies the two apex points. -/
theorem apply_apex_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : MisraE0 → Y} (hf : Continuous f) : f (apex false) = f (apex true) := by
  have hU := PSpace.isOpen_fiber hf (f (apex false))
  have hV := PSpace.isOpen_fiber hf (f (apex true))
  obtain ⟨δ, hδ⟩ := exists_tail_rows_mem_closure (s := false) hU (by simp)
  obtain ⟨ε, hε⟩ := exists_tail_rows_mem_closure (s := true) hV (by simp)
  obtain ⟨α, hα⟩ := exists_gt (max δ ε)
  have hleft := hδ α (lt_of_le_of_lt (le_max_left _ _) hα)
  have hright := hε α (lt_of_le_of_lt (le_max_right _ _) hα)
  rw [(isClosed_singleton.preimage hf).closure_eq] at hleft hright
  exact hleft.symm.trans hright

/-- Countably many cells on one sheet and row form a clopen subset. -/
theorem isClopen_cell_image (s : Bool) (α : OmegaOne) {C : Set OmegaOne}
    (hC : C.Countable) : IsClopen (cell s α '' C) := by
  refine ⟨PSpace.isClosed_of_countable (hC.image _), ?_⟩
  rw [show cell s α '' C = ⋃ β ∈ C, {cell s α β} by
    ext x
    simp [eq_comm]]
  exact isOpen_iUnion (fun β ↦ isOpen_iUnion (fun _ ↦ isOpen_singleton_cell s α β))

/-- A nonempty countable collection of cells is a proper clopen subset. -/
theorem exists_proper_clopen_cell_image (s : Bool) (α : OmegaOne) {C : Set OmegaOne}
    (hC : C.Countable) (hne : C.Nonempty) :
    IsClopen (cell s α '' C) ∧ (cell s α '' C).Nonempty ∧ apex false ∉ cell s α '' C := by
  exact ⟨isClopen_cell_image s α hC, hne.image _, by simp⟩

end TopologyByExample.MisraE0

namespace TopologyByExample

/-- A countable family of injections has a nonempty countable set invariant in both directions. -/
theorem exists_countable_invariant_of_injective {X ι : Type*} [Countable ι]
    (f : ι → X → X) (hf : ∀ i, Function.Injective (f i)) (x₀ : X) :
    ∃ C : Set X, C.Countable ∧ x₀ ∈ C ∧ ∀ i x, f i x ∈ C ↔ x ∈ C := by
  classical
  let : Nonempty X := ⟨x₀⟩
  let step : ι × Bool → X → X := fun p ↦ if p.2 then f p.1 else Function.invFun (f p.1)
  let eval : List (ι × Bool) → X := fun l ↦ l.foldr step x₀
  let C : Set X := range eval
  have hs : ∀ p x, x ∈ C → step p x ∈ C := by
    rintro p _ ⟨l, rfl⟩
    exact ⟨p :: l, rfl⟩
  refine ⟨C, countable_range _, ⟨[], rfl⟩, fun i x ↦ ⟨?_, ?_⟩⟩
  · intro hx
    have h := hs (i, false) (f i x) hx
    simpa [step, Function.leftInverse_invFun (hf i) x] using h
  · intro hx
    simpa [step] using hs (i, true) x hx

end TopologyByExample

namespace TopologyByExample.MisraAttachment

/-- Identify the two apices of each fresh copy with its prescribed attachment points. -/
inductive Rel {X ι : Type*} (t : ι → Bool → X) :
    (X ⊕ (Σ _ : ι, MisraE0)) → (X ⊕ (Σ _ : ι, MisraE0)) → Prop
  | attach (i : ι) (s : Bool) : Rel t (.inr ⟨i, .apex s⟩) (.inl (t i s))

/-- Attach a disjoint family of copies of E₀ to a space along their two apices. -/
def Space {X ι : Type*} (t : ι → Bool → X) := Quot (Rel t)

instance {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    TopologicalSpace (Space t) := inferInstanceAs (TopologicalSpace (Quot (Rel t)))

/-- The canonical map of the old space into the adjunction. -/
def base {X ι : Type*} (t : ι → Bool → X) (x : X) : Space t := Quot.mk _ (.inl x)

/-- Functions that agree on each attached pair extend constantly over each new copy. -/
def extend {X ι Y : Type*} {t : ι → Bool → X} (g : X → Y)
    (h : ∀ i, g (t i false) = g (t i true)) : Space t → Y :=
  Quot.lift (Sum.elim g (fun p ↦ g (t p.1 false))) (by
    intro a b hab
    cases hab with
    | attach i s =>
      cases s
      · rfl
      · exact h i)

/-- The extension restricts to the original function. -/
@[simp] theorem extend_base {X ι Y : Type*} {t : ι → Bool → X} (g : X → Y)
    (h : ∀ i, g (t i false) = g (t i true)) (x : X) :
    extend g h (base t x) = g x := rfl

/-- A continuous function agreeing on the attachment pairs extends continuously. -/
theorem continuous_extend {X ι Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {t : ι → Bool → X} {g : X → Y} (hg : Continuous g)
    (h : ∀ i, g (t i false) = g (t i true)) : Continuous (extend g h) := by
  apply continuous_quot_lift
  exact hg.sumElim (continuous_sigma (fun i ↦
    (show Continuous (fun _ : MisraE0 ↦ g (t i false)) from continuous_const)))

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraAttachment

/-- A strand is either the sequence of row points or one sheet of one row of cells. -/
def strand : Option (Bool × OmegaOne) → OmegaOne → MisraE0
  | none, β => .row β
  | some (s, α), β => .cell s α β

/-- Edges join successors and the argument of an injective enumeration to its value. -/
noncomputable def targets (e : OmegaOne → OmegaOne)
    (i : Option (Bool × OmegaOne) × Bool × OmegaOne) (s : Bool) : MisraE0 :=
  strand i.1 (if s then (if i.2.1 then Order.succ i.2.2 else e i.2.2) else i.2.2)

/-- The successor/enumeration attachment graph preserves a proper clopen subset of E₀. -/
theorem exists_invariant_clopen (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ U : Set MisraE0, IsClopen U ∧ MisraE0.cell false ⊥ ⊥ ∈ U ∧
      MisraE0.apex false ∉ U ∧ ∀ i, targets e i false ∈ U ↔ targets e i true ∈ U := by
  classical
  let f : Bool → OmegaOne → OmegaOne := fun b ↦ if b then Order.succ else e
  have hf : ∀ b, Function.Injective (f b) := by
    intro b
    cases b
    · exact he
    · exact Order.succ_injective
  obtain ⟨C, hC, h₀, hCf⟩ := exists_countable_invariant_of_injective f hf ⊥
  let U : Set MisraE0 := MisraE0.cell false ⊥ '' C
  have hstrand (d : Option (Bool × OmegaOne)) (β : OmegaOne) (b : Bool) :
      strand d β ∈ U ↔ strand d (f b β) ∈ U := by
    cases d with
    | none => simp [strand, U]
    | some p =>
      rcases p with ⟨s, α⟩
      simp only [strand, U, mem_image, MisraE0.cell.injEq]
      constructor
      · rintro ⟨γ, hγ, hs, hα, rfl⟩
        exact ⟨f b γ, (hCf b γ).2 hγ, hs, hα, rfl⟩
      · rintro ⟨γ, hγ, hs, hα, hγβ⟩
        exact ⟨β, (hCf b β).1 (hγβ ▸ hγ), hs, hα, rfl⟩
  refine ⟨U, MisraE0.isClopen_cell_image false ⊥ hC, ⟨⊥, h₀, rfl⟩, by simp [U], ?_⟩
  intro i
  simpa only [targets, Bool.false_eq_true, ite_false, ite_true, f, ite_apply] using
    hstrand i.1 i.2.2 i.2.1

/-- The first attachment stage already admits a nonconstant continuous Boolean-valued map. -/
theorem exists_nonconstant_map (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ g : Space (targets e) → Bool, Continuous g ∧
      g (base (targets e) (MisraE0.cell false ⊥ ⊥)) = true ∧
      g (base (targets e) (MisraE0.apex false)) = false := by
  classical
  obtain ⟨U, hU, hx, ha, hpair⟩ := exists_invariant_clopen e he
  have h : ∀ i, U.boolIndicator (targets e i false) = U.boolIndicator (targets e i true) := by
    intro i
    simp only [Set.boolIndicator, ← hpair i]
  refine ⟨extend U.boolIndicator h, continuous_extend
    ((continuous_boolIndicator_iff_isClopen U).2 hU) h, ?_, ?_⟩
  · exact (U.mem_iff_boolIndicator _).1 hx
  · exact (U.notMem_iff_boolIndicator _).1 ha

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraAttachment

instance {X ι : Type*} [TopologicalSpace X] [PSpace X] (t : ι → Bool → X) :
    PSpace (Space t) :=
  PSpace.of_isQuotientMap (isQuotientMap_quot_mk (r := Rel t))

/-- The canonical map of one attached copy. -/
def copy {X ι : Type*} (t : ι → Bool → X) (i : ι) (x : MisraE0) : Space t :=
  Quot.mk _ (.inr ⟨i, x⟩)

/-- An attached apex is identified with its designated old point. -/
theorem copy_apex {X ι : Type*} (t : ι → Bool → X) (i : ι) (s : Bool) :
    copy t i (MisraE0.apex s) = base t (t i s) := Quot.sound (Rel.attach i s)

/-- The old-space map is continuous. -/
theorem continuous_base {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    Continuous (base t) := continuous_quot_mk.comp continuous_inl

/-- Each attached-copy map is continuous. -/
theorem continuous_copy {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) (i : ι) :
    Continuous (copy t i) :=
  continuous_quot_mk.comp (continuous_inr.comp continuous_sigmaMk)

/-- The extended function is constant on each attached copy. -/
theorem extend_copy {X ι Y : Type*} {t : ι → Bool → X} (g : X → Y)
    (h : ∀ i, g (t i false) = g (t i true)) (i : ι) (x : MisraE0) :
    extend g h (copy t i x) = g (t i false) := rfl

/-- Attach along every ordered pair, an explicit alternative to the printed sparse pattern. -/
def allPairs {X : Type*} (p : X × X) (s : Bool) : X := if s then p.2 else p.1

/-- Attaching along all pairs forces continuous maps to first-countable T₁ spaces to agree
on all points of the old space. -/
theorem apply_base_eq_allPairs {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FirstCountableTopology Y] [T1Space Y] {g : Space (allPairs (X := X)) → Y}
    (hg : Continuous g) (x y : X) : g (base allPairs x) = g (base allPairs y) := by
  have h := MisraE0.apply_apex_eq (hg.comp (continuous_copy allPairs (x, y)))
  simpa only [Function.comp_apply, copy_apex, allPairs, Bool.false_eq_true, ite_false,
    ite_true] using h

end TopologyByExample.MisraAttachment

namespace TopologyByExample.MisraAttachment

/-- The first printed-pattern stage admits a continuous real function separating old points. -/
theorem exists_nonconstant_real_map (e : OmegaOne → OmegaOne) (he : Function.Injective e) :
    ∃ g : Space (targets e) → ℝ, Continuous g ∧
      g (base (targets e) (MisraE0.cell false ⊥ ⊥)) = 1 ∧
      g (base (targets e) (MisraE0.apex false)) = 0 := by
  obtain ⟨g, hg, hx, ha⟩ := exists_nonconstant_map e he
  let v : Bool → ℝ := fun b ↦ if b then 1 else 0
  refine ⟨v ∘ g, continuous_of_discreteTopology.comp hg, ?_, ?_⟩
  · simp [Function.comp_apply, hx, v]
  · simp [Function.comp_apply, ha, v]

end TopologyByExample.MisraAttachment
end

/-! ## Topology of the Misra adjunction -/

section
open Set Topology

namespace TopologyByExample.MisraAttachment

/-- Compatible subsets of the old space and all attached copies. -/
structure Patch {X ι : Type*} (t : ι → Bool → X) where
  /-- The prescribed subset of the old space. -/
  old : Set X
  /-- The prescribed subset in each attached copy. -/
  fresh : ι → Set MisraE0
  agrees : ∀ i s, MisraE0.apex s ∈ fresh i ↔ t i s ∈ old

/-- Descend a compatible family of subsets to the adjunction. -/
def Patch.set {X ι : Type*} {t : ι → Bool → X} (P : Patch t) : Set (Space t) :=
  Set.ofPred <| Quot.lift
    (Sum.elim (fun x ↦ x ∈ P.old) (fun p : Σ _ : ι, MisraE0 ↦ p.2 ∈ P.fresh p.1)) (by
    intro a b h
    cases h with
    | attach i s => exact propext (P.agrees i s))

/-- The descended set has the prescribed old-space trace. -/
@[simp] theorem Patch.mem_set_base {X ι : Type*} {t : ι → Bool → X} (P : Patch t) (x : X) :
    base t x ∈ P.set ↔ x ∈ P.old := Iff.rfl

/-- The descended set has the prescribed trace on each copy. -/
@[simp] theorem Patch.mem_set_copy {X ι : Type*} {t : ι → Bool → X} (P : Patch t)
    (i : ι) (x : MisraE0) : copy t i x ∈ P.set ↔ x ∈ P.fresh i := Iff.rfl

/-- Compatible open subsets descend to an open subset of the quotient. -/
theorem Patch.isOpen {X ι : Type*} [TopologicalSpace X] {t : ι → Bool → X} (P : Patch t)
    (ho : IsOpen P.old) (hf : ∀ i, IsOpen (P.fresh i)) : IsOpen P.set := by
  apply (isQuotientMap_quot_mk (r := Rel t)).isOpen_preimage.mp
  apply isOpen_sum_iff.2
  exact ⟨ho, isOpen_sigma_iff.2 hf⟩

/-- Complement each constituent of a compatible patch. -/
def Patch.compl {X ι : Type*} {t : ι → Bool → X} (P : Patch t) : Patch t where
  old := P.oldᶜ
  fresh i := (P.fresh i)ᶜ
  agrees i s := not_congr (P.agrees i s)

/-- Complementation commutes with descending a patch. -/
theorem Patch.compl_set {X ι : Type*} {t : ι → Bool → X} (P : Patch t) :
    P.compl.set = P.setᶜ := by
  ext x
  induction x using Quot.inductionOn with
  | h x => cases x <;> rfl

/-- Compatible clopen subsets descend to a clopen subset. -/
theorem Patch.isClopen {X ι : Type*} [TopologicalSpace X] {t : ι → Bool → X} (P : Patch t)
    (ho : IsClopen P.old) (hf : ∀ i, IsClopen (P.fresh i)) : IsClopen P.set := by
  refine ⟨?_, P.isOpen ho.isOpen (fun i ↦ (hf i).isOpen)⟩
  apply isOpen_compl_iff.1
  rw [← P.compl_set]
  exact P.compl.isOpen ho.compl.isOpen (fun i ↦ (hf i).compl.isOpen)

/-- Disjoint compatible patches descend to disjoint subsets. -/
theorem Patch.disjoint {X ι : Type*} {t : ι → Bool → X} (P Q : Patch t)
    (ho : Disjoint P.old Q.old) (hf : ∀ i, Disjoint (P.fresh i) (Q.fresh i)) :
    Disjoint P.set Q.set := by
  apply disjoint_left.2
  intro z
  induction z using Quot.inductionOn with
  | h z =>
    cases z with
    | inl x => exact fun hp hq ↦ disjoint_left.1 ho hp hq
    | inr p => exact fun hp hq ↦ disjoint_left.1 (hf p.1) hp hq

/-- Extend an old subset by the selected apex tails in every copy. -/
noncomputable def tailPatch {X ι : Type*} (t : ι → Bool → X) (U : Set X)
    (δ : OmegaOne) : Patch t where
  old := U
  fresh i := ⋃ s, ⋃ (_ : t i s ∈ U), MisraE0.apexNhd s δ
  agrees i s := by simp [MisraE0.apexNhd]

/-- Open old subsets have open tail extensions. -/
theorem isOpen_tailPatch {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X)
    {U : Set X} (hU : IsOpen U) (δ : OmegaOne) : IsOpen (tailPatch t U δ).set :=
  (tailPatch t U δ).isOpen hU (fun _ ↦ isOpen_iUnion fun s ↦
    isOpen_iUnion fun _ ↦ MisraE0.isOpen_apexNhd s δ)

/-- Tail extensions preserve disjointness of old subsets. -/
theorem disjoint_tailPatch {X ι : Type*} (t : ι → Bool → X) {U V : Set X}
    (hUV : Disjoint U V) (δ ε : OmegaOne) :
    Disjoint (tailPatch t U δ).set (tailPatch t V ε).set := by
  apply Patch.disjoint _ _ hUV
  intro i
  apply disjoint_left.2
  intro x hx hy
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx
  obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.1 hy
  by_cases hsr : s = r
  · subst r
    exact disjoint_left.1 hUV hs hr
  · exact disjoint_left.1 (MisraE0.disjoint_apexNhd hsr δ ε) hxs hyr

/-- Every pair of disjoint open sets has disjoint open extensions to the adjunction. -/
theorem exists_disjoint_open_extensions {X ι : Type*} [TopologicalSpace X]
    (t : ι → Bool → X) {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hUV : Disjoint U V) : ∃ U' V' : Set (Space t), IsOpen U' ∧ IsOpen V' ∧
      base t ⁻¹' U' = U ∧ base t ⁻¹' V' = V ∧ Disjoint U' V' := by
  exact ⟨(tailPatch t U ⊥).set, (tailPatch t V ⊥).set,
    isOpen_tailPatch t hU ⊥, isOpen_tailPatch t hV ⊥, rfl, rfl,
    disjoint_tailPatch t hUV ⊥ ⊥⟩

/-- Remember an old point represented by an apex, and discard all genuinely new points. -/
def oldLabel {X ι : Type*} (t : ι → Bool → X) : Space t → Option X :=
  Quot.lift (Sum.elim some (fun p : Σ _ : ι, MisraE0 ↦ match p.2 with
    | .apex s => some (t p.1 s)
    | _ => none)) (by intro a b h; cases h; rfl)

/-- No two old points are identified in the adjunction. -/
theorem base_injective {X ι : Type*} (t : ι → Bool → X) : Function.Injective (base t) := by
  intro x y h
  exact Option.some.inj (congrArg (oldLabel t) h)

/-- The old space has exactly its original topology inside the adjunction. -/
theorem isInducing_base {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    IsInducing (base t) := by
  constructor
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · intro hU
    exact ⟨(tailPatch t U ⊥).set, isOpen_tailPatch t hU ⊥, rfl⟩
  · rintro ⟨V, hV, rfl⟩
    exact hV.preimage (continuous_base t)

/-- The old space embeds into the adjunction. -/
theorem isEmbedding_base {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    IsEmbedding (base t) := ⟨isInducing_base t, base_injective t⟩

open scoped Classical in
/-- A subset of one new copy, avoiding both attachment points. -/
noncomputable def singlePatch {X ι : Type*} (t : ι → Bool → X) (i : ι)
    (U : Set MisraE0) (hU : ∀ s, MisraE0.apex s ∉ U) : Patch t where
  old := ∅
  fresh j := if j = i then U else ∅
  agrees j s := by
    classical
    by_cases hj : j = i <;> simp [hj, hU s]

/-- A clopen set in a copy that avoids both apices remains clopen after attachment. -/
theorem isClopen_singlePatch {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X)
    (i : ι) {U : Set MisraE0} (hU : IsClopen U) (ha : ∀ s, MisraE0.apex s ∉ U) :
    IsClopen (singlePatch t i U ha).set := by
  classical
  apply Patch.isClopen _ isClopen_empty
  intro j
  by_cases hj : j = i <;> simp [singlePatch, hj, hU, isClopen_empty]

/-- Non-apex points have clopen neighbourhoods avoiding both apices and any other fixed point. -/
theorem exists_clopen_avoiding {x y : MisraE0} (hx : ∀ s, x ≠ MisraE0.apex s)
    (hxy : x ≠ y) : ∃ U : Set MisraE0, IsClopen U ∧ x ∈ U ∧ y ∉ U ∧
      ∀ s, MisraE0.apex s ∉ U := by
  let F : Set MisraE0 := {y, MisraE0.apex false, MisraE0.apex true}
  have hF : IsClosed F :=
    (((finite_singleton (MisraE0.apex true)).insert (MisraE0.apex false)).insert y).isClosed
  have hxF : x ∈ Fᶜ := by simp [F, hxy, hx false, hx true]
  obtain ⟨U, hU, hxU, hsub⟩ := MisraE0.exists_isClopen_subset_of_ne_apex hx
    hF.isOpen_compl hxF
  refine ⟨U, hU, hxU, fun hy ↦ hsub hy (by simp [F]), ?_⟩
  intro s hs
  exact hsub hs (by cases s <;> simp [F])

/-- Every genuinely new point has a clopen separator from every distinct point. -/
theorem exists_clopen_separator_new {X ι : Type*} [TopologicalSpace X]
    (t : ι → Bool → X) (i : ι) {x : MisraE0} (hx : ∀ s, x ≠ MisraE0.apex s)
    {z : Space t} (hne : copy t i x ≠ z) :
    ∃ V : Set (Space t), IsClopen V ∧ copy t i x ∈ V ∧ z ∉ V := by
  classical
  induction z using Quot.inductionOn with
  | h z =>
    cases z with
    | inl y =>
      obtain ⟨U, hU, hxU, _, ha⟩ := exists_clopen_avoiding hx (hx false)
      refine ⟨(singlePatch t i U ha).set, isClopen_singlePatch t i hU ha, ?_, ?_⟩
      · simpa [singlePatch] using hxU
      · exact notMem_empty y
    | inr p =>
      rcases p with ⟨j, y⟩
      by_cases hij : j = i
      · subst j
        have hxy : x ≠ y := fun h ↦ hne (congrArg (copy t i) h)
        obtain ⟨U, hU, hxU, hyU, ha⟩ := exists_clopen_avoiding hx hxy
        refine ⟨(singlePatch t i U ha).set, isClopen_singlePatch t i hU ha, ?_, ?_⟩
        · simpa [singlePatch] using hxU
        · change y ∉ (singlePatch t i U ha).fresh i
          simpa [singlePatch] using hyU
      · obtain ⟨U, hU, hxU, _, ha⟩ := exists_clopen_avoiding hx (hx false)
        refine ⟨(singlePatch t i U ha).set, isClopen_singlePatch t i hU ha, ?_, ?_⟩
        · simpa [singlePatch] using hxU
        · change y ∉ (singlePatch t i U ha).fresh j
          simp [singlePatch, hij]

/-- Every point is old or is represented by a non-apex point of a new copy. -/
theorem base_or_new {X ι : Type*} (t : ι → Bool → X) (z : Space t) :
    (∃ x, z = base t x) ∨ ∃ i x, (∀ s, x ≠ MisraE0.apex s) ∧ z = copy t i x := by
  induction z using Quot.inductionOn with
  | h z =>
    cases z with
    | inl x => exact Or.inl ⟨x, rfl⟩
    | inr p =>
      rcases p with ⟨i, x⟩
      cases x with
      | apex s => exact Or.inl ⟨t i s, copy_apex t i s⟩
      | row α => exact Or.inr ⟨i, .row α, by simp, rfl⟩
      | cell s α β => exact Or.inr ⟨i, .cell s α β, by simp, rfl⟩

instance {X ι : Type*} [TopologicalSpace X] [T2Space X] (t : ι → Bool → X) :
    T2Space (Space t) where
  t2 x y hxy := by
    rcases base_or_new t x with ⟨a, rfl⟩ | ⟨i, a, ha, rfl⟩
    · rcases base_or_new t y with ⟨b, rfl⟩ | ⟨j, b, hb, rfl⟩
      · have hab : a ≠ b := fun h ↦ hxy (congrArg (base t) h)
        obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
        obtain ⟨U', V', hU', hV', htraceU, htraceV, hdisj⟩ :=
          exists_disjoint_open_extensions t hU hV hUV
        refine ⟨U', V', hU', hV', ?_, ?_, hdisj⟩
        · exact (show a ∈ base t ⁻¹' U' from htraceU.symm ▸ haU)
        · exact (show b ∈ base t ⁻¹' V' from htraceV.symm ▸ hbV)
      · obtain ⟨V, hV, hbV, haV⟩ := exists_clopen_separator_new t j hb hxy.symm
        exact ⟨Vᶜ, V, hV.isClosed.isOpen_compl, hV.isOpen, haV, hbV,
          disjoint_compl_left⟩
    · obtain ⟨U, hU, haU, hyU⟩ := exists_clopen_separator_new t i ha hxy
      exact ⟨U, Uᶜ, hU.isOpen, hU.isClosed.isOpen_compl, haU, hyU, disjoint_compl_right⟩

/-- The old space has closed image in the adjunction. -/
theorem isClosed_range_base {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    IsClosed (range (base t)) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro z hz
  rcases base_or_new t z with ⟨a, rfl⟩ | ⟨i, x, hx, rfl⟩
  · exact False.elim (hz (mem_range_self a))
  · obtain ⟨U, hU, hxU, _, ha⟩ := exists_clopen_avoiding hx (hx false)
    let P := singlePatch t i U ha
    have hop : IsOpen P.set := (isClopen_singlePatch t i hU ha).isOpen
    have hxP : copy t i x ∈ P.set := by simpa [P, singlePatch] using hxU
    apply Filter.mem_of_superset (hop.mem_nhds hxP)
    intro z hzP
    rintro ⟨a, rfl⟩
    exact (show base t a ∉ P.set from notMem_empty a) hzP

/-- The old space is embedded as a closed subspace. -/
theorem isClosedEmbedding_base {X ι : Type*} [TopologicalSpace X] (t : ι → Bool → X) :
    IsClosedEmbedding (base t) := ⟨isEmbedding_base t, isClosed_range_base t⟩

end TopologyByExample.MisraAttachment
end

/-! ## Iterated all-pairs attachment of Misra's E₀ -/

section
open Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Start with E₀ and attach a fresh E₀ along every ordered pair at each subsequent stage. -/
def Stage : ℕ → Type
  | 0 => MisraE0
  | n + 1 => Space (allPairs (X := Stage n))

/-- The successive quotient topologies. -/
@[instance_reducible] def stageTopology : (n : ℕ) → TopologicalSpace (Stage n)
  | 0 => inferInstanceAs (TopologicalSpace MisraE0)
  | n + 1 => by
    let : TopologicalSpace (Stage n) := stageTopology n
    exact inferInstanceAs (TopologicalSpace (Space (allPairs (X := Stage n))))

instance (n : ℕ) : TopologicalSpace (Stage n) := stageTopology n

/-- The closed embedding of one stage into the next. -/
def step (n : ℕ) : Stage n → Stage (n + 1) := base allPairs

/-- Each bonding map is a closed embedding. -/
theorem isClosedEmbedding_step (n : ℕ) : IsClosedEmbedding (step n) :=
  isClosedEmbedding_base allPairs

instance (n : ℕ) : T2Space (Stage n) := by
  induction n with
  | zero => exact inferInstanceAs (T2Space MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (T2Space (Space (allPairs (X := Stage n))))

instance (n : ℕ) : PSpace (Stage n) := by
  induction n with
  | zero => exact inferInstanceAs (PSpace MisraE0)
  | succ n ih =>
    let := ih
    exact inferInstanceAs (PSpace (Space (allPairs (X := Stage n))))

/-- The relation identifying each point with its image in the next stage. -/
inductive Rel : (Σ n, Stage n) → (Σ n, Stage n) → Prop
  | next (n : ℕ) (x : Stage n) : Rel ⟨n, x⟩ ⟨n + 1, step n x⟩

/-- The countable direct limit with its quotient topology. -/
def Limit := Quot Rel

instance : TopologicalSpace Limit := inferInstanceAs (TopologicalSpace (Quot Rel))

instance : PSpace Limit := PSpace.of_isQuotientMap (isQuotientMap_quot_mk (r := Rel))

/-- The canonical map from a finite stage to the limit. -/
def toLimit (n : ℕ) (x : Stage n) : Limit := Quot.mk _ ⟨n, x⟩

/-- Each canonical map to the limit is continuous. -/
theorem continuous_toLimit (n : ℕ) : Continuous (toLimit n) :=
  continuous_quot_mk.comp continuous_sigmaMk

/-- The canonical maps agree along the bonding maps. -/
theorem toLimit_step (n : ℕ) (x : Stage n) :
    toLimit n x = toLimit (n + 1) (step n x) := Quot.sound (Rel.next n x)

/-- A continuous map on the next stage is constant on the preceding stage. -/
theorem apply_step_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y] [T1Space Y]
    (n : ℕ) {f : Stage (n + 1) → Y} (hf : Continuous f) (x y : Stage n) :
    f (step n x) = f (step n y) := apply_base_eq_allPairs hf x y

/-- A compatible distinguished point in every finite stage. -/
def point : (n : ℕ) → Stage n
  | 0 => MisraE0.apex false
  | n + 1 => step n (point n)

instance : Nonempty Limit := ⟨toLimit 0 (point 0)⟩

/-- All distinguished points have the same image in the limit. -/
theorem toLimit_point (n : ℕ) : toLimit n (point n) = toLimit 0 (point 0) := by
  induction n with
  | zero => rfl
  | succ n ih => exact (toLimit_step n (point n)).symm.trans ih

/-- Continuous maps from the limit to first-countable T₁ spaces are constant on each stage. -/
theorem apply_toLimit_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Limit → Y} (hf : Continuous f) (n : ℕ) (x y : Stage n) :
    f (toLimit n x) = f (toLimit n y) := by
  rw [toLimit_step n x, toLimit_step n y]
  exact apply_step_eq n (hf.comp (continuous_toLimit (n + 1))) x y

/-- Every continuous map from the limit to a first-countable T₁ space is constant. -/
theorem apply_eq {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [T1Space Y] {f : Limit → Y} (hf : Continuous f) (x y : Limit) : f x = f y := by
  have hp : ∀ z : Limit, f z = f (toLimit 0 (point 0)) := by
    intro z
    induction z using Quot.inductionOn with
    | h p =>
      rcases p with ⟨n, z⟩
      exact (apply_toLimit_eq hf n z (point n)).trans (congrArg f (toLimit_point n))
  exact (hp x).trans (hp y).symm

instance : StronglyConnectedSpace Limit where
  apply_eq_apply f x y := apply_eq f.continuous x y

instance : ConnectedSpace Limit where
  toNonempty := inferInstance
  toPreconnectedSpace := inferInstance

/-- A set-theoretic map back to the initial stage, with all fresh points sent to its apex. -/
def collapseToZero : (n : ℕ) → Stage n → Stage 0
  | 0 => id
  | n + 1 => fun x ↦ (oldLabel allPairs x).elim (point 0) (collapseToZero n)

/-- The set-theoretic collapse agrees along each bonding map. -/
theorem collapseToZero_step (n : ℕ) (x : Stage n) :
    collapseToZero (n + 1) (step n x) = collapseToZero n x := rfl

/-- The compatible collapse descends to a set-theoretic retraction of the limit. -/
def retractZero : Limit → Stage 0 :=
  Quot.lift (fun p : Σ n, Stage n ↦ collapseToZero p.1 p.2) (by
    intro a b h
    cases h
    rfl)

/-- The initial stage is not collapsed by the direct-limit equivalence relation. -/
theorem toLimit_zero_injective : Function.Injective (toLimit 0) := by
  intro x y h
  exact congrArg retractZero h

instance : Nontrivial Limit := by
  refine ⟨⟨toLimit 0 (MisraE0.apex false), toLimit 0 (MisraE0.apex true), ?_⟩⟩
  intro h
  have h' := toLimit_zero_injective h
  cases h'

end TopologyByExample.MisraAllPairs
end

/-! ## Hausdorffness of the all-pairs Misra limit -/

section
open Set Topology

namespace TopologyByExample.MisraAllPairs
open MisraAttachment

/-- Carry a point from one finite stage to any later stage. -/
def advance {n m : ℕ} (h : n ≤ m) (x : Stage n) : Stage m :=
  Nat.leRecOn h (fun {k} ↦ step k) x

@[simp] theorem advance_self (n : ℕ) (x : Stage n) : advance (le_refl n) x = x :=
  Nat.leRecOn_self x

/-- Advancing one more stage applies the bonding map. -/
theorem advance_succ {n m : ℕ} (h : n ≤ m) (x : Stage n) :
    advance (h.trans (Nat.le_succ m)) x = step m (advance h x) := Nat.leRecOn_succ h x

/-- Starting after the first bonding map gives the same later point. -/
theorem advance_succ_left {n m : ℕ} (h : n + 1 ≤ m) (x : Stage n) :
    advance h (step n x) = advance ((Nat.le_succ n).trans h) x :=
  Nat.leRecOn_succ_left x h

/-- Iterated bonding maps are continuous. -/
theorem continuous_advance {n m : ℕ} (h : n ≤ m) : Continuous (advance h) := by
  induction m, h using Nat.le_induction with
  | base =>
    have he : advance (le_refl n) = (id : Stage n → Stage n) := funext (advance_self n)
    rw [he]
    exact continuous_id
  | succ m h ih =>
    simpa only [show advance (h.trans (Nat.le_succ m)) = step m ∘ advance h from
      funext (advance_succ h)] using (isClosedEmbedding_step m).continuous.comp ih

/-- Advancing a point does not change its image in the limit. -/
theorem toLimit_advance {n m : ℕ} (h : n ≤ m) (x : Stage n) :
    toLimit m (advance h x) = toLimit n x := by
  induction m, h using Nat.le_induction with
  | base => simp only [advance_self]
  | succ m h ih =>
    rw [advance_succ h, ← toLimit_step]
    exact ih

/-- Extend a subset through all subsequent stages by apex tails. -/
noncomputable def forward {n m : ℕ} (h : n ≤ m) (U : Set (Stage n)) : Set (Stage m) :=
  Nat.leRecOn h (fun {k} V ↦ (tailPatch (allPairs (X := Stage k)) V ⊥).set) U

@[simp] theorem forward_self (n : ℕ) (U : Set (Stage n)) : forward (le_refl n) U = U :=
  Nat.leRecOn_self (motive := fun k ↦ Set (Stage k)) U

/-- The next extension is the tail patch of the current extension. -/
theorem forward_succ {n m : ℕ} (h : n ≤ m) (U : Set (Stage n)) :
    forward (h.trans (Nat.le_succ m)) U = (tailPatch allPairs (forward h U) ⊥).set :=
  Nat.leRecOn_succ (motive := fun k ↦ Set (Stage k)) h U

/-- Forward extensions of open sets are open. -/
theorem isOpen_forward {n m : ℕ} (h : n ≤ m) {U : Set (Stage n)} (hU : IsOpen U) :
    IsOpen (forward h U) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self] using hU
  | succ m h ih =>
    rw [forward_succ h]
    exact isOpen_tailPatch allPairs ih ⊥

/-- Forward extensions of disjoint sets remain disjoint. -/
theorem disjoint_forward {n m : ℕ} (h : n ≤ m) {U V : Set (Stage n)}
    (hUV : Disjoint U V) : Disjoint (forward h U) (forward h V) := by
  induction m, h using Nat.le_induction with
  | base => simpa only [forward_self] using hUV
  | succ m h ih =>
    rw [forward_succ h, forward_succ h]
    exact disjoint_tailPatch allPairs ih ⊥ ⊥

/-- A subset at one stage determines compatible subsets at all stages. -/
noncomputable def thread (n : ℕ) (U : Set (Stage n)) (k : ℕ) : Set (Stage k) :=
  if h : n ≤ k then forward h U else advance (Nat.le_of_lt (Nat.lt_of_not_ge h)) ⁻¹' U

@[simp] theorem thread_self (n : ℕ) (U : Set (Stage n)) : thread n U n = U := by
  simp [thread]

/-- Successive members of a thread have exactly matching traces. -/
theorem thread_compatible (n : ℕ) (U : Set (Stage n)) (k : ℕ) :
    step k ⁻¹' thread n U (k + 1) = thread n U k := by
  by_cases h : n ≤ k
  · rw [thread, dite_eq_left (h.trans (Nat.le_succ k)), thread, dite_eq_left h, forward_succ h]
    rfl
  · by_cases h' : n ≤ k + 1
    · have heq : n = k + 1 := by omega
      subst n
      rw [thread_self, thread, dite_eq_right h]
      congr 1
      funext x
      exact ((advance_succ (le_refl k) x).trans (congrArg (step k) (advance_self k x))).symm
    · rw [thread, dite_eq_right h', thread, dite_eq_right h]
      ext x
      exact congrArg (fun y ↦ y ∈ U) (advance_succ_left (by omega) x) |> Iff.of_eq

/-- Every member of the thread of an open set is open. -/
theorem isOpen_thread (n : ℕ) {U : Set (Stage n)} (hU : IsOpen U) (k : ℕ) :
    IsOpen (thread n U k) := by
  unfold thread
  split_ifs with h
  · exact isOpen_forward h hU
  · exact hU.preimage (continuous_advance _)

/-- Threads of disjoint sets are pointwise disjoint. -/
theorem disjoint_thread (n : ℕ) {U V : Set (Stage n)} (hUV : Disjoint U V) (k : ℕ) :
    Disjoint (thread n U k) (thread n V k) := by
  unfold thread
  split_ifs with h
  · exact disjoint_forward h hUV
  · exact hUV.preimage _

/-- Descend a compatible thread to a subset of the limit. -/
noncomputable def limitSet (n : ℕ) (U : Set (Stage n)) : Set Limit :=
  Set.ofPred <| Quot.lift (fun p : Σ k, Stage k ↦ p.2 ∈ thread n U p.1) (by
    intro a b h
    cases h with
    | next k x =>
      exact congrArg (fun V : Set (Stage k) ↦ x ∈ V) (thread_compatible n U k).symm)

/-- The trace of a limit subset on each stage is its thread member. -/
@[simp] theorem preimage_limitSet (n : ℕ) (U : Set (Stage n)) (k : ℕ) :
    toLimit k ⁻¹' limitSet n U = thread n U k := rfl

/-- The limit extension has the original prescribed trace. -/
theorem preimage_limitSet_self (n : ℕ) (U : Set (Stage n)) :
    toLimit n ⁻¹' limitSet n U = U := thread_self n U

/-- Open stage subsets extend to open limit subsets. -/
theorem isOpen_limitSet (n : ℕ) {U : Set (Stage n)} (hU : IsOpen U) :
    IsOpen (limitSet n U) := by
  apply (isQuotientMap_quot_mk (r := Rel)).isOpen_preimage.mp
  exact isOpen_sigma_iff.2 (isOpen_thread n hU)

/-- Disjoint stage subsets have disjoint limit extensions. -/
theorem disjoint_limitSet (n : ℕ) {U V : Set (Stage n)} (hUV : Disjoint U V) :
    Disjoint (limitSet n U) (limitSet n V) := by
  apply disjoint_left.2
  intro z
  induction z using Quot.inductionOn with
  | h p => exact fun hu hv ↦ disjoint_left.1 (disjoint_thread n hUV p.1) hu hv

instance : T2Space Limit where
  t2 x y hxy := by
    induction x using Quot.inductionOn with
    | h p =>
      induction y using Quot.inductionOn with
      | h q =>
        rcases p with ⟨n, a⟩
        rcases q with ⟨m, b⟩
        let k := max n m
        let a' := advance (le_max_left n m) a
        let b' := advance (le_max_right n m) b
        have ha : toLimit k a' = toLimit n a := toLimit_advance _ a
        have hb : toLimit k b' = toLimit m b := toLimit_advance _ b
        have hab : a' ≠ b' := by
          intro h
          exact hxy (ha.symm.trans ((congrArg (toLimit k) h).trans hb))
        obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
        refine ⟨limitSet k U, limitSet k V, isOpen_limitSet k hU,
          isOpen_limitSet k hV, ?_, ?_, disjoint_limitSet k hUV⟩
        · change toLimit n a ∈ limitSet k U
          rw [← ha]
          exact (show a' ∈ toLimit k ⁻¹' limitSet k U from
            (preimage_limitSet_self k U).symm ▸ haU)
        · change toLimit m b ∈ limitSet k V
          rw [← hb]
          exact (show b' ∈ toLimit k ⁻¹' limitSet k V from
            (preimage_limitSet_self k V).symm ▸ hbV)

/-- Each finite stage has its original topology as a subspace of the limit. -/
theorem isInducing_toLimit (n : ℕ) : IsInducing (toLimit n) := by
  constructor
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor
  · intro hU
    exact ⟨limitSet n U, isOpen_limitSet n hU, preimage_limitSet_self n U⟩
  · rintro ⟨V, hV, rfl⟩
    exact hV.preimage (continuous_toLimit n)

/-- No two points of a finite stage are identified in the limit. -/
theorem toLimit_injective (n : ℕ) : Function.Injective (toLimit n) := by
  intro x y h
  by_contra hxy
  let U : Set (Stage n) := {y}ᶜ
  have hx : toLimit n x ∈ limitSet n U := by
    change x ∈ toLimit n ⁻¹' limitSet n U
    rw [preimage_limitSet_self]
    exact hxy
  have hy : toLimit n y ∉ limitSet n U := by
    change y ∉ toLimit n ⁻¹' limitSet n U
    rw [preimage_limitSet_self]
    exact fun h ↦ h rfl
  exact hy (h ▸ hx)

/-- Every finite stage embeds into the limit. -/
theorem isEmbedding_toLimit (n : ℕ) : IsEmbedding (toLimit n) :=
  ⟨isInducing_toLimit n, toLimit_injective n⟩

end TopologyByExample.MisraAllPairs
end

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SolomonCovering
section _Consolidated_005

/-!
# Normality and countable metacompactness fail for Solomon's space

Full fibres over dense sets of levels force dense ordinary interiors in the
isolated traces. Disjoint rational and irrational fibres obstruct normality;
decreasing rational tails and the Baire theorem obstruct countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample

namespace Solomon

/-- A fixed ordinary interval of levels bounded away from the apex. -/
noncomputable abbrev Window := Ioo (1 / 4 : ℝ) (1 / 2)

/-- The window contains its midpoint. -/
instance : Nonempty Window := ⟨⟨3 / 8, by norm_num⟩⟩

/-- The window as a subset of the isolated interval. -/
def windowPoint (x : Window) : SolomonInterval :=
  ⟨x, lt_trans (by norm_num) x.property.1, lt_trans x.property.2 (by norm_num)⟩

/-- Its set-theoretic inclusion in the isolated stratum. -/
def windowIsolated (x : Window) : SolomonScattered := isolated (windowPoint x)

/-- All middle fibres with levels in a prescribed subset of the window. -/
def fibres (B : Set ℝ) : Set SolomonScattered :=
  middle '' {a : Middle | (a.1 : ℝ) ∈ Window ∧ (a.1 : ℝ) ∈ B}

/-- Every such collection of fibres is closed, independently of the level set. -/
theorem isClosed_fibres (B : Set ℝ) : IsClosed (fibres B) :=
  isClosed_middle_image ⟨1 / 2, by norm_num, fun _ ha ↦ ha.1.2.le⟩

/-- Dense levels of full fibres force dense ordinary interiors of their isolated trace. -/
theorem dense_window_trace_interior {B : Set ℝ} (hB : Dense B)
    {U : Set SolomonScattered} (hU : IsOpen U) (hBU : fibres B ⊆ U) :
    Dense ((fun x : Window ↦ (x : ℝ)) ⁻¹' interior (trace U)) := by
  apply dense_iff_inter_open.mpr
  intro V hV hVne
  have hVo : IsOpen ((fun x : Window ↦ (x : ℝ)) '' V) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap _ hV
  obtain ⟨r, hrV, hrB⟩ := dense_iff_inter_open.mp hB _ hVo (hVne.image _)
  obtain ⟨v, hv, rfl⟩ := hrV
  have hcl : (v : ℝ) ∈ closure (interior (trace U)) := by
    apply mem_closure_interior_trace hU (windowPoint v)
    intro s
    exact hBU ⟨⟨windowPoint v, s⟩, ⟨v.property, hrB⟩, rfl⟩
  obtain ⟨x, ⟨w, hw, rfl⟩, hx⟩ := mem_closure_iff.mp hcl _ hVo ⟨v, hv, rfl⟩
  exact ⟨w, hw, hx⟩

/-- The ordinary interior of each relevant preimage is dense; no continuity of
`windowIsolated` is used. -/
theorem dense_window_preimage_interior {B : Set ℝ} (hB : Dense B)
    {U : Set SolomonScattered} (hU : IsOpen U) (hBU : fibres B ⊆ U) :
    Dense (interior (windowIsolated ⁻¹' U)) := by
  apply (dense_window_trace_interior hB hU hBU).mono
  apply interior_maximal _ (isOpen_interior.preimage continuous_subtypeVal)
  intro x hx
  exact mem_trace.mp (interior_subset hx)

/-- Rational and irrational level fibres cannot have disjoint open neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace SolomonScattered := by
  intro h
  let := h
  have hdis : Disjoint (fibres (range ((↑) : ℚ → ℝ))) (fibres {x | Irrational x}) := by
    apply disjoint_left.mpr
    rintro x ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
    have hba' : b = a := middle.inj hba
    subst b
    exact hb.2 ha.2
  obtain ⟨U, V, hU, hV, hRU, hIV, hUV⟩ :=
    normal_separation (isClosed_fibres _) (isClosed_fibres _) hdis
  have hUd := dense_window_preimage_interior Rat.denseRange_cast hU hRU
  have hVd := dense_window_preimage_interior dense_irrational hV hIV
  obtain ⟨x, hxU, hxV⟩ := (hUd.inter_of_isOpen_left hVd isOpen_interior).nonempty
  exact hUV.le_bot ⟨show x ∈ windowIsolated ⁻¹' U from interior_subset hxU,
    show x ∈ windowIsolated ⁻¹' V from interior_subset hxV⟩

/-- Rational levels remaining after finitely many encoded rationals are removed. -/
def rationalLevels (n : ℕ) : Set ℝ :=
  ((↑) : ℚ → ℝ) '' {q | n ≤ Encodable.encode q}

/-- Every rational tail remains dense in the usual real line. -/
theorem dense_rationalLevels (n : ℕ) : Dense (rationalLevels n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨q, ?_, rfl⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The corresponding closed fibre sets decrease. -/
theorem antitone_rationalFibres : Antitone (fun n ↦ fibres (rationalLevels n)) := by
  intro m n hmn
  rintro x ⟨a, ha, rfl⟩
  obtain ⟨q, hq, hqa⟩ := ha.2
  exact ⟨a, ⟨ha.1, q, hmn.trans hq, hqa⟩, rfl⟩

/-- No middle point remains in every rational fibre tail. -/
theorem iInter_rationalFibres : ⋂ n, fibres (rationalLevels n) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨a, ha, rfl⟩ := mem_iInter.mp hx 0
  obtain ⟨q, _, hqa⟩ := ha.2
  obtain ⟨b, hb, hba⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have hba' : b = a := middle.inj hba
  subst b
  obtain ⟨p, hp, hpa⟩ := hb.2
  have hpq : p = q := Rat.cast_injective (hpa.trans hqa.symm)
  subst p
  change Encodable.encode q + 1 ≤ Encodable.encode q at hp
  omega

/-- Solomon's scattered space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace SolomonScattered := by
  let : BaireSpace Window := isOpen_Ioo.baireSpace
  apply not_countablyMetacompactSpace_of_dense_interiors windowIsolated
    (fun n ↦ fibres (rationalLevels n)) (fun _ ↦ isClosed_fibres _)
    antitone_rationalFibres iInter_rationalFibres
  intro n U hU hFU
  exact dense_window_preimage_interior (dense_rationalLevels n) hU hFU

end Solomon
end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.SolomonScattered
section _Consolidated_006

/-!
# The principal properties of Solomon's scattered space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.SolomonScattered

/-- Solomon's space is Hausdorff. -/
theorem t2Space : T2Space SolomonScattered := inferInstance

/-- Solomon's space is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace SolomonScattered := inferInstance

/-- Solomon's space is scattered. -/
theorem scatteredSpace : ScatteredSpace SolomonScattered := inferInstance

/-- Solomon's space is totally separated. -/
theorem totallySeparatedSpace : TotallySeparatedSpace SolomonScattered := inferInstance

/-- Solomon's space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace SolomonScattered :=
  Solomon.not_zeroDimensionalSpace

/-- Solomon's space is not normal. -/
theorem not_normalSpace : ¬ NormalSpace SolomonScattered := Solomon.not_normalSpace

/-- Solomon's space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace SolomonScattered :=
  Solomon.not_countablyMetacompactSpace

end TopologyByExample.SolomonScattered

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.SpikeSpace
section _Consolidated_007

/-!
# Spike spaces

Let `X` be a topological space and `D` a set of points of `X`. The *spike space* `SpikeSpace D`
consists of the points of `X` together with a sequence of new isolated points `spike d k`
(`k : ℕ`) for every `d ∈ D`. A set `O` is open when

* every point `x` of `X` in `O` has a neighbourhood `V` in `X` all of whose points *outside `D`*
  lie in `O`, and
* for every `d ∈ D` in `O`, the spikes `spike d k` lie in `O` for all large `k`.

So the points of `D` become a closed discrete set, a point of `D` no longer lies in the
neighbourhoods of the other points, and the sequence of spikes at `d` converges to `d`. The spikes
are what makes the space semiregular: a regular open set containing a neighbourhood of `d` must
contain a tail of the spikes at `d`.

## Main results

For a general space `X`:

* `SpikeSpace.continuous_proj`: the projection to `X` is continuous.
* `SpikeSpace.totallySeparatedSpace`: the spike space of a totally separated space is totally
  separated.
* `SpikeSpace.semiregularSpace`: if `X` is semiregular and the complement of `D` is dense, then
  the spike space is semiregular.
* `SpikeSpace.secondCountableTopology`: if `X` is second countable and `D` is countable, then the
  spike space is second countable.
* `SpikeSpace.not_regularSpace`: if the complement of `D` is dense and `D` has a point that is
  not isolated in `D`, then the spike space is not regular.
* `SpikeSpace.not_countablyMetacompactSpace`: if `X` is a nonempty Baire `T₁` space without
  isolated points and `D` is countable and dense, then the spike space is not countably
  metacompact.

The *Cantor spike space* `CantorSpike` is the spike space of the Cantor set `ℕ → Bool` over the
range of a dense sequence. It is second countable (so hereditarily separable, hereditarily
Lindelöf and with a σ-locally finite base), totally separated (so Hausdorff) and semiregular, but
it is neither regular nor countably metacompact (so not metacompact).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The spike space of a topological space `X` over a set `D`: the points of `X` together with a
sequence of isolated points converging to each point of `D`, where the neighbourhoods of a point
omit the other points of `D`. -/
inductive SpikeSpace (D : Set X) : Type u
  /-- A point of the original space. -/
  | pt : X → SpikeSpace D
  /-- The `k`-th spike at the point `d` of `D`. -/
  | spike : D → ℕ → SpikeSpace D

namespace SpikeSpace

variable {D : Set X} {V W : Set X}

instance : TopologicalSpace (SpikeSpace D) where
  IsOpen O := (∀ x, pt x ∈ O → ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∉ D → pt y ∈ O) ∧
    ∀ d : D, pt (d : X) ∈ O → ∃ m, ∀ k ≥ m, spike d k ∈ O
  isOpen_univ := ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ ↦ mem_univ _⟩,
    fun _ _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs1, hs2⟩ ⟨ht1, ht2⟩
    refine ⟨fun x hx ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨V, hV, hxV, hVs⟩ := hs1 x hx.1
      obtain ⟨W, hW, hxW, hWt⟩ := ht1 x hx.2
      exact ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, fun y hy hyD ↦ ⟨hVs y hy.1 hyD, hWt y hy.2 hyD⟩⟩
    · obtain ⟨m, hm⟩ := hs2 d hd.1
      obtain ⟨n, hn⟩ := ht2 d hd.2
      exact ⟨max m n, fun k hk ↦ ⟨hm k (le_trans (le_max_left _ _) hk),
        hn k (le_trans (le_max_right _ _) hk)⟩⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨fun x hx ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨s, hsS, hxs⟩ := hx
      obtain ⟨V, hV, hxV, hVs⟩ := (hS s hsS).1 x hxs
      exact ⟨V, hV, hxV, fun y hy hyD ↦ ⟨s, hsS, hVs y hy hyD⟩⟩
    · obtain ⟨s, hsS, hxs⟩ := hd
      obtain ⟨m, hm⟩ := (hS s hsS).2 d hxs
      exact ⟨m, fun k hk ↦ ⟨s, hsS, hm k hk⟩⟩

/-- A set is open in the spike space when each of its points of `X` has a neighbourhood in `X`
whose points outside `D` belong to the set, and it contains a tail of the spikes at each of its
points of `D`. -/
theorem isOpen_iff {O : Set (SpikeSpace D)} :
    IsOpen O ↔ (∀ x, pt x ∈ O → ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∉ D → pt y ∈ O) ∧
      ∀ d : D, pt (d : X) ∈ O → ∃ m, ∀ k ≥ m, spike d k ∈ O :=
  Iff.rfl

/-- The projection of the spike space onto the original space, sending each spike to the point
it is attached to. -/
def proj : SpikeSpace D → X
  | pt x => x
  | spike d _ => d

omit [TopologicalSpace X] in
/-- The projection fixes the points of the original space. -/
@[simp] theorem proj_pt (x : X) : proj (pt x : SpikeSpace D) = x := rfl

omit [TopologicalSpace X] in
/-- The projection sends a spike to the point it is attached to. -/
@[simp] theorem proj_spike (d : D) (k : ℕ) : proj (spike d k) = d := rfl

/-- The projection of the spike space onto the original space is continuous. -/
theorem continuous_proj : Continuous (proj : SpikeSpace D → X) :=
  continuous_def.2 fun V hV ↦ isOpen_iff.2
    ⟨fun _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩, fun _ hd ↦ ⟨0, fun _ _ ↦ hd⟩⟩

/-- Every spike is an isolated point. -/
theorem isOpen_singleton_spike (d : D) (k : ℕ) : IsOpen ({spike d k} : Set (SpikeSpace D)) :=
  isOpen_iff.2 ⟨fun _ hx ↦ (nomatch mem_singleton_iff.1 hx),
    fun _ hd ↦ (nomatch mem_singleton_iff.1 hd)⟩

/-- Every spike is a closed point. -/
theorem isClosed_singleton_spike (d : D) (k : ℕ) :
    IsClosed ({spike d k} : Set (SpikeSpace D)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x,
    fun y _ _ hy ↦ (nomatch mem_singleton_iff.1 hy)⟩, fun d' _ ↦ ⟨k + 1, fun j hj hmem ↦ ?_⟩⟩)
  have h : j = k := (spike.inj (mem_singleton_iff.1 hmem)).2
  omega

/-- A spike in the closure of a set belongs to the set. -/
theorem spike_mem_of_mem_closure {G : Set (SpikeSpace D)} {d : D} {k : ℕ}
    (h : spike d k ∈ closure G) : spike d k ∈ G := by
  obtain ⟨p, hp, hpG⟩ := mem_closure_iff.1 h _ (isOpen_singleton_spike d k) (mem_singleton _)
  rwa [mem_singleton_iff.1 hp] at hpG

/-- Every set of points of `D` is closed in the spike space. -/
theorem isClosed_image_pt {E : Set X} (hE : E ⊆ D) :
    IsClosed (pt '' E : Set (SpikeSpace D)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x,
    fun y _ hyD ↦ ?_⟩, fun d _ ↦ ⟨0, fun k _ ↦ ?_⟩⟩)
  · rintro ⟨z, hz, hzy⟩
    exact hyD (pt.inj hzy ▸ hE hz)
  · rintro ⟨z, -, hz⟩
    exact nomatch hz

/-- The points of an open set of `X` that lie outside `D`, as a subset of the spike space. -/
def irr (D : Set X) (V : Set X) : Set (SpikeSpace D) :=
  {p | match p with
    | pt x => x ∈ V ∧ x ∉ D
    | spike _ _ => False}

/-- The basic neighbourhood of a point `d` of `D`: the point itself, the points of `V` outside
`D`, and the spikes at `d` from the `m`-th onwards. -/
def basic (V : Set X) (d : D) (m : ℕ) : Set (SpikeSpace D) :=
  {p | match p with
    | pt x => x = d ∨ (x ∈ V ∧ x ∉ D)
    | spike d' k => d' = d ∧ m ≤ k}

/-- The points outside `D` of an open set of `X` form an open set of the spike space. -/
theorem isOpen_irr (hV : IsOpen V) : IsOpen (irr D V) :=
  isOpen_iff.2 ⟨fun _ hx ↦ ⟨V, hV, hx.1, fun _ hy hyD ↦ ⟨hy, hyD⟩⟩,
    fun d hd ↦ absurd d.property hd.2⟩

/-- The basic neighbourhoods of the points of `D` are open. -/
theorem isOpen_basic (hV : IsOpen V) {d : D} (hd : (d : X) ∈ V) (m : ℕ) :
    IsOpen (basic V d m) := by
  refine isOpen_iff.2 ⟨fun x hx ↦ ?_, fun d' hd' ↦ ?_⟩
  · have hxV : x ∈ V := by
      rcases hx with rfl | hx
      exacts [hd, hx.1]
    exact ⟨V, hV, hxV, fun y hy hyD ↦ Or.inr ⟨hy, hyD⟩⟩
  · rcases hd' with h | h
    · exact ⟨m, fun k hk ↦ ⟨Subtype.ext h, hk⟩⟩
    · exact absurd d'.property h.2

omit [TopologicalSpace X] in
/-- The set of points outside `D` of a set `V` is monotone in `V`. -/
theorem irr_mono (h : V ⊆ W) : irr D V ⊆ irr D W := by
  rintro (x | ⟨d, k⟩) hp
  · exact ⟨h hp.1, hp.2⟩
  · exact hp

omit [TopologicalSpace X] in
/-- The basic neighbourhoods of a point of `D` are monotone in the set `V`. -/
theorem basic_mono (h : V ⊆ W) (d : D) (m : ℕ) : basic V d m ⊆ basic W d m := by
  rintro (x | ⟨d', k⟩) hp
  · exact hp.imp_right fun hx ↦ ⟨h hx.1, hx.2⟩
  · exact hp

omit [TopologicalSpace X] in
/-- The points of `V` outside `D` lie over `V`. -/
theorem irr_subset_preimage_proj : irr D V ⊆ proj ⁻¹' V := by
  rintro (x | ⟨d, k⟩) hp
  · exact hp.1
  · exact hp.elim

omit [TopologicalSpace X] in
/-- A basic neighbourhood of a point of `V ∩ D` lies over `V`. -/
theorem basic_subset_preimage_proj {d : D} (hd : (d : X) ∈ V) (m : ℕ) :
    basic V d m ⊆ proj ⁻¹' V := by
  rintro (x | ⟨d', k⟩) hp
  · rcases hp with rfl | hx
    exacts [hd, hx.1]
  · obtain ⟨rfl, -⟩ := hp
    exact hd

/-- Every open set of the spike space containing a point `x` of `X` contains the points outside
`D` of a neighbourhood of `x`. -/
theorem exists_irr_subset {O : Set (SpikeSpace D)} (hO : IsOpen O) {x : X} (hx : pt x ∈ O) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ irr D V ⊆ O := by
  obtain ⟨V, hV, hxV, h⟩ := (isOpen_iff.1 hO).1 x hx
  refine ⟨V, hV, hxV, ?_⟩
  rintro (y | ⟨d, k⟩) hy
  · exact h y hy.1 hy.2
  · exact hy.elim

/-- Every open set of the spike space containing a point `d` of `D` contains a basic
neighbourhood of `d`. -/
theorem exists_basic_subset {O : Set (SpikeSpace D)} (hO : IsOpen O) {d : D}
    (hd : pt (d : X) ∈ O) : ∃ V, IsOpen V ∧ (d : X) ∈ V ∧ ∃ m, basic V d m ⊆ O := by
  obtain ⟨V, hV, hdV, h⟩ := (isOpen_iff.1 hO).1 d hd
  obtain ⟨m, hm⟩ := (isOpen_iff.1 hO).2 d hd
  refine ⟨V, hV, hdV, m, ?_⟩
  rintro (y | ⟨d', k⟩) hy
  · rcases hy with rfl | hy
    · exact hd
    · exact h y hy.1 hy.2
  · obtain ⟨rfl, hk⟩ := hy
    exact hm k hk

/-- If the complement of `D` is dense, every point of an open set `V` of `X` lies in the closure
of the points of `V` outside `D`, also in the spike space. -/
theorem pt_mem_closure_irr (hDc : Dense Dᶜ) (hV : IsOpen V) {x : X} (hx : x ∈ V) :
    pt x ∈ closure (irr D V) := by
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨W, hW, hxW, hWO⟩ := exists_irr_subset hO hxO
  obtain ⟨z, hz, hzD⟩ := hDc.inter_open_nonempty (W ∩ V) (hW.inter hV) ⟨x, hxW, hx⟩
  exact ⟨pt z, hWO ⟨hz.1, hzD⟩, hz.2, hzD⟩

/-! ### Separation -/

/-- The spike space of a totally separated space is totally separated. -/
theorem totallySeparatedSpace [TotallySeparatedSpace X] :
    TotallySeparatedSpace (SpikeSpace D) := by
  have hspike : ∀ (d : D) (k : ℕ), IsClopen ({spike d k} : Set (SpikeSpace D)) := fun d k ↦
    ⟨isClosed_singleton_spike d k, isOpen_singleton_spike d k⟩
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun p q hpq ↦ ?_
  by_cases h : proj p = proj q
  · rcases p with x | ⟨d, k⟩
    · rcases q with y | ⟨d', k'⟩
      · exact absurd (congrArg pt h) hpq
      · exact ⟨{spike d' k'}ᶜ, (hspike d' k').compl, hpq, fun hq ↦ hq (mem_singleton _)⟩
    · exact ⟨{spike d k}, hspike d k, mem_singleton _, fun hq ↦ hpq (mem_singleton_iff.1 hq).symm⟩
  · obtain ⟨U, hU, hpU, hqU⟩ := exists_isClopen_of_totally_separated h
    exact ⟨proj ⁻¹' U, hU.preimage continuous_proj, hpU, hqU⟩

/-! ### Semiregularity -/

/-- If `V` is regular open in `X`, the complement of `D` is dense and `G` lies over `V`, then a
point of `X` in the interior of the closure of `G` lies in `V`. -/
theorem mem_of_pt_mem_interior_closure {G : Set (SpikeSpace D)} (hDc : Dense Dᶜ)
    (hV : interior (closure V) = V) (hG : G ⊆ proj ⁻¹' V) {x : X}
    (hx : pt x ∈ interior (closure G)) : x ∈ V := by
  obtain ⟨W, hW, hxW, hWI⟩ := exists_irr_subset isOpen_interior hx
  have hcl : closure G ⊆ proj ⁻¹' closure V :=
    closure_minimal (hG.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage continuous_proj)
  have hWV : W ⊆ closure V := by
    refine (hDc.open_subset_closure_inter hW).trans (closure_minimal ?_ isClosed_closure)
    rintro z ⟨hzW, hzD⟩
    exact hcl (interior_subset (hWI (show pt z ∈ irr D W from ⟨hzW, hzD⟩)))
  rw [← hV]
  exact mem_interior.2 ⟨W, hWV, hW, hxW⟩

/-- Over a regular open set, the set of points outside `D` is regular open in the spike space. -/
theorem interior_closure_irr (hDc : Dense Dᶜ) (hV : interior (closure V) = V) :
    interior (closure (irr D V)) = irr D V := by
  have hVo : IsOpen V := hV ▸ isOpen_interior
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_irr hVo))
  rintro (x | ⟨d, k⟩) hp
  · have hxV := mem_of_pt_mem_interior_closure hDc hV irr_subset_preimage_proj hp
    refine ⟨hxV, fun hxD ↦ ?_⟩
    obtain ⟨m, hm⟩ := (isOpen_iff.1 isOpen_interior).2 ⟨x, hxD⟩ hp
    exact spike_mem_of_mem_closure (interior_subset (hm m le_rfl))
  · exact spike_mem_of_mem_closure (interior_subset hp)

/-- Over a regular open set, the basic neighbourhoods of the points of `D` are regular open in
the spike space. -/
theorem interior_closure_basic (hDc : Dense Dᶜ) (hV : interior (closure V) = V) {d : D}
    (hd : (d : X) ∈ V) (m : ℕ) : interior (closure (basic V d m)) = basic V d m := by
  have hVo : IsOpen V := hV ▸ isOpen_interior
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_basic hVo hd m))
  rintro (x | ⟨d', k⟩) hp
  · have hxV := mem_of_pt_mem_interior_closure hDc hV (basic_subset_preimage_proj hd m) hp
    by_cases hxD : x ∈ D
    · obtain ⟨m', hm'⟩ := (isOpen_iff.1 isOpen_interior).2 ⟨x, hxD⟩ hp
      have h : (⟨x, hxD⟩ : D) = d ∧ m ≤ m' :=
        spike_mem_of_mem_closure (interior_subset (hm' m' le_rfl))
      exact Or.inl (congrArg Subtype.val h.1)
    · exact Or.inr ⟨hxV, hxD⟩
  · exact spike_mem_of_mem_closure (interior_subset hp)

/-- The spike space of a semiregular space over a set with dense complement is semiregular. -/
theorem semiregularSpace [SemiregularSpace X] (hDc : Dense Dᶜ) :
    SemiregularSpace (SpikeSpace D) := by
  have hB := SemiregularSpace.isTopologicalBasis (X := X)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun p O hp hO ↦ ?_⟩
  · rw [← (show interior (closure s) = s from hs)]
    exact isOpen_interior
  · rcases p with x | ⟨d, k⟩
    · by_cases hxD : x ∈ D
      · obtain ⟨V, hV, hdV, m, hsub⟩ := exists_basic_subset hO (d := ⟨x, hxD⟩) hp
        obtain ⟨W, hW, hxW, hWV⟩ := hB.exists_subset_of_mem_open hdV hV
        exact ⟨basic W ⟨x, hxD⟩ m, interior_closure_basic hDc hW hxW m, Or.inl rfl,
          (basic_mono hWV _ m).trans hsub⟩
      · obtain ⟨V, hV, hxV, hsub⟩ := exists_irr_subset hO hp
        obtain ⟨W, hW, hxW, hWV⟩ := hB.exists_subset_of_mem_open hxV hV
        exact ⟨irr D W, interior_closure_irr hDc hW, ⟨hxW, hxD⟩, (irr_mono hWV).trans hsub⟩
    · refine ⟨{spike d k}, ?_, mem_singleton _, singleton_subset_iff.2 hp⟩
      change interior (closure {spike d k}) = {spike d k}
      rw [(isClosed_singleton_spike d k).closure_eq, (isOpen_singleton_spike d k).interior_eq]

/-! ### Countability -/

/-- The spike space of a second countable space over a countable set is second countable. -/
theorem secondCountableTopology [SecondCountableTopology X] (hD : D.Countable) :
    SecondCountableTopology (SpikeSpace D) := by
  have := hD.to_subtype
  have := (countable_countableBasis X).to_subtype
  let B : Set (Set (SpikeSpace D)) :=
    (range (fun q : D × ℕ ↦ ({spike q.1 q.2} : Set (SpikeSpace D))) ∪
      range (fun V : countableBasis X ↦ irr D (V : Set X))) ∪
    {s | ∃ V ∈ countableBasis X, ∃ d : D, ∃ m : ℕ, (d : X) ∈ V ∧ s = basic V d m}
  have hBc : B.Countable := by
    refine ((countable_range _).union (countable_range _)).union ?_
    refine (countable_range
      (fun q : countableBasis X × D × ℕ ↦ basic (q.1 : Set X) q.2.1 q.2.2)).mono ?_
    rintro s ⟨V, hV, d, m, -, rfl⟩
    exact ⟨⟨⟨V, hV⟩, d, m⟩, rfl⟩
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s ((⟨q, rfl⟩ | ⟨V, rfl⟩) | ⟨V, hV, d, m, hd, rfl⟩)
      · exact isOpen_singleton_spike _ _
      · exact isOpen_irr (isOpen_of_mem_countableBasis V.property)
      · exact isOpen_basic (isOpen_of_mem_countableBasis hV) hd m
    · rintro (x | ⟨d, k⟩) O hp hO
      · by_cases hxD : x ∈ D
        · obtain ⟨V, hV, hdV, m, hsub⟩ := exists_basic_subset hO (d := ⟨x, hxD⟩) hp
          obtain ⟨W, hW, hxW, hWV⟩ :=
            (isBasis_countableBasis X).exists_subset_of_mem_open hdV hV
          exact ⟨_, Or.inr ⟨W, hW, ⟨x, hxD⟩, m, hxW, rfl⟩, Or.inl rfl,
            (basic_mono hWV _ m).trans hsub⟩
        · obtain ⟨V, hV, hxV, hsub⟩ := exists_irr_subset hO hp
          obtain ⟨W, hW, hxW, hWV⟩ :=
            (isBasis_countableBasis X).exists_subset_of_mem_open hxV hV
          exact ⟨_, Or.inl (Or.inr ⟨⟨W, hW⟩, rfl⟩), ⟨hxW, hxD⟩, (irr_mono hWV).trans hsub⟩
      · exact ⟨_, Or.inl (Or.inl ⟨(d, k), rfl⟩), mem_singleton _, singleton_subset_iff.2 hp⟩
  exact hB.secondCountableTopology hBc

/-! ### Failure of regularity and of countable metacompactness -/

/-- If the complement of `D` is dense and some point of `D` is a limit of other points of `D`,
then the spike space is not regular: the closure of every neighbourhood of that point contains
other points of `D`. -/
theorem not_regularSpace (hDc : Dense Dᶜ) {d : X} (hd : d ∈ D) (hacc : d ∈ closure (D \ {d})) :
    ¬RegularSpace (SpikeSpace D) := by
  intro hreg
  have hG : basic univ ⟨d, hd⟩ 0 ∈ 𝓝 (pt d : SpikeSpace D) :=
    (isOpen_basic isOpen_univ (mem_univ _) 0).mem_nhds (Or.inl rfl)
  obtain ⟨C, ⟨hC, hCc⟩, hCG⟩ := (closed_nhds_basis (pt d : SpikeSpace D)).mem_iff.1 hG
  obtain ⟨V, hV, hdV, hVC⟩ := exists_irr_subset isOpen_interior (mem_interior_iff_mem_nhds.2 hC)
  obtain ⟨d', hd'V, hd'D, hne⟩ := mem_closure_iff.1 hacc V hV hdV
  have h1 : pt d' ∈ closure (irr D V) := pt_mem_closure_irr hDc hV hd'V
  have h2 : pt d' ∈ C := hCc.closure_subset_iff.2 (hVC.trans interior_subset) h1
  rcases hCG h2 with h | h
  · exact hne h
  · exact h.2 hd'D

/-- If `X` is a nonempty Baire `T₁` space without isolated points and `D` is countable and
dense, the spike space is not countably metacompact: a decreasing sequence of cofinite subsets
of `D` with empty intersection consists of closed sets, but any open sets containing them have
a common point outside `D`. -/
theorem not_countablyMetacompactSpace [T1Space X] [BaireSpace X] [Nonempty X]
    [PerfectSpace X] (hD : D.Countable) (hDd : Dense D) :
    ¬CountablyMetacompactSpace (SpikeSpace D) := by
  intro hcm
  obtain ⟨g, hg⟩ := hD.exists_eq_range hDd.nonempty
  let F : ℕ → Set (SpikeSpace D) := fun n ↦ pt '' (D \ g '' Iio n)
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ isClosed_image_pt sdiff_subset
  have hFm : Antitone F := fun m n hmn ↦
    image_mono (sdiff_subset_sdiff_right (image_mono (Iio_subset_Iio hmn)))
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
    obtain ⟨y, hy, rfl⟩ := mem_iInter.1 hp 0
    obtain ⟨i, rfl⟩ : y ∈ range g := hg ▸ hy.1
    obtain ⟨z, hz, hzy⟩ := mem_iInter.1 hp (i + 1)
    exact hz.2 ⟨i, Nat.lt_succ_self i, (pt.inj hzy).symm⟩
  obtain ⟨U, hUo, hFU, hU⟩ := exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  let V : ℕ → Set X := fun n ↦ ⋃₀ {W | IsOpen W ∧ irr D W ⊆ U n}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦ isOpen_sUnion fun W hW ↦ hW.1
  have hVd : ∀ n, Dense (V n) := fun n ↦ by
    refine (hDd.sdiff_finite ((finite_Iio n).image g)).mono fun y hy ↦ ?_
    obtain ⟨W, hW, hyW, hWU⟩ := exists_irr_subset (hUo n) (hFU n (mem_image_of_mem pt hy))
    exact ⟨W, ⟨hW, hWU⟩, hyW⟩
  have hdense : Dense (⋂ n, V n ∩ {g n}ᶜ) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hVo n).inter isOpen_compl_singleton)
      fun n ↦ (hVd n).inter_of_isOpen_left (dense_compl_singleton (g n)) (hVo n)
  obtain ⟨x, hx⟩ := hdense.nonempty
  have hxD : x ∉ D := by
    rw [hg]
    rintro ⟨n, rfl⟩
    exact (mem_iInter.1 hx n).2 rfl
  have hmem : pt x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
    obtain ⟨W, ⟨-, hWU⟩, hxW⟩ := (mem_iInter.1 hx n).1
    exact hWU ⟨hxW, hxD⟩
  rw [hU] at hmem
  exact hmem

end SpikeSpace

/-! ### The Cantor spike space -/

/-- A countable dense subset of the Cantor set: the range of a dense sequence. -/
noncomputable def cantorDense : Set (ℕ → Bool) := range (denseSeq (ℕ → Bool))

/-- The chosen dense subset of the Cantor set is countable. -/
theorem countable_cantorDense : cantorDense.Countable := countable_range _

/-- The chosen subset of the Cantor set is dense. -/
theorem dense_cantorDense : Dense cantorDense := denseRange_denseSeq _

/-- The complement of the chosen countable dense subset of the Cantor set is dense. -/
theorem dense_compl_cantorDense : Dense cantorDenseᶜ :=
  dense_compl_of_countable_of_baireSpace countable_cantorDense

/-- The Cantor spike space: the Cantor set in which the points of a countable dense set `D` are
removed from the neighbourhoods of all other points, with a sequence of isolated points
converging to each point of `D`. -/
abbrev CantorSpike : Type := SpikeSpace cantorDense

namespace CantorSpike

instance : SecondCountableTopology CantorSpike :=
  SpikeSpace.secondCountableTopology countable_cantorDense

instance : TotallySeparatedSpace CantorSpike := SpikeSpace.totallySeparatedSpace

instance : SemiregularSpace CantorSpike := SpikeSpace.semiregularSpace dense_compl_cantorDense

instance : HereditarilySeparableSpace CantorSpike :=
  CompactHausdorff.secondCountable_hereditarilySeparable

/-- The Cantor spike space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace CantorSpike :=
  SpikeSpace.not_countablyMetacompactSpace countable_cantorDense dense_cantorDense

/-- The Cantor spike space is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace CantorSpike := fun _ ↦
  not_countablyMetacompactSpace inferInstance

/-- The Cantor spike space is not regular. -/
theorem not_regularSpace : ¬RegularSpace CantorSpike := by
  have hd : denseSeq (ℕ → Bool) 0 ∈ cantorDense := mem_range_self 0
  refine SpikeSpace.not_regularSpace dense_compl_cantorDense hd ?_
  rw [(dense_cantorDense.sdiff_singleton _).closure_eq]
  exact mem_univ _

end CantorSpike

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.StationaryGraphQuotients
section _Consolidated_008

/-!
# Collapsed endpoint fibres of a stationary graph

Collapsing the zero fibre gives a totally separated scattered space without a clopen base.
Collapsing both endpoint fibres separately gives a scattered space that fails total
separation. Both quotients are normal, Hausdorff and countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
namespace TopologyByExample.StationaryGraph
open Conj3ScatteredNormalZD


/-- Countable metacompactness passes to a quotient which is a homeomorphism off
finitely many exceptional image points, provided their preimage is closed. -/
private theorem cmc_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyMetacompactSpace X] (q : X → Y) (hq : Continuous q) (hs : Surjective q)
    {E : Set Y} (hE : E.Finite)
    (hinj : InjOn q (q ⁻¹' E)ᶜ)
    (hop : ∀ U : Set X, IsOpen U → IsOpen (q '' (U \ q ⁻¹' E))) :
    CountablyMetacompactSpace Y := by
  classical
  refine ⟨fun U hUc hUo hc ↦ ?_⟩
  obtain ⟨C,hCU,hCf,hEC⟩ := hE.isCompact.elim_finite_subcover_image (c := id) hUo
    (by simpa only [id, ← sUnion_eq_biUnion, hc] using subset_univ E)
  have he : E ⊆ ⋃₀ C := by simpa only [id, ← sUnion_eq_biUnion] using hEC
  obtain ⟨V,hV,hcov,hpf,href⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage q '' U) (hUc.image _) (by
      rintro _ ⟨u,hu,rfl⟩
      exact (hUo u hu).preimage hq) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u,hu,hxu⟩ := mem_sUnion.mp (hc ▸ mem_univ (q x))
      exact mem_sUnion.mpr ⟨q ⁻¹' u,mem_image_of_mem _ hu,hxu⟩)
  let g (v : Set X) := q '' (v \ q ⁻¹' E)
  refine ⟨C ∪ g '' V,?_,?_,?_,?_⟩
  · rintro _ (hw | ⟨v,hv,rfl⟩)
    · exact hUo _ (hCU hw)
    · exact hop v (hV v hv)
  · apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ E
    · obtain ⟨w,hw,hyw⟩ := mem_sUnion.mp (he hy)
      exact mem_sUnion.mpr ⟨w,Or.inl hw,hyw⟩
    · obtain ⟨x,rfl⟩ := hs y
      obtain ⟨v,hv,hx⟩ := mem_sUnion.mp (hcov ▸ mem_univ x)
      exact mem_sUnion.mpr ⟨g v,Or.inr (mem_image_of_mem g hv),x,⟨hx,hy⟩,rfl⟩
  · intro y
    obtain ⟨x,rfl⟩ := hs y
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hCf.union (((hpf x).image Subtype.val).image g)).subset
    rintro _ ⟨⟨w,hw⟩,hx,rfl⟩
    rcases hw with hw | ⟨v,hv,rfl⟩
    · exact Or.inl hw
    · obtain ⟨z,⟨hz,he⟩,hqz⟩ := hx
      have e : z = x := hinj he (fun hx ↦ he (show q z ∈ E from hqz ▸ hx)) hqz
      exact Or.inr ⟨v,⟨⟨v,hv⟩,e ▸ hz,rfl⟩,rfl⟩
  · rintro _ (hw | ⟨v,hv,rfl⟩)
    · exact ⟨_,hCU hw,subset_rfl⟩
    · obtain ⟨_,⟨u,hu,rfl⟩,hsub⟩ := href v hv
      exact ⟨u,hu,image_subset_iff.mpr (sdiff_subset.trans hsub)⟩

/-- The stationary graph on the successor of the successor of the continuum. -/
abbrev Base := Graph StationaryOrdinal.frame

/-- The fibre of the height projection at a specific colour. -/
def fibre (t : unitInterval) : Set Base := height StationaryOrdinal.frame ⁻¹' {t}

private theorem closed_fibre (t : unitInterval) : IsClosed (fibre t) :=
  isClosed_singleton.preimage continuous_height

private theorem inhabited_fibre (t : unitInterval) : (fibre t).Nonempty := by
  obtain ⟨x,_,h⟩ := exists_above_height (F := StationaryOrdinal.frame) t
    (Classical.arbitrary StationaryOrdinal.Index)
  exact ⟨x,h⟩

private theorem disj : Disjoint (fibre 0) (fibre 1) :=
  disjoint_left.2 fun x hx hy ↦ zero_ne_one
    ((show height _ x = 0 from hx).symm.trans (show height _ x = 1 from hy))

private theorem nosep : ¬ ∃ C : Set Base, IsClopen C ∧ fibre 0 ⊆ C ∧ Disjoint C (fibre 1) := by
  rintro ⟨C,hC,hz,ho⟩
  exact not_endpoint_separator hC (fun _ hx ↦ hz hx) (fun _ hx ↦ disjoint_right.1 ho hx)

/-- Collapse the zero fibre to one point. -/
abbrev SpaceTS := CollapseOne Base (fibre 0)

namespace SpaceTS

instance : Nontrivial SpaceTS := by
  obtain ⟨x,hx⟩ := inhabited_fibre 1
  exact ⟨⟨.pt,.of ⟨x,disjoint_right.1 disj hx⟩,by intro h; cases h⟩⟩

instance : T2Space SpaceTS := t2Space_collapseOne (closed_fibre 0) (inhabited_fibre 0)
instance : NormalSpace SpaceTS := normalSpace_collapseOne (closed_fibre 0) (inhabited_fibre 0)
instance : ScatteredSpace SpaceTS := scatteredSpace_collapseOne (closed_fibre 0)
instance : TotallySeparatedSpace SpaceTS := totallySeparatedSpace_collapseOne (closed_fibre 0)

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace SpaceTS :=
  not_zeroDimensionalSpace_collapseOne (closed_fibre 1) disj nosep

instance : CountablyMetacompactSpace SpaceTS := by
  apply cmc_image (collapseOneMap (fibre 0)) (continuous_collapseOneMap _)
    (collapseOneMap_surjective (inhabited_fibre 0)) (finite_singleton CollapseOne.pt)
  · intro x hx y hy he
    have hx' : x ∉ fibre 0 := fun h ↦ hx (collapseOneMap_eq_pt_iff.mpr h)
    have e : collapseOneMap (fibre 0) x = .of ⟨x,hx'⟩ := collapseOneMap_eq_of_iff.mpr rfl
    exact (collapseOneMap_eq_of_iff.mp (he.symm.trans e)).symm
  · intro U hU
    rw [collapseOneMap_preimage_pt]
    exact isOpen_image_collapseOneMap_of_disjoint (hU.sdiff (closed_fibre 0)) disjoint_sdiff_left

end SpaceTS

/-- Collapse each of the two endpoint fibres to its own point. -/
abbrev SpaceNotTS := CollapseTwo Base (fibre 0) (fibre 1)

namespace SpaceNotTS

instance : Nontrivial SpaceNotTS := ⟨⟨.ptA,.ptB,by intro h; cases h⟩⟩
instance : T2Space SpaceNotTS :=
  t2Space_collapseTwo (closed_fibre 0) (closed_fibre 1) disj (inhabited_fibre 0) (inhabited_fibre 1)
instance : NormalSpace SpaceNotTS :=
  normalSpace_collapseTwo (closed_fibre 0) (closed_fibre 1) disj
    (inhabited_fibre 0) (inhabited_fibre 1)
instance : ScatteredSpace SpaceNotTS :=
  scatteredSpace_collapseTwo (closed_fibre 0) (closed_fibre 1) disj
    (inhabited_fibre 0) (inhabited_fibre 1)

theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace SpaceNotTS :=
  not_totallySeparatedSpace_collapseTwo disj nosep

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace SpaceNotTS :=
  not_zeroDimensionalSpace_collapseTwo (closed_fibre 0) (closed_fibre 1) disj
    (inhabited_fibre 0) (inhabited_fibre 1) nosep

instance : CountablyMetacompactSpace SpaceNotTS := by
  let q := collapseTwoMap (fibre 0) (fibre 1)
  let E : Set SpaceNotTS := {.ptA,.ptB}
  have eh : q ⁻¹' E = fibre 0 ∪ fibre 1 := by
    ext x
    exact or_congr collapseTwoMap_eq_ptA_iff (collapseTwoMap_eq_ptB_iff disj)
  apply cmc_image q (continuous_collapseTwoMap _ _)
    (collapseTwoMap_surjective disj (inhabited_fibre 0) (inhabited_fibre 1))
    (E := E) ((finite_singleton _).insert _)
  · intro x hx y hy he
    have hx' : x ∉ fibre 0 ∪ fibre 1 := by simpa only [eh,mem_compl_iff] using hx
    have e : q x = .of ⟨x,fun h ↦ hx' (Or.inl h),fun h ↦ hx' (Or.inr h)⟩ :=
      collapseTwoMap_eq_of_iff.mpr rfl
    exact (collapseTwoMap_eq_of_iff.mp (he.symm.trans e)).symm
  · intro U hU
    rw [eh]
    apply isOpen_image_collapseTwoMap_of_saturated disj
      (hU.sdiff ((closed_fibre 0).union (closed_fibre 1)))
    · exact Or.inr (disjoint_sdiff_left.mono_right subset_union_left)
    · exact Or.inr (disjoint_sdiff_left.mono_right subset_union_right)

end SpaceNotTS
end TopologyByExample.StationaryGraph

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.SymmetricRows
section _Consolidated_009

/-!
# Symmetric rows without point-finite refinements

The symmetric relations have two kinds of off-diagonal links. Openness
at the start of a row forces propagation along both kinds, and a single
choice of function realizes this propagation simultaneously in every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SymmetricRows

/-- Row origins, intermediate points and choices across all rows. -/
inductive Space
  | origin (i : ℕ)
  | node (i k : ℕ)
  | choice (f : ℕ → ℕ × ℕ)

open Space

instance : Nontrivial Space := ⟨origin 0, origin 1, by simp⟩

/-- The off-diagonal links remaining at a given level. -/
def linked (n : ℕ) : Space → Space → Prop
  | origin i, node j k | node j k, origin i => i = j ∧ n ≤ k
  | node i k, choice f | choice f, node i k => (f i).1 = k ∧ n ≤ (f i).2
  | _, _ => False

/-- Each point together with all its neighbours. -/
def ball (n : ℕ) (x : Space) := {y | x = y ∨ linked n x y}

private theorem symm (n x y) (h : y ∈ ball n x) : x ∈ ball n y := by
  rcases h with rfl | h
  · exact Or.inl rfl
  right
  cases x <;> cases y <;> exact h

private theorem mono (x) : Antitone fun n ↦ ball n x := by
  intro n m h y hy
  exact hy.imp_right fun h' ↦ by
    cases x <;> cases y <;> simp only [linked] at h' ⊢ <;> exact ⟨h'.1, h.trans h'.2⟩

private theorem sep (x y) (h : ∀ n, y ∈ ball n x) : x = y := by
  by_contra he
  have hh (n) := (h n).resolve_left he
  cases x <;> cases y <;> simp only [linked] at hh <;> first
    | exact hh 0
    | exact (Nat.not_succ_le_self _ (hh _).2).elim

instance : TopologicalSpace Space where
  IsOpen S := ∀ x ∈ S, ∃ n, ball n x ⊆ S
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv := by
    intro x hx
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((mono x (le_max_left n m)).trans hn)
      ((mono x (le_max_right n m)).trans hm)⟩
  isOpen_sUnion S hs := by
    intro x hx
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hs V hv x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

instance : Develop.Symmetrizable Space :=
  ⟨ball, fun _ _ ↦ Or.inl rfl, symm, mono, sep, fun _ ↦ Iff.rfl⟩

/-- The set omitting every origin except that of row i. -/
def patch (i : ℕ) : Set Space := {x | ∀ j, x = origin j → j = i}

private theorem op (i) : IsOpen (patch i) := by
  rintro (j | ⟨j, k⟩ | f) h
  · refine ⟨0, ?_⟩
    rintro _ hv m rfl
    exact h m (hv.resolve_right (by simp [linked]))
  · refine ⟨k+1, ?_⟩
    rintro _ hv m rfl
    simp [ball, linked] at hv
  refine ⟨0, ?_⟩
  rintro _ hv m rfl
  simp [ball, linked] at hv

private theorem cover : ⋃₀ range patch = univ := by
  apply eq_univ_of_forall
  rintro (i | _ | _)
  · exact mem_sUnion.mpr ⟨_, mem_range_self i, by simp [patch]⟩
  · exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self 0, by simp [patch]⟩

/-- Open sets containing the respective origins have a common choice point. -/
theorem common (V : ℕ → Set Space) (ho : ∀ i, IsOpen (V i)) (hv : ∀ i, origin i ∈ V i) :
    ∃ f, ∀ i, choice f ∈ V i := by
  choose k hk using fun i ↦ ho i _ (hv i)
  have hn (i) : node i (k i) ∈ V i := hk i (Or.inr ⟨rfl, le_rfl⟩)
  choose l hl using fun i ↦ ho i _ (hn i)
  exact ⟨fun i ↦ (k i, l i), fun i ↦ hl i (Or.inr ⟨rfl, le_rfl⟩)⟩

/-- The countable patch cover has no point-finite open refinement. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  obtain ⟨V, hv, hc, hp, hr⟩ := h.pointFinite_refinement _ (countable_range patch)
    (forall_mem_range.mpr op) cover
  choose W hw hx using fun i ↦ mem_sUnion.mp
    (hc.symm ▸ mem_univ (origin i) : origin i ∈ ⋃₀ V)
  obtain ⟨f, hf⟩ := common W (fun i ↦ hv _ (hw i)) hx
  let g (i) : V := ⟨W i, hw i⟩
  have hi : Function.Injective g := by
    intro i j h
    have e : W i = W j := congrArg Subtype.val h
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hr _ (hw j)
    exact (hs (e ▸ hx i : origin i ∈ W j) i rfl).trans (hs (hx j) j rfl).symm
  exact infinite_range_of_injective hi
    ((hp (choice f)).subset (range_subset_iff.mpr hf))

end TopologyByExample.SymmetricRows

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.TangoraProperties
section _Consolidated_010

/-!
# Covering, category and path properties of Tangora's space

The rationals form a countable dense set. Their complement is a closed discrete set of cardinality
continuum, so compact subsets meet it in finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter TopologicalSpace Topology Cardinal
open scoped Topology
namespace TopologyByExample.Tangora

/-- The irrationals in the refined topology. -/
def irrationals : Set Tangora := toReal ⁻¹' rationalᶜ

/-- The rational points form a countable subset. -/
theorem countable_rationals : (toReal ⁻¹' rational).Countable :=
  (countable_range ((↑) : ℚ → ℝ)).preimage toReal.injective

/-- The rational points are dense in the refined topology. -/
theorem dense_rationals : Dense (toReal ⁻¹' rational) := by
  intro x
  apply (mem_closure_iff_nhds_basis (nhds_basis x)).2
  intro U hU
  obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal x)
  obtain ⟨p, hp, hpd⟩ := hd.inter_open_nonempty U hU.2 ⟨_, hU.1⟩
  exact ⟨toReal.symm p, hdr hpd, hp, hdc hpd⟩

instance : SeparableSpace Tangora := ⟨⟨_, countable_rationals, dense_rationals⟩⟩

/-- The irrational points form a closed subset. -/
theorem isClosed_irrationals : IsClosed irrationals := by
  apply IsOpen.isClosed_compl (s := toReal ⁻¹' rational)
  apply isOpen_iff_mem_nhds.2
  intro x hx
  apply (nhds_basis x).mem_iff.2
  refine ⟨univ, ⟨mem_univ _, isOpen_univ⟩, fun _ hz ↦ ?_⟩
  rcases core_cases (toReal x) with h | h | h
  · exact dyadic_subset_rational (core_of_dyadic h ▸ hz.2)
  · exact (show _ ∈ other from core_of_other h ▸ hz.2).1
  · exact (h hx).elim

/-- The subspace of irrational points is discrete. -/
theorem isDiscrete_irrationals : IsDiscrete irrationals := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  refine ⟨_, isOpen_core (toReal x), ?_⟩
  ext y
  change (toReal y ∈ core (toReal x) ∧ toReal y ∉ rational) ↔ y = x
  rw [core_of_irrational hx]
  constructor
  · rintro ⟨(he | h), hi⟩
    · exact toReal.injective he
    · exact (hi h).elim
  · rintro rfl
    exact ⟨mem_insert _ _, hx⟩

/-- Tangora’s space has cardinality continuum. -/
theorem cardinality : #Tangora = 𝔠 := (mk_congr toReal).trans mk_real

/-- The irrational subspace has cardinality continuum. -/
theorem cardinal_irrationals : #irrationals = 𝔠 := by
  have : Infinite Tangora := toReal.infinite_iff.2 inferInstance
  have h : #(toReal ⁻¹' rational) < #Tangora := by
    have := countable_rationals.to_subtype
    rw [cardinality]
    exact mk_le_aleph0.trans_lt aleph0_lt_continuum
  exact (mk_compl_of_infinite _ h).trans cardinality

/-- There is a closed discrete subset of cardinality continuum. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set Tangora, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨_, isClosed_irrationals, isDiscrete_irrationals, cardinal_irrationals.ge⟩

/-- Tangora’s space is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Tangora :=
  countablyMetacompactSpace_of_closed_discrete_countable_compl
    isClosed_irrationals isDiscrete_irrationals (by simpa [irrationals] using countable_rationals)

/-- The Euclidean topology witnesses submetrizability. -/
theorem submetrizableSpace : SubmetrizableSpace Tangora := by
  refine ⟨induced toReal inferInstance, continuous_iff_le_induced.1 continuous_toReal, ?_⟩
  exact @IsEmbedding.metrizableSpace Tangora ℝ (induced toReal inferInstance) _ _ _
    (@IsEmbedding.mk Tangora ℝ (induced toReal inferInstance) _ toReal
      (@IsInducing.induced Tangora ℝ _ toReal) toReal.injective)

/-- The unbounded real coordinate obstructs pseudocompactness. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Tangora := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨toReal, continuous_toReal⟩
  exact (hb ⟨toReal.symm (b + 1), toReal.apply_symm_apply _⟩).not_gt (lt_add_one b)

private theorem singleton_not_open (x : Tangora) : ¬ IsOpen ({x} : Set Tangora) := by
  intro h
  rcases isClopen_iff.1 ⟨isClosed_singleton, h⟩ with he | he <;> simp_all

/-- Tangora’s space is a countable union of nowhere dense subsets. -/
theorem meagre_univ : IsMeagre (univ : Set Tangora) := by
  have hi : IsNowhereDense irrationals := isClosed_isNowhereDense_iff_compl.2
    ⟨isClosed_irrationals.isOpen_compl, by simpa [irrationals] using dense_rationals⟩ |>.2
  have hr : IsMeagre (toReal ⁻¹' rational) := by
    rw [← biUnion_of_singleton (toReal ⁻¹' rational)]
    apply isMeagre_biUnion countable_rationals
    intro x _
    apply IsNowhereDense.isMeagre
    have : NeBot (𝓝[≠] x) :=
      ⟨fun h ↦ singleton_not_open x ((isOpen_singleton_iff_punctured_nhds x).2 h)⟩
    change interior (closure {x}) = ∅
    rw [closure_singleton]
    exact interior_singleton x
  simpa [irrationals, ← preimage_union] using hr.union hi.isMeagre

/-- Tangora’s space is not of second category. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (univ : Set Tangora) :=
  fun h ↦ h meagre_univ

/-- Compact subsets contain only finitely many irrational points and therefore are countable. -/
theorem countable_of_isCompact {K : Set Tangora} (hK : IsCompact K) : K.Countable := by
  have hfin := (hK.inter_left isClosed_irrationals).finite
    (isDiscrete_irrationals.mono inter_subset_left)
  apply (hfin.countable.union countable_rationals).mono
  intro x hx
  by_cases h : toReal x ∈ rational
  · exact Or.inr h
  · exact Or.inl ⟨h, hx⟩

private theorem totallyDisconnected_countable {s : Set Tangora} (h : s.Countable) :
    IsTotallyDisconnected s :=
  isTotallyDisconnected_of_image continuous_toReal.continuousOn toReal.injective
    (h.image toReal).isTotallyDisconnected

/-- Every path in Tangora’s space is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Tangora := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have h := totallyDisconnected_countable (countable_of_isCompact (isCompact_range p.continuous))
  exact h _ Subset.rfl (isPreconnected_range p.continuous) ⟨0, p.source⟩ ⟨1, p.target⟩

/-- Tangora’s space is not locally connected. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace Tangora := by
  intro h
  obtain ⟨a, ha⟩ := dense_dyadic.nonempty
  let x := toReal.symm a
  have hA : IsOpen (toReal ⁻¹' dyadic) := core_of_dyadic ha ▸ isOpen_core a
  obtain ⟨V, hV, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h x _
    (hA.mem_nhds (show x ∈ toReal ⁻¹' dyadic from ha))
  have hcnt : V.Countable :=
    countable_rationals.mono (hV.trans (preimage_mono dyadic_subset_rational))
  have hone := totallyDisconnected_countable hcnt V Subset.rfl hc.isPreconnected
  have he : V = {x} := Subset.antisymm (fun _ hy ↦ hone hy hx) (singleton_subset_iff.2 hx)
  exact singleton_not_open x (he ▸ ho)

/-- Tangora’s space has no basis of regular open sets. -/
theorem not_semiregularSpace : ¬ SemiregularSpace Tangora := by
  obtain ⟨c, hc⟩ := dense_compl_rational.nonempty
  let x := toReal.symm c
  intro ⟨h⟩
  obtain ⟨V, hreg, hxV, hsub⟩ := h.isOpen_iff.1 (isOpen_core c) x (mem_core c)
  have ho : IsOpen V := hreg ▸ isOpen_interior
  obtain ⟨U, ⟨hcU, hU⟩, hUV⟩ := (nhds_basis x).mem_iff.1 (ho.mem_nhds hxV)
  have hcl : toReal ⁻¹' U ⊆ closure V := by
    intro y hy
    apply (mem_closure_iff_nhds_basis (nhds_basis y)).2
    intro W hW
    obtain ⟨d, hd, hdc, hdr⟩ := exists_dense_core (toReal y)
    obtain ⟨p, ⟨hpU, hpW⟩, hpd⟩ := hd.inter_open_nonempty (U ∩ W) (hU.inter hW.2) ⟨_, hy, hW.1⟩
    refine ⟨toReal.symm p, hUV ⟨hpU, ?_⟩, hpW, hdc hpd⟩
    exact (core_of_irrational hc) ▸ Or.inr (hdr hpd)
  have hUV' : toReal ⁻¹' U ⊆ V := hreg ▸ interior_maximal hcl (hU.preimage continuous_toReal)
  have hne : (U \ {c}).Nonempty := (dense_compl_singleton c).inter_open_nonempty U hU ⟨_, hcU⟩
  obtain ⟨p, ⟨hpU, hpc⟩, hpi⟩ := dense_compl_rational.inter_open_nonempty (U \ {c})
    (hU.sdiff isClosed_singleton) hne
  have hp := hsub (hUV' (show toReal.symm p ∈ toReal ⁻¹' U from hpU))
  exact ((core_of_irrational hc ▸ hp : p ∈ insert c rational)).elim hpc hpi

end TopologyByExample.Tangora

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.TsabanDSpace
section _Consolidated_011

/-!
# Tsaban's space: a hereditarily Lindelöf non-D-space under CH

Under the Continuum Hypothesis, `TopologyByExample.TsabanSpace` is the subspace of the Cantor
cube `2^{ω₁}` built by the transfinite construction of `TopologyByExample.Tsaban.ConstructionData`
(Boaz Tsaban, *A consistent solution of the D-space Problem*, arXiv:2609.08039, 2026), for a
fixed choice of the construction data. It is zero-dimensional and Hausdorff (as is every subspace
of the Cantor cube), hereditarily Lindelöf, and not a D-space in van Douwen's sense. When CH fails
the definition defaults to the empty subspace.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it. It was factored out of a solution file by
Claude (Anthropic's AI model) under the same direction.
-/

@[expose] public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample

open Tsaban

open Classical in
/-- Tsaban's subset of the Cantor cube `2^{ω₁}`: under CH, the range `X` of the transfinite
construction for a chosen `Tsaban.ConstructionData`; the empty set when CH fails. -/
def tsabanSet : Set Tsaban.Cantor :=
  if h : Cardinal.continuum.{0} = ℵ₁ then (exists_constructionData_of_ch h).some.X else ∅

/-- Tsaban's space, the subspace `tsabanSet` of the Cantor cube `2^{ω₁}`. -/
abbrev TsabanSpace : Type := tsabanSet

namespace TsabanSpace

/-- Under CH, `tsabanSet` is the range of the construction for the chosen data. -/
theorem tsabanSet_eq_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    tsabanSet = (exists_constructionData_of_ch hCH).some.X := by
  rw [tsabanSet, dite_eq_left hCH]

/-- Tsaban's space is zero-dimensional, being a subspace of the Cantor cube. -/
instance zeroDimensionalSpace : ZeroDimensionalSpace TsabanSpace :=
  haveI : ZeroDimensionalSpace Tsaban.Cantor :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- Under CH, Tsaban's space is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = ℵ₁) : Nonempty TsabanSpace := by
  change Nonempty (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ⟨⟨_, mem_range_self (⊥ : Ω)⟩⟩

/-- Under CH, Tsaban's space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    HereditarilyLindelofSpace TsabanSpace := by
  change HereditarilyLindelofSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.hereditarilyLindelof_X _

/-- Under CH, Tsaban's space is not a D-space in van Douwen's sense. -/
theorem not_vanDouwenDSpace (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenDSpace TsabanSpace := by
  change ¬ VanDouwenDSpace (tsabanSet : Set Tsaban.Cantor)
  rw [tsabanSet_eq_of_ch hCH]
  exact ConstructionData.not_vanDouwenDSpace_X _

example : T2Space TsabanSpace := inferInstance
example : RegularSpace TsabanSpace := inferInstance

end TsabanSpace

end TopologyByExample

end

end _Consolidated_011
