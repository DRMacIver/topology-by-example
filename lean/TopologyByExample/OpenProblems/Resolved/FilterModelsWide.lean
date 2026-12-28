/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.FilterMiller.Skeleton

/-!
# Families of finite sets which are big outside an ideal

Let `Z` be a family of finite sets of natural numbers. A set `X` is positive for `Z` if the members
of `Z` inside `X` form a big family. The other sets form an ideal. For a family `𝒜` of
sets of natural numbers, `Z` is wide for `𝒜` if the complements of the finite unions from `𝒜` are
positive. This is the combinatorial part of the forcing of Guzmán and Kalajdzievski,
*The ultrafilter and almost disjointness numbers*, which destroys a maximal almost disjoint family.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing.FilterMiller Set

variable {Z Z' : Set (Finset ℕ)} {X Y : Set ℕ} {𝒜 ℬ F : Set (Set ℕ)}

/-- The members of `Z` inside `X` form a big family. -/
def Pos (Z : Set (Finset ℕ)) (X : Set ℕ) : Prop := Big (inside Z X)

/-- Sets containing a positive set are positive. -/
theorem Pos.mono (h : Pos Z X) (hXY : X ⊆ Y) : Pos Z Y := Big.mono h (inside_mono hXY)

/-- A family with a positive set is big. -/
theorem Pos.big (h : Pos Z X) : Big Z := Big.mono h fun _ h ↦ h.1

/-- The set of all numbers is positive for a big family. -/
theorem pos_univ (h : Big Z) : Pos Z univ := h.mono fun _ h ↦ ⟨h, fun _ _ ↦ mem_univ _⟩

/-- If a union is positive, then one of the two sets is positive. -/
theorem Pos.union (h : Pos Z (X ∪ Y)) (hne : ∀ z ∈ Z, z.Nonempty) : Pos Z X ∨ Pos Z Y :=
  Big.inside_union h (.refl _) (.refl _) hne hne

/-- A big family stays big when each member is replaced by a nonempty subset. -/
theorem Big.of_refine (h : Big Z') (hZ : Refine Z' Z) (hne : ∀ z ∈ Z, z.Nonempty) : Big Z :=
  fun k c hc m ↦ by
    obtain ⟨z', hz', -, h1, v, h2⟩ := h k c hc m
    obtain ⟨z, hz, hs⟩ := hZ z' hz'
    exact ⟨z, hz, hne z hz, fun a ha ↦ h1 a (hs ha), v, fun a ha ↦ h2 a (hs ha)⟩

/-- Positive sets stay positive for coarser families. -/
theorem Pos.refine (h : Pos Z' X) (hZ : Refine Z' Z) (hne : ∀ z ∈ Z, z.Nonempty) : Pos Z X := by
  refine Big.of_refine h (fun z hz ↦ ?_) fun z hz ↦ hne z hz.1
  obtain ⟨y, hy, hyz⟩ := hZ z hz.1
  exact ⟨y, ⟨hy, fun a ha ↦ hz.2 a (hyz ha)⟩, hyz⟩

/-- Positivity depends only on the members of the family beyond a finite set. -/
theorem Pos.above (h : Pos Z X) (s : Finset ℕ) : Pos {z ∈ Z | Below s z} X :=
  (Big.above h s).mono fun _ hz ↦ ⟨⟨hz.1.1, hz.2⟩, hz.1.2⟩

/-- Positivity depends only on the members of the family beyond a bound. -/
theorem Pos.tail (h : Pos Z X) (m : ℕ) : Pos {z ∈ Z | ∀ a ∈ z, m ≤ a} X :=
  (Big.tail h m).mono fun _ hz ↦ ⟨⟨hz.1.1, hz.2⟩, hz.1.2⟩

/-- Positive sets are infinite. -/
theorem Pos.infinite (h : Pos Z X) : X.Infinite := by
  intro hf
  obtain ⟨m, hm⟩ := exists_bound hf.toFinset
  obtain ⟨z, hz, ⟨a, ha⟩, h1, -⟩ := h 1 (fun _ ↦ 0) (fun _ ↦ Nat.one_pos) m
  exact absurd (hm a (by simpa using hz.2 a ha)) (not_lt.mpr (h1 a ha))

/-- The family `Z` is wide for `𝒜` if the complements of finite unions from `𝒜` are positive. -/
def Wide (𝒜 : Set (Set ℕ)) (Z : Set (Finset ℕ)) : Prop :=
  ∀ F ⊆ 𝒜, F.Finite → Pos Z (⋃₀ F)ᶜ

/-- Wide families are big. -/
theorem Wide.big (h : Wide 𝒜 Z) : Big Z := (h ∅ (empty_subset _) finite_empty).big

/-- Big families are wide for the empty family of sets. -/
theorem wide_empty (h : Big Z) : Wide ∅ Z := fun F hF _ ↦ by
  obtain rfl := subset_empty_iff.mp hF
  exact (pos_univ h).mono (by simp)

/-- A family wide for some sets is wide for fewer sets. -/
theorem Wide.anti (h : Wide 𝒜 Z) (hs : ℬ ⊆ 𝒜) : Wide ℬ Z := fun F hF ↦ h F (hF.trans hs)

/-- Wideness passes to coarser families. -/
theorem Wide.refine (h : Wide 𝒜 Z') (hZ : Refine Z' Z) (hne : ∀ z ∈ Z, z.Nonempty) : Wide 𝒜 Z :=
  fun F hF hf ↦ (h F hF hf).refine hZ hne

/-- Wideness depends only on the members beyond a finite set. -/
theorem Wide.above (h : Wide 𝒜 Z) (s : Finset ℕ) : Wide 𝒜 {z ∈ Z | Below s z} :=
  fun F hF hf ↦ (h F hF hf).above s

/-- Wideness for a family of sets, tested on a sequence of positive sets. -/
theorem wide_of_tests {T : ℕ → Set ℕ} (hne : ∀ z ∈ Z, z.Nonempty) (hT : ∀ j, Pos Z (T j))
    (h : ∀ A ∈ 𝒜, ∃ k, ∀ j ≥ k, ¬ Pos Z (T j ∩ A)) : Wide 𝒜 Z := by
  have key : ∀ F : Set (Set ℕ), F.Finite → F ⊆ 𝒜 → ∃ k, ∀ j ≥ k, ¬ Pos Z (T j ∩ ⋃₀ F) := by
    intro F hf
    induction F, hf using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨0, fun j _ hj ↦ hj.infinite (by simp)⟩
    | @insert A F _ _ ih =>
      intro hF
      obtain ⟨k, hk⟩ := ih ((subset_insert _ _).trans hF)
      obtain ⟨l, hl⟩ := h A (hF (mem_insert _ _))
      refine ⟨max k l, fun j hj hp ↦ ?_⟩
      rw [sUnion_insert, inter_union_distrib_left] at hp
      exact (hp.union hne).elim (hl j ((le_max_right _ _).trans hj))
        (hk j ((le_max_left _ _).trans hj))
  intro F hF hf
  obtain ⟨k, hk⟩ := key F hf hF
  refine (((hT k).mono fun a ha ↦ ?_ : Pos Z (T k ∩ ⋃₀ F ∪ (⋃₀ F)ᶜ)).union hne).resolve_left
    (hk k le_rfl)
  by_cases h' : a ∈ ⋃₀ F
  exacts [.inl ⟨ha, h'⟩, .inr h']

/-- Wideness for two families, the second one relative to all sets wide for the first. -/
theorem wide_union_of (hB : ∀ F ⊆ 𝒜, F.Finite → Wide ℬ (inside Z (⋃₀ F)ᶜ)) :
    Wide (𝒜 ∪ ℬ) Z := by
  intro F hF hf
  have h1 := hB (F ∩ 𝒜) inter_subset_right (hf.subset inter_subset_left) (F ∩ ℬ)
    inter_subset_right (hf.subset inter_subset_left)
  refine Big.mono h1 fun z hz ↦ ⟨hz.1.1, fun a ha ⟨A, hA, haA⟩ ↦ ?_⟩
  rcases hF hA with h' | h'
  exacts [hz.1.2 a ha ⟨A, ⟨hA, h'⟩, haA⟩, hz.2 a ha ⟨A, ⟨hA, h'⟩, haA⟩]

/-- If `Z` is wide for `𝒜`, then so is one of the parts of `Z` inside a set or its complement. If a
finite union from another family has no positive complement, the part inside this union is wide. -/
theorem Wide.inside_of_not (h : Wide 𝒜 Z) (hne : ∀ z ∈ Z, z.Nonempty) (hX : ¬ Pos Z Xᶜ) :
    Wide 𝒜 (inside Z X) := by
  intro F hF hf
  have h1 := h F hF hf
  have h2 : Pos Z (X ∩ (⋃₀ F)ᶜ ∪ Xᶜ) := h1.mono fun a ha ↦ by
    by_cases haX : a ∈ X
    exacts [.inl ⟨haX, ha⟩, .inr haX]
  exact Big.mono ((h2.union hne).resolve_right hX) fun z hz ↦
    ⟨⟨hz.1, fun a ha ↦ (hz.2 a ha).1⟩, fun a ha ↦ (hz.2 a ha).2⟩

/-- **Ultrafilters avoiding a family.** For a sequence of wide families, each refining the one
before, there is an ultrafilter which contains no member of `𝒜` and whose members are positive for
all families. -/
theorem exists_ultrafilter_avoiding {Z : ℕ → Set (Finset ℕ)} (hw : ∀ n, Wide 𝒜 (Z n))
    (hr : ∀ n, Refine (Z (n + 1)) (Z n)) (hne : ∀ n, ∀ z ∈ Z n, z.Nonempty) :
    ∃ U : Ultrafilter ℕ, (∀ A ∈ U, ∀ n, Pos (Z n) A) ∧ ∀ A ∈ 𝒜, Aᶜ ∈ U := by
  have hmono : ∀ {m n}, m ≤ n → Refine (Z n) (Z m) := fun {m n} h ↦ by
    induction h with
    | refl => exact .refl _
    | step _ ih => exact (hr _).trans ih
  let F : Filter ℕ := {
    sets := {A | ∃ n, ∃ F ⊆ 𝒜, F.Finite ∧ ¬ Pos (Z n) (Aᶜ ∩ (⋃₀ F)ᶜ)}
    univ_sets := ⟨0, ∅, empty_subset _, finite_empty, fun h ↦ h.infinite (by simp)⟩
    sets_of_superset := fun {A B} ⟨n, F, hF, hf, hn⟩ hAB ↦ ⟨n, F, hF, hf, fun h ↦
      hn (h.mono (inter_subset_inter_left _ (compl_subset_compl.mpr hAB)))⟩
    inter_sets := fun {A B} ⟨m, F, hF, hf, hm⟩ ⟨n, F', hF', hf', hn⟩ ↦
      ⟨max m n, F ∪ F', union_subset hF hF', hf.union hf', fun h ↦ by
        have h : Pos (Z (max m n)) (Aᶜ ∩ (⋃₀ F)ᶜ ∪ Bᶜ ∩ (⋃₀ F')ᶜ) := h.mono fun a ⟨h1, h2⟩ ↦ by
          rw [sUnion_union, compl_union] at h2
          rw [compl_inter] at h1
          exact h1.imp (⟨·, h2.1⟩) (⟨·, h2.2⟩)
        rcases h.union (hne _) with h | h
        · exact hm (h.refine (hmono (le_max_left _ _)) (hne m))
        · exact hn (h.refine (hmono (le_max_right _ _)) (hne n))⟩ }
  have hF : F.NeBot := ⟨fun h ↦ by
    have : (∅ : Set ℕ) ∈ F := h ▸ Filter.mem_bot
    obtain ⟨n, G, hG, hf, hn⟩ := this
    exact hn ((hw n G hG hf).mono fun a ha ↦ ⟨fun h ↦ h, ha⟩)⟩
  refine ⟨.of F, fun A hA n ↦ by_contra fun h ↦ ?_, fun A hA ↦ Ultrafilter.of_le F ⟨0, {A},
    singleton_subset_iff.mpr hA, finite_singleton A, fun h ↦ h.infinite (by simp)⟩⟩
  have hAc : Aᶜ ∈ Ultrafilter.of F := Ultrafilter.of_le F ⟨n, ∅, empty_subset _, finite_empty,
    fun h' ↦ h (h'.mono fun a ha ↦ by simpa using ha.1)⟩
  exact Ultrafilter.compl_notMem_iff.mpr hA hAc

/-- An ultrafilter which contains the complements of the members of `𝒜` contains the complements
of finite unions. -/
theorem compl_sUnion_mem {U : Ultrafilter ℕ} (h : ∀ A ∈ 𝒜, Aᶜ ∈ U) (hF : F ⊆ 𝒜) (hf : F.Finite) :
    (⋃₀ F)ᶜ ∈ U := by
  rw [compl_sUnion, sInter_image]
  exact (Filter.biInter_mem hf).mpr fun A hA ↦ h A (hF hA)

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
