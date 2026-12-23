/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Prune
public import TopologyByExample.Forcing.PointKept.Cover
import all TopologyByExample.Forcing.CreatureQSet.Numbers
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.List

/-!
# The strings with a large measure

Consider a sequence of trees each of which reads a sequence of narrow sets of strings. The sets of
strings which have a large measure above some node of a bounded length are narrow and arithmetical
in the sequence. Hence a point which avoids the narrow slaloms of a family of sets of natural
numbers has small measures at almost all places, for almost all trees in a sequence in the family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet Encodable Filter

/-! ### Counting -/

/-- The largest of the first values of a function. -/
def upTo (w : ℕ → ℕ) (i : ℕ) : ℕ := (Finset.range (i + 1)).sup w

/-- The first values are at most the largest one. -/
theorem le_upTo {w : ℕ → ℕ} {i j : ℕ} (h : j ≤ i) : w j ≤ upTo w i :=
  Finset.le_sup (f := w) (Finset.mem_range.mpr (by omega))

/-- **The largest of the first values of a narrow width is narrow.** -/
theorem narrow_upTo {w : ℕ → ℕ} (h : Narrow w) : Narrow (upTo w) := by
  obtain ⟨e, he⟩ := h
  obtain ⟨m, hm⟩ := eventually_atTop.mp he
  have h1 : Narrow fun i ↦ maxWidth e i + upTo w m := by
    refine (narrow_maxWidth e).add ((narrow_two_pow 1).mono ?_)
    filter_upwards [eventually_ge_atTop (upTo w m)] with i hi
    exact hi.trans ((by rw [pow_one]; omega : i ≤ (i + 2) ^ 1).trans Nat.lt_two_pow_self.le)
  refine h1.mono (.of_forall fun i ↦ Finset.sup_le fun j hj ↦ ?_)
  have hj := Finset.mem_range.mp hj
  rcases le_total j m with hjm | hjm
  · exact (le_upTo hjm).trans (Nat.le_add_left _ _)
  · refine le_trans (le_maxWidth ?_) (Nat.le_add_right _ _)
    obtain ⟨L, h1, h2⟩ := hm j hjm
    refine ⟨L, h1, h2.trans (Nat.pow_le_pow_left ?_ e)⟩
    have := Num.P_mono (show j ≤ i by omega)
    exact (Nat.pow_le_pow_iff_right one_lt_two).mp this

/-- There are finitely many sequences of possible labels of a given length. -/
theorem encard_full_le (n : ℕ) :
    {u : List ℕ | Full u ∧ u.length = n}.encard ≤ (∏ i ∈ Finset.range n, labels i : ℕ) := by
  induction n with
  | zero =>
    rw [Finset.prod_range_zero, Nat.cast_one, ← Set.encard_singleton ([] : List ℕ)]
    exact Set.encard_le_encard fun u hu ↦ List.length_eq_zero_iff.mp hu.2
  | succ n ih =>
    have hs : {u : List ℕ | Full u ∧ u.length = n + 1} ⊆ (fun q : List ℕ × ℕ ↦ app q.1 q.2) ''
        ({u | Full u ∧ u.length = n} ×ˢ {d | d < labels n}) := by
      rintro u ⟨hu, hl⟩
      have hne : u ≠ [] := by rintro rfl; simp at hl
      have hu' := List.dropLast_append_getLast hne
      have hl' : u.dropLast.length = n := by rw [List.length_dropLast]; omega
      refine ⟨(u.dropLast, u.getLast hne), ⟨⟨fun i d hd ↦ hu i d ?_, hl'⟩, ?_⟩, hu'⟩
      · rw [← hu', List.getElem?_append_left (List.getElem?_eq_some_iff.mp hd).1, hd]
      · refine hu n _ ?_
        conv_lhs => rw [← hu', ← hl']
        simp
    refine (Set.encard_le_encard hs).trans ((Set.encard_image_le _ _).trans ?_)
    have h1 : {d | d < labels n}.encard = labels n := by
      rw [show {d | d < labels n} = ((Finset.range (labels n) : Finset ℕ) : Set ℕ) by ext; simp,
        Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
    rw [Set.encard_prod, h1, Finset.prod_range_succ, Nat.cast_mul]
    exact mul_le_mul_left ih _

/-- A bound for the number of nodes of bounded length. -/
theorem encard_full_le_nodes (i : ℕ) :
    {u : List ℕ | Full u ∧ u.length ≤ i + 1}.encard ≤ ((i + 2) * nodes i : ℕ) := by
  have h1 : {u : List ℕ | Full u ∧ u.length ≤ i + 1} ⊆
      ⋃ n ∈ Finset.range (i + 2), {u | Full u ∧ u.length = n} := fun u hu ↦
    Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le hu.2)))
      ⟨hu.1, rfl⟩
  refine (Set.encard_le_encard h1).trans ((Finset.set_encard_biUnion_le _ _).trans ?_)
  refine (Finset.sum_le_card_nsmul _ _ (nodes i : ℕ∞) fun n hn ↦ ?_).trans ?_
  · refine (encard_full_le n).trans ?_
    refine Nat.cast_le.mpr (le_trans ?_ (prod_le_nodes i))
    exact Finset.prod_le_prod_of_subset_of_one_le (Finset.range_mono (by
      have := Finset.mem_range.mp hn; omega)) fun j _ _ ↦ labels_pos j
  · rw [Finset.card_range, nsmul_eq_mul, Nat.cast_mul]

variable {O : List ℕ → Finset ℕ} {R : ℕ → List ℕ → Set Str} {e w : ℕ → ℕ}

/-- Few strings have a large measure above a node. -/
theorem Reads.encard_large_le (h : Reads O R e w) (j K : ℕ) (u : List ℕ) :
    {σ | 1 ≤ (K : ℝ) * mass O (fun v ↦ σ ∈ R j v) (e j) u}.encard ≤ (w j * K : ℕ) := by
  by_contra hc
  obtain ⟨F, hF, hFc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt (not_le.mp hc))
  have hfin : F.Finite := Set.finite_of_encard_eq_coe (k := w j * K + 1) (by rw [hFc]; norm_cast)
  have h1 := sum_mass_le (h.card_le j) h.ne hfin.toFinset (e j) u
  have h2 : (hfin.toFinset.card : ℝ) ≤ K * ∑ σ ∈ hfin.toFinset,
      mass O (fun v ↦ σ ∈ R j v) (e j) u := by
    rw [Finset.mul_sum, ← nsmul_one, ← Finset.sum_const]
    exact Finset.sum_le_sum fun σ hσ ↦ hF (hfin.mem_toFinset.mp hσ)
  have h3 : hfin.toFinset.card = w j * K + 1 := by
    rw [hfin.encard_eq_coe_toFinset_card] at hFc
    exact_mod_cast hFc
  have h4 : (hfin.toFinset.card : ℝ) ≤ K * w j :=
    h2.trans (mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg _))
  have h5 : hfin.toFinset.card ≤ K * w j := by exact_mod_cast h4
  rw [h3, mul_comm] at h5
  omega

/-- A bound for the number of heavy strings. -/
def heavyWidth (w : ℕ → ℕ) (i : ℕ) : ℕ := (i + 2) * nodes i * upTo w i * 2 ^ (Num.k i).sqrt

/-- The bound is narrow. -/
theorem narrow_heavyWidth (h : Narrow w) : Narrow (heavyWidth w) := (narrow_upTo h).large_measure

/-- **There are few heavy strings.** -/
theorem Reads.encard_heavy_le (h : Reads O R e w) {i j : ℕ} (hj : j ≤ i) :
    {σ | Heavy O R e i j σ}.encard ≤ heavyWidth w i := by
  have hfin : {u : List ℕ | Full u ∧ u.length ≤ i + 1}.Finite :=
    Set.finite_of_encard_le_coe (encard_full_le_nodes i)
  have h1 : {σ | Heavy O R e i j σ} ⊆ ⋃ u ∈ hfin.toFinset,
      {σ | 1 ≤ ((2 ^ (Num.k i).sqrt : ℕ) : ℝ) * mass O (fun v ↦ σ ∈ R j v) (e j) u} := by
    rintro σ ⟨u, hu, hl, hm⟩
    exact Set.mem_biUnion (Finset.mem_coe.mpr (hfin.mem_toFinset.mpr ⟨hu, hl⟩))
      (by simpa using hm)
  refine (Set.encard_le_encard h1).trans ((Finset.set_encard_biUnion_le _ _).trans ?_)
  refine (Finset.sum_le_card_nsmul _ _ _ fun u _ ↦ (h.encard_large_le j _ u).trans
    (Nat.cast_le.mpr (Nat.mul_le_mul_right _ (le_upTo hj)))).trans ?_
  have h2 : hfin.toFinset.card ≤ (i + 2) * nodes i := by
    have := encard_full_le_nodes i
    rw [hfin.encard_eq_coe_toFinset_card] at this
    exact_mod_cast this
  rw [nsmul_eq_mul, ← Nat.cast_mul, Nat.cast_le, heavyWidth, mul_assoc (_ * nodes i)]
  exact Nat.mul_le_mul_right _ h2

/-- Heavy strings belong to the set at their place for some node. -/
theorem Heavy.exists_mem {i j : ℕ} {σ : Str} (h : Heavy O R e i j σ) : ∃ v, σ ∈ R j v := by
  by_contra hc
  have hc := not_exists.mp hc
  obtain ⟨u, -, -, hu⟩ := h
  have h3 : ∀ n u, meas app O (fun v ↦ σ ∈ R j v) n u = 0 := by
    intro n
    induction n with
    | zero => simp [meas, hc]
    | succ n ih => simp [meas_succ, ih]
  rw [mass, h3, mul_zero] at hu
  exact absurd hu (by norm_num)

/-! ### Sequences of trees -/

/-- A sequence of trees which read sequences of sets of strings, arithmetical in the family. The
strings at the place `j` have the length `l j`. -/
structure ReadsSeq (𝒩 : Set (Set ℕ)) (l : ℕ → ℕ) (O : ℕ → List ℕ → Finset ℕ)
    (R : ℕ → ℕ → List ℕ → Set Str) (e w : ℕ → ℕ → ℕ) : Prop where
  reads : ∀ L, Reads (O L) (R L) (e L) (w L)
  length : ∀ L j v, ∀ σ ∈ R L j v, σ.length = l j
  arO : Ar 𝒩 fun p : ℕ × List ℕ × ℕ ↦ p.2.2 ∈ O p.1 p.2.1
  arR : Ar 𝒩 fun p : (ℕ × ℕ) × List ℕ × Str ↦ p.2.2 ∈ R p.1.1 p.1.2 p.2.1
  arE : Ar 𝒩 fun p : (ℕ × ℕ) × ℕ ↦ e p.1.1 p.1.2 = p.2

variable {𝒩 : Set (Set ℕ)} {l : ℕ → ℕ} {Os : ℕ → List ℕ → Finset ℕ}
  {Rs : ℕ → ℕ → List ℕ → Set Str} {es ws : ℕ → ℕ → ℕ}

/-- Powers are primitive recursive. -/
theorem primrec_pow : Primrec₂ fun a b : ℕ ↦ a ^ b := Primrec₂.unpaired'.mp Nat.Primrec.pow

/-- Sequences of possible labels are arithmetical. -/
theorem ar_full (h𝒩 : ArithClosed 𝒩) : Ar 𝒩 Full := by
  have h : Primrec labels := Primrec.nat_iff.mpr primrec_labels
  unfold Full
  arith h𝒩 [h]

/-- **Heavy strings are arithmetical.** -/
theorem ReadsSeq.ar_heavy (h : ReadsSeq 𝒩 l Os Rs es ws) (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun p : ℕ × ℕ × ℕ × Str ↦ Heavy (Os p.1) (Rs p.1) (es p.1) p.2.1 p.2.2.1 p.2.2.2 := by
  have hk : Primrec Num.k := Num.primrec_k'
  obtain ⟨E, hE, hEe⟩ : ∃ E : (ℕ × ℕ) × ℕ → Prop, Ar 𝒩 E ∧ ∀ L j v, es L j = v ↔ E ((L, j), v) :=
    ⟨_, h.arE, fun _ _ _ ↦ Iff.rfl⟩
  have hm := ar_le_meas h𝒩 (ι := ℕ × ℕ × Str) (O := fun i ↦ Os i.1)
    (G := fun i v ↦ i.2.2 ∈ Rs i.1 i.2.1 v)
    (h.arO.comp h𝒩 (f := fun p : (ℕ × ℕ × Str) × List ℕ × ℕ ↦ (p.1.1, p.2.1, p.2.2)) (by arith h𝒩))
    (h.arR.comp h𝒩 (f := fun p : (ℕ × ℕ × Str) × List ℕ ↦ ((p.1.1, p.1.2.1), p.2, p.1.2.2))
      (by arith h𝒩)) fun i ↦ (h.reads i.1).ne
  obtain ⟨M, hM, hMm⟩ : ∃ M : (ℕ × ℕ × Str) × (ℕ × ℕ) × ℕ × List ℕ → Prop, Ar 𝒩 M ∧
    ∀ (L j : ℕ) (σ : Str) (a b n : ℕ) (u : List ℕ), (a : ℝ) ≤
      b * meas app (Os L) (fun v ↦ σ ∈ Rs L j v) n u ↔
      M ((L, j, σ), (a, b), n, u) := ⟨_, hm, fun _ _ _ _ _ _ _ ↦ Iff.rfl⟩
  have hF := ar_full h𝒩
  have : Ar 𝒩 fun p : ℕ × ℕ × ℕ × Str ↦ ∃ (u : List ℕ) (v : ℕ), Full u ∧ u.length ≤ p.2.1 + 1 ∧
      E ((p.1, p.2.2.1), v) ∧
        M ((p.1, p.2.2.1, p.2.2.2), (1, 2 ^ (Num.k p.2.1).sqrt), v - u.length, u) := by
    arith h𝒩 [hE, hM, hF, primrec_pow, hk, Primrec.nat_sqrt]
  refine this.of_iff fun p ↦ exists_congr fun u ↦ ?_
  simp only [← hEe, ← hMm, mass]
  constructor
  · rintro ⟨_, h1, h2, rfl, h3⟩
    exact ⟨h1, h2, by simpa using h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨_, h1, h2, rfl, by simpa using h3⟩

/-- **For almost all trees of a sequence, the point has small measures from the index of the tree
on.** -/
theorem ReadsSeq.eventually_not_heavy (h : ReadsSeq 𝒩 l Os Rs es fun _ ↦ w) (h𝒩 : ArithClosed 𝒩)
    (hw : Narrow w) {x : ℕ → Bool} (hx : Covers 𝒩 l x)
    (hP : Ar 𝒩 fun p : ℕ × ℕ × ℕ ↦ IsTest l p.1 p.2.1 p.2.2) :
    ∀ᶠ L in atTop, ∀ j ≥ L, ¬ Heavy (Os L) (Rs L) (es L) j j (seg x (l j)) := by
  let S (j : ℕ) : Set Str := {σ | ∃ L ≤ j, Heavy (Os L) (Rs L) (es L) j j σ}
  have hS : Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ S p.1 := by
    obtain ⟨H, hH, hHh⟩ : ∃ H : ℕ × ℕ × ℕ × Str → Prop, Ar 𝒩 H ∧
      ∀ L i j σ, Heavy (Os L) (Rs L) (es L) i j σ ↔ H (L, i, j, σ) :=
        ⟨_, h.ar_heavy h𝒩, fun _ _ _ _ ↦ Iff.rfl⟩
    simp only [S, Set.mem_ofPred_eq, hHh]
    arith h𝒩 [hH]
  have hj : Narrow fun j ↦ j + 1 := (narrow_two_pow 1).mono (.of_forall fun j ↦ by
    rw [pow_one]
    exact (Nat.le_succ (j + 1)).trans Nat.lt_two_pow_self.le)
  have h1 := hx.avoid h𝒩 hP hS (hj.mul (narrow_heavyWidth hw)) (by
    rintro j σ ⟨L, -, hL⟩
    obtain ⟨v, hv⟩ := hL.exists_mem
    exact h.length L j v σ hv) (.of_forall fun j ↦ by
      have h2 : S j ⊆ ⋃ L ∈ Finset.range (j + 1), {σ | Heavy (Os L) (Rs L) (es L) j j σ} := by
        rintro σ ⟨L, hL, hσ⟩
        exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr (Nat.lt_succ_of_le hL))) hσ
      refine (Set.encard_le_encard h2).trans ((Finset.set_encard_biUnion_le _ _).trans ?_)
      refine (Finset.sum_le_card_nsmul _ _ _ fun L _ ↦ (h.reads L).encard_heavy_le le_rfl).trans ?_
      rw [Finset.card_range, nsmul_eq_mul, Nat.cast_mul])
  obtain ⟨m, hm⟩ := eventually_atTop.mp h1
  filter_upwards [eventually_ge_atTop m] with L hL j hj hh
  exact hm j (hL.trans hj) ⟨L, hj, hh⟩

end TopologyByExample.Forcing.PointKept
