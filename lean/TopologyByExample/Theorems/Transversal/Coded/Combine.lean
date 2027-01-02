/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Coded.Avoid

/-!
# Combining the thinnings for incompatible codes

An infinite set can follow the decisions of at most one of the
incompatible strings. Each finite family is therefore defeated on
some group of rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.Coded

open CardinalCharacteristics
open Cardinal hiding univ

variable {ι : Type} [LinearOrder ι] {S : ι → Set ℕ} {M : Set (Set ℕ)}
  {a : ℕ → ι} {d : ℕ → ι → Bool}

/-- Finitely many infinite sets cannot account for all the strings. -/
theorem unclaimed (hp : ∀ k l, k ≠ l → ∃ j, j < a k ∧ j < a l ∧ d k j ≠ d l j)
    (hm : IsAlmostDisjointFamily M) {C : Set (Set ℕ)} (hc : C.Finite) (hC : C ⊆ M)
    (S : ι → Set ℕ) : ∃ k, ∀ A ∈ C, ¬ Matches S (a k) (d k) A := by
  have small (A) (hA : A ∈ C) : {k | Matches S (a k) (d k) A}.Finite := by
    apply Set.Subsingleton.finite
    intro k hk l hl
    by_contra hn
    obtain ⟨j, hj, hj', hne⟩ := hp _ _ hn
    have h₁ := hk j hj
    have h₂ := hl j hj'
    refine (hm.infinite_members A (hC hA)) ((h₁.union h₂).subset fun x hx ↦ ?_)
    refine or_iff_not_imp_left.mpr fun h ↦ ⟨hx, fun he ↦ ?_⟩
    have h' : x ∈ side (S j) (d k j) := by_contra fun H ↦ h ⟨hx, H⟩
    cases ha : d k j <;> cases hb : d l j <;> simp [side, ha, hb] at hne he h' <;>
      contradiction
  obtain ⟨k, hk⟩ := (hc.biUnion small).exists_notMem
  exact ⟨k, fun A hA h ↦ hk (mem_iUnion₂.mpr ⟨A, hA, h⟩)⟩

/-- Thin all the groups simultaneously. Distinct rows of the original
array were assigned to distinct places in these groups. -/
theorem combine [WellFoundedLT ι] (hι : ∀ i : ι, #(Iio i) < dominatingNumber)
    (hm : IsAlmostDisjointFamily M) (hd : Different S M)
    {b s : ℕ → Set ℕ} (hb : Injective b) (hbM : ∀ n, b n ∈ M)
    (hs : ∀ n, s n ⊆ b n ∧ (s n).Infinite)
    {e : ℕ → ℕ → ℕ} {Z : ℕ → ℕ → Set ℕ}
    (hp : ∀ k l, k ≠ l → ∃ j, j < a k ∧ j < a l ∧ d k j ≠ d l j)
    (hi : ∀ k l m n, e k m = e l n → k = l ∧ m = n)
    (hz : ∀ k m, Z k m ⊆ s (e k m) ∧ (Z k m).Infinite)
    (he : ∀ k j, j < a k → ∀ᶠ m in atTop, (Z k m \ side (S j) (d k j)).Finite) :
    ∃ t : ℕ → Set ℕ, (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧
      ∀ C : Set (Set ℕ), C.Finite → C ⊆ M → (DominatingMad.missed t C).Infinite := by
  have he' (k) : Injective (e k) := fun _ _ h ↦ (hi _ _ _ _ h).2
  choose t ht hv using fun k ↦ avoid hm hd (hι (a k)) (hb.comp (he' k))
    (fun m ↦ hbM (e k m))
    (fun m ↦ ⟨(hz k m).1.trans (hs _).1, (hz k m).2⟩) (he k)
  let u (p : ℕ × ℕ) := e p.1 p.2
  have hu : Injective u := by
    rintro ⟨k, m⟩ ⟨l, n⟩ h
    exact Prod.ext (hi k l m n h).1 (hi k l m n h).2
  let v := extend u (uncurry t) s
  have heq (k m) : v (e k m) = t k m := hu.extend_apply _ _ (k, m)
  refine ⟨v, fun n ↦ ?_, fun C hc hC ↦ ?_⟩
  · by_cases hn : n ∈ range u
    · obtain ⟨⟨k, m⟩, rfl⟩ := hn
      change v (e k m) ⊆ s (e k m) ∧ (v (e k m)).Infinite
      rw [heq]
      exact ⟨(ht k m).1.trans (hz k m).1, (ht k m).2⟩
    have : v n = s n := extend_apply' _ _ _ hn
    rw [this]
    exact ⟨Subset.rfl, (hs n).2⟩
  obtain ⟨k, hk⟩ := unclaimed hp hm hc hC S
  refine ((hv k C hc hC hk).image (he' k).injOn).mono ?_
  rintro _ ⟨m, h, rfl⟩
  change Disjoint (v (e k m)) _
  rwa [heq]

end TopologyByExample.Alpha.Transversal.Coded
