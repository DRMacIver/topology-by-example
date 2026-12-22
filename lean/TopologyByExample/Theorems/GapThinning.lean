/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterCH
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Interval.Finset.Nat

/-!
# Thinning approximations to filter members

A sequence approaching a filter member on all its positive coordinates
can be thinned to have a common lower bound in the filter precisely when
there are pseudointersections in the filter and arbitrarily late gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.GapFilter

/-- Every countable family has a pseudointersection in the filter. -/
def HasPseudointersections (F : Filter ℕ) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ F) → ∃ C ∈ F, ∀ n, ∀ᶠ m in atTop, m ∈ C → m ∈ A n

/-- Each sequence of filter members approximating a member on its positive
coordinates has infinitely many terms containing a common filter member. -/
def Thinning (F : Filter ℕ) : Prop :=
  ∀ B ∈ F, ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ F) →
    (∀ i ∈ B, ∀ᶠ n in atTop, i ∈ A n) → ∃ C ∈ F, ∀ k : ℕ, ∃ n ≥ k, C ⊆ A n

variable {F : Filter ℕ}

theorem Thinning.gaps (ht : Thinning F) (hf : F ≤ cofinite) : Gaps F := by
  intro f
  obtain ⟨C, hc, h⟩ := ht univ univ_mem (fun n ↦ (Icc n (f n))ᶜ)
    (fun n ↦ hf (finite_Icc _ _).compl_mem_cofinite)
    (fun i _ ↦ (eventually_gt_atTop i).mono fun _ hn h ↦ hn.not_ge h.1)
  exact ⟨C, hc, fun k ↦ by
    obtain ⟨n, hn, he⟩ := h k
    exact ⟨n, hn, disjoint_left.mpr fun _ hi ↦ he hi⟩⟩

theorem Thinning.pseudo (ht : Thinning F) : HasPseudointersections F := by
  intro A ha
  let D (n : ℕ) := Iio n ∪ ⋂ j ∈ Iic n, A j
  have hd (n : ℕ) : D n ∈ F := mem_of_superset
    ((biInter_mem (finite_Iic n)).mpr (fun j _ ↦ ha j)) subset_union_right
  obtain ⟨C, hc, h⟩ := ht univ univ_mem D hd
    (fun i _ ↦ (eventually_gt_atTop i).mono fun _ hn ↦ Or.inl hn)
  refine ⟨C, hc, fun i ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := h i
  filter_upwards [eventually_ge_atTop n] with m hm hmc
  exact mem_iInter₂.mp ((he hmc).resolve_left (not_lt.mpr hm)) i hn

theorem HasPseudointersections.thinning (hp : HasPseudointersections F)
    (hg : Gaps F) : Thinning F := by
  intro B hb A ha hpos
  obtain ⟨C, hc, h⟩ := hp A ha
  choose f hf using fun n ↦ eventually_atTop.mp (h n)
  have chooseIndex (l : ℕ) : ∃ n ≥ l, ∀ i ∈ Iio l, i ∈ B → i ∈ A n := by
    have he : ∀ᶠ n in atTop, ∀ i ∈ Iio l, i ∈ B → i ∈ A n := by
      refine (eventually_all_finite (finite_Iio l)).mpr fun i _ ↦ ?_
      by_cases hi : i ∈ B
      · exact (hpos i hi).mono fun _ h _ ↦ h
      exact Eventually.of_forall fun _ h ↦ (hi h).elim
    exact ((eventually_ge_atTop l).and he).exists
  choose n hn hn' using chooseIndex
  obtain ⟨D, hd, hgap⟩ := hg (fun l ↦ f (n l))
  refine ⟨B ∩ C ∩ D, inter_mem (inter_mem hb hc) hd, fun k ↦ ?_⟩
  obtain ⟨l, hl, hdis⟩ := hgap k
  refine ⟨n l, hl.trans (hn l), ?_⟩
  rintro i ⟨⟨hi, hic⟩, hid⟩
  rcases lt_or_ge i l with hlt | hle
  · exact hn' l i hlt hi
  exact hf _ _ (le_of_not_gt fun h ↦ disjoint_left.mp hdis hid ⟨hle, h.le⟩) hic

/-- The exact filter criterion for thinning positive approximations. -/
theorem thinning_iff (hf : F ≤ cofinite) :
    Thinning F ↔ HasPseudointersections F ∧ Gaps F :=
  ⟨fun h ↦ ⟨h.pseudo, h.gaps hf⟩, fun h ↦ h.1.thinning h.2⟩

end TopologyByExample.GapFilter
