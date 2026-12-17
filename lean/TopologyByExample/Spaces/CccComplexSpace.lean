/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Tactic.TypeStar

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
