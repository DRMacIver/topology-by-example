/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileMarkers
public import TopologyByExample.Spaces.TreePiWeights.PPoints
import TopologyByExample.Theorems.WatsonWeak
import TopologyByExample.OpenProblems.Resolved.CountableDiagonal
import Mathlib.Tactic

/-!
# Interval supports for columns under CH

We choose both families of ordinary columns by countable diagonalization.
Every column comes with a free P-point, and heights giving an interval
above each row. At each stage the new intervals can be separated from
those on each earlier column, on members of the respective ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MarkerRows

open FilterSpace QagtPartQ1

open TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics
open Cardinal hiding univ

@[expose] public section

/-- All intervals starting in this set are pairwise disjoint. -/
def Spaced (h : ℕ → ℕ) (A : Set ℕ) : Prop :=
  ∀ n ∈ A, ∀ m ∈ A, n < m → h n < m

/-- Data for one ordinary column. The real parameter supplies multiplicity. -/
structure Column where
  /-- Which of the two spaces receives the column. -/
  side : Bool
  /-- Distinguishes copies with the same height and support requirements. -/
  color : ℝ
  /-- The ultrafilter on the rows. -/
  p : Ultrafilter ℕ
  free : (p : Filter ℕ) ≤ cofinite
  pseudo : TreePiWeights.Pseudointersections p
  /-- Last row of the interval beginning at a given row. -/
  h : ℕ → ℕ
  high : ∀ n, n ≤ h n
  thin : ∃ S ∈ p, Spaced h S

/-- Two columns have disjoint intervals on large sets. -/
def Apart (i j : Column) : Prop :=
  ∃ A ∈ i.p, ∃ B ∈ j.p, ∀ n ∈ A, ∀ m ∈ B, i.h n < m ∨ j.h m < n

/-- A family with pairwise separation meeting all height and support requests. -/
structure Family where
  /-- The ordinary columns. -/
  F : Set Column
  apart : ∀ i ∈ F, ∀ j ∈ F, i = j ∨ Apart i j
  many : ∀ (s : Bool) (c : ℝ) (h : ℕ → ℕ) (A : Set ℕ), A.Infinite →
    ∃ i ∈ F, i.side = s ∧ i.color = c ∧ (∀ n, h n ≤ i.h n) ∧ A ∈ i.p

end

/-- Thin out past countably many free ultrafilters. -/
public theorem omit_many {A : Set ℕ} (ha : A.Infinite)
    {F : Set (Ultrafilter ℕ)} (hc : F.Countable) (hf : ∀ p ∈ F, (p : Filter ℕ) ≤ cofinite) :
    ∃ T ⊆ A, T.Infinite ∧ ∀ p ∈ F, T ∉ p := by
  have hn : ¬{p : Ultrafilter ℕ | Watson.Weak p ∧ A ∈ p} ⊆ F := by
    intro hs
    exact (cantor _).not_ge ((Watson.enough A ha).trans
      ((mk_le_aleph0_iff.mpr (hc.mono hs).to_subtype).trans aleph0_le_continuum))
  obtain ⟨p, ⟨hp, hm⟩, hh⟩ := not_subset.mp hn
  obtain ⟨U, hu, hv⟩ := hp.2 F hc fun q hq ↦ ⟨hf q hq, fun e ↦ hh (e ▸ hq)⟩
  refine ⟨A ∩ U, inter_subset_left, ?_, fun q hq he ↦
    hv q hq (mem_of_superset he inter_subset_right)⟩
  intro he
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hp.1 he.compl_mem_cofinite)) (inter_mem hm hu)

private theorem ppoint (ch : (𝔠 : Cardinal.{0}) = ℵ₁) {A : Set ℕ} (ha : A.Infinite) :
    ∃ p : Ultrafilter ℕ, A ∈ p ∧ (p : Filter ℕ) ≤ cofinite ∧
      TreePiWeights.Pseudointersections p := by
  obtain ⟨p, hp⟩ := existsPPointUltrafilter_of_ch ch
  let e := ha.natEmbedding A
  let f (n : ℕ) := (e n).val
  have hi : Injective f := Subtype.val_injective.comp e.injective
  refine ⟨p.map f, Ultrafilter.mem_map.mpr (univ_mem' fun n ↦ (e n).property),
    hi.tendsto_cofinite.mono_left hp.1, ?_⟩
  intro B hb
  obtain ⟨S, hs, he⟩ := (TreePiWeights.pPoint_iff hp.1).mp hp (fun n ↦ f ⁻¹' B n)
    (fun n ↦ Ultrafilter.mem_map.mp (hb n))
  refine ⟨f '' S, Ultrafilter.mem_map.mpr
    (mem_of_superset hs (subset_preimage_image _ _)), fun n ↦ ?_⟩
  apply ((he n).image f).subset
  rintro _ ⟨⟨k, hk, rfl⟩, h⟩
  exact ⟨k, ⟨hk, h⟩, rfl⟩

private theorem height {E : Set Column} (he : E.Countable) (h : ℕ → ℕ) :
    ∃ g : ℕ → ℕ, Monotone g ∧ (∀ n, n ≤ g n) ∧ (∀ n, h n ≤ g n) ∧
      ∀ i ∈ E, ∀ᶠ n in (i.p : Filter ℕ), i.h n ≤ g n := by
  let H := insert h (Column.h '' E)
  obtain ⟨f, hf⟩ := ((he.image _).insert h).exists_eq_range (insert_nonempty _ _)
  let d (n : ℕ) := max n (max (h n) ((Finset.range (n+1)).sup fun k ↦ f k n))
  let g (n : ℕ) := (Finset.range (n+1)).sup d
  have hd (n) : d n ≤ g n := Finset.le_sup (f := d) (Finset.mem_range.mpr n.lt_succ_self)
  refine ⟨g, fun _ _ hm ↦ Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ hm)),
    fun n ↦ (le_max_left _ _).trans (hd n),
    fun n ↦ ((le_max_left _ _).trans (le_max_right _ _)).trans (hd n), ?_⟩
  intro i hi
  obtain ⟨k, hk⟩ : i.h ∈ range f := hf ▸ (show i.h ∈ H from .inr ⟨_, hi, rfl⟩)
  have hv : ∀ᶠ n in (i.p : Filter ℕ), k ≤ n :=
    i.free (by rw [Nat.cofinite_eq_atTop]; exact eventually_ge_atTop _)
  filter_upwards [hv] with n hn
  rw [← hk]
  exact (Finset.le_sup (f := fun m ↦ f m n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))).trans
    (((le_max_right _ _).trans (le_max_right _ _)).trans (hd n))

/-- An infinite set includes an infinite subset with disjoint intervals. -/
public theorem thin_out {A : Set ℕ} (ha : A.Infinite) (h : ℕ → ℕ) :
    ∃ T ⊆ A, T.Infinite ∧ Spaced h T := by
  choose next hm hg using fun n ↦ ha.exists_gt (max n (h n))
  let s (k : ℕ) := next^[k+1] 0
  have step (k) : max (s k) (h (s k)) < s (k+1) := by
    change _ < next^[Nat.succ (k+1)] 0
    rw [iterate_succ_apply']
    exact hg _
  have hi : StrictMono s := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (step n)
  refine ⟨range s, ?_, infinite_range_of_injective hi.injective, ?_⟩
  · rintro _ ⟨k, rfl⟩
    unfold s
    rw [iterate_succ_apply']
    exact hm _
  rintro _ ⟨k, rfl⟩ _ ⟨j, rfl⟩ hkj
  exact ((le_max_right _ _).trans_lt (step k)).trans_le (hi.monotone (hi.lt_iff_lt.mp hkj))

private theorem zones {A : Set ℕ} (ha : A.Infinite) {g : ℕ → ℕ}
    (hm : Monotone g) (hg : ∀ n, n ≤ g n) :
    ∃ S ⊆ A, S.Infinite ∧ Spaced g S ∧ ∃ f : ℕ → ℕ, Tendsto f cofinite cofinite ∧
      ∀ m ∈ S, ∀ n, n ≤ g m → m ≤ g n → f n = m := by
  classical
  obtain ⟨S, hs, hi, hd⟩ := thin_out ha (fun n ↦ g (g n))
  let Z (n m : ℕ) := m ∈ S ∧ n ≤ g m ∧ m ≤ g n
  have uniq {n k m} (hk : Z n k) (hm' : Z n m) : k ≤ m := by
    by_contra! h
    exact (hd m hm'.1 k hk.1 h).not_ge (hk.2.2.trans (hm hm'.2.1))
  let f (n : ℕ) := if h : ∃ m, Z n m then h.choose else n
  refine ⟨S, hs, hi, fun n hn m hx he ↦ (hg _).trans_lt (hd n hn m hx he), f, ?_, ?_⟩
  · rw [Nat.cofinite_eq_atTop]
    refine tendsto_atTop.2 fun k ↦ (eventually_gt_atTop (g k)).mono fun n hn ↦ ?_
    have hl : n ≤ g (f n) := by
      unfold f
      split
      · rename_i h
        exact h.choose_spec.2.1
      exact hg _
    exact le_of_not_gt fun h ↦ hn.not_ge (hl.trans (hm h.le))
  intro m hx n hn hmn
  have he : ∃ k, Z n k := ⟨m, hx, hn, hmn⟩
  rw [show f n = he.choose by simp only [f, dite_eq_left he]]
  have hz : Z n m := ⟨hx, hn, hmn⟩
  exact le_antisymm (uniq he.choose_spec hz) (uniq hz he.choose_spec)

private theorem add (ch : (𝔠 : Cardinal.{0}) = ℵ₁) {E : Set Column} (he : E.Countable)
    (s : Bool) (c : ℝ) (h : ℕ → ℕ) {A : Set ℕ} (ha : A.Infinite) :
    ∃ i : Column, (i.side = s ∧ i.color = c ∧ (∀ n, h n ≤ i.h n) ∧ A ∈ i.p) ∧
      ∀ j ∈ E, Apart i j := by
  obtain ⟨g, hm, hg, hh, hv⟩ := height he h
  obtain ⟨S, hs, hi, hd, f, hf, hz⟩ := zones ha hm hg
  obtain ⟨T, ht, hu, ho⟩ := omit_many hi (he.image fun i ↦ i.p.map f) (by
    rintro _ ⟨i, -, rfl⟩
    exact hf.mono_left i.free)
  obtain ⟨p, ht', hp, hps⟩ := ppoint ch hu
  refine ⟨⟨s, c, p, hp, hps, g, hg, S, mem_of_superset ht' ht, hd⟩,
    ⟨rfl, rfl, hh, mem_of_superset ht' (ht.trans hs)⟩, ?_⟩
  intro j hj
  have hn : (f ⁻¹' T)ᶜ ∈ j.p :=
    Ultrafilter.compl_mem_iff_notMem.mpr (ho _ ⟨j, hj, rfl⟩)
  refine ⟨T, ht', _, inter_mem hn (show {n | j.h n ≤ g n} ∈ j.p from hv j hj),
    fun m hm' n hn' ↦ ?_⟩
  refine or_iff_not_imp_left.mpr fun h₁ ↦ lt_of_not_ge fun h₂ ↦ hn'.1 ?_
  change f n ∈ T
  exact (hz m (ht hm') n (le_of_not_gt h₁) (h₂.trans hn'.2)).symm ▸ hm'

/-- Construct the ordinary columns simultaneously under CH. -/
public theorem family (ch : (𝔠 : Cardinal.{0}) = ℵ₁) : Nonempty Family := by
  let T := Bool × ℝ × (ℕ → ℕ) × Set ℕ
  have ht : #T ≤ 𝔠 := by
    simp only [T, mk_prod, lift_id, mk_real, mk_arrow, mk_set, mk_nat, two_power_aleph0,
      aleph0_power_aleph0, continuum_mul_self]
    rw [mul_eq_right aleph0_le_continuum
      ((mk_le_aleph0_iff.mpr (inferInstance : Countable Bool)).trans aleph0_le_continuum)
      (mk_ne_zero _)]
  let r (i j : Column) := i = j ∨ Apart i j
  let P (t : T) (_ : Set Column) := t.2.2.2.Infinite
  let Q (t : T) (i : Column) :=
    i.side = t.1 ∧ i.color = t.2.1 ∧ (∀ n, t.2.2.1 n ≤ i.h n) ∧ t.2.2.2 ∈ i.p
  have flip : ∀ i j, r i j → r j i := by
    rintro i j (he | ⟨A, ha, B, hb, h⟩)
    · exact .inl he.symm
    exact .inr ⟨B, hb, A, ha, fun n hn m hm ↦ (h m hm n hn).symm⟩
  obtain ⟨F, -, hs, hm⟩ := CountableDiagonal.build ch ht
    (countable_empty : (∅ : Set Column).Countable)
    r flip (by simp) P Q (fun _ _ _ _ hp ↦ hp) (by
      intro t E _ he ha
      obtain ⟨i, hi, hj⟩ := add ch he t.1 t.2.1 t.2.2.1 ha
      exact ⟨i, hi, .inl rfl, fun j h ↦ .inr (hj j h)⟩)
  exact ⟨F, hs, fun s c h A ha ↦ hm (s, c, h, A) ha⟩

end TopologyByExample.OpenProblems.Resolved.MarkerRows
