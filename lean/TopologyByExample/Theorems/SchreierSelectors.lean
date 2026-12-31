/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SchreierBound

/-!
# Large sets with prescribed gaps from selectors

If a family fails to capture a list of tests, arrange blocks from
the tests in separated packets. Allocate a full list of packets to
each of countably many sets. Every set then lies outside the family.
A selector need only choose one point from each set to give the
required gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Schreier

open Set


/-- One selection from each positive set can have positive range. -/
def Selects (J : Set (Set ℕ)) : Prop :=
  ∀ A : ℕ → Set ℕ, (∀ n, A n ∉ J) → ∃ g, (∀ n, g n ∈ A n) ∧ range g ∉ J

variable {J : Set (Set ℕ)}

private theorem packets (W : ℕ → Set Block) (hw : ∀ n, Late (W n)) (r : ℕ → ℕ) :
    ∃ a : ℕ → Block, (∀ k, a k ∈ W (Nat.unpair k).2) ∧
      ∀ k l, k < l → ∀ i ∈ (a k).val, ∀ j ∈ (a l).val, max i (r i) < j := by
  choose pick hp ht using fun k ↦ hw (Nat.unpair k).2
  choose D hd using fun a : Block ↦ (a.finite.image (fun i ↦ max i (r i))).bddAbove
  let d : ℕ → ℕ := Nat.rec 0 (fun k m ↦ max m (D (pick k m)))
  have hm : Monotone d := monotone_nat_of_le_succ fun k ↦ le_max_left (d k) _
  refine ⟨fun k ↦ pick k (d k), fun k ↦ hp k (d k), fun k l hkl i hi j hj ↦ ?_⟩
  have he : max i (r i) ≤ d (k + 1) :=
    (hd _ (mem_image_of_mem _ hi)).trans (le_max_right ..)
  exact (he.trans (hm hkl)).trans_lt (ht l _ j hj)

/-- A failure to capture tests yields a positive set with prescribed
gaps whenever the positive sets admit positive selectors. -/
theorem Selects.fast (h : Selects J) (hc : ¬Captures J) (r : ℕ → ℕ) :
    ∃ S ∉ J, Fast r S := by
  unfold Captures at hc
  push Not at hc
  obtain ⟨W, hw, he⟩ := hc
  obtain ⟨a, ha, ht⟩ := packets W hw r
  let A (n : ℕ) := ⋃ j, (a (Nat.pair n j)).val
  have hp (n) : A n ∉ J := by
    intro hn
    obtain ⟨j, hj⟩ := he (A n) hn
    exact hj _ (by simpa only [Nat.unpair_pair] using ha (Nat.pair n j))
      (subset_iUnion (fun k ↦ (a (Nat.pair n k)).val) j)
  obtain ⟨g, hg, hh⟩ := h A hp
  refine ⟨range g, hh, ?_⟩
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
  obtain ⟨k, hk⟩ := mem_iUnion.mp (hg i)
  obtain ⟨l, hl⟩ := mem_iUnion.mp (hg j)
  rcases lt_trichotomy (Nat.pair i k) (Nat.pair j l) with he | he | he
  · exact lt_of_le_of_lt (le_max_right ..) (ht _ _ he _ hk _ hl)
  · have h' := congrArg Nat.unpair he
    rw [Nat.unpair_pair, Nat.unpair_pair] at h'
    exact (hij.ne (congrArg g (congrArg Prod.fst h'))).elim
  exact (hij.not_ge ((le_max_left ..).trans (ht _ _ he _ hl _ hk).le)).elim

/-- A proper family closed under taking almost subsets cannot be
ω-hitting if it admits positive selectors. -/
theorem Principles.not_hitting (h : Principles) (hs : Selects J) (hp : univ ∉ J)
    (hd : ∀ B ∈ J, ∀ F : Set ℕ, F.Finite → ∀ A ⊆ B ∪ F, A ∈ J) :
    ¬Alpha.OmegaHitting J := by
  intro hj
  obtain ⟨S, hs', d, ht⟩ : ∃ S ∉ J, TrapsOn J S := by
    by_cases hc : Captures J
    · exact ⟨univ, hp, h.traps_univ hc⟩
    obtain ⟨r, hr⟩ := h.traps_fast hj
    obtain ⟨S, he, hf⟩ := hs.fast hc r
    exact ⟨S, he, hr S hf⟩
  have hn (i) : S \ Iic (d i) ∉ J := fun he ↦
    hs' (hd _ he _ (finite_Iic (d i)) S (by
      intro j hj
      exact or_iff_not_imp_right.mpr fun ha ↦ ⟨hj, ha⟩))
  obtain ⟨g, hg, hx⟩ := hs _ hn
  obtain ⟨B, hb, N, hN⟩ := ht g (fun i ↦ lt_of_not_ge (hg i).2) (fun i ↦ (hg i).1)
  apply hx
  apply hd B hb _ ((finite_Iio N).image g)
  rintro _ ⟨i, rfl⟩
  exact (le_or_gt N i).imp (hN i) (fun he ↦ mem_image_of_mem g (show i ∈ Iio N from he))

end TopologyByExample.Schreier
