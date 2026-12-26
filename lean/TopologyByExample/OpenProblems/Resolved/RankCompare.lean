/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Comparison of the ordinal invariants of two families of finite sets

Suppose that infinitely many elements of `I` are assigned to every element of `I'`, and that every
injective choice of assigned elements carries the members of a family of finite subsets of `I'` to
members of a family of finite subsets of `I`. Then Borst's ordinal of the first family is at most
that of the second one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.RankCompare

open QagtPartQ1

variable {I I' : Type}

/-- An injective choice of elements of the assigned sets for the elements of `σ`. -/
def IsLift (Φ : I' → Set I) (σ : Set I') (l : I' → I) : Prop :=
  InjOn l σ ∧ ∀ a ∈ σ, l a ∈ Φ a

theorem exists_lift_union {Φ : I' → Set I} {σ τ : Set I'} (hσ : σ.Finite) (hτ : τ.Finite)
    (hΦ : ∀ a ∈ τ, (Φ a).Infinite) {l : I' → I} (hl : IsLift Φ σ l) :
    ∃ l', EqOn l' l σ ∧ IsLift Φ (σ ∪ τ) l' := by
  classical
  induction τ, hτ using Set.Finite.induction_on with
  | empty => exact ⟨l, fun _ _ ↦ rfl, by rwa [union_empty]⟩
  | @insert a τ ha hτ ih =>
    obtain ⟨l', hl', h1, h2⟩ := ih fun b hb ↦ hΦ b (mem_insert_of_mem _ hb)
    by_cases haσ : a ∈ σ
    · refine ⟨l', hl', ?_⟩
      rw [union_insert, insert_eq_of_mem (mem_union_left τ haσ)]
      exact ⟨h1, h2⟩
    have hau : a ∉ σ ∪ τ := fun h ↦ h.elim haσ ha
    obtain ⟨c, hc, hcn⟩ := (hΦ a (mem_insert _ _)).exists_notMem_finite ((hσ.union hτ).image l')
    have hne : ∀ b ∈ σ ∪ τ, Function.update l' a c b = l' b := fun b hb ↦
      Function.update_of_ne (fun h : b = a ↦ hau (h ▸ hb)) _ _
    refine ⟨Function.update l' a c, fun b hb ↦ (hne b (.inl hb)).trans (hl' hb), ?_, ?_⟩
    · rw [union_insert, injOn_insert hau]
      refine ⟨h1.congr fun b hb ↦ (hne b hb).symm, ?_⟩
      rintro ⟨b, hb, hbc⟩
      rw [hne b hb, Function.update_self] at hbc
      exact hcn ⟨b, hb, hbc⟩
    · rw [union_insert]
      rintro b (rfl | hb)
      · rwa [Function.update_self]
      · rw [hne b hb]
        exact h2 b hb

theorem borstOrdLe_of_lifts {M : Set (Set I)} {M' : Set (Set I')} (Φ : I' → Set I)
    (hΦ : ∀ σ ∈ M', ∀ a ∈ σ, (Φ a).Infinite)
    (hM : ∀ σ ∈ M', ∀ l, IsLift Φ σ l → l '' σ ∈ M) {α : Ordinal.{0}} (h : BorstOrdLe M α) :
    BorstOrdLe M' α := by
  classical
  obtain ⟨r, hr0, hrpos, hrlt⟩ := h
  rcases isEmpty_or_nonempty I with hI | ⟨⟨i₀⟩⟩
  · have hno : ∀ σ : Set I', ¬ ∃ τ : Set I', τ.Finite ∧ τ.Nonempty ∧ Disjoint σ τ ∧
        σ ∪ τ ∈ M' := by
      rintro σ ⟨τ, -, ⟨a, ha⟩, -, h⟩
      obtain ⟨c, -⟩ := (hΦ _ h a (.inr ha)).nonempty
      exact hI.elim c
    exact ⟨fun _ ↦ 0, zero_le, fun σ _ h ↦ absurd h (hno σ), fun σ a _ _ h ↦ absurd h (hno _)⟩
  have hempty : IsLift Φ ∅ fun _ ↦ i₀ := ⟨injOn_empty _, fun a ha ↦ absurd ha (notMem_empty a)⟩
  -- the least value of the given function on the images of lifts
  let r' : Set I' → Ordinal.{0} := fun σ ↦ sInf {o | ∃ l, IsLift Φ σ l ∧ o = r (l '' σ)}
  have hle : ∀ σ l, IsLift Φ σ l → r' σ ≤ r (l '' σ) := fun σ l hl ↦ csInf_le' ⟨l, hl, rfl⟩
  have hex : ∀ σ l, IsLift Φ σ l → ∃ l', IsLift Φ σ l' ∧ r' σ = r (l' '' σ) := fun σ l hl ↦
    csInf_mem (s := {o | ∃ l, IsLift Φ σ l ∧ o = r (l '' σ)}) ⟨_, l, hl, rfl⟩
  -- the image of a lift of an extendable set is extendable
  have hext : ∀ σ τ : Set I', ∀ l, Disjoint σ τ → τ.Finite → τ.Nonempty → σ ∪ τ ∈ M' →
      IsLift Φ (σ ∪ τ) l → ∃ τ' : Set I, τ'.Finite ∧ τ'.Nonempty ∧ Disjoint (l '' σ) τ' ∧
        l '' σ ∪ τ' ∈ M := by
    intro σ τ l hd hτ hτn hm hl
    refine ⟨l '' τ, hτ.image l, hτn.image l, ?_, ?_⟩
    · rw [disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      exact disjoint_left.1 hd ha (hl.1 (.inr hb) (.inl ha) hab ▸ hb)
    · rw [← image_union]
      exact hM _ hm l hl
  refine ⟨r', (hle ∅ _ hempty).trans (by rwa [image_empty]), ?_, ?_⟩
  · rintro σ hσ ⟨τ, hτ, hτn, hd, hm⟩
    obtain ⟨l₀, -, hl₀⟩ := exists_lift_union finite_empty hσ
      (fun a ha ↦ hΦ _ hm a (.inl ha)) hempty
    rw [empty_union] at hl₀
    obtain ⟨l, hl, hlr⟩ := hex σ l₀ hl₀
    obtain ⟨l', hl', hl'u⟩ := exists_lift_union hσ hτ (fun a ha ↦ hΦ _ hm a (.inr ha)) hl
    rw [hlr, ← hl'.image_eq]
    exact hrpos _ (hσ.image _) (hext σ τ l' hd hτ hτn hm hl'u)
  · rintro σ a hσ ha ⟨τ, hτ, hτn, hd, hm⟩
    obtain ⟨l₀, -, hl₀⟩ := exists_lift_union finite_empty hσ
      (fun b hb ↦ hΦ _ hm b (.inl (mem_insert_of_mem _ hb))) hempty
    rw [empty_union] at hl₀
    obtain ⟨l, hl, hlr⟩ := hex σ l₀ hl₀
    obtain ⟨l', hl', hl'u⟩ := exists_lift_union hσ ((hτ.insert a)) (fun b hb ↦ hΦ _ hm b (by
      rcases hb with rfl | hb
      · exact .inl (mem_insert _ _)
      · exact .inr hb)) hl
    have hu : σ ∪ insert a τ = insert a σ ∪ τ := by rw [union_insert, insert_union]
    rw [hu] at hl'u
    have hsub : insert a σ ⊆ insert a σ ∪ τ := subset_union_left
    have himg : l' '' insert a σ = insert (l' a) (l '' σ) := by
      rw [image_insert_eq, hl'.image_eq]
    rw [hlr]
    refine (hle _ l' ⟨hl'u.1.mono hsub, fun b hb ↦ hl'u.2 b (hsub hb)⟩).trans_lt ?_
    rw [himg]
    refine hrlt _ _ (hσ.image _) ?_ ?_
    · rintro ⟨b, hb, hbe⟩
      rw [← hl' hb] at hbe
      exact ha (hl'u.1 (hsub (mem_insert_of_mem _ hb)) (hsub (mem_insert _ _)) hbe ▸ hb)
    · rw [← himg]
      exact hext _ τ l' hd hτ hτn hm hl'u

end TopologyByExample.OpenProblems.Resolved.RankCompare
