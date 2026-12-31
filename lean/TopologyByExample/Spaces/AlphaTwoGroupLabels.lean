/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupGuide
public import TopologyByExample.Spaces.AlphaTwoGroupPick
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Pairing

/-!
# Reserving rows during simultaneous interpolation

The label of each detector is either fixed or unbounded along the
auxiliary ultrafilter. Apply the same dichotomy to the fixed labels of
the individual rows. All new variable labels can then be confined to
pairwise disjoint blocks, leaving an infinite subsequence whose detectors
avoid a large set of basis rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

/-- Except at a fixed label, place the indicated number in the block. -/
private def exc (j k : ℕ) : Finset ℕ := if j = k then ∅ else {j}

private theorem exc_bound {j k b : ℕ} (h : j = k ∨ b < j) : ∀ i ∈ exc j k, b < i := by
  intro i hi
  by_cases he : j = k
  · simp [exc, he] at hi
  have hm : i = j := by simpa [exc, he] using hi
  exact hm.symm ▸ (h.resolve_left he)

private theorem avoid_exc {R : Set ℕ} {j k : ℕ} (hk : k ∉ R)
    (h : ∀ i ∈ exc j k, i ∉ R) : j ∉ R := by
  by_cases he : j = k
  · exact he ▸ hk
  exact h j (by simp [exc, he])

private theorem above_both (c d : ℕ) :
    {n | c < n ∧ d < n} ∈ reserve :=
  reserve_large ((eventually_gt_atTop c).and (eventually_gt_atTop d))

private theorem protect (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ atTop)
    (P : Finset ℕ → Prop) (h₀ : P ∅) (Q : Finset ℕ → ℕ → Prop)
    (h : ∀ s, P s → ∀ᶠ m in (u : Filter ℕ), P (insert m s) ∧ Q s m)
    (p : ℕ → ℕ → ℕ) (a : ℕ → ℕ) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ (∀ j, Q (prior f j) (f j)) ∧
      ∃ I : Set ℕ, I.Infinite ∧ ∃ R ∈ reserve, ∀ j ∈ I,
        a (f j) ∉ R ∧ ∀ i ∈ I, i < j → p (f i) (f j) ∉ R := by
  choose g hg using fun i ↦ label_choice u (p i)
  obtain ⟨c, hc⟩ := label_choice u g
  obtain ⟨d, hd⟩ := label_choice u a
  let E (s : Finset ℕ) m := (exc (g m) c ∪ exc (a m) d) ∪
    s.biUnion fun i ↦ exc (p i m) (g i)
  have hs (s : Finset ℕ) (hp : P s) (b : ℕ) : ∃ m, (∀ i ∈ s, i < m) ∧
      P (insert m s) ∧ Q s m ∧ ∀ t ∈ E s m, b < t := by
    have hl : ∀ᶠ m in (u : Filter ℕ), ∀ i ∈ s, i < m :=
      (eventually_all_finset s).mpr fun i _ ↦ (eventually_gt_atTop i).filter_mono hu
    obtain ⟨m, hm, ⟨hi, hq⟩, hcm, hdm, hgm⟩ :=
      (hl.and ((h s hp).and ((hc b).and ((hd b).and
        ((eventually_all_finset s).mpr fun i _ ↦ hg i b))))).exists
    refine ⟨m, hm, hi, hq, fun t ht ↦ ?_⟩
    rcases Finset.mem_union.mp ht with ht | ht
    · exact (Finset.mem_union.mp ht).elim (exc_bound hcm t) (exc_bound hdm t)
    obtain ⟨i, hi, ht⟩ := Finset.mem_biUnion.mp ht
    exact exc_bound (hgm i hi) t ht
  obtain ⟨f, hf, hq, I, hi, R, hr, he⟩ := sparse_choices P h₀ Q E hs
  let S := R ∩ {n | c < n ∧ d < n}
  have hx (i) (h : i ∈ I) (t) (ht : t ∈ E (prior f i) (f i)) : t ∉ S :=
    fun hh ↦ he i h t ht hh.1
  refine ⟨f, hf, hq, I, hi, S, inter_mem hr (above_both c d), fun j hj ↦ ⟨?_, ?_⟩⟩
  · exact avoid_exc (fun hh ↦ (lt_irrefl d) hh.2.2) fun t ht ↦
      hx j hj t (Finset.mem_union_left _ (Finset.mem_union_right _ ht))
  intro i hi hij
  have hgi : g (f i) ∉ S :=
    avoid_exc (fun hh ↦ (lt_irrefl c) hh.2.1) fun t ht ↦
      hx i hi t (Finset.mem_union_left _ (Finset.mem_union_left _ ht))
  exact avoid_exc hgi fun t ht ↦ hx j hj t (Finset.mem_union_right _
    (Finset.mem_biUnion.mpr ⟨f i, prior_mem hij, ht⟩))

/-- Each row is eventually killed by every coordinate. -/
def RowsNull (x : ℕ → ℕ → V) : Prop :=
  ∀ i t, ∀ᶠ m in atTop, coord t (x i m) = 0

variable {T : Type} [DecidableEq T]

/-- The three obligations on a new column. Any subset of earlier rows
admits interpolation, earlier detectors vanish, and an increasing initial
part of the coordinates vanish. -/
structure Column (L : T → C) (x : ℕ → ℕ → V) (p : ℕ → ℕ → T) (a : ℕ → T)
    (s : Finset ℕ) (m : ℕ) : Prop where
  fit : ∀ t : Finset ℕ, t ⊆ s → Fits L x p a t m
  kill : ∀ i ∈ s, ∀ j ∈ s, ∀ t ∈ labels p a s j, L t (x i m) = 0
  small : ∀ i ∈ s, ∀ j ∈ s, ∀ k < j, coord k.unpair (x i m) = 0

private theorem choose_columns (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ atTop)
    (L : T → C) (hl : ∀ t, Mask (L t)) (x : ℕ → ℕ → V) (hx : RowsNull x)
    (p : ℕ → ℕ → T) (a : ℕ → T) (s : Finset ℕ)
    (h : ∀ t : Finset ℕ, t ⊆ s → ∀ᶠ m in (u : Filter ℕ), Fits L x p a t m) :
    ∀ᶠ m in (u : Filter ℕ), Column L x p a s m := by
  have hk : ∀ᶠ m in atTop, ∀ i ∈ s, ∀ j ∈ s, ∀ t ∈ labels p a s j, L t (x i m) = 0 :=
    (eventually_all_finset s).mpr fun i _ ↦ (eventually_all_finset s).mpr fun j _ ↦
      (eventually_all_finset _).mpr fun t _ ↦ (hl t).eventually (hx i)
  have hb : ∀ᶠ m in atTop, ∀ i ∈ s, ∀ j ∈ s, ∀ k ∈ Finset.range j, coord k.unpair (x i m) = 0 :=
    (eventually_all_finset s).mpr fun i _ ↦ (eventually_all_finset s).mpr fun j _ ↦
      (eventually_all_finset _).mpr fun k _ ↦ hx i k.unpair
  filter_upwards [(eventually_all_finset s.powerset).mpr fun t ht ↦ h t
    (Finset.mem_powerset.mp ht), hk.filter_mono hu, hb.filter_mono hu] with m hm hn ho
  exact ⟨fun t ht ↦ hm t (Finset.mem_powerset.mpr ht), hn, fun i hi j hj k hk ↦
    ho i hi j hj k (Finset.mem_range.mpr hk)⟩

/-- Select columns with all three obligations, then pass to a subsequence
on which the required labels omit a large family of rows. -/
theorem prepare [Nonempty T] (L : T → C) (hl : ∀ t, Mask (L t)) (r : T → ℕ)
    (x : ℕ → ℕ → V) (hx : RowsNull x) {S : Set ℕ} (hs : S.Infinite) :
    ∃ (p : ℕ → ℕ → T) (a : ℕ → T) (f : ℕ → ℕ), StrictMono f ∧
      (∀ j, f j ∈ S) ∧ (∀ j, Column L x p a (prior f j) (f j)) ∧
      ∃ I : Set ℕ, I.Infinite ∧ ∃ R ∈ reserve, ∀ j ∈ I,
        r (a (f j)) ∉ R ∧ ∀ i ∈ I, i < j → r (p (f i) (f j)) ∉ R := by
  have := hs.cofinite_inf_principal_neBot
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter ℕ) ≤ atTop :=
    ((Ultrafilter.of_le _).trans inf_le_left).trans_eq Nat.cofinite_eq_atTop
  have hm : ∀ᶠ m in (u : Filter ℕ), m ∈ S :=
    le_principal_iff.mp ((Ultrafilter.of_le _).trans inf_le_right)
  obtain ⟨B, hb, pair, hpair, p, a, hp⟩ := guide u L x
  let P (s : Finset ℕ) := (∀ i ∈ s, i ∈ B) ∧ (∀ i ∈ s, ∀ j ∈ s, i < j → pair i j)
  let Q (s : Finset ℕ) m := m ∈ S ∧ Column L x p a s m
  have he (s : Finset ℕ) (h : P s) : ∀ᶠ m in (u : Filter ℕ), P (insert m s) ∧ Q s m := by
    have hc := choose_columns u hu L hl x hx p a s fun t ht ↦
      hp t (fun i hi ↦ h.1 i (ht hi)) (fun i hi j hj ↦ h.2 i (ht hi) j (ht hj))
    have ht : ∀ᶠ m in (u : Filter ℕ), ∀ i ∈ s, i < m :=
      (eventually_all_finset s).mpr fun i _ ↦ (eventually_gt_atTop i).filter_mono hu
    filter_upwards [hm, hc, (show ∀ᶠ m in (u : Filter ℕ), m ∈ B from hb),
      ht, (eventually_all_finset s).mpr fun i _ ↦ hpair i] with m hS hC hB hlt hpr
    refine ⟨⟨fun i hi ↦ ?_, fun i hi j hj hij ↦ ?_⟩, hS, hC⟩
    · exact (Finset.mem_insert.mp hi).elim (fun h ↦ h.symm ▸ hB) (h.1 i)
    rcases Finset.mem_insert.mp hi with rfl | hi₀
    · rcases Finset.mem_insert.mp hj with rfl | hj
      · exact (lt_irrefl _ hij).elim
      exact ((hlt j hj).not_gt hij).elim
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hpr i hi₀
    exact h.2 i hi₀ j hj hij
  obtain ⟨f, hf, hq, ht⟩ := protect u hu P (by simp [P]) Q he
    (fun i j ↦ r (p i j)) (fun j ↦ r (a j))
  exact ⟨p, a, f, hf, fun j ↦ (hq j).1, fun j ↦ (hq j).2, ht⟩

end TopologyByExample.Alpha.RamseyGroup
