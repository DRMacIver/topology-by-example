/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HittingPrinciples
import Mathlib.Order.CompleteLattice.Chain
import Mathlib.Data.Nat.Nth

/-!
# Chains of sets of natural numbers under the Laver principles

If every ω-hitting family contains an ω-hitting subfamily of size at most `ℵ₁`, then a chain of
infinite sets of natural numbers, ordered by inclusion modulo finite sets, either has an infinite
pseudointersection or a coinitial subfamily of size at most `ℵ₁`. When moreover `𝔟 > ℵ₁`, there is
one function `g` such that every member of the chain meets almost all intervals `[N, g N)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha

variable {X : Type}

/-- The sets are infinite and pairwise comparable modulo finite sets. -/
structure IsChainFamily (a : X → Set ℕ) : Prop where
  /-- Every set is infinite. -/
  infinite : ∀ x, (a x).Infinite
  /-- Any two sets are comparable modulo finite sets. -/
  comparable : ∀ x y, (a x \ a y).Finite ∨ (a y \ a x).Finite

theorem finite_sdiff_trans {A B C : Set ℕ} (h : (A \ B).Finite) (h' : (B \ C).Finite) :
    (A \ C).Finite :=
  (h.union h').subset fun n hn ↦ (em (n ∈ B)).elim (fun hb ↦ Or.inr ⟨hb, hn.2⟩)
    fun hb ↦ Or.inl ⟨hn.1, hb⟩

/-- A chain without an infinite pseudointersection has a coinitial subfamily of size at most
`ℵ₁`. -/
theorem IsChainFamily.exists_coinitial {a : X → Set ℕ} (h : IsChainFamily a) (hp : SmallHitting)
    (hn : ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ x, (A \ a x).Finite) :
    ∃ S : Set X, #S ≤ ℵ₁ ∧ ∀ x, ∃ y ∈ S, (a y \ a x).Finite := by
  classical
  by_contra! hS
  have below (S : Set X) (hc : #S ≤ ℵ₁) : ∃ x, ∀ y ∈ S, (a x \ a y).Finite := by
    obtain ⟨x, hx⟩ := hS S hc
    exact ⟨x, fun y hy ↦ (h.comparable x y).resolve_right (hx y hy)⟩
  let H : Set (Set ℕ) := {B | B.Infinite ∧ ∃ x, (a x ∩ B).Finite}
  have hH : OmegaHitting H := by
    intro A hA
    have hex (i : ℕ) : ∃ x, (A i \ a x).Infinite := by
      by_contra! hc
      exact hn ⟨A i, hA i, hc⟩
    choose x hx using hex
    obtain ⟨y, hy⟩ := below (range x)
      ((mk_le_aleph0_iff.mpr (countable_range x).to_subtype).trans (aleph0_le_aleph 1))
    have hi (i : ℕ) : (A i ∩ (a y)ᶜ).Infinite :=
      ((hx i).sdiff (hy (x i) (mem_range_self i))).mono
        fun n (hn' : n ∈ (A i \ a (x i)) \ (a y \ a (x i))) ↦
          ⟨hn'.1.1, fun hc ↦ hn'.2 ⟨hc, hn'.1.2⟩⟩
    refine ⟨(a y)ᶜ, ⟨(hi 0).mono inter_subset_right, y, ?_⟩, hi⟩
    rw [inter_compl_self]
    exact finite_empty
  obtain ⟨G, hG, hGc, hhit⟩ := hp H (fun B (hB : B ∈ H) ↦ hB.1) hH
  choose x hx using fun B : G ↦ (hG B.property).2
  obtain ⟨y, hy⟩ := below (range x) (mk_range_le.trans hGc)
  obtain ⟨B, hB, hi⟩ := hhit (fun _ ↦ a y) fun _ ↦ h.infinite y
  refine hi 0 (((hx ⟨B, hB⟩).union (hy _ (mem_range_self ⟨B, hB⟩))).subset fun n hn' ↦ ?_)
  by_cases hc : n ∈ a (x ⟨B, hB⟩)
  · exact Or.inl ⟨hc, hn'.2⟩
  · exact Or.inr ⟨hn'.1, hc⟩

/-- Under the Laver principles the members of a chain meet almost all intervals of one interval
sequence. -/
theorem IsChainFamily.exists_meeting {a : X → Set ℕ} (h : IsChainFamily a)
    (hp : LaverPrinciples) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ N in atTop, ∃ n ∈ a x, N ≤ n ∧ n < g N := by
  have next {A : Set ℕ} (hA : A.Infinite) (N : ℕ) : ∃ n ∈ A, N ≤ n := by
    obtain ⟨n, hn, hn'⟩ := hA.exists_gt N
    exact ⟨n, hn, hn'.le⟩
  have late {A B : Set ℕ} (hAB : (A \ B).Finite) : ∀ᶠ N in atTop, ∀ n ∈ A, N ≤ n → n ∈ B := by
    obtain ⟨M, hM⟩ := hAB.bddAbove
    filter_upwards [eventually_gt_atTop M] with N hN n hn hNn
    by_contra hc
    exact absurd (hM ⟨hn, hc⟩) (not_le.mpr (hN.trans_le hNn))
  by_cases hn : ∃ A : Set ℕ, A.Infinite ∧ ∀ x, (A \ a x).Finite
  · obtain ⟨A, hA, hAx⟩ := hn
    choose f hfA hf using next hA
    refine ⟨fun N ↦ f N + 1, fun x ↦ ?_⟩
    filter_upwards [late (hAx x)] with N hN
    exact ⟨f N, hN _ (hfA N) (hf N), hf N, Nat.lt_succ_self _⟩
  · obtain ⟨S, hSc, hS⟩ := h.exists_coinitial hp.1 hn
    choose f hfa hf using fun x : X ↦ next (h.infinite x)
    obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_cardinal_lt
      (F := range fun y : S ↦ f y) ((mk_range_le.trans hSc).trans_lt
        (lt_of_le_of_ne CardinalCharacteristics.aleph_one_le_boundingNumber (Ne.symm hp.2)))
    refine ⟨fun N ↦ g N + 1, fun x ↦ ?_⟩
    obtain ⟨y, hy, hyx⟩ := hS x
    filter_upwards [late hyx, hg _ (mem_range_self (⟨y, hy⟩ : S))] with N hN hgN
    exact ⟨f y N, hN _ (hfa y N) (hf y N), hf y N, Nat.lt_succ_of_le hgN⟩

/-- There is a chain of infinite sets without an infinite pseudointersection. -/
theorem exists_chain_no_pseudointersection :
    ∃ T : Set (Set ℕ), IsChainFamily (fun t : T ↦ t.val) ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ t : T, (A \ t.val).Finite := by
  let r (A B : {A : Set ℕ // A.Infinite}) : Prop := (A.val \ B.val).Finite
  let C := maxChain r
  have hC : IsMaxChain r C := maxChain_spec
  refine ⟨Subtype.val '' C, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨_, t, -, rfl⟩
    exact t.property
  · rintro ⟨_, t, ht, rfl⟩ ⟨_, t', ht', rfl⟩
    by_cases he : t = t'
    · subst he
      exact Or.inl (by simp)
    · exact hC.isChain ht ht' he
  · rintro ⟨A, hA, hAt⟩
    let e := Nat.nth (· ∈ A)
    have he : StrictMono e := Nat.nth_strictMono hA
    have heA (n) : e n ∈ A := Nat.nth_mem_of_infinite hA n
    let A' : Set ℕ := range fun n ↦ e (2 * n)
    have hA' : A'.Infinite := infinite_range_of_injective fun m n hmn ↦ by
      have := he.injective hmn
      omega
    have hsub : A' ⊆ A := by
      rintro _ ⟨n, rfl⟩
      exact heA _
    have hd : (A \ A').Infinite := by
      have h1 : (range fun n ↦ e (2 * n + 1)).Infinite :=
        infinite_range_of_injective fun m n hmn ↦ by
          have := he.injective hmn
          omega
      refine h1.mono ?_
      rintro _ ⟨n, rfl⟩
      refine ⟨heA _, ?_⟩
      rintro ⟨m, hm⟩
      have := he.injective hm
      omega
    have hall (t : {A : Set ℕ // A.Infinite}) (ht : t ∈ C) : (A' \ t.val).Finite :=
      (hAt ⟨t.val, mem_image_of_mem _ ht⟩).subset (sdiff_subset_sdiff_left hsub)
    have hmem : (⟨A', hA'⟩ : {A : Set ℕ // A.Infinite}) ∈ C := by
      by_contra hc
      refine hC.not_superChain ⟨hC.isChain.insert fun t ht _ ↦ Or.inl (hall t ht),
        ssubset_insert hc⟩
    exact hd (hAt ⟨A', mem_image_of_mem _ hmem⟩)

/-- Under the Laver principles there is a chain of at most `ℵ₁` infinite sets that is closed under
finite changes and has no infinite pseudointersection. -/
theorem exists_small_chain (hp : SmallHitting) :
    ∃ T : Set (Set ℕ), #T ≤ ℵ₁ ∧ IsChainFamily (fun t : T ↦ t.val) ∧
      (¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ t : T, (A \ t.val).Finite) ∧
      T.Nonempty ∧ ∀ t ∈ T, ∀ F : Finset ℕ, t \ F ∈ T := by
  obtain ⟨T, hT, hn⟩ := exists_chain_no_pseudointersection
  obtain ⟨S, hSc, hS⟩ := hT.exists_coinitial hp hn
  let f (p : S × Finset ℕ) : Set ℕ := p.1.val.val \ p.2
  have hf (p) : (p.1.val.val \ f p).Finite := p.2.finite_toSet.subset fun n hn' ↦
    by_contra fun hc ↦ hn'.2 ⟨hn'.1, hc⟩
  have hf' (p) : (f p \ p.1.val.val).Finite := by
    refine finite_empty.subset fun n hn' ↦ hn'.2 hn'.1.1
  have hne : S.Nonempty := by
    by_contra hc
    have hT' : IsEmpty T := ⟨fun t ↦ hc ((hS t).imp fun _ h ↦ h.1)⟩
    exact hn ⟨univ, infinite_univ, fun t ↦ isEmptyElim t⟩
  refine ⟨range f, ?_, ⟨?_, ?_⟩, ?_, ?_, ?_⟩
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hSc ((mk_le_aleph0_iff.mpr inferInstance).trans (aleph0_le_aleph 1))).trans
      (mul_eq_self (aleph0_le_aleph 1)).le
  · rintro ⟨_, p, rfl⟩
    exact (hT.infinite p.1.val).sdiff p.2.finite_toSet
  · rintro ⟨_, p, rfl⟩ ⟨_, q, rfl⟩
    exact (hT.comparable p.1.val q.1.val).imp
      (fun h ↦ finite_sdiff_trans (hf' p) (finite_sdiff_trans h (hf q)))
      fun h ↦ finite_sdiff_trans (hf' q) (finite_sdiff_trans h (hf p))
  · rintro ⟨A, hA, hAt⟩
    refine hn ⟨A, hA, fun t ↦ ?_⟩
    obtain ⟨s, hs, hst⟩ := hS t
    exact finite_sdiff_trans (finite_sdiff_trans (hAt ⟨_, mem_range_self (⟨s, hs⟩, ∅)⟩) (hf' _)) hst
  · obtain ⟨s, hs⟩ := hne
    exact ⟨_, mem_range_self (⟨s, hs⟩, ∅)⟩
  · classical
    rintro _ ⟨p, rfl⟩ F
    refine ⟨(p.1, p.2 ∪ F), ?_⟩
    simp only [f, Finset.coe_union, sdiff_sdiff]

end TopologyByExample.OpenProblems.Resolved.LaverChains
