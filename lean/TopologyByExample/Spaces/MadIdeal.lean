/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.KCSquare
public import Mathlib.Analysis.Real.Cardinality

/-!
# A hereditarily separable space with KC square and more than `2 ^ 𝔠` points

Let `X` be a set of cardinality `2 ^ 2 ^ 𝔠` and `𝒜` a maximal family of countably infinite
subsets of `X` with pairwise finite intersections. Call a set *small* if it is contained in a
finite union of members of `𝒜` together with a finite set; the closed sets are the small sets and
`X`. Small sets are countable.

* Every infinite set contains an infinite member-trace `B ∩ A`, which is closed and discrete, so
  compact sets are finite; hence compact subsets of `X × X` are finite, and closed since `X` is
  T₁.
* A set `S` that is not small meets infinitely many members of `𝒜` in infinite sets (otherwise
  the part of `S` outside those finitely many members would be infinite and, by maximality, would
  meet another member infinitely). The union of these countably many traces is a countable subset
  of `S` that is not small, so its closure is `X`. Small sets are countable. So every subspace is
  separable.

The space is `TopologyByExample.MadIdeal.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.MadIdeal

/-- The points: families of sets of reals. -/
def Space : Type := Set (Set ℝ)

/-- A family of countably infinite sets with pairwise finite intersections. -/
def IsAD (𝒜 : Set (Set Space)) : Prop :=
  (∀ A ∈ 𝒜, A.Infinite ∧ A.Countable) ∧ ∀ A ∈ 𝒜, ∀ B ∈ 𝒜, A ≠ B → (A ∩ B).Finite

/-- There is a maximal almost disjoint family of countably infinite sets. -/
theorem exists_mad : ∃ 𝒜 : Set (Set Space), IsAD 𝒜 ∧
    ∀ B : Set Space, B.Infinite → B.Countable → ∃ A ∈ 𝒜, (B ∩ A).Infinite := by
  obtain ⟨𝒜, -, hmax⟩ := zorn_subset_nonempty {𝒜 | IsAD 𝒜} (fun c hc hch _ ↦ by
    refine ⟨⋃₀ c, ⟨fun A ⟨𝒜, h𝒜, hA⟩ ↦ (hc h𝒜).1 A hA, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro A ⟨𝒜, h𝒜, hA⟩ B ⟨ℬ, hℬ, hB⟩ hAB
    rcases hch.total h𝒜 hℬ with h | h
    · exact (hc hℬ).2 A (h hA) B hB hAB
    · exact (hc h𝒜).2 A hA B (h hB) hAB) ∅
    ⟨fun A hA ↦ absurd hA (notMem_empty A), fun A hA ↦ absurd hA (notMem_empty A)⟩
  refine ⟨𝒜, hmax.prop, fun B hB hBc ↦ ?_⟩
  by_contra! h
  have hins : IsAD (insert B 𝒜) := by
    refine ⟨fun A hA ↦ ?_, fun A hA C hC hAC ↦ ?_⟩
    · rcases hA with rfl | hA
      exacts [⟨hB, hBc⟩, hmax.prop.1 A hA]
    · rcases hA with rfl | hA <;> rcases hC with rfl | hC
      · exact absurd rfl hAC
      · exact h C hC
      · rw [inter_comm]
        exact h A hA
      · exact hmax.prop.2 A hA C hC hAC
  have hB𝒜 : B ∈ 𝒜 := hmax.2 hins (subset_insert _ _) (mem_insert _ _)
  have := h B hB𝒜
  rw [inter_self] at this
  exact hB this

/-- A fixed maximal almost disjoint family. -/
noncomputable def mad : Set (Set Space) := exists_mad.choose

/-- The family `mad` is almost disjoint. -/
theorem isAD_mad : IsAD mad := exists_mad.choose_spec.1

/-- Every infinite set meets some member of `mad` in an infinite set. -/
theorem exists_mem_mad_infinite {B : Set Space} (hB : B.Infinite) :
    ∃ A ∈ mad, (B ∩ A).Infinite := by
  let e := hB.natEmbedding
  have hB' : (range fun n ↦ (e n : Space)).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp e.injective)
  obtain ⟨A, hA, hBA⟩ := exists_mad.choose_spec.2 _ hB' (countable_range _)
  refine ⟨A, hA, hBA.mono (inter_subset_inter_left _ ?_)⟩
  rintro _ ⟨n, rfl⟩
  exact (e n).property

/-- Small sets: those covered by finitely many members of `mad` and a finite set. -/
def Small (C : Set Space) : Prop :=
  ∃ F : Set (Set Space), F.Finite ∧ F ⊆ mad ∧ ∃ G : Set Space, G.Finite ∧ C ⊆ ⋃₀ F ∪ G

/-- Subsets of small sets are small. -/
theorem Small.mono {C D : Set Space} (hD : Small D) (h : C ⊆ D) : Small C := by
  obtain ⟨F, hF, hFm, G, hG, hDF⟩ := hD
  exact ⟨F, hF, hFm, G, hG, h.trans hDF⟩

/-- Small sets are countable. -/
theorem Small.countable {C : Set Space} (hC : Small C) : C.Countable := by
  obtain ⟨F, hF, hFm, G, hG, hCF⟩ := hC
  exact ((hF.countable.sUnion fun A hA ↦ (isAD_mad.1 A (hFm hA)).2).union hG.countable).mono hCF

/-- The space is uncountable. -/
theorem not_countable_univ : ¬(univ : Set Space).Countable := by
  intro h
  have : Countable Space := countable_univ_iff.1 h
  have hinj : Function.Injective fun r : ℝ ↦ ({{r}} : Set (Set ℝ)) := by
    intro r s hrs
    simpa using hrs
  exact Cardinal.not_countable_real
    (countable_univ_iff.2 (Function.Injective.countable (β := Space) hinj))

/-- The whole space is not small. -/
theorem not_small_univ : ¬Small univ := fun h ↦ not_countable_univ h.countable

/-- The closed sets. -/
def closedSets : Set (Set Space) := {C | C = univ ∨ Small C}

/-- The topology whose proper closed sets are the small sets. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed closedSets (Or.inr ⟨∅, finite_empty, empty_subset _, ∅, finite_empty,
    empty_subset _⟩)
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      exact Or.inr (((h𝒞 hC₀).resolve_left hC₀u).mono (sInter_subset_of_mem hC₀)))
    (fun C hC D hD ↦ by
      rcases hC with rfl | ⟨F, hF, hFm, G, hG, hCF⟩
      · exact Or.inl (univ_union _)
      rcases hD with rfl | ⟨F', hF', hFm', G', hG', hDF⟩
      · exact Or.inl (union_univ _)
      refine Or.inr ⟨F ∪ F', hF.union hF', union_subset hFm hFm', G ∪ G', hG.union hG', ?_⟩
      rw [sUnion_union]
      intro z hz
      rcases hz with hz | hz
      · rcases hCF hz with h | h
        exacts [Or.inl (Or.inl h), Or.inr (Or.inl h)]
      · rcases hDF hz with h | h
        exacts [Or.inl (Or.inr h), Or.inr (Or.inr h)])

/-- The closed sets are the whole space and the small sets. -/
theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Small C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]
  rfl

/-- Small sets are closed. -/
theorem isClosed_of_small {C : Set Space} (h : Small C) : IsClosed C := isClosed_iff.2 (Or.inr h)

/-- Finite sets are small. -/
theorem small_of_finite {G : Set Space} (hG : G.Finite) : Small G :=
  ⟨∅, finite_empty, empty_subset _, G, hG, subset_union_right⟩

/-- Members of `mad` are small. -/
theorem small_of_mem_mad {A : Set Space} (hA : A ∈ mad) : Small A :=
  ⟨{A}, finite_singleton A, singleton_subset_iff.2 hA, ∅, finite_empty, by simp⟩

/-- The space is T₁. -/
instance : T1Space Space :=
  ⟨fun x ↦ isClosed_of_small (small_of_finite (finite_singleton x))⟩

/-- Compact sets are finite. -/
theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  by_contra hKi
  obtain ⟨A, hA, hKA⟩ := exists_mem_mad_infinite hKi
  set E := K ∩ A with hE
  have hEs : Small E := (small_of_mem_mad hA).mono inter_subset_right
  have hEc : IsCompact E := hK.of_isClosed_subset (isClosed_of_small hEs) inter_subset_left
  refine hKA ?_
  obtain ⟨t, ht⟩ := hEc.elim_finite_subcover (fun e : E ↦ (E \ {(e : Space)})ᶜ)
    (fun e ↦ (isClosed_of_small (hEs.mono sdiff_subset)).isOpen_compl)
    (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, fun h ↦ h.2 rfl⟩)
  refine ((t.finite_toSet.image fun e : E ↦ (e : Space))).subset fun x hx ↦ ?_
  obtain ⟨e, he, hxe⟩ := mem_iUnion₂.1 (ht hx)
  have : x = e := by
    by_contra hne
    exact hxe ⟨hx, hne⟩
  exact ⟨e, he, this.symm⟩

/-- The square of the space is KC. -/
theorem kcSquare : KCSquare Space := by
  refine ⟨⟨fun K hK ↦ Set.Finite.isClosed ?_⟩⟩
  refine ((finite_of_isCompact (hK.image continuous_fst)).prod
    (finite_of_isCompact (hK.image continuous_snd))).subset fun p hp ↦ ?_
  exact ⟨⟨p, hp, rfl⟩, ⟨p, hp, rfl⟩⟩

/-- A set that is not small meets infinitely many members of `mad` in infinite sets. -/
theorem infinite_traces {S : Set Space} (hS : ¬Small S) :
    {A ∈ mad | (S ∩ A).Infinite}.Infinite := by
  intro hF
  set F := {A ∈ mad | (S ∩ A).Infinite}
  by_cases hrest : (S \ ⋃₀ F).Finite
  · refine hS ⟨F, hF, sep_subset _ _, S \ ⋃₀ F, hrest, fun x hx ↦ ?_⟩
    by_cases h : x ∈ ⋃₀ F
    exacts [Or.inl h, Or.inr ⟨hx, h⟩]
  · obtain ⟨A, hA, hBA⟩ := exists_mem_mad_infinite hrest
    have hAF : A ∈ F := ⟨hA, hBA.mono (inter_subset_inter_left _ sdiff_subset)⟩
    refine hBA (finite_empty.subset ?_)
    rintro x ⟨⟨-, hx⟩, hxA⟩
    exact hx ⟨A, hAF, hxA⟩

/-- Every subset contains a countable set with the same closure. -/
theorem exists_countable_subset_closure (S : Set Space) :
    ∃ D ⊆ S, D.Countable ∧ S ⊆ closure D := by
  by_cases hS : Small S
  · exact ⟨S, subset_rfl, hS.countable, subset_closure⟩
  let e := (infinite_traces hS).natEmbedding
  let A : ℕ → Set Space := fun n ↦ (e n : Set Space)
  have hA : ∀ n, A n ∈ mad ∧ (S ∩ A n).Infinite := fun n ↦ (e n).property
  refine ⟨⋃ n, S ∩ A n, iUnion_subset fun n ↦ inter_subset_left,
    countable_iUnion fun n ↦ (isAD_mad.1 _ (hA n).1).2.mono inter_subset_right, ?_⟩
  have hD : ¬Small (⋃ n, S ∩ A n) := by
    rintro ⟨F, hF, hFm, G, hG, hDF⟩
    have hrange : (range A).Infinite :=
      infinite_range_of_injective fun m n h ↦ e.injective (Subtype.ext h)
    obtain ⟨_, ⟨n, rfl⟩, hnF⟩ := hrange.exists_notMem_finite hF
    refine (hA n).2 (((hF.biUnion fun B hB ↦ isAD_mad.2 _ (hA n).1 B (hFm hB)
      fun h ↦ hnF (h ▸ hB)).union hG).subset ?_)
    intro x hx
    rcases hDF (mem_iUnion.2 ⟨n, hx⟩) with ⟨B, hB, hxB⟩ | h
    · exact Or.inl (mem_iUnion₂.2 ⟨B, hB, hx.2, hxB⟩)
    · exact Or.inr h
  rcases isClosed_iff.1 (isClosed_closure (s := ⋃ n, S ∩ A n)) with h | h
  · rw [h]
    exact subset_univ _
  · exact absurd (h.mono subset_closure) hD

/-- The space is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨D, hDS, hDc, hSD⟩ := exists_countable_subset_closure S
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro x
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hDS]
  exact hSD x.property

/-- The space has more than `2 ^ 𝔠` points. -/
theorem not_mk_le : ¬#Space ≤ 2 ^ 𝔠 := by
  have h : #Space = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
    change #(Set (Set ℝ)) = _
    rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
  rw [h, not_le]
  exact Cardinal.cantor _

end MadIdeal

end TopologyByExample
