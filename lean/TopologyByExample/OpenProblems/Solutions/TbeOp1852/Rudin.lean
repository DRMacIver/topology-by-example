/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.Compactness.NhdsKer
public import Mathlib.Order.Zorn

/-!
# Rudin sets and well-filtered spaces

For a family `𝒦` of compact sets in a topological space, a closed set `A` is *minimal meeting*
`𝒦` if it meets every member of `𝒦` and no smaller closed set does. When `𝒦` is a nonempty
filtered family of nonempty compact saturated sets these are the closed *Rudin sets* of
Xu, Shen, Xi and Zhao (Topology Appl. 282 (2020)), in the form used by Zhengmao He (preprint,
*A study for well-filtered spaces*, arXiv:2611.01518, Definition 3.1).

* `exists_isMinimalMeeting`: every closed set meeting each member of a family of compact sets
  contains a minimal one (Zorn's lemma; the family need not be filtered).
* `IsMinimalMeeting.closure_inter_eq`: for a filtered family, `closure (A ∩ K) = A` for every
  member `K` (He's Lemma 3.2).
* `isWellFilteredSpace_of_forall_isMinimalMeeting`: if every closed Rudin set is the closure of
  a point, the space is well-filtered.
* `exists_closure_singleton_eq_of_isWellFilteredSpace`: conversely, in a well-filtered space
  every closed set minimal meeting a nonempty filtered family of compact sets is the closure
  of a point.

The two last results are the two directions of the criterion of Xu, Shen, Xi and Zhao (He's
Theorem 3.3, quoted there without proof). They are proved here by the standard arguments,
reconstructed for this file (the paper of Xu, Shen, Xi and Zhao was not consulted). Neither
direction needs the `T₀` axiom; the well-filtered notion is the catalogue's
`IsWellFilteredSpace` (filtered families of compact sets equal to the intersection of their
open neighbourhoods).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems

/-- A family of sets is *filtered* if any two members contain a third. -/
def FilteredFamily {α : Type*} (𝒦 : Set (Set α)) : Prop :=
  ∀ K₁ ∈ 𝒦, ∀ K₂ ∈ 𝒦, ∃ K₃ ∈ 𝒦, K₃ ⊆ K₁ ∩ K₂

/-- A finite subset of a nonempty directed set has an upper bound in the set. -/
theorem exists_ub_of_finset_of_directedOn {α : Type*} {r : α → α → Prop}
    (htrans : ∀ a b c, r a b → r b c → r a c) {s : Set α} (hs : DirectedOn r s)
    (hne : s.Nonempty) (u : Finset s) : ∃ b ∈ s, ∀ i ∈ u, r i b := by
  classical
  induction u using Finset.induction_on with
  | empty => exact ⟨hne.some, hne.some_mem, by simp⟩
  | insert a u _ ih =>
    obtain ⟨b, hb, hub⟩ := ih
    obtain ⟨c, hc, hac, hbc⟩ := hs a a.property b hb
    refine ⟨c, hc, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.1 hi with rfl | hi
    · exact hac
    · exact htrans _ _ _ (hub i hi) hbc

variable {X : Type*} [TopologicalSpace X]

/-- `A` is a closed set meeting every member of `𝒦`, and no closed proper subset of `A` meets
every member of `𝒦`. -/
def IsMinimalMeeting (𝒦 : Set (Set X)) (A : Set X) : Prop :=
  IsClosed A ∧ (∀ K ∈ 𝒦, (A ∩ K).Nonempty) ∧
    ∀ C : Set X, IsClosed C → C ⊆ A → (∀ K ∈ 𝒦, (C ∩ K).Nonempty) → C = A

/-- A closed set meeting every member of a family of compact sets contains a closed set minimal
with this property. -/
theorem exists_isMinimalMeeting {𝒦 : Set (Set X)} (h𝒦 : ∀ K ∈ 𝒦, IsCompact K) {F : Set X}
    (hF : IsClosed F) (hFK : ∀ K ∈ 𝒦, (F ∩ K).Nonempty) : ∃ A ⊆ F, IsMinimalMeeting 𝒦 A := by
  let S : Set (Set X) := {C | IsClosed C ∧ ∀ K ∈ 𝒦, (C ∩ K).Nonempty}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ lb ∈ S, ∀ s ∈ c, lb ⊆ s := by
    intro c hcS hc hne
    have hdir : DirectedOn (fun a b : Set X ↦ b ⊆ a) c := by
      intro a ha b hb
      by_cases hab : a = b
      · exact ⟨a, ha, subset_rfl, hab ▸ subset_rfl⟩
      rcases hc ha hb hab with h | h
      · exact ⟨a, ha, subset_rfl, h⟩
      · exact ⟨b, hb, h, subset_rfl⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun C hC ↦ (hcS hC).1, fun K hK ↦ ?_⟩,
      fun C hC ↦ sInter_subset_of_mem hC⟩
    have : (K ∩ ⋂ C : c, (C : Set X)).Nonempty := by
      refine (h𝒦 K hK).inter_iInter_nonempty _ (fun C ↦ (hcS C.property).1) fun u ↦ ?_
      obtain ⟨C₀, hC₀, hC₀u⟩ :=
        exists_ub_of_finset_of_directedOn (fun _ _ _ h₁ h₂ ↦ h₂.trans h₁) hdir hne u
      obtain ⟨x, hxC, hxK⟩ := (hcS hC₀).2 K hK
      exact ⟨x, hxK, mem_iInter₂.2 fun i hi ↦ hC₀u i hi hxC⟩
    obtain ⟨x, hxK, hx⟩ := this
    exact ⟨x, mem_sInter.2 fun C hC ↦ mem_iInter.1 hx ⟨C, hC⟩, hxK⟩
  obtain ⟨A, hAF, hmin⟩ := zorn_superset_nonempty S hchain F ⟨hF, hFK⟩
  exact ⟨A, hAF, hmin.prop.1, hmin.prop.2, fun C hC hCA hCK ↦
    subset_antisymm hCA (hmin.2 ⟨hC, hCK⟩ hCA)⟩

/-- He's Lemma 3.2: a closed set minimal meeting a filtered family is the closure of its
intersection with any member of the family. -/
theorem IsMinimalMeeting.closure_inter_eq {𝒦 : Set (Set X)} {A K₀ : Set X}
    (hA : IsMinimalMeeting 𝒦 A) (h𝒦 : FilteredFamily 𝒦) (hK₀ : K₀ ∈ 𝒦) :
    closure (A ∩ K₀) = A := by
  refine hA.2.2 _ isClosed_closure (closure_minimal inter_subset_left hA.1) fun K hK ↦ ?_
  obtain ⟨K₁, hK₁, hsub⟩ := h𝒦 K₀ hK₀ K hK
  obtain ⟨a, haA, haK₁⟩ := hA.2.1 K₁ hK₁
  exact ⟨a, subset_closure ⟨haA, (hsub haK₁).1⟩, (hsub haK₁).2⟩

/-- A saturated set (in the catalogue's sense) contains every point whose closure meets it. -/
theorem IsSaturatedSet.mem_of_mem_closure_singleton {K : Set X} (hK : IsSaturatedSet K)
    {x y : X} (hyK : y ∈ K) (hy : y ∈ closure ({x} : Set X)) : x ∈ K := by
  rw [IsSaturatedSet, ← nhdsKer_def] at hK
  rw [hK]
  exact mem_nhdsKer_iff_specializes.2 ⟨y, hyK, specializes_iff_mem_closure.2 hy⟩

/-- The intersection of the open neighbourhoods of a set is saturated. -/
theorem isSaturatedSet_nhdsKer (s : Set X) : IsSaturatedSet (nhdsKer s) := by
  rw [IsSaturatedSet, ← nhdsKer_def, nhdsKer_nhdsKer]

/-- If every closed Rudin set (a nonempty closed set minimal meeting a nonempty filtered family
of nonempty compact saturated sets) is the closure of a point, the space is well-filtered: the
direction of the Xu–Shen–Xi–Zhao criterion (He's Theorem 3.3) used for products. -/
theorem isWellFilteredSpace_of_forall_isMinimalMeeting
    (h : ∀ (𝒦 : Set (Set X)) (A : Set X), 𝒦.Nonempty →
      (∀ K ∈ 𝒦, K.Nonempty ∧ IsCompact K ∧ IsSaturatedSet K) → FilteredFamily 𝒦 →
      IsMinimalMeeting 𝒦 A → ∃ a, closure ({a} : Set X) = A) :
    IsWellFilteredSpace X := by
  intro ℱ U hne hU hℱ hfilt hsub
  by_contra hno
  push Not at hno
  have hmeet : ∀ K ∈ ℱ, (Uᶜ ∩ K).Nonempty := fun K hK ↦ by
    obtain ⟨x, hxK, hxU⟩ := not_subset.1 (hno K hK)
    exact ⟨x, hxU, hxK⟩
  obtain ⟨A, hAU, hA⟩ :=
    exists_isMinimalMeeting (fun K hK ↦ (hℱ K hK).1) hU.isClosed_compl hmeet
  obtain ⟨a, ha⟩ := h ℱ A hne
    (fun K hK ↦ ⟨(hmeet K hK).mono inter_subset_right, hℱ K hK⟩) hfilt hA
  have haA : a ∈ A := ha ▸ subset_closure rfl
  refine hAU haA (hsub (mem_sInter.2 fun K hK ↦ ?_))
  obtain ⟨y, hyA, hyK⟩ := hA.2.1 K hK
  rw [← ha] at hyA
  exact IsSaturatedSet.mem_of_mem_closure_singleton (hℱ K hK).2 hyK hyA

/-- In a well-filtered space, a closed set minimal meeting a nonempty filtered family of compact
sets is the closure of a point: the other direction of the Xu–Shen–Xi–Zhao criterion. -/
theorem exists_closure_singleton_eq_of_isWellFilteredSpace (hX : IsWellFilteredSpace X)
    {𝒦 : Set (Set X)} {A : Set X} (hne : 𝒦.Nonempty) (h𝒦 : ∀ K ∈ 𝒦, IsCompact K)
    (hfilt : FilteredFamily 𝒦) (hA : IsMinimalMeeting 𝒦 A) :
    ∃ a, closure ({a} : Set X) = A := by
  let ℱ : Set (Set X) := (fun K ↦ nhdsKer (A ∩ K)) '' 𝒦
  have key : (A ∩ ⋂₀ ℱ).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    obtain ⟨M, ⟨K, hK, rfl⟩, hMsub⟩ := hX ℱ Aᶜ (hne.image _) hA.1.isOpen_compl
      (by
        rintro _ ⟨K, hK, rfl⟩
        exact ⟨((h𝒦 K hK).inter_left hA.1).nhdsKer, isSaturatedSet_nhdsKer _⟩)
      (by
        rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
        obtain ⟨K₃, hK₃, hs⟩ := hfilt K₁ hK₁ K₂ hK₂
        exact ⟨_, ⟨K₃, hK₃, rfl⟩,
          subset_inter (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_left)))
            (nhdsKer_mono (inter_subset_inter_right _ (hs.trans inter_subset_right)))⟩)
      (fun x hx hxA ↦ (hemp.subset ⟨hxA, hx⟩ : x ∈ (∅ : Set X)))
    obtain ⟨y, hy⟩ := hA.2.1 K hK
    exact hMsub (subset_nhdsKer hy) hy.1
  obtain ⟨a, haA, haF⟩ := key
  refine ⟨a, hA.2.2 _ isClosed_closure
    (closure_minimal (singleton_subset_iff.2 haA) hA.1) fun K hK ↦ ?_⟩
  obtain ⟨y, ⟨-, hyK⟩, hay⟩ := mem_nhdsKer_iff_specializes.1 (haF _ ⟨K, hK, rfl⟩)
  exact ⟨y, specializes_iff_mem_closure.1 hay, hyK⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1852
