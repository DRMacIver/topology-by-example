/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Selection
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import all TopologyByExample.Theorems.PfaPseudoradial

/-!
# Thinning an ordinal family in a countable-dimensional space

A family of length ω₁, continuous from below with pairwise distinguishable
values, has a right-separated restriction to a club. On each unbounded
zero-dimensional piece, at most one value has all its neighbourhoods
containing an entire tail of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X]

variable {I : Type} [LinearOrder I] {u : I → X}

/-- A right-separated family has a neighbourhood of each point missing
every later value. -/
def SeparatedToRight (u : I → X) : Prop :=
  ∀ i, ∃ U : Set X, IsOpen U ∧ u i ∈ U ∧ ∀ j > i, u j ∉ U

private theorem FromBelow.closed_test (h : FromBelow u) {V : Set X} (hv : IsOpen V) :
    DirSupClosed {i | u i ∉ V} := by
  intro S hs hn _ a ha hm
  have hna : a ∉ S := fun he ↦ hs he hm
  obtain ⟨B, hb, hf, hl⟩ := h a V hv hm
  rcases B.eq_empty_or_nonempty with he | hne
  · obtain ⟨b, hsb⟩ := hn
    exact hs hsb (hl b ((ha.1 hsb).lt_of_ne fun he ↦ hna (he ▸ hsb)) (by simp [he]))
  obtain ⟨b, hbm, hmax⟩ := hf.exists_maximal hne
  obtain ⟨j, hj, hbj, hja⟩ := ha.exists_between' hna (hb hbm)
  exact hs hj (hl j hja fun k hk ↦ (le_of_not_gt fun ht ↦ ht.not_ge
    (hmax hk ht.le)).trans_lt hbj)

/-- Restriction to a club preserves continuity from below. -/
theorem FromBelow.on_club [WellFoundedLT I] (h : FromBelow u) {S : Set I} (hs : IsClub S) :
    FromBelow (fun i : S ↦ u i.val) := by
  intro i V hv hm
  obtain ⟨B, hb, hf, hl⟩ := h i.val V hv hm
  rcases B.eq_empty_or_nonempty with he | hne
  · exact ⟨∅, empty_subset _, finite_empty, fun j hj _ ↦ hl j.val hj (by simp [he])⟩
  obtain ⟨k, hk, hmax⟩ := hf.exists_maximal hne
  rcases (Iio i).eq_empty_or_nonempty with he | hn
  · exact ⟨∅, empty_subset _, finite_empty, fun j hj _ ↦ (notMem_empty j (he ▸
      (show j ∈ Iio i from hj))).elim⟩
  by_cases hi : IsLUB (Iio i) i
  · obtain ⟨_, ⟨j, hj, rfl⟩, hkj, _⟩ :=
      (hs.isNormal_subtypeVal.leftOrdContinuous hn hi).exists_between (hb hk)
    refine ⟨{j}, singleton_subset_iff.mpr hj, finite_singleton _, fun l hl' hh ↦
      hl l.val hl' ?_⟩
    intro b hB
    exact (le_of_not_gt fun ht ↦ ht.not_ge (hmax hB ht.le)).trans_lt
      (hkj.trans (hh _ rfl))
  unfold IsLUB IsLeast at hi
  obtain ⟨j, hj, hij⟩ := not_subset.mp (show ¬upperBounds (Iio i) ⊆ Ici i from fun h' ↦
    hi ⟨fun _ h' ↦ LT.lt.le h', fun _ hx ↦ h' hx⟩)
  exact ⟨{j}, singleton_subset_iff.mpr (lt_of_not_ge hij), finite_singleton _,
    fun l hl' hh ↦ ((hh j rfl).not_ge (hj hl')).elim⟩

private theorem bounded_limits [NoMaxOrder I] [CountableDimensionalSpace X]
    (hc : ℵ₀ < cof I) (hs : ∀ i, ∀ j > i, ¬ Inseparable (u i) (u j)) :
    ¬ IsCofinal {i | Tendsto u atTop (𝓝 (u i))} := by
  obtain ⟨A, ha, hz⟩ := CountableDimensionalSpace.out (X := X)
  let B (n : ℕ) := {i | Tendsto u atTop (𝓝 (u i)) ∧ u i ∈ A n}
  intro h
  have hB : IsCofinal (⋃ n, B n) := h.mono fun i hi ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show u i ∈ ⋃ n, A n by rw [ha]; exact mem_univ _)
    exact mem_iUnion.mpr ⟨n, hi, hn⟩
  obtain ⟨n, hn⟩ := isCofinal_of_isCofinal_iUnion hB (by simpa using hc)
  have : Nonempty I := by
    by_contra! h
    simp at hc
  obtain ⟨i, hi, hia⟩ := hn.nonempty
  obtain ⟨k, hik⟩ := exists_gt i
  obtain ⟨j, ⟨hj, hja⟩, hkj⟩ := hn k
  have := hz n
  obtain ⟨C, hC, hiC, hjC⟩ := PfaPseudoradial.exists_clopen
    (a := ⟨u i, hia⟩) (b := ⟨u j, hja⟩) (hs _ _ (hik.trans_le hkj))
  obtain ⟨U, hu, huC⟩ := isOpen_induced_iff.mp hC.isOpen
  obtain ⟨V, hv, hvC⟩ := isOpen_induced_iff.mp hC.compl.isOpen
  have hui : u i ∈ U := show (⟨u i, hia⟩ : A n) ∈ Subtype.val ⁻¹' U from huC ▸ hiC
  have hvj : u j ∈ V := show (⟨u j, hja⟩ : A n) ∈ Subtype.val ⁻¹' V from hvC ▸ hjC
  obtain ⟨b, hb⟩ := eventually_atTop.1
    ((hi.eventually (hu.mem_nhds hui)).and (hj.eventually (hv.mem_nhds hvj)))
  obtain ⟨a, ⟨_, ha⟩, hba⟩ := hn b
  have h₁ : (⟨u a, ha⟩ : A n) ∈ Subtype.val ⁻¹' U := (hb a hba).1
  have h₂ : (⟨u a, ha⟩ : A n) ∈ Subtype.val ⁻¹' V := (hb a hba).2
  rw [huC] at h₁
  rw [hvC] at h₂
  exact h₂ h₁

private theorem exists_avoiding [Nonempty I] [WellFoundedLT I] (h : FromBelow u) (i : I) :
    ∃ S : Set I, IsClub S ∧ (¬Tendsto u atTop (𝓝 (u i)) →
      ∃ U : Set X, IsOpen U ∧ u i ∈ U ∧ ∀ j ∈ S, u j ∉ U) := by
  by_cases he : Tendsto u atTop (𝓝 (u i))
  · exact ⟨univ, IsClub.univ, fun h ↦ (h he).elim⟩
  rw [tendsto_nhds] at he
  push Not at he
  obtain ⟨U, hu, hm, hn⟩ := he
  refine ⟨{j | u j ∉ U}, ⟨h.closed_test hu, ?_⟩, fun _ ↦ ⟨U, hu, hm, fun _ h ↦ h⟩⟩
  intro j
  by_contra! hh
  exact hn (eventually_atTop.2 ⟨j, fun i hi ↦ by_contra fun hz ↦ (hh i hz).not_ge hi⟩)

/-- A continuous-from-below family on a cofinal set of countable ordinals
with pairwise distinguishable images admits a club restriction that is
right-separated and still continuous from below. -/
theorem FromBelow.right_separated [CountableDimensionalSpace X]
    {E : Set OmegaOne} (he : IsCofinal E) {u : E → X} (h : FromBelow u)
    (hs : ∀ i, ∀ j > i, ¬ Inseparable (u i) (u j)) :
    ∃ S : Set E, IsClub S ∧ FromBelow (fun i : S ↦ u i.val) ∧
      SeparatedToRight (fun i : S ↦ u i.val) := by
  have := he.nonempty.to_subtype
  have := he.noMaxOrder
  have hc : ℵ₀ < cof E := by
    rw [cof_eq_of_isCofinal he]
    change ℵ₀ < cof (Ordinal.omega 1).ToType
    rw [Ordinal.cof_toType]
    simp
  have : IsRegularCardinalOrder E := by
    refine ⟨?_⟩
    rw [cof_eq_of_isCofinal he]
    refine le_trans (b := Ordinal.type (α := OmegaOne) (· < ·))
      (RelEmbedding.ofMonotone Subtype.val (by simp)).ordinal_type_le ?_
    change Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·) ≤
      (cof (Ordinal.omega 1).ToType).ord
    rw [Ordinal.type_toType, Ordinal.cof_toType]
    simp
  obtain ⟨b, hb⟩ := not_isCofinal_iff_bddAbove.1 (bounded_limits hc hs)
  choose F hf ha using exists_avoiding h
  have hS := (IsClub.diag hc.ne' hf).inter_Ioi b
  refine ⟨_, hS, h.on_club hS, fun i ↦ ?_⟩
  obtain ⟨U, hu, hi, hv⟩ := ha i.val (fun h ↦ i.property.2.not_ge (hb h))
  exact ⟨U, hu, hi, fun j hij ↦ hv _ (j.property.1 _ hij)⟩

end TopologyByExample.OrdinalCopies
