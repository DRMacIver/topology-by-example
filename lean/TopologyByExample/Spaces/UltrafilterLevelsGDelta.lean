/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LeafBundle004
import all TopologyByExample.Spaces.LeafBundle004
public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Theorems.BelowMeasurable
import TopologyByExample.Theorems.MengerProductReal
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import all TopologyByExample.Theorems.CoverGames

/-!
# Large spaces with Gδ points from the tower of ultrafilters

Use the Juhász construction described in Example 7 of Aurichi and Bella,
*A definitive improvement of a game-theoretic bound and the long tightness game*.
Every point above a given level induces a free ultrafilter on it. Countable
incompleteness supplies a Gδ neighbourhood missing that level. Removing the
bottom level exposes a large discrete open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.UltrafilterLevels

private theorem small (n : ℕ) : BelowMeasurable (Level n) := by
  induction n with
  | zero =>
    apply BelowMeasurable.two_continuum
    change #J ≤ 2 ^ 𝔠
    rw [mk_Icc_real (by norm_num : (0 : ℝ) < 5)]
    exact (cantor 𝔠).le
  | succ n ih =>
    have hf : Function.Injective (fun p : Level (n + 1) ↦ (filterAt n p : Filter (Level n)).sets) :=
      fun _ _ h ↦ Subtype.ext (Ultrafilter.coe_injective (Filter.sets_injective h))
    exact BelowMeasurable.of_injective hf ih.powerset.powerset

private theorem extend {n : ℕ} {p : Level (n + 1)} {U : Set Space} (ho : IsOpen U)
    (h : inc n ⁻¹' U ∈ filterAt n p) : IsOpen (insert (inc (n + 1) p) U) := by
  rintro k q (he | hq)
  · have e : k + 1 = n + 1 := congrArg (fun z : Space ↦ z.1) he
    obtain rfl : k = n := Nat.succ.inj e
    obtain rfl : q = p := eq_of_heq (Sigma.mk.inj he).2
    exact mem_of_superset h (preimage_mono (subset_insert _ _))
  exact mem_of_superset (ho k q hq) (preimage_mono (subset_insert _ _))

private theorem trace {n m : ℕ} (h : n < m) (x : Level m) :
    ∃ u : Ultrafilter (Level n), (u : Filter (Level n)) ≤ cofinite ∧
      ∀ A ∈ u, ∃ U : Set Space, IsOpen U ∧ inc m x ∈ U ∧ inc n ⁻¹' U ⊆ A := by
  induction m, h using Nat.le_induction with
  | base =>
    refine ⟨filterAt n x, x.property, fun A ha ↦ ?_⟩
    let U := {z : Space | z.1 < n} ∪ inc n '' A
    have ho : IsOpen U := by
      intro k p hp
      have hk : k < n := by
        rcases hp with h | ⟨a, _, he⟩
        · exact Nat.lt_of_succ_lt h
        · exact Nat.le_of_eq (congrArg (fun z : Space ↦ z.1) he).symm
      exact mem_of_superset univ_mem fun _ _ ↦ Or.inl hk
    refine ⟨_, extend (p := x) ho (mem_of_superset ha fun y hy ↦ Or.inr ⟨y, hy, rfl⟩),
      mem_insert _ _, ?_⟩
    rintro y (he | h | ⟨z, hz, he⟩)
    · exact (Nat.ne_of_lt (Nat.lt_succ_self n) (congrArg (fun z : Space ↦ z.1) he)).elim
    · exact (lt_irrefl n h).elim
    · exact (show z = y from eq_of_heq (Sigma.mk.inj he).2) ▸ hz
  | succ k hk ih =>
    choose u hu hb using ih
    refine ⟨(filterAt k x).bind u, ?_, fun A ha ↦ ?_⟩
    · intro A ha
      exact mem_of_superset (f := (filterAt k x : Filter (Level k))) univ_mem
        (fun y _ ↦ hu y ha)
    let S := {U : Set Space | IsOpen U ∧ inc n ⁻¹' U ⊆ A}
    have hm : inc k ⁻¹' ⋃₀ S ∈ filterAt k x := by
      refine mem_of_superset (show {y | A ∈ u y} ∈ filterAt k x from ha) ?_
      intro y hy
      obtain ⟨V, hv, he, hs⟩ := hb y A hy
      exact mem_sUnion.mpr ⟨V, ⟨hv, hs⟩, he⟩
    refine ⟨_, extend (isOpen_sUnion (s := S) fun _ h ↦ h.1) hm, mem_insert _ _, ?_⟩
    rintro y (he | h)
    · exact (Nat.ne_of_lt (Nat.lt_succ_of_lt hk) (congrArg (fun z : Space ↦ z.1) he)).elim
    obtain ⟨V, hv, he⟩ := mem_sUnion.mp h
    exact hv.2 he

private theorem skip {n m : ℕ} (h : n < m) (x : Level m) :
    ∃ G : Set Space, IsGδ G ∧ inc m x ∈ G ∧ ∀ y : Level n, inc n y ∉ G := by
  obtain ⟨u, hu, ht⟩ := trace h x
  have hi : ¬ CountableInterFilter (u : Filter (Level n)) := by
    intro hc
    obtain ⟨a, ha⟩ := (small n).out u hc
    exact Ultrafilter.compl_mem_iff_notMem.mp (hu (finite_singleton a).compl_mem_cofinite) ha
  have he : ∃ S : Set (Set (Level n)), S.Countable ∧ (∀ s ∈ S, s ∈ u) ∧ ⋂₀ S ∉ u := by
    by_contra! hn
    exact hi ⟨hn⟩
  obtain ⟨S, hs, hf, he⟩ := he
  let T := insert (⋂₀ S)ᶜ S
  have hc := (hs.insert (⋂₀ S)ᶜ).to_subtype
  have hmem (t : T) : t.val ∈ u := by
    rcases t.property with h | h
    · exact h.symm ▸ Ultrafilter.compl_mem_iff_notMem.mpr he
    exact hf _ h
  choose U ho hx ha using fun t : T ↦ ht t.val (hmem t)
  refine ⟨⋂ t, U t, IsGδ.iInter_of_isOpen ho, mem_iInter.mpr hx, fun y hy ↦ ?_⟩
  exact ha ⟨_, Or.inl rfl⟩ (mem_iInter.mp hy _) (mem_sInter.mpr fun s h ↦
    ha ⟨s, Or.inr h⟩ (mem_iInter.mp hy _))

private theorem lower_open (m : ℕ) : IsOpen {z : Space | z.1 < m} := by
  intro k x hx
  exact mem_of_superset univ_mem fun _ _ ↦ Nat.lt_of_succ_lt hx

/-- Countable incompleteness at each earlier level gives countable pseudocharacter. -/
theorem gdelta (z : Space) : IsGδ ({z} : Set Space) := by
  obtain ⟨m, x⟩ := z
  let V := insert (inc m x) {z : Space | z.1 < m}
  have hv : IsOpen V := by
    rintro k p (he | h)
    · have h' : k + 1 = m := congrArg (fun z : Space ↦ z.1) he
      exact mem_of_superset univ_mem fun _ _ ↦ Or.inr (Nat.le_of_eq h')
    exact mem_of_superset univ_mem fun _ _ ↦ Or.inr (Nat.lt_of_succ_lt h)
  choose G ho hx hh using fun n : Fin m ↦ skip n.isLt x
  have e : {inc m x} = V ∩ ⋂ n : Fin m, G n := by
    apply subset_antisymm
    · exact singleton_subset_iff.mpr ⟨Or.inl rfl, mem_iInter.mpr hx⟩
    rintro ⟨k, y⟩ ⟨h | h, hy⟩
    · exact h
    exact (hh ⟨k, h⟩ y (mem_iInter.mp hy _)).elim
  exact e.symm ▸ hv.isGδ.inter (IsGδ.iInter ho)

/-- Deleting the bottom level exposes the free ultrafilters on the real interval. -/
def remainder : Set Space := {z | 1 ≤ height z}

private theorem closed_remainder : IsClosed remainder := by
  rw [← isOpen_compl_iff]
  convert lower_open 1 using 1
  ext x
  exact (not_le (a := 1) (b := height x))

/-- Closed subspaces inherit the Markov Menger strategy. -/
theorem remainder_relative : CoverGames.SigmaRelative remainder := by
  have := relative
  exact CoverGames.sigmaRelative_of_markov
    (CoverGames.markov_of_sigmaRelative.closed_subspace closed_remainder)

/-- Compact subsets of the remainder are finite. -/
theorem remainder_anticompact : AnticompactSpace remainder := by
  constructor
  intro K hk
  exact (anticompact.finite_of_isCompact _ (hk.image continuous_subtypeVal)).of_finite_image
    Subtype.val_injective.injOn

/-- The singleton Gδ property restricts to the remainder. -/
theorem remainder_gdelta (x : remainder) : IsGδ ({x} : Set remainder) := by
  have h := (gdelta x.val).preimage (continuous_subtypeVal (p := (· ∈ remainder)))
  have he : (Subtype.val : remainder → Space) ⁻¹' {x.val} = {x} := by
    ext y
    exact Subtype.val_injective.eq_iff
  rwa [he] at h

private theorem large : 2 ^ 𝔠 < #(Level 1) := by
  by_contra! h
  let f : J ⊕ Level 1 → Ultrafilter J := Sum.elim pure (filterAt 0)
  have hs : Function.Surjective f := by
    intro u
    rcases u.le_cofinite_or_eq_pure with h | ⟨x, rfl⟩
    · exact ⟨Sum.inr ⟨u, h⟩, rfl⟩
    exact ⟨Sum.inl x, rfl⟩
  have hu := mk_le_of_surjective hs
  have hj : #J = 𝔠 := mk_Icc_real (by norm_num : (0 : ℝ) < 5)
  rw [mk_ultrafilter_of_infinite, hj, mk_sum, hj] at hu
  simp only [lift_id] at hu
  have hc := cantor 𝔠
  exact (cantor (2 ^ 𝔠)).not_ge (hu.trans
    (add_le_of_le (aleph0_le_continuum.trans hc.le) hc.le h))

private def bottom (p : Level 1) : remainder := ⟨inc 1 p, Nat.le_refl 1⟩

private theorem bottom_inj : Function.Injective bottom :=
  fun _ _ h ↦ eq_of_heq (Sigma.mk.inj (congrArg Subtype.val h)).2

private theorem bottom_open (p : Level 1) : IsOpen ({bottom p} : Set remainder) := by
  let S := insert (inc 1 p) {z : Space | z.1 < 1}
  have hs : IsOpen S := extend (p := p) (lower_open 1)
    (mem_of_superset univ_mem fun _ _ ↦ Nat.zero_lt_one)
  have he : {bottom p} = (Subtype.val : remainder → Space) ⁻¹' S := by
    ext x
    exact ⟨fun h ↦ Or.inl (congrArg Subtype.val (show x = _ from h)),
      fun h ↦ Subtype.ext (h.resolve_right (not_lt.mpr (show 1 ≤ height x.val from x.property)))⟩
  exact he.symm ▸ hs.preimage continuous_subtypeVal

/-- Even the isolated bottom level has size greater than two to the continuum. -/
theorem remainder_large : 2 ^ 𝔠 < #remainder :=
  large.trans_le (mk_le_of_injective bottom_inj)

/-- Every dense set contains the isolated bottom level. -/
theorem remainder_density : ¬ Cardinals.density remainder ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  have hm (p : Level 1) : bottom p ∈ D := by
    obtain ⟨_, rfl, hx⟩ := hd.inter_open_nonempty _ (bottom_open p) (singleton_nonempty _)
    exact hx
  have hl : #(Level 1) ≤ #D := mk_le_of_injective (f := fun p ↦ (⟨_, hm p⟩ : D))
    (fun _ _ he ↦ bottom_inj (congrArg Subtype.val he))
  exact large.not_ge (hl.trans (hc.trans (cantor 𝔠).le))

end TopologyByExample.UltrafilterLevels
