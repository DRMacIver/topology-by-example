/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import Mathlib.Basic.Real.Basic

/-!
# Eventual simultaneous choice under Martin's axiom

Let each of at most `κ` requirements test the entry selected at each natural
number. Suppose finite lists of requirements are admissible after arbitrarily
large thresholds. At every position beyond a common threshold, suppose two
admissible lists can be satisfied together. For a countable choice set,
`MA(κ)` gives a sequence eventually satisfying each requirement.

The proof uses conditions consisting of a finite prefix and a finite list of
commitments for all future entries. Two conditions with the same prefix are
compatible, giving the countable chain condition.

For two indexed almost disjoint families this gives a matrix with at most
two unit entries per row taking each source indicator to its prescribed
target indicator modulo a finitely supported sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.SetTheory

namespace EventualChoice

variable {I Y : Type} {ok : I → ℕ → Y → Prop} {adm : Finset I → ℕ → Prop}

private structure Condition (ok : I → ℕ → Y → Prop) (adm : Finset I → ℕ → Prop) where
  F : Finset I
  len : ℕ
  entry : ℕ → Y
  valid : adm F len

private instance : Preorder (Condition ok adm) where
  le p q := p.F ⊆ q.F ∧ p.len ≤ q.len ∧ (∀ n < p.len, p.entry n = q.entry n) ∧
    ∀ n, p.len ≤ n → n < q.len → ∀ i ∈ p.F, ok i n (q.entry n)
  le_refl _ := ⟨Finset.Subset.refl _, le_rfl, fun _ _ ↦ rfl,
    fun _ h₁ h₂ ↦ (h₂.not_ge h₁).elim⟩
  le_trans p q r h k := by
    refine ⟨h.1.trans k.1, h.2.1.trans k.2.1,
      fun n hn ↦ (h.2.2.1 n hn).trans (k.2.2.1 n (hn.trans_le h.2.1)), ?_⟩
    intro n hn hn' i hi
    rcases lt_or_ge n q.len with hq | hq
    · rw [← k.2.2.1 n hq]
      exact h.2.2.2 n hn hq i hi
    exact k.2.2.2 n hq hn' i (h.1 hi)

private def code (p : Condition ok adm) : Σ n : ℕ, Fin n → Y :=
  ⟨p.len, fun i ↦ p.entry i⟩

private theorem extend [DecidableEq I]
    (late : ∀ F m, ∃ N ≥ m, adm F N)
    (join : ∀ F G N, adm F N → adm G N → ∀ n ≥ N, ∃ y, ∀ i ∈ F ∪ G, ok i n y)
    (p q : Condition ok adm) (he : code p = code q) (F : Finset I) (m : ℕ) :
    ∃ r, p ≤ r ∧ q ≤ r ∧ F ⊆ r.F ∧ m ≤ r.len := by
  classical
  have hl : p.len = q.len := congrArg Sigma.fst he
  have eq (n : ℕ) (hn : n < p.len) : p.entry n = q.entry n := by
    let read (v : Σ k : ℕ, Fin k → Y) := if h : n < v.1 then v.2 ⟨n, h⟩ else p.entry n
    have hn' : n < q.len := hn.trans_eq hl
    simpa only [read, code, dite_eq_left hn, dite_eq_left hn'] using congrArg read he
  obtain ⟨N, hn, hv⟩ := late (p.F ∪ q.F ∪ F) (max m p.len)
  have hq : adm q.F p.len := hl.symm ▸ q.valid
  choose y hy using join p.F q.F p.len p.valid hq
  let f (n : ℕ) := if h : p.len ≤ n then y n h else p.entry n
  let r : Condition ok adm := ⟨p.F ∪ q.F ∪ F, N, f, hv⟩
  have hp : p.len ≤ r.len := (le_max_right _ _).trans hn
  have hold (n : ℕ) (h : n < p.len) : p.entry n = r.entry n := by
    change p.entry n = f n
    simp only [f, dite_eq_right h.not_ge]
  refine ⟨r, ⟨?_, hp, hold, ?_⟩,
    ⟨?_, hl.symm.trans_le hp, ?_, ?_⟩, Finset.subset_union_right, (le_max_left _ _).trans hn⟩
  · exact Finset.subset_union_left.trans Finset.subset_union_left
  · intro n h _ i hi
    change ok i n (f n)
    rw [show f n = y n h from dite_eq_left h]
    exact hy n h i (Finset.mem_union_left _ hi)
  · exact Finset.subset_union_right.trans Finset.subset_union_left
  · intro n h
    have h' := h.trans_eq hl.symm
    exact (eq n h').symm.trans (hold n h')
  · intro n h _ i hi
    have h' := hl.trans_le h
    change ok i n (f n)
    rw [show f n = y n h' from dite_eq_left h']
    exact hy n h' i (Finset.mem_union_right _ hi)

end EventualChoice

open EventualChoice in
/-- A sufficient two-list criterion for eventual simultaneous choice
from countably many possibilities under Martin's axiom. -/
theorem MartinsAxiomKappa.eventual_choice {κ : Cardinal.{0}} (hma : MartinsAxiomKappa κ)
    (hk : ℵ₀ ≤ κ) {I Y : Type} [Nonempty Y] [Countable Y] [DecidableEq I] (hi : #I ≤ κ)
    (ok : I → ℕ → Y → Prop) (adm : Finset I → ℕ → Prop)
    (late : ∀ F m, ∃ N ≥ m, adm F N)
    (join : ∀ F G N, adm F N → adm G N → ∀ n ≥ N, ∃ y, ∀ i ∈ F ∪ G, ok i n y) :
    ∃ f : ℕ → Y, ∀ i, ∀ᶠ n in atTop, ok i n (f n) := by
  classical
  obtain ⟨N, -, hv⟩ := late ∅ 0
  have : Nonempty (Condition ok adm) := ⟨⟨∅, N, fun _ ↦ Classical.arbitrary Y, hv⟩⟩
  have ccc : CCC (Condition ok adm) := by
    intro U hu
    have hinj : Function.Injective (fun p : U ↦ code p.val) := by
      intro p q he
      obtain ⟨r, hp, hq, -⟩ := extend late join p.val q.val he ∅ 0
      exact Subtype.ext (by_contra fun hn ↦ hu _ p.property _ q.property hn ⟨r, hp, hq⟩)
    exact countable_coe_iff.mp hinj.countable
  let D : I ⊕ ℕ → Set (Condition ok adm) :=
    Sum.elim (fun i ↦ {p | i ∈ p.F}) (fun n ↦ {p | n < p.len})
  have hd : ∀ d ∈ range D, IsCofinal d := by
    rintro _ ⟨i | n, rfl⟩ p
    · obtain ⟨r, hp, -, h, -⟩ := extend late join p p rfl {i} 0
      exact ⟨r, h (Finset.mem_singleton_self _), hp⟩
    obtain ⟨r, hp, -, -, h⟩ := extend late join p p rfl ∅ (n + 1)
    exact ⟨r, h, hp⟩
  have hcard : #(range D) ≤ κ := by
    refine mk_range_le.trans ?_
    rw [mk_sum, lift_id, lift_id, mk_nat]
    exact (add_le_add hi hk).trans_eq (Cardinal.add_eq_self hk)
  obtain ⟨G, ⟨-, dir, -⟩, hit⟩ := (martinsAxiomKappa_iff_cofinal κ).mp hma _ ccc _ hd hcard
  have long (n : ℕ) : ∃ p ∈ G, n < p.len := hit _ (mem_range_self (Sum.inr n))
  choose q hq hlen using long
  refine ⟨fun n ↦ (q n).entry n, fun i ↦ ?_⟩
  obtain ⟨p, hp, hi⟩ := hit _ (mem_range_self (Sum.inl i))
  refine eventually_atTop.mpr ⟨p.len, fun n hn ↦ ?_⟩
  obtain ⟨r, -, hr, hs⟩ := dir p hp (q n) (hq n)
  change ok i n ((q n).entry n)
  rw [hs.2.2.1 n (hlen n)]
  exact hr.2.2.2 n hn ((hlen n).trans_le hs.2.1) i hi

section

variable {I : Type} {A B : I → Set ℕ}

/-- The tails of a finite almost disjoint family are disjoint. -/
theorem eventually_disjoint_tails
    (hb : Pairwise (fun i j ↦ (B i ∩ B j).Finite)) (F : Finset I) :
    ∀ᶠ n in atTop, ∀ i ∈ F, ∀ j ∈ F, n ∈ B i → n ∈ B j → i = j := by
  refine (eventually_all_finset F).mpr fun i _ ↦ (eventually_all_finset F).mpr fun j _ ↦ ?_
  by_cases hij : i = j
  · exact Eventually.of_forall fun _ _ _ ↦ hij
  rw [← Nat.cofinite_eq_atTop]
  exact (hb hij).eventually_cofinite_notMem.mono fun _ hn hi hj ↦ (hn ⟨hi, hj⟩).elim

private theorem fresh_member (ha : ∀ i, (A i).Infinite)
    (hd : Pairwise (fun i j ↦ (A i ∩ A j).Finite)) (F : Finset I) (n : ℕ) (i : I) :
    ∃ k ≥ n, k ∈ A i ∧ ∀ j ∈ F, k ∈ A j → i = j := by
  classical
  have hfin : (⋃ j ∈ F.erase i, A i ∩ A j).Finite :=
    (F.erase i).finite_toSet.biUnion fun _ hj ↦ hd (Finset.mem_erase.mp hj).1.symm
  obtain ⟨k, ⟨hki, hk⟩, hkn⟩ := ((ha i).sdiff hfin).exists_gt n
  refine ⟨k, hkn.le, hki, fun j hj hkj ↦ ?_⟩
  exact by_contra fun h ↦ hk (mem_biUnion (Finset.mem_erase.mpr ⟨Ne.symm h, hj⟩) ⟨hki, hkj⟩)

/-- A transfer matrix with at most two unit entries per row.
Summing a constant over the selected members of any source set eventually
gives its prescribed target indicator times that constant. The source sets
must be infinite. Target sets may be empty. -/
theorem MartinsAxiomKappa.exists_transferRows {κ : Cardinal.{0}} (hma : MartinsAxiomKappa κ)
    (hk : ℵ₀ ≤ κ) (hi : #I ≤ κ) (ha : ∀ i, (A i).Infinite)
    (hd : Pairwise (fun i j ↦ (A i ∩ A j).Finite))
    (hb : Pairwise (fun i j ↦ (B i ∩ B j).Finite)) :
    ∃ w : ℕ → Finset ℕ, (∀ n, (w n).card ≤ 2) ∧ (∀ n, ∀ k ∈ w n, n ≤ k) ∧
      ∀ i, ∀ᶠ n in atTop, ∀ r : ℝ,
        ∑ k ∈ w n, (A i).indicator (fun _ ↦ r) k = (B i).indicator (fun _ ↦ r) n := by
  classical
  let Y := {w : Finset ℕ // w.card ≤ 2}
  have : Nonempty Y := ⟨⟨∅, by simp⟩⟩
  let ok (i : I) (n : ℕ) (w : Y) := (∀ k ∈ w.val, n ≤ k) ∧ ∀ r : ℝ,
      ∑ k ∈ w.val, (A i).indicator (fun _ ↦ r) k = (B i).indicator (fun _ ↦ r) n
  let adm (F : Finset I) (N : ℕ) := ∀ n ≥ N, ∀ i ∈ F, ∀ j ∈ F, n ∈ B i → n ∈ B j → i = j
  have late (F : Finset I) (m : ℕ) : ∃ N ≥ m, adm F N := by
    obtain ⟨N, hn⟩ := eventually_atTop.mp (eventually_disjoint_tails hb F)
    exact ⟨max m N, le_max_left _ _, fun n h ↦ hn n ((le_max_right _ _).trans h)⟩
  have join (F G : Finset I) (N : ℕ) (hf : adm F N) (hg : adm G N) (n : ℕ) (hn : N ≤ n) :
      ∃ w, ∀ i ∈ F ∪ G, ok i n w := by
    let active (i : I) := n ∈ B i
    have one (H : Finset I) (h : adm H N) : (H.filter active).card ≤ 1 := by
      refine Finset.card_le_one.mpr ?_
      intro i hi j hj
      obtain ⟨hi, hbi⟩ := Finset.mem_filter.mp hi
      obtain ⟨hj, hbj⟩ := Finset.mem_filter.mp hj
      exact h n hn i hi j hj hbi hbj
    let J := (F ∪ G).filter active
    have two : J.card ≤ 2 := by
      dsimp only [J]
      rw [Finset.filter_union]
      exact (Finset.card_union_le _ _).trans (add_le_add (one F hf) (one G hg))
    choose k hk hki huniq using fresh_member ha hd (F ∪ G) n
    let w := J.image k
    have hit (i : I) (hi : i ∈ F ∪ G) (m : ℕ) (hm : m ∈ w) (hmi : m ∈ A i) :
        m = k i ∧ n ∈ B i := by
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hm
      obtain rfl := huniq j i hi hmi
      exact ⟨rfl, (Finset.mem_filter.mp hj).2⟩
    refine ⟨⟨w, Finset.card_image_le.trans two⟩, fun i hi ↦ ⟨?_, fun r ↦ ?_⟩⟩
    · intro m hm
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hm
      exact hk j
    change ∑ m ∈ w, (A i).indicator (fun _ ↦ r) m = _
    by_cases hbi : n ∈ B i
    · have hw : k i ∈ w := Finset.mem_image_of_mem k (Finset.mem_filter.mpr ⟨hi, hbi⟩)
      rw [Finset.sum_eq_single_of_mem (k i) hw, indicator_of_mem (hki i), indicator_of_mem hbi]
      exact fun m hm hmk ↦ indicator_of_notMem (fun h ↦ hmk (hit i hi m hm h).1) _
    rw [indicator_of_notMem hbi]
    exact Finset.sum_eq_zero fun m hm ↦ indicator_of_notMem (fun h ↦ hbi (hit i hi m hm h).2) _
  obtain ⟨f, h⟩ := hma.eventual_choice hk hi ok adm late join
  let w (n : ℕ) := if ∀ k ∈ (f n).val, n ≤ k then (f n).val else ∅
  refine ⟨w, fun n ↦ ?_, fun n ↦ ?_, fun i ↦ (h i).mono ?_⟩
  · unfold w
    split
    · exact (f n).property
    simp
  · unfold w
    split
    · assumption
    simp
  intro n hn
  rw [show w n = (f n).val from ite_eq_left hn.1]
  exact hn.2

end

end TopologyByExample.SetTheory
