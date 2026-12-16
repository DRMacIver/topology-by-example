/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Ordinal.FundamentalSequence
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.NumberOfOpenSets.Directed

/-!
# `TopologyByExample.Theorems.NumberOfOpenSets.Singular`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Thin
section _Consolidated_001

/-!
# Thinning a family of discrete blocks

A continuous map distinguishes the points in each block and is constant on every
later block. The images of all other blocks can be covered, up to closure, by
the images of the earlier points and one representative per later block. After
deleting these closed sets, sufficiently large blocks retain their cardinalities
and form one discrete subspace.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal
open TopologyByExample.Cardinals

namespace TopologyByExample.ShelahThin

/-- Pospíšil's inequality bounds the cardinality of a closure in a Hausdorff space. -/
theorem closure_bound {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y} {b : Cardinal}
    (hω : ℵ₀ ≤ b) (hS : #S ≤ b) : #(closure S) ≤ 2 ^ ((2 : Cardinal) ^ b) := by
  let f : S → closure S := Set.inclusion subset_closure
  have hd : Dense (range f) := (denseRange_inclusion_iff subset_closure).mpr subset_rfl
  have hb : density (closure S) ≤ b := (density_le_of_dense hd).trans
    (max_le hω (mk_range_le.trans hS))
  exact ((mk_le_card _).trans (card_le_two_pow_two_pow_density _)).trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero hb))

/-- Discrete blocks large enough to survive their earlier points and the common
images of all later blocks admit a single discrete set dominating their sizes. -/
theorem thin_blocks {I X : Type} [LinearOrder I] [TopologicalSpace X]
    (D : I → Set X) (hn : ∀ i, (D i).Nonempty) (hd : ∀ i, IsDiscrete (D i))
    (π : ∀ i, X → (D i → ℝ)) (hc : ∀ i, Continuous (π i))
    (hi : ∀ i, InjOn (π i) (D i))
    (hconst : ∀ i j, i < j → ∀ x ∈ D j, ∀ y ∈ D j, π i x = π i y)
    (hsize : ∀ i, (2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, D j))) < #(D i)) :
    ∃ E : Set X, IsDiscrete E ∧ ∀ i, #(D i) ≤ #E := by
  classical
  choose r hr using hn
  let past (i : I) := ⋃ j < i, D j
  let b (i : I) := max ℵ₀ (max #I #(past i))
  let W (i : I) := past i ∪ range r
  let K (i : I) := closure (π i '' W i)
  let F (i : I) := π i ⁻¹' K i
  let B (i : I) := D i \ F i
  have hω (i : I) : ℵ₀ ≤ b i := le_max_left _ _
  have hclosed (i : I) : IsClosed (F i) := isClosed_closure.preimage (hc i)
  have hK (i : I) : #(K i) ≤ 2 ^ ((2 : Cardinal) ^ b i) := by
    apply closure_bound (hω i)
    apply mk_image_le.trans
    exact (mk_union_le _ _).trans (add_le_of_le (hω i)
      ((le_max_right _ _).trans (le_max_right _ _))
      (mk_range_le.trans ((le_max_left _ _).trans (le_max_right _ _))))
  have hB (i : I) : #(B i) = #(D i) := by
    apply mk_sdiff_eq_left'
    · apply aleph0_le_mk_set.mp
      exact (hω i).trans (((Cardinal.cantor (b i)).le.trans (Cardinal.cantor _).le).trans
        (hsize i).le)
    · let f (x : (D i ∩ F i : Set X)) : K i := ⟨π i x, x.property.2⟩
      have hf : Function.Injective f := fun x y h ↦ Subtype.ext <|
        hi i x.property.1 y.property.1 (congrArg Subtype.val h)
      exact (mk_le_of_injective hf).trans_lt ((hK i).trans_lt (hsize i))
  have outside {i j : I} (hne : i ≠ j) {x : X} (hx : x ∈ D j) : x ∈ F i := by
    apply subset_closure
    rcases lt_or_gt_of_ne hne with h | h
    · exact ⟨r j, Or.inr (mem_range_self j), (hconst i j h x hx _ (hr j)).symm⟩
    · exact ⟨x, Or.inl (mem_iUnion.mpr ⟨j, mem_iUnion.mpr ⟨h, hx⟩⟩), rfl⟩
  refine ⟨⋃ i, B i, ?_, fun i ↦ hB i ▸ mk_le_mk_of_subset (subset_iUnion B i)⟩
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨V, hv, hVD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i) x hi.1
  refine ⟨V ∩ (F i)ᶜ, hv.inter (hclosed i).isOpen_compl, subset_antisymm ?_ ?_⟩
  · rintro y ⟨⟨hy, hyF⟩, hyB⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hyB
    by_cases h : i = j
    · subst j
      exact hVD ▸ (show y ∈ V ∩ D i from ⟨hy, hj.1⟩)
    · exact (hyF (outside h hj.1)).elim
  · exact singleton_subset_iff.mpr ⟨⟨(show x ∈ V ∩ D i from hVD ▸ mem_singleton x).1, hi.2⟩, hx⟩

end TopologyByExample.ShelahThin

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.NumberOfOpenSets.Singular
section _Consolidated_002

/-!
# Attaining the spread when it is a singular strong limit

Choose a cofinal family of discrete blocks. A continuous map separates the points
in each block and is constant on every later block. The thinning lemma then
produces a discrete union of the required cardinality.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section


open Cardinal Set Function Order
open TopologyByExample.Cardinals
namespace TopologyByExample.ShelahSingular

variable {X : Type} [TopologicalSpace X]

/-- For a discrete subset `D` of a normal `T₁` space `X` there is a continuous map
`X → (D → ℝ)` that is injective on `D`. -/
theorem projection [T1Space X] [NormalSpace X] (D : Set X) (hd : IsDiscrete D) :
    ∃ p : X → D → ℝ, Continuous p ∧ InjOn p D := by
  classical
  have iso (x : D) : ∃ f : C(X,ℝ), f x = 0 ∧ ∀ y : D, y ≠ x → f y = 1 := by
    obtain ⟨U,ho,hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ x.property
    have hx : x.val ∈ U := (show x.val ∈ U ∩ D from hU ▸ mem_singleton _).1
    obtain ⟨f,hf,ho',_⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := X) (x := x.val)) ho.isClosed_compl (by
        apply disjoint_left.mpr
        intro z hz hc
        exact hc ((mem_singleton_iff.mp hz) ▸ hx))
    refine ⟨f,hf (mem_singleton x.val),fun y hn => ho' ?_⟩
    intro hy
    exact hn (Subtype.ext (show y.val ∈ ({x.val} : Set X) from
        hU ▸ (show _ ∈ U ∩ D from ⟨hy,y.property⟩)))
  choose f hf hh using iso
  refine ⟨fun z x => f x z,continuous_pi fun x => (f x).continuous,?_⟩
  intro a ha b hb he
  by_contra hn
  have eq := congrFun he (⟨a,ha⟩ : D)
  have h₁ := hf ⟨a,ha⟩
  have h₂ := hh ⟨a,ha⟩ ⟨b,hb⟩ (fun h => hn (congrArg Subtype.val h.symm))
  exact zero_ne_one (h₁.symm.trans (eq.trans h₂))

theorem large_fiber {Y K : Type} (S : Set Y) (f : Y → K) (b : Cardinal)
    (hc : #K * b < #S) : ∃ k, b < #(S ∩ f ⁻¹' {k} : Set Y) := by
  by_contra! h
  let enc (s : S) : Σ k : K, (S ∩ f ⁻¹' {k} : Set Y) :=
    ⟨f s.val,s.val,s.property,rfl⟩
  have hi : Injective enc := by
    intro a b he
    exact Subtype.ext (congrArg (fun p : Σ k : K, (S ∩ f ⁻¹' {k} : Set Y) => p.2.val) he)
  apply hc.not_ge
  calc
    _ ≤ _ := mk_le_of_injective hi
    _ = _ := mk_sigma _
    _ ≤ _ := sum_le_sum _ (fun _ : K => b) h
    _ = _ := by simp

/-- A discrete subspace of cardinality strictly below the spread bound. -/
abbrev Block (X : Type) [TopologicalSpace X] (s : Cardinal.{0}) :=
  {D : ShelahDirected.DSet X // #D.val < s}

/-- A map to a product of real lines separating the points of a discrete block. -/
noncomputable def proj [T1Space X] [NormalSpace X] {s : Cardinal.{0}} (d : Block X s) :
    X → (d.val.val → ℝ) := (projection d.val.val d.val.property).choose

/-- At each stage the old point sets and all real coordinates have cardinality below s. -/
theorem next_block [T1Space X] [NormalSpace X] {s : Cardinal.{0}} (hsl : IsStrongLimit s)
    (hω : ℵ₀ < s) (hlarge : ∀ b < s, ∃ d : Block X s, b < #d.val.val)
    {J : Type} (hj : #J < s.ord.cof) (old : J → Block X s) (τ goal : Cardinal.{0})
    (hτ : τ < s) (hg : goal < s) :
    ∃ D : Block X s, goal < #D.val.val ∧
      ((2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max τ #(⋃ j, (old j).val.val)))) < #D.val.val ∧
      ∀ j, ∀ x ∈ D.val.val, ∀ y ∈ D.val.val, proj (old j) x = proj (old j) y := by
  classical
  let M := Σ j, (old j).val.val
  have hM : #M < s := by
    calc #M = _ := mk_sigma _
         _ ≤ _ := sum_le_mk_mul_iSup _
         _ < s := mul_lt_of_lt hω.le (hj.trans_le (Ordinal.cof_ord_le _))
           (iSup_lt_of_lt_cof_ord hj fun j => (old j).property)
  have hU : #(⋃ j, (old j).val.val) < s :=
      mk_iUnion_le_sum_mk.trans_lt ((mk_sigma _).symm.trans_lt hM)
  let B := max ℵ₀ (max τ #(⋃ j, (old j).val.val))
  let f (x : X) (m : M) : ℝ := proj (old m.1) x m.2
  let b := max goal ((2 : Cardinal) ^ ((2 : Cardinal) ^ B))
  have hb : b < s := max_lt hg
      (hsl.isStrongPrelimit (hsl.isStrongPrelimit (max_lt hω (max_lt hτ hU))))
  have hc : #(M → ℝ) < s := by
    rw [mk_arrow,lift_id,lift_id,mk_real,← two_power_aleph0,← power_mul]
    exact hsl.isStrongPrelimit (mul_lt_of_lt hω.le hω hM)
  obtain ⟨a,ha⟩ := hlarge _ (mul_lt_of_lt hω.le hc hb)
  obtain ⟨k,hk⟩ := large_fiber a.val.val f b ha
  let v := a.val.val ∩ f ⁻¹' {k}
  let d : Block X s := ⟨⟨v,ShelahDirected.discrete_subset a.val.property inter_subset_left⟩,
    (mk_le_mk_of_subset (show v ⊆ a.val.val from inter_subset_left)).trans_lt a.property⟩
  refine ⟨d,(le_max_left ..).trans_lt hk,(le_max_right ..).trans_lt hk,?_⟩
  intro j x hx y hy
  have hxy : f x = f y := (mem_singleton_iff.mp hx.2).trans (mem_singleton_iff.mp hy.2).symm
  exact funext fun i => congrFun hxy ⟨j,i⟩

theorem cofinal_goals (s : Cardinal.{0}) :
    ∃ q : s.ord.cof.ord.ToType → Cardinal.{0}, (∀ i, q i < s) ∧
      ∀ c < s, ∃ i, c ≤ q i := by
  obtain ⟨f,hf⟩ := Ordinal.exists_isFundamentalSeq (o := s.ord) rfl
  let q (i : s.ord.cof.ord.ToType) := (f (Ordinal.ToType.mk.symm i)).val.card
  refine ⟨q,fun i => lt_ord.mp (f _).property,?_⟩
  intro c hc
  have ho := ord_lt_ord.mpr hc
  obtain ⟨o,⟨j,rfl⟩,h⟩ := hf.isCofinal_range ⟨c.ord,ho⟩
  exact ⟨Ordinal.ToType.mk j,
      by simpa [q] using Ordinal.card_le_card (show c.ord ≤ (f j).val from h)⟩

/-- Separation of the cofinal stages. Every later block is indistinguishable to
all the earlier coordinates, and every earlier stage discards only a small set of values. -/
theorem blocks [T2Space X] [CompactSpace X]
    {s : Cardinal.{0}} (hspr : s = spread X) (hsing : Cardinal.IsSingular s) (hsl : IsStrongLimit s)
    (hnone : ∀ D : ShelahDirected.DSet X, #D.val < s) :
    let I := s.ord.cof.ord.ToType
    ∃ D : I → Block X s,
      (∀ c < s, ∃ i, c < #(D i).val.val) ∧
      (∀ i, ((2 : Cardinal) ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, (D j).val.val)))) <
        #(D i).val.val) ∧
      ∀ i j, i < j → ∀ x ∈ (D j).val.val, ∀ y ∈ (D j).val.val, proj (D i) x = proj (D i) y := by
  classical
  let I := s.ord.cof.ord.ToType
  have hI : #I = s.ord.cof := mk_ord_toType _
  have hIlt : #I < s := hI.trans_lt hsing.cof_ord_lt
  have hω : ℵ₀ < s := lt_of_le_of_ne hsing.aleph0_le (fun h => not_isSingular_aleph0 (h ▸ hsing))
  have hlarge (c : Cardinal.{0}) (hc : c < s) : ∃ d : Block X s, c < #d.val.val := by
    by_contra! hh
    have hcell : ∀ D : ShelahDirected.DSet X, #D.val ≤ c := fun D => hh ⟨D,hnone D⟩
    apply (max_lt hω hc).not_ge
    rw [hspr]
    apply max_le (le_max_left ..)
    apply csSup_le
    · exact ⟨0,∅,inferInstance,by simp⟩
    · rintro _ ⟨D,hD,rfl⟩
      exact (hcell ⟨D,isDiscrete_iff_discreteTopology.mpr hD⟩).trans (le_max_right ..)
  obtain ⟨q,hq,hcof⟩ := cofinal_goals s
  have hio (i : I) : #(Iio i) < s.ord.cof := (mk_Iio_lt i (by simp [I])).trans_eq hI
  let stage (i : I) (f : ∀ j : I, j < i → Block X s) :=
    next_block hsl hω hlarge (hio i) (fun j => f j.val j.property) #I (q i) hIlt (hq i)
  let pick (i : I) (f : ∀ j : I, j < i → Block X s) := (stage i f).choose
  let D := wellFounded_lt.fix pick
  have eqn (i : I) : D i = pick i (fun j _ => D j) := WellFounded.fix_eq _ _ i
  have spec (i : I) := (stage i (fun j _ => D j)).choose_spec
  refine ⟨D,?_,?_,?_⟩
  · intro c hc
    obtain ⟨i,hi⟩ := hcof c hc
    exact ⟨i,hi.trans_lt ((spec i).1.trans_eq
        (congrArg (fun v : Block X s => #v.val.val) (eqn i).symm))⟩
  · intro i
    have hh := (spec i).2.1.trans_eq (congrArg (fun v : Block X s => #v.val.val) (eqn i).symm)
    simpa only [iUnion_coe_set,mem_Iio] using hh
  · intro i j hij x hx y hy
    apply (spec j).2.2 (⟨i,hij⟩ : Iio j)
    · simpa only [eqn j] using hx
    · simpa only [eqn j] using hy


/-- In a compact Hausdorff space whose spread is a singular strong limit cardinal, the
spread is attained by a discrete subspace. -/
theorem attained (X : Type) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    (hs : (spread X).IsSingular) (hl : (spread X).IsStrongLimit) :
    ∃ E : Set X, IsDiscrete E ∧ spread X ≤ #E := by
  classical
  by_contra! hn
  have hnone (D : ShelahDirected.DSet X) : #D.val < spread X := hn D.val D.property
  obtain ⟨D,cof,size,const⟩ := blocks (X := X) rfl hs hl hnone
  have hnD (i) : (D i).val.val.Nonempty := by
    apply Cardinal.mk_set_ne_zero_iff.mp
    exact (zero_le.trans_lt (size i)).ne'
  obtain ⟨E,hd,hE⟩ := ShelahThin.thin_blocks (fun i => (D i).val.val) hnD
      (fun i => (D i).val.property)
    (fun i => proj (D i)) (fun i => (projection _ (D i).val.property).choose_spec.1)
    (fun i => (projection _ (D i).val.property).choose_spec.2) const size
  obtain ⟨i,hi⟩ := cof _ (hn E hd)
  exact hi.not_ge (hE i)

end TopologyByExample.ShelahSingular

end
end _Consolidated_002
