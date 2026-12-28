/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Theorems.MillerConsequencesTau
public import TopologyByExample.OpenProblems.Resolved.LaverChains
import all TopologyByExample.Theorems.HurewiczGroupable

/-!
# The Hurewicz property and τ-covers under the Laver principles

Under the Laver principles, a Lindelöf space in which one can choose finite unions from open covers
so that they form a τ-cover is a Hurewicz space: the chain of sets of rounds in which the points
are covered meets almost all intervals of a fixed interval sequence.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- A sequence of increasing open covers by proper sets that refine one another. -/
structure IsDescending (W : ℕ → ℕ → Set X) : Prop where
  /-- The sets are open. -/
  isOpen : ∀ n k, IsOpen (W n k)
  /-- Every cover is increasing. -/
  mono : ∀ n, Monotone (W n)
  /-- The sets with a given index decrease. -/
  anti : ∀ k, Antitone fun n ↦ W n k
  /-- Every row is a cover. -/
  covers : ∀ n x, ∃ k, x ∈ W n k
  /-- The sets are proper. -/
  proper : ∀ n k, W n k ≠ univ

/-- It suffices to bound descending sequences of increasing covers. -/
theorem boundedCovers_of_descending
    (h : ∀ W : ℕ → ℕ → Set X, IsDescending W → ∃ b : ℕ → ℕ, ∀ x, ∀ᶠ n in atTop, x ∈ W n (b n)) :
    BoundedCovers X := by
  classical
  intro U ho hc
  let W (n k : ℕ) : Set X := {x | ∀ m ≤ n, ∃ i ≤ k, x ∈ U m i}
  have hanti (k) {n n' : ℕ} (hn : n ≤ n') : W n' k ⊆ W n k := fun x hx m hm ↦ hx m (hm.trans hn)
  have hcov (n x) : ∃ k, x ∈ W n k := by
    choose i hi using fun m ↦ hc m x
    exact ⟨(Finset.range (n + 1)).sup i, fun m hm ↦ ⟨i m, Finset.le_sup (f := i)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hm)), hi m⟩⟩
  by_cases hall : ∀ n, ∃ k, W n k = univ
  · choose b hb using hall
    refine ⟨b, fun x ↦ Eventually.of_forall fun n ↦ ?_⟩
    have hx : x ∈ W n (b n) := by rw [hb]; trivial
    exact hx n le_rfl
  push Not at hall
  obtain ⟨N, hN⟩ := hall
  have hopen (n k) : IsOpen (W n k) := by
    have : W n k = ⋂ m ∈ Finset.range (n + 1), ⋃ i ∈ Finset.range (k + 1), U m i := by
      ext x
      simp only [W, mem_ofPred_eq, mem_iInter₂, mem_iUnion₂, Finset.mem_range, Nat.lt_succ_iff,
        exists_prop]
    rw [this]
    exact isOpen_biInter_finset fun m _ ↦ isOpen_biUnion fun i _ ↦ ho m i
  obtain ⟨b, hb⟩ := h (fun n ↦ W (N + n))
    { isOpen := fun _ _ ↦ hopen _ _
      mono := fun n k k' hk x hx m hm ↦ (hx m hm).imp fun i hi ↦ ⟨hi.1.trans hk, hi.2⟩
      anti := fun k n n' hn ↦ hanti k (Nat.add_le_add_left hn N)
      covers := fun n x ↦ hcov _ x
      proper := fun n k hu ↦ hN k (eq_univ_of_univ_subset (hu ▸ hanti k (Nat.le_add_right N n))) }
  refine ⟨fun n ↦ b (n - N), fun x ↦ ?_⟩
  filter_upwards [(tendsto_sub_atTop_nat N).eventually (hb x), eventually_ge_atTop N] with n hx hn
  rw [Nat.add_sub_cancel' hn] at hx
  exact hx n le_rfl

theorem IsDescending.sUnion_subset {W : ℕ → ℕ → Set X} (hW : IsDescending W) (n : ℕ)
    {F : Set (Set X)} (hF : F.Finite) (hs : ∀ u ∈ F, ∃ k, u ⊆ W n k) : ∃ k, ⋃₀ F ⊆ W n k := by
  choose! k hk using hs
  obtain ⟨K, hK⟩ := (hF.image k).bddAbove
  exact ⟨K, Set.sUnion_subset fun u hu ↦ (hk u hu).trans (hW.mono n (hK (mem_image_of_mem k hu)))⟩

/-- Some rows of a sequence whose range is a τ-cover give a chain of sets of natural numbers. -/
theorem exists_chainFamily {V : ℕ → Set X} (h : range V ∈ tauCovers X) :
    ∃ D : Set ℕ, IsChainFamily fun x ↦ {n ∈ D | x ∈ V n} := by
  obtain ⟨D, -, hD⟩ := exists_subset_bijOn univ V
  rw [image_univ] at hD
  refine ⟨D, fun x ↦ ?_, fun x y ↦ (h.2.2 x y).imp (fun hf ↦ ?_) fun hf ↦ ?_⟩
  · refine Infinite.of_image V ((h.2.1 x).mono ?_)
    rintro u ⟨hu, hx⟩
    obtain ⟨n, hn, rfl⟩ := hD.surjOn hu
    exact ⟨n, ⟨hn, hx⟩, rfl⟩
  all_goals
    refine Finite.of_finite_image (f := V) (hf.subset ?_)
      (hD.injOn.mono fun n hn ↦ hn.1.1)
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨mem_range_self n, hn.1.2, fun hc ↦ hn.2 ⟨hn.1.1, hc⟩⟩

/-- Under the Laver principles, finite unions that form τ-covers yield bounds for countable open
covers. -/
theorem boundedCovers_of_ufinTau (hp : LaverPrinciples)
    (h : SelectionUfin (openCovers X) (tauCovers X)) : BoundedCovers X := by
  classical
  refine boundedCovers_of_descending fun W hW ↦ ?_
  have hsup (n : ℕ) {F : Set (Set X)} (hF : F.Finite) (hs : F ⊆ range (W n)) :
      ∃ k, ⋃₀ F ⊆ W n k := hW.sUnion_subset n hF fun u hu ↦ by
    obtain ⟨k, rfl⟩ := hs hu
    exact ⟨k, Subset.rfl⟩
  obtain ⟨F, hF, hτ⟩ := h (fun n ↦ range (W n)) fun n ↦ by
    refine ⟨⟨⟨⟨_, mem_range_self 0⟩, fun x ↦ ?_, ?_⟩, ?_⟩, fun G hG hu ↦ ?_⟩
    · obtain ⟨k, hk⟩ := hW.covers n x
      exact ⟨_, mem_range_self k, hk⟩
    · rintro ⟨k, hk⟩
      exact hW.proper n k hk
    · rintro _ ⟨k, rfl⟩
      exact hW.isOpen n k
    · obtain ⟨k, hk⟩ := hsup n G.finite_toSet hG
      exact hW.proper n k (eq_univ_of_univ_subset (hu ▸ hk))
  choose m hm using fun n ↦ hsup n (hF n).1 (hF n).2
  obtain ⟨D, hD⟩ := exists_chainFamily hτ
  obtain ⟨g, hg⟩ := hD.exists_meeting hp
  refine ⟨fun M ↦ (Finset.range (g M)).sup m, fun x ↦ ?_⟩
  filter_upwards [hg x] with M hM
  obtain ⟨n, ⟨-, hx⟩, hMn, hn⟩ := hM
  exact hW.mono M (Finset.le_sup (f := m) (Finset.mem_range.mpr hn)) (hW.anti _ hMn (hm n hx))

theorem hurewicz_of_boundedCovers [LindelofSpace X] (h : BoundedCovers X) : Hurewicz X :=
  Hurewicz.of_select fun U hU ↦ h.select (fun n (j : U n) ↦ j.val)
    (fun n j ↦ (hU n).isOpen _ j.property) fun n x ↦ by
      obtain ⟨A, hA, hx⟩ := (hU n).covers x
      exact ⟨⟨A, hA⟩, hx⟩

theorem ufinGamma_of_hurewicz (h : Hurewicz X) :
    SelectionUfin (openCovers X) (gammaCovers X) := by
  intro U hU
  obtain ⟨F, hF, hr⟩ := h U (fun n ↦ (hU n).1) fun n ↦ (hU n).2
  exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hr⟩

theorem ufinTau_of_hurewicz (h : Hurewicz X) :
    SelectionUfin (openCovers X) (tauCovers X) := by
  intro U hU
  obtain ⟨F, hF, hr⟩ := ufinGamma_of_hurewicz h U hU
  exact ⟨F, hF, gammaCovers_subset_tauCovers hr⟩

/-- Under the Laver principles, `U_fin(𝒪, Τ)` is the Hurewicz property. -/
theorem ufinTau_iff_hurewicz [LindelofSpace X] (hp : LaverPrinciples) :
    SelectionUfin (openCovers X) (tauCovers X) ↔ Hurewicz X :=
  ⟨fun h ↦ hurewicz_of_boundedCovers (boundedCovers_of_ufinTau hp h), ufinTau_of_hurewicz⟩

end TopologyByExample.OpenProblems.Resolved.LaverChains
