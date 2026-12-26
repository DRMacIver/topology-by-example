/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Words

/-!
# From a family with no pseudointersection to a gap

Repeat each set after deleting each possible finite initial segment. A simultaneous
eventual choice would have infinite range and give a pseudointersection. On a branch
of words, record the last position below each threshold where its requirement fails.
An interpolant between the failures and thresholds would give just such a choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument

/-- A gap that persists after passing to any infinite almost subset of the rows.
Lower endpoints are excluded, upper endpoints included. Only the upper side is
required to decrease in the order of the indices. -/
structure Gap (I : Set ℕ) (a b : Stage → ℕ → ℕ) : Prop where
  /-- There are infinitely many rows. -/
  infinite : I.Infinite
  /-- The endpoints are bounded by the size of the row. -/
  bound : ∀ i n, b i n ≤ n
  /-- Each lower endpoint is eventually below each upper endpoint. -/
  between : ∀ i j, ∀ᶠ n in along I, a i n < b j n
  /-- The upper endpoints decrease strictly. -/
  decreasing : ∀ i j, i < j → ∀ᶠ n in along I, b j n < b i n
  /-- Each comparison between lower endpoints is decided. -/
  compare : ∀ i j, (∀ᶠ n in along I, a i n ≤ a j n) ∨ ∀ᶠ n in along I, a j n < a i n
  /-- Even thinning to infinitely many rows cannot fill the gap. -/
  empty : ∀ J : Set ℕ, J.Infinite → J ⊆* I → ∀ z : ℕ → ℕ,
    (∀ i, ∀ᶠ n in along J, a i n < z n) → (∀ i, ∀ᶠ n in along J, z n ≤ b i n) → False

private theorem no_selector :
    ∃ F : Stage → Set ℕ, Compatible F ∧ ∀ J : Set ℕ, J.Infinite →
      ∀ y : ℕ → ℕ, (∀ i, ∀ᶠ n in along J, y n ∈ F i) → False := by
  classical
  obtain ⟨A, hA, hn, hcard⟩ := pseudoIntersectionNumber_exists_witness
  have hc : #Stage = #(A × ℕ) := by
    rw [mk_stage, mk_prod, lift_id, lift_id, hcard, mk_nat, mul_eq_left uncountable_p.le
      uncountable_p.le aleph0_ne_zero]
  obtain ⟨e⟩ := Cardinal.eq.1 hc
  let F := fun i ↦ {x ∈ (e i).1.val | (e i).2 < x}
  refine ⟨F, fun s hs ↦ ?_, fun J hJ y hy ↦ ?_⟩
  · let G := hs.toFinset.image fun i ↦ (e i).1.val
    have hG : (G : Set (Set ℕ)) ⊆ A := by
      intro t ht
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 ht
      exact (e i).1.property
    obtain ⟨v, hv, hgt⟩ := (hA G hG).exists_gt (hs.toFinset.sup fun i ↦ (e i).2)
    exact ⟨v, fun i hi ↦ ⟨mem_iInter₂.1 hv _ (Finset.mem_image_of_mem _
      (hs.mem_toFinset.2 hi)), (Finset.le_sup (f := fun i ↦ (e i).2)
        (hs.mem_toFinset.2 hi)).trans_lt hgt⟩⟩
  · have h (s : A) (k : ℕ) : ∀ᶠ n in along J, y n ∈ s.val ∧ k < y n := by
      simpa only [F, Equiv.apply_symm_apply, mem_ofPred_eq] using hy (e.symm (s, k))
    refine hn ⟨y '' J, infinite_of_forall_exists_gt fun k ↦ ?_, fun s hs ↦ ?_⟩
    · have := hJ.cofinite_inf_principal_neBot
      obtain ⟨n, hmem, _, hk⟩ := ((along_iff.2 (AlmostSubset.refl J)).and
        (h (e (Classical.arbitrary Stage)).1 k)).exists
      exact ⟨y n, mem_image_of_mem y hmem, hk⟩
    · have hf := along_iff.1 (h ⟨s, hs⟩ 0)
      refine (hf.image y).subset ?_
      rintro _ ⟨⟨n, hnj, rfl⟩, hns⟩
      exact ⟨n, ⟨hnj, fun h ↦ hns h.1⟩, rfl⟩

/-- The last failure in a word, with value zero also used when there is no failure. -/
private def lastBad {n : ℕ} (t : Table n) (s : Set ℕ) (u : ℕ) : ℕ := by
  classical
  exact ((Finset.range (u + 1)).filter fun r ↦ t r ∉ s).sup id

private theorem lastBad_lt {n u v : ℕ} {t : Table n} {s : Set ℕ} (hv : 0 < v)
    (h : ∀ r, v ≤ r → r ≤ u → t r ∈ s) : lastBad t s u < v := by
  classical
  refine (Finset.sup_lt_iff hv).2 ?_
  intro r hr
  obtain ⟨hr, hb⟩ := Finset.mem_filter.1 hr
  exact lt_of_not_ge fun hvr ↦ hb (h r hvr (Nat.le_of_lt_succ (Finset.mem_range.1 hr)))

private theorem good_letter {n u z : ℕ} {t : Table n} {s : Set ℕ}
    (hz : lastBad t s u < z) (hu : z ≤ u) : t z ∈ s := by
  classical
  by_contra hn
  exact hz.not_ge (Finset.le_sup (f := id) (Finset.mem_filter.2
    ⟨Finset.mem_range.2 (Nat.lt_succ_of_le hu), hn⟩))

/-- The set of pairs of stages is still small enough for simultaneous decisions. -/
theorem stage_pairs_lt (hp : pseudoIntersectionNumber < 𝔱) : #(Stage × Stage) < 𝔱 := by
  rw [mk_prod, lift_id, mk_stage]
  exact mul_lt_of_lt aleph0_lt_towerNumber.le hp hp

/-- If `𝔭 < 𝔱`, the word construction yields a persistent gap. -/
theorem exists_gap (hp : pseudoIntersectionNumber < 𝔱) :
    ∃ I a b, Gap I a b := by
  obtain ⟨F, hF, hn⟩ := no_selector
  obtain ⟨A, b, t, hA, hb, hpos, hd, ht⟩ := Words.branch hp hF
  let a i n := lastBad (t n) (F i) (b i n)
  have hlt (i j) : ∀ᶠ n in along A, a i n < b j n := by
    obtain ⟨k, hk⟩ := exists_gt (max i j)
    filter_upwards [hpos k, ht i k ((le_max_left _ _).trans hk.le),
      hd j k ((le_max_right _ _).trans_lt hk)] with n hn hn' hkj
    exact (lastBad_lt hn hn').trans hkj
  obtain ⟨I, hI, hIA, hc⟩ := decide_many hA (stage_pairs_lt hp)
    (fun p n ↦ a p.1 n ≤ a p.2 n)
  refine ⟨I, a, b, hI, hb, fun i j ↦ (hlt i j).filter_mono (along_mono hIA),
    fun i j h ↦ (hd i j h).filter_mono (along_mono hIA),
    fun i j ↦ (hc (i, j)).imp_right (fun h ↦ h.mono fun _ ↦ lt_of_not_ge),
    fun J hJ _ z hlo hhi ↦ hn J hJ (fun n ↦ t n (z n)) ?_⟩
  intro i
  filter_upwards [hlo i, hhi i] with n ha hb'
  exact good_letter ha hb'

end TopologyByExample.CardinalCharacteristics.TowerArgument
