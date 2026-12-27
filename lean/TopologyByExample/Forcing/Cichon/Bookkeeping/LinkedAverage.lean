/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.CellAverage
public import TopologyByExample.Forcing.Cichon.Bookkeeping.Trim
public import TopologyByExample.Forcing.Cichon.Preparation.Generic

/-!
# Linkedness and intersection numbers of the random step

Two labels with the same base are compatible. For a finite family with
a common lower bound on the measures of the bases we move the thresholds
far enough to use the uniform measure estimate for an intersection.
Both arguments concern finitely many coordinates of the preceding names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set MeasureTheory TopologicalSpace

namespace TopologyByExample.Forcing.Preparation.Random

variable {B : Type u} [CompleteBooleanAlgebra B] {s : Set (RealName B)}

private theorem compatible {p q : Label s} (h : p.base = q.base) :
    (⨆ c, (step s).rel c p ⊓ (step s).rel c q) = ⊤ := by
  classical
  let t := p.side ∪ q.side
  have hε : 0 < μ.real p.base / 2 := half_pos p.pos
  obtain ⟨M, hM, hm⟩ := exists_threshold (max p.start q.start) t.card hε
  obtain ⟨hp, hq⟩ := max_le_iff.mp hM
  apply decide_codes t M
  intro b g hg
  have hsub : trim p g M ∪ trim q g M ⊆ p.base :=
    union_subset (fun _ hw ↦ hw.1) (fun _ hw ↦ h.symm ▸ hw.1)
  have hu := measureReal_mono (μ := μ) hsub
  have he := measureReal_union_add_inter (μ := μ) (s := trim p g M)
    (trim_clopen q g M).isOpen.measurableSet
  have hq' := trim_measure q g hq
  rw [← h] at hq'
  have hi : μ.real p.base / 2 ≤ μ.real (trim p g M ∩ trim q g M) := by
    linarith only [hu, he, trim_measure p g hp, hq']
  let c : Label s := ⟨_, (trim_clopen p g M).inter (trim_clopen q g M),
    t, M, hε.trans_le hi, hm.trans hi⟩
  have hpt : p.side ⊆ t := Finset.subset_union_left
  have hqt : q.side ⊆ t := Finset.subset_union_right
  refine le_iSup_of_le c (le_inf ?_ ?_)
  · exact extends_trim (g := g) (fun x hx ↦ hg x (hpt hx)) inter_subset_left hpt hp
  · exact extends_trim (g := g) (fun x hx ↦ hg x (hqt hx)) inter_subset_right hqt hq

/-- The countably many possible bases give a cover by linked families. -/
theorem ccc (s : Set (RealName B)) : (step s).Linked := by
  obtain ⟨f⟩ := countable_iff_nonempty_embedding.mp countable_bases
  let code (p : Label s) := f ⟨p.base, p.clopen⟩
  refine ⟨fun p n ↦ if code p = n then ⊤ else ⊥, ?_, ?_⟩
  · intro p
    refine top_unique (le_iSup_of_le p (le_inf ((step s).refl p).ge ?_))
    exact le_iSup_of_le (code p) (by simp)
  · intro p q n
    by_cases hp : code p = n
    · by_cases hq : code q = n
      · have he : p.base = q.base := congrArg Clopens.carrier (f.injective (hp.trans hq.symm))
        exact le_top.trans (compatible he).ge
      · simp only [ite_eq_right hq, inf_bot_eq, bot_le]
    · simp only [ite_eq_right hp, bot_inf_eq, bot_le]

private theorem large_common {ι : Type u} (r : Finset ι) (a : ι → Label s) (k : ℕ)
    (hk : 0 < k) (h : ∀ i ∈ r, 4 ≤ (k : ℝ) * μ.real (a i).base) :
    (⨆ t : Finset ι, ⨆ _ : t ⊆ r, ⨆ _ : r.card ≤ k * t.card,
      ⨆ c, ⨅ i ∈ t, (step s).rel c (a i)) = ⊤ := by
  classical
  rcases r.eq_empty_or_nonempty with rfl | hr
  · exact top_unique (le_iSup₂_of_le ∅ (Finset.empty_subset _)
      (le_iSup₂_of_le (by simp) 0 (by simp)))
  let u := r.biUnion fun i ↦ (a i).side
  have hu (i) (hi : i ∈ r) : (a i).side ⊆ u :=
    fun _ hx ↦ Finset.mem_biUnion.mpr ⟨i, hi, hx⟩
  have hε := reserve_pos r.card hk
  obtain ⟨M, hM, hm⟩ := exists_threshold (r.sup fun i ↦ (a i).start) u.card hε
  have hM' (i) (hi : i ∈ r) : (a i).start ≤ M :=
    (Finset.le_sup (f := fun i ↦ (a i).start) hi).trans hM
  apply decide_codes u M
  intro b g hg
  let D (i : ι) := trim (a i) g M
  have hD (i) (hi : i ∈ r) : 3 ≤ (k : ℝ) * μ.real (D i) := by
    have h' := mul_le_mul_of_nonneg_left (trim_measure (a i) g (hM' i hi))
      (show 0 ≤ (k : ℝ) by positivity)
    unfold D
    linarith only [h', h i hi]
  obtain ⟨t, ht, ht', C, hC, hmass, hsub⟩ :=
    exists_intersection r D hr (fun _ _ ↦ trim_clopen _ _ _) hk hD
  let c : Label s := ⟨C, hC, u, M, hε.trans_le hmass, hm.trans hmass⟩
  refine le_iSup₂_of_le t ht (le_iSup₂_of_le ht' c (le_iInf₂ fun i hi ↦ ?_))
  exact extends_trim (g := g) (fun x hx ↦ hg x (hu i (ht hi) hx))
    (hsub i hi) (hu i (ht hi)) (hM' i (ht hi))

/-- Grouping labels by a lower bound on the measure of their bases gives a
countable cover by families of positive intersection number. -/
theorem average (s : Set (RealName B)) : (step s).Average := by
  classical
  refine ⟨fun p n ↦ if 4 ≤ ((n + 1 : ℕ) : ℝ) * μ.real p.base then ⊤ else ⊥, ?_, ?_⟩
  · intro p
    obtain ⟨n, hn⟩ := exists_nat_gt (4 / μ.real p.base)
    have h : 4 ≤ ((n + 1 : ℕ) : ℝ) * μ.real p.base := by
      rw [← div_le_iff₀ p.pos]
      exact hn.le.trans (by norm_cast; omega)
    exact top_unique (le_iSup_of_le n (by simp only [ite_eq_left h, le_refl]))
  · intro ι r a n
    by_cases h : ∀ i ∈ r, 4 ≤ ((n + 1 : ℕ) : ℝ) * μ.real (a i).base
    · rw [large_common r a _ (Nat.succ_pos _) h]
      exact le_top
    · push Not at h
      obtain ⟨i, hi, hlt⟩ := h
      exact (iInf₂_le_of_le i hi (by simp only [ite_eq_right hlt.not_ge, bot_le]))

end TopologyByExample.Forcing.Preparation.Random
