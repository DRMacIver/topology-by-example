/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# A large hereditarily separable KC space from a maximal almost disjoint family

Let `X` be a set of cardinality `2 ^ 2 ^ 𝔠` and `𝒜` a maximal family of countably infinite
subsets of `X` with pairwise finite intersections (Zorn's lemma). The proper closed sets are the
subsets of the sets `M₁ ∪ ⋯ ∪ Mₖ ∪ E` with `Mᵢ ∈ 𝒜` and `E` finite.

* Every subset of a member of `𝒜` is closed, so an infinite set `K` is never compact: by
  maximality a countably infinite part of `K` meets some `M ∈ 𝒜` in an infinite set, which is closed
  and discrete. Hence compact sets are finite, hence closed: the space is KC.
* An uncountable subspace `S` meets infinitely many members of `𝒜` in infinite sets (if only
  finitely many, apply maximality to a countably infinite part of `S` outside their union). The
  union of countably many of these traces is a countable subset of `S` contained in no proper
  closed set, hence dense. So the space is hereditarily separable.
* Its cardinality `2 ^ 2 ^ 𝔠` exceeds `2 ^ 𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function
open Cardinal (mk_set mk_real cantor)

namespace TopologyByExample.MadFamilyKCSpace

/-- The underlying set, of cardinality `2 ^ 2 ^ 𝔠`. -/
def Pt : Type := Set (Set ℝ)

/-- Families of countably infinite sets with pairwise finite intersections. -/
def IsAD (𝒜 : Set (Set Pt)) : Prop :=
  (∀ A ∈ 𝒜, A.Countable ∧ A.Infinite) ∧ 𝒜.Pairwise (fun A B ↦ (A ∩ B).Finite)

/-- A maximal almost disjoint family exists. -/
theorem exists_mad : ∃ 𝒜, Maximal IsAD 𝒜 := by
  have H : ∀ c ⊆ {𝒜 | IsAD 𝒜}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {𝒜 | IsAD 𝒜}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro A ⟨𝒜, h𝒜, hA⟩; exact (hc h𝒜).1 A hA
    · rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
      rcases hchain.total h𝒜 hℬ with h | h
      · exact (hc hℬ).2 (h hA) hB hAB
      · exact (hc h𝒜).2 hA (h hB) hAB
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} H ∅
    ⟨fun _ h ↦ absurd h (notMem_empty _), pairwise_empty _⟩
  exact ⟨m, hm⟩

/-- The chosen maximal almost disjoint family. -/
noncomputable def mad : Set (Set Pt) := exists_mad.choose

/-- The chosen family is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.1

/-- Every countably infinite set meets a member of the family in an infinite set. -/
theorem mad_maximal {T : Set Pt} (hTc : T.Countable) (hTi : T.Infinite) :
    ∃ A ∈ mad, (A ∩ T).Infinite := by
  by_contra h
  push Not at h
  have hAD : IsAD (insert T mad) := by
    refine ⟨?_, ?_⟩
    · rintro A (rfl | hA)
      · exact ⟨hTc, hTi⟩
      · exact isAD_mad.1 A hA
    · refine pairwise_insert.2 ⟨isAD_mad.2, fun B hB _ ↦ ⟨?_, h B hB⟩⟩
      rw [inter_comm]; exact h B hB
  have hT : T ∈ mad := exists_mad.choose_spec.2 hAD (subset_insert _ _) (mem_insert _ _)
  exact hTi (by simpa using h T hT)

/-- An infinite set has a countably infinite subset. -/
theorem exists_countable_infinite_subset {s : Set Pt} (hs : s.Infinite) :
    ∃ T ⊆ s, T.Countable ∧ T.Infinite := by
  let e := hs.natEmbedding s
  refine ⟨range fun n ↦ (e n : Pt), ?_, countable_range _,
    infinite_range_of_injective (Subtype.val_injective.comp e.injective)⟩
  rintro _ ⟨n, rfl⟩
  exact (e n).property

/-- Closed sets: the whole space, and subsets of a finite union of members of the family together
with a finite set. -/
def IsClosedSet (C : Set Pt) : Prop :=
  C = univ ∨ ∃ F : Set (Set Pt), F ⊆ mad ∧ F.Finite ∧ ∃ E : Set Pt, E.Finite ∧ C ⊆ ⋃₀ F ∪ E

/-- The topology of the space. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed {C | IsClosedSet C}
    (Or.inr ⟨∅, empty_subset _, finite_empty, ∅, finite_empty, empty_subset _⟩)
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C, hC, hne⟩ := hall
      obtain ⟨F, hF, hFf, E, hE, hCE⟩ := (h𝒞 hC).resolve_left hne
      exact Or.inr ⟨F, hF, hFf, E, hE, (sInter_subset_of_mem hC).trans hCE⟩)
    (fun C hC D hD ↦ by
      rcases hC with rfl | ⟨F, hF, hFf, E, hE, hCE⟩
      · exact Or.inl (univ_union _)
      rcases hD with rfl | ⟨F', hF', hFf', E', hE', hDE⟩
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨F ∪ F', union_subset hF hF', hFf.union hFf', E ∪ E', hE.union hE', ?_⟩
      rw [sUnion_union]
      exact union_subset (hCE.trans (union_subset_union subset_union_left subset_union_left))
        (hDE.trans (union_subset_union subset_union_right subset_union_right)))

/-- The closed sets of the space. -/
theorem isClosed_iff {C : Set Pt} : IsClosed C ↔ IsClosedSet C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ {C | IsClosedSet C} ↔ _
  rw [compl_compl]
  rfl

/-- Subsets of members of the family are closed. -/
theorem isClosed_of_subset_mem {A C : Set Pt} (hA : A ∈ mad) (hC : C ⊆ A) : IsClosed C :=
  isClosed_iff.2 (Or.inr ⟨{A}, singleton_subset_iff.2 hA, finite_singleton A, ∅, finite_empty,
    by simpa using hC⟩)

/-- Finite sets are closed. -/
theorem isClosed_of_finite {C : Set Pt} (hC : C.Finite) : IsClosed C :=
  isClosed_iff.2 (Or.inr ⟨∅, empty_subset _, finite_empty, C, hC, subset_union_right⟩)

/-- Compact sets are finite. -/
theorem finite_of_isCompact {K : Set Pt} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  obtain ⟨T, hTK, hTc, hTi⟩ := exists_countable_infinite_subset hinf
  obtain ⟨A, hA, hAT⟩ := mad_maximal hTc hTi
  set S := A ∩ T
  have hS : IsCompact S := hK.of_isClosed_subset (isClosed_of_subset_mem hA inter_subset_left)
    (inter_subset_right.trans hTK)
  let W : S → Set Pt := fun s ↦ (S \ {s.val})ᶜ
  have hWo : ∀ s, IsOpen (W s) := fun s ↦
    (isClosed_of_subset_mem hA (sdiff_subset.trans inter_subset_left)).isOpen_compl
  have hcov : S ⊆ ⋃ s, W s := fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, by simp [W]⟩
  obtain ⟨F, hF⟩ := hS.elim_finite_subcover W hWo hcov
  apply hAT
  refine (F.finite_toSet.image fun s : S ↦ s.val).subset fun x hx ↦ ?_
  obtain ⟨s, hsF, hxs⟩ := mem_iUnion₂.1 (hF hx)
  simp only [W, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff, not_and, not_not] at hxs
  exact ⟨s, hsF, (hxs hx).symm⟩

/-- The space is KC. -/
theorem kcSpace : TopologyByExample.KCSpace Pt :=
  ⟨fun _ hK ↦ isClosed_of_finite (finite_of_isCompact hK)⟩

/-- An uncountable set meets infinitely many members of the family in infinite sets. -/
theorem infinite_meeting {S : Set Pt} (hS : ¬ S.Countable) :
    {A | A ∈ mad ∧ (A ∩ S).Infinite}.Infinite := by
  intro hfin
  set U := ⋃₀ {A | A ∈ mad ∧ (A ∩ S).Infinite}
  have hU : U.Countable := hfin.countable.sUnion fun A hA ↦ (isAD_mad.1 A hA.1).1
  have hSU : (S \ U).Infinite := fun h ↦ hS (by
    have := (h.countable.union hU); exact this.mono fun x hx ↦ by
      by_cases hxU : x ∈ U
      · exact Or.inr hxU
      · exact Or.inl ⟨hx, hxU⟩)
  obtain ⟨T, hTS, hTc, hTi⟩ := exists_countable_infinite_subset hSU
  obtain ⟨A, hA, hAT⟩ := mad_maximal hTc hTi
  have hAS : (A ∩ S).Infinite := hAT.mono (inter_subset_inter_right _ (hTS.trans sdiff_subset))
  obtain ⟨x, hxA, hxT⟩ := hAT.nonempty
  exact (hTS hxT).2 ⟨A, ⟨hA, hAS⟩, hxA⟩

/-- The space is hereditarily separable. -/
theorem hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Pt := by
  refine ⟨fun S ↦ ?_⟩
  by_cases hS : S.Countable
  · have : Countable S := hS.to_subtype
    exact ⟨⟨univ, countable_univ, dense_univ⟩⟩
  set 𝒮 := {A | A ∈ mad ∧ (A ∩ S).Infinite}
  let g := (infinite_meeting hS).natEmbedding 𝒮
  set D : Set Pt := ⋃ n, ((g n : Set Pt) ∩ S)
  have hDS : D ⊆ S := iUnion_subset fun _ ↦ inter_subset_right
  have hDc : D.Countable :=
    countable_iUnion fun n ↦ (isAD_mad.1 _ (g n).property.1).1.mono inter_subset_left
  have hcl : closure D = univ := by
    rcases isClosed_iff.1 (isClosed_closure (s := D)) with h | ⟨F, hF, hFf, E, hE, hDE⟩
    · exact h
    exfalso
    have hpre : ((fun n ↦ (g n : Set Pt)) ⁻¹' F).Finite :=
      hFf.preimage (Subtype.val_injective.comp g.injective).injOn
    obtain ⟨n, hn⟩ := hpre.infinite_compl.nonempty
    have hgn := (g n).property
    apply hgn.2
    have hfin : (⋃₀ ((fun M ↦ (g n : Set Pt) ∩ M) '' F) ∪ E).Finite := by
      refine ((hFf.image _).sUnion ?_).union hE
      rintro _ ⟨M, hM, rfl⟩
      exact isAD_mad.2 hgn.1 (hF hM) fun h ↦ hn (by simpa [h] using hM)
    refine hfin.subset fun x ⟨hxg, hxS⟩ ↦ ?_
    rcases hDE (subset_closure (mem_iUnion.2 ⟨n, hxg, hxS⟩)) with ⟨M, hM, hxM⟩ | hxE
    · exact Or.inl ⟨_, ⟨M, hM, rfl⟩, hxg, hxM⟩
    · exact Or.inr hxE
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.2 hDS, hcl, preimage_univ]

/-- The space has cardinality `2 ^ 2 ^ 𝔠`, which exceeds `2 ^ 𝔠`. -/
theorem not_mk_le : ¬ Cardinal.mk Pt ≤ 2 ^ Cardinal.continuum := by
  change ¬ Cardinal.mk (Set (Set ℝ)) ≤ 2 ^ Cardinal.continuum
  rw [mk_set, mk_set, mk_real, not_le]
  exact cantor _

end TopologyByExample.MadFamilyKCSpace
