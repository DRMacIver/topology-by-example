/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformTools

/-!
# Isomorphisms between algebras of subsets modulo small sets

An isomorphism between the algebras `P(X) / [X]^{<α}` and `P(Y) / [Y]^{<β}` is described by the
relation between subsets of `X` and subsets of `Y` which have corresponding classes. We prove the
basic facts about these relations: restriction to subsets, and that `α` and `β` have the same
cofinality.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

/-- The relation `R` describes an isomorphism between the algebra of subsets of `X` modulo sets of
size less than `α` and the algebra of subsets of `Y` modulo sets of size less than `β`. -/
structure IsIso {X Y : Type} (α β : Cardinal.{0}) (R : Set X → Set Y → Prop) : Prop where
  exists_right : ∀ S, ∃ S', R S S'
  exists_left : ∀ S', ∃ S, R S S'
  compl : ∀ {S S'}, R S S' → R Sᶜ S'ᶜ
  inter : ∀ {S S' T T'}, R S S' → R T T' → R (S ∩ T) (S' ∩ T')
  small : ∀ {S S'}, R S S' → (#S < α ↔ #S' < β)
  congr : ∀ {S S' T'}, R S S' → #(S' \ T' : Set Y) < β → #(T' \ S' : Set Y) < β → R S T'

namespace IsIso

variable {X Y Z : Type} {α β γ : Cardinal.{0}} {R : Set X → Set Y → Prop}

theorem diff (h : IsIso α β R) {S T : Set X} {S' T' : Set Y} (hS : R S S') (hT : R T T') :
    R (S \ T) (S' \ T') := by
  rw [sdiff_eq, sdiff_eq]
  exact h.inter hS (h.compl hT)

theorem small_diff (h : IsIso α β R) {S T : Set X} {S' T' : Set Y} (hS : R S S') (hT : R T T') :
    #(S \ T : Set X) < α ↔ #(S' \ T' : Set Y) < β :=
  h.small (h.diff hS hT)

theorem symm (h : IsIso α β R) : IsIso β α fun S' S ↦ R S S' where
  exists_right := h.exists_left
  exists_left := h.exists_right
  compl := h.compl
  inter := h.inter
  small hS := (h.small hS).symm
  congr {S S' T'} hS h1 h2 := by
    obtain ⟨T, hT⟩ := h.exists_right T'
    exact h.congr hT ((h.small_diff hT hS).1 h2) ((h.small_diff hS hT).1 h1)

theorem trans (h : IsIso α β R) {R' : Set Y → Set Z → Prop} (h' : IsIso β γ R') :
    IsIso α γ fun S U ↦ ∃ T, R S T ∧ R' T U where
  exists_right S := by
    obtain ⟨T, hT⟩ := h.exists_right S
    obtain ⟨U, hU⟩ := h'.exists_right T
    exact ⟨U, T, hT, hU⟩
  exists_left U := by
    obtain ⟨T, hT⟩ := h'.exists_left U
    obtain ⟨S, hS⟩ := h.exists_left T
    exact ⟨S, T, hS, hT⟩
  compl := fun ⟨T, hT, hT'⟩ ↦ ⟨Tᶜ, h.compl hT, h'.compl hT'⟩
  inter := fun ⟨T, hT, hT'⟩ ⟨U, hU, hU'⟩ ↦ ⟨T ∩ U, h.inter hT hU, h'.inter hT' hU'⟩
  small := fun ⟨_, hT, hT'⟩ ↦ (h.small hT).trans (h'.small hT')
  congr := fun ⟨T, hT, hT'⟩ h1 h2 ↦ ⟨T, hT, h'.congr hT' h1 h2⟩

/-- A bijection induces an isomorphism; we include the pairs of sets which correspond up to small
sets. -/
theorem of_equiv (hα : ℵ₀ ≤ α) (e : X ≃ Y) : IsIso α α fun (S : Set X) (S' : Set Y) ↦
    #(S \ e ⁻¹' S' : Set X) < α ∧ #(e ⁻¹' S' \ S : Set X) < α where
  exists_right S := ⟨e '' S, by
    rw [e.injective.preimage_image, sdiff_self]
    simpa using aleph0_pos.trans_le hα⟩
  exists_left S' := ⟨e ⁻¹' S', by
    rw [sdiff_self]
    simpa using aleph0_pos.trans_le hα⟩
  compl {S S'} hS := by
    rw [preimage_compl, compl_sdiff_compl, compl_sdiff_compl]
    exact hS.symm
  inter {S S' T T'} hS hT := by
    rw [preimage_inter]
    refine ⟨(mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα hS.1 hT.1),
      (mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα hS.2 hT.2)⟩
    · rintro x ⟨⟨h1, h2⟩, h3⟩
      by_cases h4 : x ∈ e ⁻¹' S'
      · exact Or.inr ⟨h2, fun h5 ↦ h3 ⟨h4, h5⟩⟩
      · exact Or.inl ⟨h1, h4⟩
    · rintro x ⟨⟨h1, h2⟩, h3⟩
      by_cases h4 : x ∈ S
      · exact Or.inr ⟨h2, fun h5 ↦ h3 ⟨h4, h5⟩⟩
      · exact Or.inl ⟨h1, h4⟩
  small {S S'} hS := by
    rw [← mk_preimage_equiv e S']
    constructor
    · intro h
      exact (mk_le_mk_of_subset (by rw [sdiff_union_self]; exact subset_union_left)).trans_lt
        (mk_union_lt hα hS.2 h)
    · intro h
      exact (mk_le_mk_of_subset (by rw [sdiff_union_self]; exact subset_union_left)).trans_lt
        (mk_union_lt hα hS.1 h)
  congr {S S' T'} hS h1 h2 := by
    rw [← mk_preimage_equiv e] at h1 h2
    refine ⟨(mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα hS.1 h1),
      (mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα h2 hS.2)⟩
    · rintro x ⟨h3, h4⟩
      by_cases h5 : x ∈ e ⁻¹' S'
      · exact Or.inr ⟨h5, h4⟩
      · exact Or.inl ⟨h3, h5⟩
    · rintro x ⟨h3, h4⟩
      by_cases h5 : x ∈ e ⁻¹' S'
      · exact Or.inr ⟨h5, h4⟩
      · exact Or.inl ⟨h3, h5⟩

theorem image_compl_eq {S : Set X} (A : Set S) :
    (Subtype.val '' Aᶜ : Set X) = S \ Subtype.val '' A := by
  ext x
  constructor
  · rintro ⟨a, ha, rfl⟩
    refine ⟨a.property, ?_⟩
    rintro ⟨b, hb, hab⟩
    exact ha (Subtype.ext hab ▸ hb)
  · exact fun ⟨hx, hxA⟩ ↦ ⟨⟨x, hx⟩, fun h ↦ hxA ⟨_, h, rfl⟩, rfl⟩

/-- Restriction of an isomorphism to corresponding subsets. -/
theorem restrict (h : IsIso α β R) {S : Set X} {S' : Set Y} (hS : R S S') :
    IsIso α β fun (A : Set S) (A' : Set S') ↦ R (Subtype.val '' A) (Subtype.val '' A') where
  exists_right A := by
    obtain ⟨A', hA'⟩ := h.exists_right (Subtype.val '' A)
    refine ⟨Subtype.val ⁻¹' A', ?_⟩
    have h1 := h.inter hS hA'
    rwa [inter_eq_right.2 (Subtype.coe_image_subset S A), ← Subtype.image_preimage_coe] at h1
  exists_left A' := by
    obtain ⟨A, hA⟩ := h.exists_left (Subtype.val '' A')
    refine ⟨Subtype.val ⁻¹' A, ?_⟩
    have h1 := h.inter hS hA
    rwa [inter_eq_right.2 (Subtype.coe_image_subset S' A'), ← Subtype.image_preimage_coe] at h1
  compl {A A'} hA := by
    have h1 := h.diff hS hA
    rwa [← image_compl_eq, ← image_compl_eq] at h1
  inter {A A' B B'} hA hB := by
    rw [image_inter Subtype.val_injective, image_inter Subtype.val_injective]
    exact h.inter hA hB
  small {A A'} hA := by
    rw [← mk_image_eq (s := A) Subtype.val_injective, ← mk_image_eq (s := A') Subtype.val_injective]
    exact h.small hA
  congr {A A' B'} hA h1 h2 := by
    refine h.congr hA ?_ ?_
    · rwa [← image_sdiff Subtype.val_injective, mk_image_eq Subtype.val_injective]
    · rwa [← image_sdiff Subtype.val_injective, mk_image_eq Subtype.val_injective]

end IsIso

/-- The algebra of subsets modulo sets of size less than `α` of a set of size `κ` is isomorphic to
the algebra of subsets modulo sets of size less than `β` of a set of size `μ`. -/
def Similar (κ α μ β : Cardinal.{0}) : Prop :=
  ∃ (X Y : Type) (R : Set X → Set Y → Prop), #X = κ ∧ #Y = μ ∧ IsIso α β R

variable {κ μ ν α β γ : Cardinal.{0}}

theorem Similar.symm (h : Similar κ α μ β) : Similar μ β κ α := by
  obtain ⟨X, Y, R, hX, hY, hR⟩ := h
  exact ⟨Y, X, _, hY, hX, hR.symm⟩

/-- Similar cardinals have an isomorphism between any given sets of the right sizes. -/
theorem Similar.exists_isIso (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β) (h : Similar κ α μ β) {X Y : Type}
    (hX : #X = κ) (hY : #Y = μ) : ∃ R : Set X → Set Y → Prop, IsIso α β R := by
  obtain ⟨X', Y', R, hX', hY', hR⟩ := h
  obtain ⟨e⟩ := Cardinal.eq.1 (hX.trans hX'.symm)
  obtain ⟨f⟩ := Cardinal.eq.1 (hY'.trans hY.symm)
  exact ⟨_, ((IsIso.of_equiv hα e).trans hR).trans (IsIso.of_equiv hβ f)⟩

theorem Similar.trans (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β) (hγ : ℵ₀ ≤ γ) (h : Similar κ α μ β)
    (h' : Similar μ β ν γ) : Similar κ α ν γ := by
  obtain ⟨R, hR⟩ := h.exists_isIso hα hβ (mk_out κ) (mk_out μ)
  obtain ⟨R', hR'⟩ := h'.exists_isIso hβ hγ (mk_out μ) (mk_out ν)
  exact ⟨_, _, _, mk_out κ, mk_out ν, hR.trans hR'⟩

theorem IsIso.similar {X Y : Type} {R : Set X → Set Y → Prop} (h : IsIso α β R) {S : Set X}
    {S' : Set Y} (hS : R S S') : Similar #S α #S' β :=
  ⟨S, S', _, rfl, rfl, h.restrict hS⟩

/-- Restriction to a smaller cardinal. -/
theorem Similar.exists_le (h : Similar κ α μ β) (hν : ν ≤ κ) (hαν : α ≤ ν) :
    ∃ μ' ≤ μ, β ≤ μ' ∧ Similar ν α μ' β := by
  obtain ⟨X, Y, R, rfl, rfl, hR⟩ := h
  obtain ⟨S, rfl⟩ := Cardinal.le_mk_iff_exists_set.1 hν
  obtain ⟨S', hS'⟩ := hR.exists_right S
  exact ⟨#S', mk_set_le S', not_lt.1 fun h ↦ not_lt.2 hαν ((hR.small hS').2 h), hR.similar hS'⟩

private theorem not_cof_lt {X Y : Type} {R : Set X → Set Y → Prop} (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β)
    (h : IsIso α β R) (hX : α ≤ #X) : ¬ α.ord.cof < β.ord.cof := by
  classical
  intro hlt
  have h1 : #(Idx α × α.ord.ToType) ≤ #X := by
    rw [mk_prod, lift_id, lift_id, mk_idx, mk_ord_toType]
    exact (mul_le_of_le hα (Ordinal.cof_ord_le α) le_rfl).trans hX
  obtain ⟨j⟩ := (Cardinal.le_def _ _).1 h1
  let A (i : Idx α) : Set X := j '' (Prod.fst ⁻¹' {i})
  have hA (i) : #(Prod.fst ⁻¹' {i} : Set (Idx α × α.ord.ToType)) = α := by
    refine Eq.trans ?_ (mk_ord_toType α)
    exact mk_congr ⟨fun x ↦ x.val.2, fun x ↦ ⟨(i, x), rfl⟩,
      fun ⟨⟨_, _⟩, hx⟩ ↦ Subtype.ext (Prod.ext (Eq.symm hx) rfl), fun x ↦ rfl⟩
  choose A' hA' using fun i ↦ h.exists_right (A i)
  obtain ⟨U, hU⟩ := h.exists_left (⋃ i, A' i)
  have hAU (i) : #(A i \ U : Set X) < α := by
    rw [h.small_diff (hA' i) hU, sdiff_eq_empty.2 (subset_iUnion A' i)]
    simpa using aleph0_pos.trans_le hβ
  have hfull (i) : α ≤ #(j ⁻¹' U ∩ Prod.fst ⁻¹' {i} : Set (Idx α × α.ord.ToType)) := by
    by_contra! hcon
    have h2 : #(Prod.fst ⁻¹' {i} \ j ⁻¹' U : Set (Idx α × α.ord.ToType)) < α := by
      rw [← mk_image_eq j.injective, image_sdiff_preimage]
      exact hAU i
    refine ((hA i).symm.le.trans (mk_le_mk_of_subset ?_)).not_gt (mk_union_lt hα hcon h2)
    intro x hx
    by_cases hxU : x ∈ j ⁻¹' U
    · exact Or.inl ⟨hxU, hx⟩
    · exact Or.inr ⟨hx, hxU⟩
  obtain ⟨ν, hν, hν1, -⟩ := exists_thresholds hα
  choose F hF hFν using fun i ↦ Cardinal.le_mk_iff_exists_subset.1 ((hν i).le.trans (hfull i))
  have hFα : α ≤ #(⋃ i, F i) := by
    refine hν1 _ Prod.fst _ fun i ↦ ⟨i, le_rfl, ?_⟩
    rw [← hFν i]
    exact mk_le_mk_of_subset fun x hx ↦ ⟨mem_iUnion.2 ⟨i, hx⟩, (hF i hx).2⟩
  let E : Set X := j '' ⋃ i, F i
  have hEU : E ⊆ U := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hx⟩ := mem_iUnion.1 hx
    exact (hF i hx).1
  obtain ⟨V, hV⟩ := h.exists_right (U \ E)
  have h2 (i) : #(A i \ (U \ E) : Set X) < α := by
    have h3 : #(j '' F i) < α := by
      rw [mk_image_eq j.injective, hFν i]
      exact hν i
    refine (mk_le_mk_of_subset ?_).trans_lt (mk_union_lt hα (hAU i) h3)
    rintro x ⟨hx, hxU⟩
    by_cases hx' : x ∈ U
    · right
      obtain ⟨y, hy, hyx⟩ : x ∈ E := by_contra fun h ↦ hxU ⟨hx', h⟩
      obtain ⟨z, hz, hzx⟩ := hx
      obtain ⟨k, hk⟩ := mem_iUnion.1 hy
      have h4 : y = z := j.injective (hyx.trans hzx.symm)
      have h5 : y.1 = k := (hF k hk).2
      have h6 : z.1 = i := hz
      refine ⟨y, ?_, hyx⟩
      rwa [← h6, ← h4, h5]
    · exact Or.inl ⟨hx, hx'⟩
  have h3 : #((⋃ i, A' i) \ V : Set Y) < β := by
    rw [iUnion_sdiff]
    exact mk_iUnion_lt hβ (mk_idx.trans_lt hlt) fun i ↦ (h.small_diff (hA' i) hV).1 (h2 i)
  have h4 := (h.small_diff hU hV).2 h3
  rw [sdiff_sdiff_right_self, inter_eq_right.2 hEU, mk_image_eq j.injective] at h4
  exact absurd hFα (not_le.2 h4)

/-- The cofinality of `α` is an invariant. -/
theorem Similar.cof_eq (hα : ℵ₀ ≤ α) (hβ : ℵ₀ ≤ β) (h : Similar κ α μ β) (hκ : α ≤ κ)
    (hμ : β ≤ μ) : α.ord.cof = β.ord.cof := by
  obtain ⟨X, Y, R, rfl, rfl, hR⟩ := h
  exact le_antisymm (not_lt.1 (not_cof_lt hβ hα hR.symm hμ)) (not_lt.1 (not_cof_lt hα hβ hR hκ))

end TopologyByExample.OpenProblems.Resolved.Subuniform

end
