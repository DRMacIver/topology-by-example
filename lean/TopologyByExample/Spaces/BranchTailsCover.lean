/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTails
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Compact sets in the branch tails space

A compact set meets each row at bounded heights. Recursively choosing
letters above these bounds gives a branch tail disjoint from the compact
set. This simultaneously defeats countable outer bases and yields a
k-cover which cannot be thinned to a countable k-cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.BranchTails

open CoverGames

/-- A compact set has bounded heights in each individual row. -/
theorem row_bound {K : Set Space} (hk : IsCompact K) (r : Row) :
    ∃ n : ℕ, ∀ x ∈ K, x.row = r → x.ht ≤ n := by
  let U (n : ℕ) := {x : Space | x.row = r → x.ht ≤ n}
  have ho (n : ℕ) : IsOpen (U n) := by
    refine ⟨fun x y hx he hl h ↦ hl.trans (hx (he.symm.trans h)), fun _ _ ↦
      ⟨{r}, ∅, finite_singleton _, finite_empty, by simp, fun y hy ↦ ?_⟩⟩
    exact .inl (by_contra fun hn ↦ hy (fun h ↦ (hn h).elim))
  have hc : K ⊆ ⋃ n, U n := fun x _ ↦ mem_iUnion.mpr ⟨x.ht, fun _ ↦ le_rfl⟩
  have hm : Monotone U := fun _ _ h _ hx he ↦ (hx he).trans h
  obtain ⟨n, hn⟩ := hk.elim_directed_cover _ ho hc hm.directed_le
  exact ⟨n, fun _ hx ↦ hn hx⟩

/-- A compact set misses a branch tail even after excluding countably
many finite groups of branches. -/
theorem missing_tail {K : Set Space} (hk : IsCompact K) {B : ℕ → Set (ℕ → ℕ)}
    (hb : ∀ n, (B n).Finite) :
    ∃ b : ℕ → ℕ, K ⊆ (tail b)ᶜ ∧ ∀ n, b ∉ B n := by
  choose g hg using row_bound hk
  choose k hk' using fun n ↦ ((hb n).image fun c ↦ c n).bddAbove
  let F (n : ℕ) (u : ∀ i : ℕ, i < n → ℕ) :=
    g ⟨n, fun i ↦ u i i.isLt⟩ + k n + 1
  let b : ℕ → ℕ := Nat.strongRec (motive := fun _ ↦ ℕ) F
  have he (n : ℕ) : b n = g (word b n) + k n + 1 := Nat.strongRec_eq ..
  refine ⟨b, ?_, fun n h ↦ ?_⟩
  · rintro x hx ⟨n, hn, hl⟩
    have h := hg _ x hx hn
    rw [he] at hl
    omega
  have hl : b n ≤ k n := hk' n (mem_image_of_mem (fun c ↦ c n) h)
  rw [he] at hl
  omega

/-- No nonempty compact set has countable outer character. -/
theorem noCompactCharacter : ¬HasCompactSetOfCountableCharacter Space := by
  rintro ⟨K, ⟨x, hx⟩, hk, hb⟩
  obtain ⟨U, ho, hbase⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose R B hr hf _ hsub using fun n ↦ (ho n).1.2 x ((ho n).2 hx)
  obtain ⟨b, hs, hn⟩ := missing_tail hk hf
  obtain ⟨n, -, hu⟩ := hbase.toHasBasis.mem_iff.mp
    ((isClosed_tail b).isOpen_compl.mem_nhdsSet.mpr hs)
  have hi : Injective (word b) := fun _ _ he ↦ congrArg Sigma.fst he
  refine infinite_range_of_injective hi ((finite_missed (hr n) (hf n) (hsub n) (hn n)).subset ?_)
  rintro _ ⟨j, rfl⟩
  let y : Space := ⟨word b j, b j⟩
  have hy : y ∈ tail b := ⟨j, rfl, le_rfl⟩
  exact ⟨y, ⟨hy, fun h ↦ hu h hy⟩, rfl⟩

/-- The open complements of the branch tails form a k-cover without
a countable k-subcover. -/
theorem not_kLindelof : ¬CountableSubcover .compact Space := by
  intro _
  let f (b : ℕ → ℕ) := (tail b)ᶜ
  have ho : Legal .compact (range f) := by
    refine ⟨range_nonempty _, ?_, ?_, ?_⟩
    · rintro _ ⟨b, rfl⟩
      exact (isClosed_tail b).isOpen_compl
    · rintro _ ⟨b, he⟩
      have hm : (⟨word b 0, b 0⟩ : Space) ∈ f b := he.symm ▸ mem_univ _
      exact hm ⟨0, rfl, le_rfl⟩
    intro K hk
    obtain ⟨b, hb, -⟩ := missing_tail hk (B := fun _ ↦ ∅) fun _ ↦ finite_empty
    exact ⟨_, mem_range_self b, hb⟩
  obtain ⟨V, hv, hc, hcov⟩ := CountableSubcover.out _ ho
  obtain ⟨W, hw, -⟩ := hcov ∅ isCompact_empty
  obtain ⟨U, hu⟩ := hc.exists_eq_range ⟨W, hw⟩
  choose b hb using fun n ↦ hv (hu.symm ▸ mem_range_self n : U n ∈ V)
  let p (n : ℕ) : Space := ⟨word (b n) n, b n n⟩
  have hi : InjOn Space.row (range p) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg p (congrArg Sigma.fst he)
  obtain ⟨u, hm, hs⟩ := hcov _ (compact_section hi)
  rw [hu] at hm
  obtain ⟨n, rfl⟩ := hm
  rw [← hb n] at hs
  exact hs (mem_range_self n) ⟨n, rfl, le_rfl⟩

end TopologyByExample.BranchTails
