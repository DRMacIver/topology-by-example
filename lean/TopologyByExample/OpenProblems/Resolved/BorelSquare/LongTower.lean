/-
Copyright (c) 2026 Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelTowerGamma

/-!
# A sparse tower with arbitrarily late enumerations

Starting from the sparse tower construction of Lucas Wiman, thin each new member
further to meet a prescribed sequence of lower bounds. The original proof was
written by Claude (Anthropic's AI model) under Lucas Wiman's direction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open SparseTower

/-- Pushing the increasing enumeration of an infinite set past a given function. -/
def Late (f : ℕ → ℕ) (s : Set ℕ) : Prop :=
  ∃ p : ℕ → ℕ, StrictMono p ∧ (∀ n, f n < p n) ∧ s = range p

private theorem late_step {F : Set (Set ℕ)} {M : Set (ℕ → ℕ)} {a : Set ℕ}
    (ha : a.Infinite) (haF : ∀ A ∈ F, a ⊆* A) (hM : M.Countable) (f : ℕ → ℕ) :
    ∃ s, StepSpec F M s ∧ Late f s := by
  obtain ⟨hs, hdiff, hsp⟩ := step_spec ha haF hM
  choose nxt hnxt hgt using fun b ↦ hs.exists_gt b
  let p : ℕ → ℕ := Nat.rec (nxt (f 0)) (fun i b ↦ nxt (max b (f (i + 1))))
  have hmono : StrictMono p := strictMono_nat_of_lt_succ fun i ↦
    lt_of_le_of_lt (le_max_left _ _) (hgt (max (p i) (f (i + 1))))
  have hp : range p ⊆ step F M := by
    rintro _ ⟨(_ | i), rfl⟩ <;> exact hnxt _
  have hlate (n : ℕ) : f n < p n := by
    cases n with
    | zero => exact hgt _
    | succ i => exact lt_of_le_of_lt (le_max_right _ _) (hgt (max (p i) (f (i + 1))))
  refine ⟨_, ⟨infinite_range_of_injective hmono.injective, ?_, ?_⟩, p, hmono, hlate, rfl⟩
  · intro A hA
    exact ⟨(almostSubset_of_subset hp).trans (hdiff A hA).1,
      (hdiff A hA).2.mono (sdiff_subset_sdiff_right hp)⟩
  · exact fun m h hm ↦ (hsp m h hm).mono fun _ he ↦ MissesInterval.mono he hp

open scoped Classical in
private def next (F : Set (Set ℕ)) (M : Set (ℕ → ℕ)) (f : ℕ → ℕ) : Set ℕ :=
  if h : ∃ s, StepSpec F M s ∧ Late f s then h.choose else ∅

/-- Under CH, along every function there is a tower member enumerated pointwise later. -/
theorem long_tower (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ x : OmegaOne → Set ℕ, IsOmegaOneLike OmegaOne ∧ IsSparseTower x ∧
      ∀ f, ∃ i, Late f (x i) := by
  have hι : IsOmegaOneLike OmegaOne := by
    refine ⟨OmegaOne.countable_Iio, fun S h ↦ ?_⟩
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable h
    obtain ⟨a, ha⟩ := exists_gt b
    exact ⟨a, fun _ hi ↦ (hb hi).trans_lt ha⟩
  have hc : #(ℕ → ℕ) ≤ #OmegaOne := by
    change #(ℕ → ℕ) ≤ #((Ordinal.omega 1 : Ordinal.{0}).ToType)
    rw [mk_toType, Ordinal.card_omega, ← hCH, ← power_def, mk_nat, aleph0_power_aleph0]
  obtain ⟨e⟩ := hc
  let μ := invFun e
  have hμ : Surjective μ := invFun_surjective e.injective
  let x : OmegaOne → Set ℕ := wellFounded_lt.fix fun i IH ↦
    next (range fun j : Iio i ↦ IH j j.property) (μ '' Iic i) (μ i)
  have hx (i) : x i = next (x '' Iio i) (μ '' Iic i) (μ i) := by
    unfold x
    rw [WellFounded.fix_eq]
    congr 1
    ext A
    simp
  have hspec (i) : StepSpec (x '' Iio i) (μ '' Iic i) (x i) ∧ Late (μ i) (x i) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      let _ := (OmegaOne.countable_Iio i).to_subtype
      have hd (j k : Iio i) (hjk : j ≤ k) : x k ⊆* x j := by
        rcases hjk.eq_or_lt with rfl | h
        · exact AlmostSubset.rfl
        exact ((ih k k.property).1.2.1 _ (mem_image_of_mem _ h)).1
      obtain ⟨a, ha, hs⟩ := exists_infinite_forall_almostSubset
        (fun j : Iio i ↦ (ih j j.property).1.1) hd
      have hb : ∀ A ∈ x '' Iio i, a ⊆* A := by
        rintro _ ⟨j, hj, rfl⟩
        exact hs ⟨j, hj⟩
      have he := late_step ha hb ((OmegaOne.countable_Iic i).image μ) (μ i)
      rw [hx]
      simpa only [next, he, ↓reduceDIte] using he.choose_spec
  refine ⟨x, hι, ⟨fun i ↦ (hspec i).1.1, ?_, ?_, ?_⟩, fun f ↦ ?_⟩
  · intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact AlmostSubset.rfl
    exact ((hspec j).1.2.1 _ (mem_image_of_mem _ h)).1
  · intro i j he
    by_contra hn
    rcases lt_or_gt_of_ne hn with h | h
    · have := ((hspec j).1.2.1 _ (mem_image_of_mem _ h)).2
      simp [he] at this
    have := ((hspec i).1.2.1 _ (mem_image_of_mem _ h)).2
    simp [he] at this
  · intro i m hm
    obtain ⟨k, rfl⟩ := hμ m
    obtain ⟨j, hj⟩ := exists_gt (max i k)
    exact ⟨j, (le_max_left i k).trans_lt hj, (hspec j).1.2.2 _
      (mem_image_of_mem _ ((le_max_right i k).trans hj.le)) hm⟩
  obtain ⟨i, rfl⟩ := hμ f
  exact ⟨i, (hspec i).2⟩

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
