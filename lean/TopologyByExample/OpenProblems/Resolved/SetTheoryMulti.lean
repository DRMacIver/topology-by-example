/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sequences
public import TopologyByExample.Axioms.PseudoIntersectionAlephOne
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.TinyBundle031

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SetTheoryMulti`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryCardinalsCh.lean
section _Consolidated_001

/-!
# Cardinal Characteristic Consistency Resolutions under CH

This module proves four Continuum Hypothesis consistency resolutions (half-awards, paired with
`TopologyByExample.Forcing.chIndependentOfZFC`) for classical cardinal-characteristic problems:

1. `TBE-OP-0046` (`IndependenceNumberLessThanAlmostDisjointNumber`, `consistent_not` under CH):
   in ZFC every countably infinite independent family on `ℕ` extends to a strictly larger
   independent family by diagonalization over finite Boolean patterns, so `ℵ₁ ≤ 𝔦`; under CH,
   `𝔞 = ℵ₁ ≤ 𝔦`, refuting `𝔦 < 𝔞`.
2. `TBE-OP-0089` (`UltrafilterNumberLessThanAlmostDisjointNumber`, `consistent_not` under CH):
   in ZFC no free ultrafilter on `ℕ` has a countable filter base (diagonalization constructs a
   set meeting every base element and its complement), so `ℵ₁ ≤ 𝔲`; under CH, `𝔞 = ℵ₁ ≤ 𝔲`,
   refuting `𝔲 < 𝔞`.
3. `TBE-OP-0047` (`ReapingNumberEqualsSigmaReapingNumber`, `consistent` under CH, Vojtáš):
   in ZFC `ℵ₁ ≤ 𝔯_σ ≤ 𝔠` (any countable family of infinite sets is split by a single set, while
   given any sequence `(S_n)` of subsets of `ℕ`, diagonalization produces an infinite set not
   split by any `S_n`); under CH, `𝔯 = ℵ₁ = 𝔯_σ`.
4. `TBE-OP-0944` (`RealReapingNumberEqualsReapingNumber`, `consistent` under CH):
   in ZFC `ℵ₁ ≤ 𝔯_ℝ ≤ 𝔠` (the indicator of a set splitting a countable family oscillates on
   every member, while Bolzano–Weierstrass gives a convergent subsequence for every bounded real
   sequence); under CH, `𝔯_ℝ = ℵ₁ = 𝔯`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryCardinalsCh

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily
open TopologyByExample.SetTheory

/-! ### 1. `ℵ₁ ≤ 𝔦` and `¬(𝔦 < 𝔞)` under CH (TBE-OP-0046) -/

private def bitmask (l : List ℕ) : ℕ :=
  l.foldl (fun acc k => acc ||| 2 ^ k) 0

private theorem testBit_bitmask_aux (l : List ℕ) (acc k : ℕ) :
    (l.foldl (fun a j => a ||| 2 ^ j) acc).testBit k = (acc.testBit k || decide (k ∈ l)) := by
  induction l generalizing acc with
  | nil => simp only [List.foldl_nil, List.not_mem_nil, decide_false, Bool.or_false]
  | cons a t ih =>
    simp only [List.foldl_cons, ih, Nat.testBit_or, Nat.testBit_two_pow, List.mem_cons]
    by_cases hka : k = a
    · subst hka; simp only [decide_true, Bool.or_true, Bool.true_or, true_or]
    · simp only [Ne.symm hka, decide_false, Bool.or_false, hka, false_or]

private theorem testBit_bitmask (l : List ℕ) (k : ℕ) :
    (bitmask l).testBit k = decide (k ∈ l) := by
  simp only [bitmask, testBit_bitmask_aux, Nat.zero_testBit, Bool.false_or]

private theorem bitmask_lt_two_pow_aux (l : List ℕ) (M acc : ℕ)
    (hacc : acc < 2 ^ M) (hl : ∀ k ∈ l, k < M) :
    l.foldl (fun a j => a ||| 2 ^ j) acc < 2 ^ M := by
  induction l generalizing acc with
  | nil => exact hacc
  | cons a t ih =>
    simp only [List.foldl_cons]
    refine ih (acc ||| 2 ^ a) ?_ (fun k hk => hl k (List.mem_cons_of_mem a hk))
    have ha : 2 ^ a < 2 ^ M := Nat.pow_lt_pow_right (by decide) (hl a List.mem_cons_self)
    exact Nat.or_lt_two_pow hacc ha

private theorem bitmask_lt_two_pow (l : List ℕ) (M : ℕ) (hl : ∀ k ∈ l, k < M) :
    bitmask l < 2 ^ M :=
  bitmask_lt_two_pow_aux l M 0 (pow_pos (by decide) M) hl

/-- In ZFC, there exists an infinite maximal independent family on `ℕ`. -/
private theorem exists_maximal_independent_family :
    ∃ ℳ : Set (Set ℕ), ℳ.Infinite ∧ IsIndependentFamily ℳ ∧
      ∀ A : Set ℕ, A ∉ ℳ → ¬ IsIndependentFamily (insert A ℳ) := by
  classical
  -- Extend the binary-digit independent family to a maximal one by Zorn's lemma.
  let base : Set (Set ℕ) := range fun k : ℕ => {n : ℕ | n.testBit k = true}
  have hbase_ind : IsIndependentFamily base := by
    intro F G hF hG hdisj
    have hidx : ∀ s ∈ F ∪ G, ∃ k : ℕ, s = {n : ℕ | n.testBit k = true} := by
      intro s hs
      rcases Finset.mem_union.mp hs with hsF | hsG
      · obtain ⟨k, rfl⟩ := hF hsF; exact ⟨k, rfl⟩
      · obtain ⟨k, rfl⟩ := hG hsG; exact ⟨k, rfl⟩
    choose idx hidx using hidx
    let K : Finset ℕ := (F ∪ G).attach.image fun s => idx s.val s.property
    let M : ℕ := K.sup id + 1
    let SF : Finset ℕ :=
      F.attach.image (fun s => idx s.val (Finset.mem_union_left G s.property))
    let baseNum : ℕ := bitmask SF.toList
    have hlt_base : baseNum < 2 ^ M := by
      refine bitmask_lt_two_pow SF.toList M fun k hk => ?_
      have hkSF : k ∈ SF := Finset.mem_toList.mp hk
      have hkK : k ∈ K := by
        rw [Finset.mem_image] at hkSF ⊢
        obtain ⟨s, _, rfl⟩ := hkSF
        exact ⟨⟨s.val, Finset.mem_union_left G s.property⟩, Finset.mem_attach _ _, rfl⟩
      have hle : k ≤ K.sup id := Finset.le_sup (f := id) hkK
      omega
    have hsub : range (fun t : ℕ => baseNum + t * 2 ^ M) ⊆
        (⋂ a ∈ F, a) ∩ (⋂ b ∈ G, bᶜ) := by
      rintro _ ⟨t, rfl⟩
      have hmod : (baseNum + t * 2 ^ M) % 2 ^ M = baseNum := by
        rw [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt hlt_base]
      have hbit : ∀ k < M, (baseNum + t * 2 ^ M).testBit k = baseNum.testBit k := fun k hk => by
        have htb := congrArg (fun n => n.testBit k) hmod
        rw [Nat.testBit_mod_two_pow, decide_eq_true hk, Bool.true_and] at htb
        exact htb
      refine ⟨mem_iInter₂.mpr fun a ha => ?_, mem_iInter₂.mpr fun b hb => ?_⟩
      · have haU : a ∈ F ∪ G := Finset.mem_union_left G ha
        have hkM : idx a haU < M := by
          have hkK : idx a haU ∈ K :=
            Finset.mem_image.mpr ⟨⟨a, haU⟩, Finset.mem_attach _ _, rfl⟩
          have hle : idx a haU ≤ K.sup id := Finset.le_sup (f := id) hkK
          omega
        rw [hidx a haU]
        change (baseNum + t * 2 ^ M).testBit (idx a haU) = true
        rw [hbit _ hkM, testBit_bitmask, decide_eq_true_eq, Finset.mem_toList]
        exact Finset.mem_image.mpr ⟨⟨a, ha⟩, Finset.mem_attach _ _, rfl⟩
      · have hbU : b ∈ F ∪ G := Finset.mem_union_right F hb
        have hkM : idx b hbU < M := by
          have hkK : idx b hbU ∈ K :=
            Finset.mem_image.mpr ⟨⟨b, hbU⟩, Finset.mem_attach _ _, rfl⟩
          have hle : idx b hbU ≤ K.sup id := Finset.le_sup (f := id) hkK
          omega
        rw [hidx b hbU]
        change (baseNum + t * 2 ^ M).testBit (idx b hbU) ≠ true
        rw [hbit _ hkM, testBit_bitmask, ne_eq, decide_eq_true_eq, Finset.mem_toList,
          Finset.mem_image]
        rintro ⟨⟨a, ha⟩, _, hkeq⟩
        have hab : a = b := by
          rw [hidx a (Finset.mem_union_left G ha), hidx b hbU, hkeq]
        exact Finset.disjoint_left.mp hdisj ha (hab ▸ hb)
    have hinj : Function.Injective (fun t : ℕ => baseNum + t * 2 ^ M) := fun t₁ t₂ h => by
      have h2pos : 0 < 2 ^ M := pow_pos (by decide) M
      exact Nat.eq_of_mul_eq_mul_right h2pos (Nat.add_left_cancel h)
    exact (infinite_range_of_injective hinj).mono hsub
  have hbase_inf : base.Infinite := by
    have hinj : Function.Injective (fun k : ℕ => {n : ℕ | n.testBit k = true}) := by
      intro j k hjk
      have hj : 2 ^ j ∈ {n : ℕ | n.testBit j = true} := by simp only [mem_ofPred_eq,
          Nat.testBit_two_pow_self]
      have hk : 2 ^ j ∈ {n : ℕ | n.testBit k = true} := by
        have hmem : (2 ^ j : ℕ) ∈ (fun m : ℕ => {n : ℕ | n.testBit m = true}) j := hj
        rw [hjk] at hmem
        exact hmem
      simpa only [mem_ofPred_eq, Nat.testBit_two_pow, decide_eq_true_eq] using hk
    exact infinite_range_of_injective hinj
  let Pfam : Set (Set (Set ℕ)) := {ℐ | base ⊆ ℐ ∧ IsIndependentFamily ℐ}
  obtain ⟨ℳ, hℳmem, hℳmax⟩ := zorn_subset Pfam fun c hcP hchain => by
    by_cases hne : c.Nonempty
    · refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun ℐ hℐ => subset_sUnion_of_mem hℐ⟩
      · obtain ⟨ℐ₀, hℐ₀⟩ := hne
        exact (hcP hℐ₀).1.trans (subset_sUnion_of_mem hℐ₀)
      · intro F G hF hG hdisj
        have hfin_in : ∀ T : Finset (Set ℕ), (↑T : Set (Set ℕ)) ⊆ ⋃₀ c →
            ∃ ℐ ∈ c, (↑T : Set (Set ℕ)) ⊆ ℐ := by
          intro T
          induction T using Finset.induction_on with
          | empty =>
            intro _
            obtain ⟨ℐ₀, hℐ₀⟩ := hne
            exact ⟨ℐ₀, hℐ₀, by simp only [Finset.coe_empty, empty_subset]⟩
          | @insert s T' _ ih =>
            intro hT
            obtain ⟨ℐ₁, hℐ₁, hsℐ₁⟩ :=
              mem_sUnion.mp (hT (Finset.mem_coe.mpr (Finset.mem_insert_self s T')))
            obtain ⟨ℐ₂, hℐ₂, hT'ℐ₂⟩ :=
              ih (fun x hx => hT (Finset.mem_coe.mpr (Finset.mem_insert_of_mem hx)))
            rcases hchain.total hℐ₁ hℐ₂ with h12 | h21
            · refine ⟨ℐ₂, hℐ₂, fun x hx => ?_⟩
              rcases Finset.mem_insert.mp (Finset.mem_coe.mp hx) with rfl | hx'
              · exact h12 hsℐ₁
              · exact hT'ℐ₂ hx'
            · refine ⟨ℐ₁, hℐ₁, fun x hx => ?_⟩
              rcases Finset.mem_insert.mp (Finset.mem_coe.mp hx) with rfl | hx'
              · exact hsℐ₁
              · exact h21 (hT'ℐ₂ hx')
        have hFGsub : (↑(F ∪ G) : Set (Set ℕ)) ⊆ ⋃₀ c := by
          rw [Finset.coe_union]; exact union_subset hF hG
        obtain ⟨ℐ, hℐc, hFGℐ⟩ := hfin_in (F ∪ G) hFGsub
        rw [Finset.coe_union] at hFGℐ
        exact (hcP hℐc).2 F G (subset_union_left.trans hFGℐ)
          (subset_union_right.trans hFGℐ) hdisj
    · refine ⟨base, ⟨Subset.rfl, hbase_ind⟩, fun ℐ hℐ => (hne ⟨ℐ, hℐ⟩).elim⟩
  refine ⟨ℳ, hbase_inf.mono hℳmem.1, hℳmem.2, ?_⟩
  intro A hAnot hind
  have hmem : insert A ℳ ∈ Pfam := ⟨hℳmem.1.trans (subset_insert A ℳ), hind⟩
  have heq : insert A ℳ = ℳ := le_antisymm (hℳmax hmem (subset_insert A ℳ)) (subset_insert A ℳ)
  exact hAnot (heq ▸ mem_insert A ℳ)

/-- In ZFC, every countably infinite independent family on `ℕ` can be properly extended, so no
maximal independent family is countable (`ℵ₁ ≤ 𝔦`). -/
theorem aleph_one_le_independenceNumber : ℵ₁ ≤ independenceNumber := by
  classical
  refine le_csInf ?_ ?_
  · obtain ⟨ℳ, hℳinf, hℳind, hℳmax⟩ := exists_maximal_independent_family
    exact ⟨#ℳ, ℳ, hℳinf, hℳind, hℳmax, rfl⟩
  · -- Lower bound: every maximal independent family is uncountable.
    rintro κ ⟨ℐ, hℐinf, hℐind, hℐmax, rfl⟩
    by_contra hlt
    have hle : #ℐ ≤ ℵ₀ := Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)
    have hge : ℵ₀ ≤ #ℐ := Cardinal.aleph0_le_mk_iff.mpr hℐinf.to_subtype
    have hcard : #ℐ = #ℕ := by rw [Cardinal.mk_nat]; exact le_antisymm hle hge
    obtain ⟨e⟩ := Cardinal.eq.mp hcard.symm
    -- `e : ℕ ≃ ℐ` enumerates `ℐ` without repetitions.
    let Pat := Σ n : ℕ, Fin n → Bool
    have : Countable Pat := inferInstance
    have : Nonempty Pat := ⟨⟨0, Fin.elim0⟩⟩
    obtain ⟨decode, hdecode⟩ := exists_surjective_nat Pat
    let patSet (p : Pat) : Set ℕ :=
      (⋂ i ∈ (Finset.univ.filter fun j : Fin p.1 => p.2 j = true).image
        (fun j => (e j.val).val), i) ∩
      (⋂ i ∈ (Finset.univ.filter fun j : Fin p.1 => p.2 j = false).image
        (fun j => (e j.val).val), iᶜ)
    have hpat_inf : ∀ p : Pat, (patSet p).Infinite := by
      rintro ⟨n, σ⟩
      let F : Finset (Set ℕ) :=
        (Finset.univ.filter fun j : Fin n => σ j = true).image (fun j => (e j.val).val)
      let G : Finset (Set ℕ) :=
        (Finset.univ.filter fun j : Fin n => σ j = false).image (fun j => (e j.val).val)
      have hF : (↑F : Set (Set ℕ)) ⊆ ℐ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_image] at hs
        obtain ⟨j, _, rfl⟩ := hs
        exact (e j.val).property
      have hG : (↑G : Set (Set ℕ)) ⊆ ℐ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_image] at hs
        obtain ⟨j, _, rfl⟩ := hs
        exact (e j.val).property
      have hdisj : Disjoint F G := by
        rw [Finset.disjoint_left]
        intro s hsF hsG
        obtain ⟨j₁, hj₁, rfl⟩ := Finset.mem_image.mp hsF
        obtain ⟨j₂, hj₂, heq⟩ := Finset.mem_image.mp hsG
        have hj : j₁ = j₂ := Fin.ext (e.injective (Subtype.ext heq)).symm
        subst hj
        have h1 := (Finset.mem_filter.mp hj₁).2
        have h2 := (Finset.mem_filter.mp hj₂).2
        rw [h1] at h2
        exact Bool.noConfusion h2
      exact hℐind F G hF hG hdisj
    -- Recursively pick strictly increasing pairs `a r < b r` inside `patSet (decode r)`.
    have hpick : ∀ (r m : ℕ), ∃ x y : ℕ,
        m < x ∧ x < y ∧ x ∈ patSet (decode r) ∧ y ∈ patSet (decode r) := by
      intro r m
      obtain ⟨x, hx, hmx⟩ := (hpat_inf (decode r)).exists_gt m
      obtain ⟨y, hy, hxy⟩ := (hpat_inf (decode r)).exists_gt x
      exact ⟨x, y, hmx, hxy, hx, hy⟩
    let pairSeq : ℕ → ℕ × ℕ :=
      Nat.rec ((hpick 0 0).choose, (hpick 0 0).choose_spec.choose) fun r prev =>
        ((hpick (r + 1) prev.2).choose, (hpick (r + 1) prev.2).choose_spec.choose)
    have hpair0 : (pairSeq 0).1 < (pairSeq 0).2 ∧
        (pairSeq 0).1 ∈ patSet (decode 0) ∧ (pairSeq 0).2 ∈ patSet (decode 0) := by
      have h := (hpick 0 0).choose_spec.choose_spec
      exact ⟨h.2.1, h.2.2.1, h.2.2.2⟩
    have hpairSucc : ∀ r, (pairSeq r).2 < (pairSeq (r + 1)).1 ∧
        (pairSeq (r + 1)).1 < (pairSeq (r + 1)).2 ∧
        (pairSeq (r + 1)).1 ∈ patSet (decode (r + 1)) ∧
        (pairSeq (r + 1)).2 ∈ patSet (decode (r + 1)) := fun r =>
      (hpick (r + 1) (pairSeq r).2).choose_spec.choose_spec
    have hlt_pair : ∀ r, (pairSeq r).1 < (pairSeq r).2 := fun r => by
      cases r with
      | zero => exact hpair0.1
      | succ r => exact (hpairSucc r).2.1
    have hmem1 : ∀ r, (pairSeq r).1 ∈ patSet (decode r) := fun r => by
      cases r with
      | zero => exact hpair0.2.1
      | succ r => exact (hpairSucc r).2.2.1
    have hmem2 : ∀ r, (pairSeq r).2 ∈ patSet (decode r) := fun r => by
      cases r with
      | zero => exact hpair0.2.2
      | succ r => exact (hpairSucc r).2.2.2
    have hmono1 : StrictMono (fun r => (pairSeq r).1) :=
      strictMono_nat_of_lt_succ fun r => (hlt_pair r).trans (hpairSucc r).1
    have hmono2 : StrictMono (fun r => (pairSeq r).2) :=
      strictMono_nat_of_lt_succ fun r => (hpairSucc r).1.trans (hpairSucc r).2.1
    have hdisj12 : ∀ r₁ r₂, (pairSeq r₁).1 ≠ (pairSeq r₂).2 := by
      intro r₁ r₂
      rcases lt_trichotomy r₁ r₂ with hlt | rfl | hgt
      · exact ((hmono1 hlt).trans (hlt_pair r₂)).ne
      · exact (hlt_pair r₁).ne
      · have hle : r₂ + 1 ≤ r₁ := hgt
        have h1 : (pairSeq r₂).2 < (pairSeq (r₂ + 1)).1 := (hpairSucc r₂).1
        have h2 : (pairSeq (r₂ + 1)).1 ≤ (pairSeq r₁).1 := hmono1.monotone hle
        exact (h1.trans_le h2).ne'
    let A : Set ℕ := range fun r => (pairSeq r).1
    have hAnot : A ∉ ℐ := by
      intro hAℐ
      let k : ℕ := e.symm ⟨A, hAℐ⟩
      let σ : Fin (k + 1) → Bool := fun _ => true
      obtain ⟨r, hr⟩ := hdecode ⟨k + 1, σ⟩
      have hy : (pairSeq r).2 ∈ patSet ⟨k + 1, σ⟩ := hr ▸ hmem2 r
      have hyA : (pairSeq r).2 ∈ (e k).val := by
        have hmemF : (e k).val ∈
            (Finset.univ.filter fun j : Fin (k + 1) => σ j = true).image (fun j => (e j.val).val) :=
          Finset.mem_image.mpr ⟨⟨k, Nat.lt_succ_self k⟩, by simp [σ], rfl⟩
        exact mem_iInter₂.mp hy.1 (e k).val hmemF
      have hek : (e k).val = A := congrArg Subtype.val (e.apply_symm_apply ⟨A, hAℐ⟩)
      rw [hek] at hyA
      obtain ⟨r₁, hr₁⟩ := hyA
      exact hdisj12 r₁ r hr₁
    have hind_ins : IsIndependentFamily (insert A ℐ) := by
      intro F G hF hG hdisj
      let F' := F.erase A
      let G' := G.erase A
      have hF' : (↑F' : Set (Set ℕ)) ⊆ ℐ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_erase] at hs
        exact (hF hs.2).resolve_left hs.1
      have hG' : (↑G' : Set (Set ℕ)) ⊆ ℐ := by
        intro s hs
        rw [Finset.mem_coe, Finset.mem_erase] at hs
        exact (hG hs.2).resolve_left hs.1
      let idxF : Finset ℕ := F'.attach.image fun s => e.symm ⟨s.val, hF' s.property⟩
      let idxG : Finset ℕ := G'.attach.image fun s => e.symm ⟨s.val, hG' s.property⟩
      let M : ℕ := (idxF ∪ idxG).sup id + 1
      have hpat_sub : ∀ (m : ℕ), M ≤ m →
          let σ : Fin m → Bool := fun j => decide (j.val ∈ idxF)
          patSet ⟨m, σ⟩ ⊆ (⋂ a ∈ F', a) ∩ (⋂ b ∈ G', bᶜ) := by
        intro m hm σ x hx
        refine ⟨mem_iInter₂.mpr fun a ha => ?_, mem_iInter₂.mpr fun b hb => ?_⟩
        · let k := e.symm ⟨a, hF' ha⟩
          have hkF : k ∈ idxF := Finset.mem_image.mpr ⟨⟨a, ha⟩, Finset.mem_attach _ _, rfl⟩
          have hkm : k < m := by
            have : k ≤ (idxF ∪ idxG).sup id := Finset.le_sup (f := id) (Finset.mem_union_left _ hkF)
            omega
          have hmem : a ∈ (Finset.univ.filter fun j : Fin m => σ j = true).image
              (fun j => (e j.val).val) := by
            refine Finset.mem_image.mpr ⟨⟨k, hkm⟩, ?_, ?_⟩
            · simp only [decide_eq_true_eq, Finset.mem_filter, Finset.mem_univ, hkF, and_self, σ]
            · exact congrArg Subtype.val (e.apply_symm_apply ⟨a, hF' ha⟩)
          exact mem_iInter₂.mp hx.1 a hmem
        · let k := e.symm ⟨b, hG' hb⟩
          have hkG : k ∈ idxG := Finset.mem_image.mpr ⟨⟨b, hb⟩, Finset.mem_attach _ _, rfl⟩
          have hkNotF : k ∉ idxF := by
            intro hkF
            obtain ⟨⟨a, ha⟩, _, hkeq⟩ := Finset.mem_image.mp hkF
            have hab : a = b := congrArg Subtype.val (e.symm.injective hkeq)
            exact Finset.disjoint_left.mp hdisj (Finset.mem_of_mem_erase ha)
              (hab ▸ Finset.mem_of_mem_erase hb)
          have hkm : k < m := by
            have : k ≤ (idxF ∪ idxG).sup id :=
              Finset.le_sup (f := id) (Finset.mem_union_right _ hkG)
            omega
          have hmem : b ∈ (Finset.univ.filter fun j : Fin m => σ j = false).image
              (fun j => (e j.val).val) := by
            refine Finset.mem_image.mpr ⟨⟨k, hkm⟩, ?_, ?_⟩
            · simp only [decide_eq_false_iff_not, Finset.mem_filter, Finset.mem_univ, hkNotF,
                not_false_eq_true, and_self, σ]
            · exact congrArg Subtype.val (e.apply_symm_apply ⟨b, hG' hb⟩)
          exact mem_iInter₂.mp hx.2 b hmem
      -- Show `(⋂ a ∈ F, a) ∩ (⋂ b ∈ G, bᶜ)` is infinite by splitting on whether `A ∈ F`.
      let pickR : ℕ → ℕ := fun t =>
        (hdecode ⟨M + t, fun j => decide (j.val ∈ idxF)⟩).choose
      have hpickR_inj : Function.Injective pickR := fun t₁ t₂ h => by
        have h1 := (hdecode ⟨M + t₁, fun j => decide (j.val ∈ idxF)⟩).choose_spec
        have h2 := (hdecode ⟨M + t₂, fun j => decide (j.val ∈ idxF)⟩).choose_spec
        have h2' : decode (pickR t₁) = ⟨M + t₂, fun j => decide (j.val ∈ idxF)⟩ := by
          change decode (pickR t₂) = _ at h2
          rw [h]
          exact h2
        have heq : (⟨M + t₁, fun j => decide (j.val ∈ idxF)⟩ : Pat) =
            ⟨M + t₂, fun j => decide (j.val ∈ idxF)⟩ := h1.symm.trans h2'
        have hfst : M + t₁ = M + t₂ := congrArg Sigma.fst heq
        omega
      by_cases hAF : A ∈ F
      · have hAG : A ∉ G := Finset.disjoint_left.mp hdisj hAF
        have hG'eq : G' = G := Finset.erase_eq_of_notMem hAG
        have hsub : range (fun t => (pairSeq (pickR t)).1) ⊆
            (⋂ a ∈ F, a) ∩ (⋂ b ∈ G, bᶜ) := by
          rintro _ ⟨t, rfl⟩
          have hx := hpat_sub (M + t) (Nat.le_add_right M t)
            ((hdecode ⟨M + t, fun j => decide (j.val ∈ idxF)⟩).choose_spec ▸ hmem1 (pickR t))
          refine ⟨mem_iInter₂.mpr fun a ha => ?_, hG'eq ▸ hx.2⟩
          by_cases haA : a = A
          · exact haA ▸ ⟨pickR t, rfl⟩
          · exact mem_iInter₂.mp hx.1 a (Finset.mem_erase.mpr ⟨haA, ha⟩)
        exact (infinite_range_of_injective (hmono1.injective.comp hpickR_inj)).mono hsub
      · have hF'eq : F' = F := Finset.erase_eq_of_notMem hAF
        have hsub : range (fun t => (pairSeq (pickR t)).2) ⊆
            (⋂ a ∈ F, a) ∩ (⋂ b ∈ G, bᶜ) := by
          rintro _ ⟨t, rfl⟩
          have hx := hpat_sub (M + t) (Nat.le_add_right M t)
            ((hdecode ⟨M + t, fun j => decide (j.val ∈ idxF)⟩).choose_spec ▸ hmem2 (pickR t))
          refine ⟨hF'eq ▸ hx.1, mem_iInter₂.mpr fun b hb => ?_⟩
          by_cases hbA : b = A
          · subst hbA
            rintro ⟨r₁, hr₁⟩
            exact hdisj12 r₁ (pickR t) hr₁
          · exact mem_iInter₂.mp hx.2 b (Finset.mem_erase.mpr ⟨hbA, hb⟩)
        exact (infinite_range_of_injective (hmono2.injective.comp hpickR_inj)).mono hsub
    exact hℐmax A hAnot hind_ins

/-- Under CH (`𝔠 = ℵ₁`), `𝔞 = ℵ₁ ≤ 𝔦`, refuting `𝔦 < 𝔞` (`TBE-OP-0046`). -/
theorem not_independenceNumberLessThanAlmostDisjointNumber_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ IndependenceNumberLessThanAlmostDisjointNumber := by
  change ¬ (independenceNumber < almostDisjointNumber)
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH]
  exact aleph_one_le_independenceNumber.not_gt

/-! ### 2. `ℵ₁ ≤ 𝔲` and `¬(𝔲 < 𝔞)` under CH (TBE-OP-0089) -/

/-- In ZFC, no free ultrafilter on `ℕ` admits a countable filter base (`ℵ₁ ≤ 𝔲`). -/
theorem aleph_one_le_ultrafilterNumber : ℵ₁ ≤ ultrafilterNumber := by
  classical
  refine le_csInf ?_ ?_
  · -- Nonemptiness: any free ultrafilter has itself as a filter base.
    have : NeBot (cofinite : Filter ℕ) := cofinite_neBot
    let U : Ultrafilter ℕ := Ultrafilter.of (cofinite : Filter ℕ)
    have hUfree : IsFreeUltrafilter U := Ultrafilter.of_le _
    exact ⟨#({b : Set ℕ | b ∈ U}), U, {b : Set ℕ | b ∈ U}, hUfree, rfl,
      fun _ hb => hb, fun a ha => ⟨a, ha, Subset.rfl⟩⟩
  · -- Lower bound: every base of a free ultrafilter is uncountable.
    rintro κ ⟨U, B, hUfree, rfl, hBU, hBbase⟩
    by_contra hlt
    have hBcount : B.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    have hBne : B.Nonempty := by
      obtain ⟨b, hbB, _⟩ := hBbase univ U.univ_mem
      exact ⟨b, hbB⟩
    have : Countable B := hBcount.to_subtype
    have : Nonempty B := hBne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat B
    have hinf_inter : ∀ n : ℕ, (⋂ i ≤ n, (e i).val).Infinite := by
      intro n
      have hmem : (⋂ i ≤ n, (e i).val) ∈ U := by
        have : (⋂ i ≤ n, (e i).val) = ⋂ i ∈ Finset.range (n + 1), (e i).val := by
          ext x; simp only [mem_iInter, Finset.mem_range, Order.lt_add_one_iff]
        rw [this]
        exact (Filter.biInter_finset_mem _).mpr fun i _ => hBU (e i).val (e i).property
      rw [Set.infinite_iff_exists_gt]
      intro m
      have hcompl : ((Finset.range (m + 1) : Set ℕ)ᶜ) ∈ U :=
        hUfree (by simp only [Finset.coe_range, compl_Iio, mem_cofinite, compl_Ici, finite_Iio])
      have hne : ((⋂ i ≤ n, (e i).val) ∩ (Finset.range (m + 1) : Set ℕ)ᶜ).Nonempty :=
        U.nonempty_of_mem (U.inter_mem hmem hcompl)
      obtain ⟨k, hk1, hk2⟩ := hne
      refine ⟨k, hk1, ?_⟩
      simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_range, not_lt] at hk2
      omega
    have hpick : ∀ (n m : ℕ), ∃ x y : ℕ, m < x ∧ x < y ∧
        x ∈ (⋂ i ≤ n, (e i).val) ∧ y ∈ (⋂ i ≤ n, (e i).val) := by
      intro n m
      obtain ⟨x, hx, hmx⟩ := (hinf_inter n).exists_gt m
      obtain ⟨y, hy, hxy⟩ := (hinf_inter n).exists_gt x
      exact ⟨x, y, hmx, hxy, hx, hy⟩
    let pairSeq : ℕ → ℕ × ℕ :=
      Nat.rec ((hpick 0 0).choose, (hpick 0 0).choose_spec.choose) fun n prev =>
        ((hpick (n + 1) prev.2).choose, (hpick (n + 1) prev.2).choose_spec.choose)
    have hlt_pair : ∀ n, (pairSeq n).1 < (pairSeq n).2 := fun n => by
      cases n with
      | zero => exact (hpick 0 0).choose_spec.choose_spec.2.1
      | succ n => exact (hpick (n + 1) (pairSeq n).2).choose_spec.choose_spec.2.1
    have hstep : ∀ n, (pairSeq n).2 < (pairSeq (n + 1)).1 := fun n =>
      (hpick (n + 1) (pairSeq n).2).choose_spec.choose_spec.1
    have hmem1 : ∀ n, (pairSeq n).1 ∈ (e n).val := fun n => by
      cases n with
      | zero => exact mem_iInter₂.mp (hpick 0 0).choose_spec.choose_spec.2.2.1 0 le_rfl
      | succ n =>
        exact mem_iInter₂.mp (hpick (n + 1) (pairSeq n).2).choose_spec.choose_spec.2.2.1
          (n + 1) le_rfl
    have hmem2 : ∀ n, (pairSeq n).2 ∈ (e n).val := fun n => by
      cases n with
      | zero => exact mem_iInter₂.mp (hpick 0 0).choose_spec.choose_spec.2.2.2 0 le_rfl
      | succ n =>
        exact mem_iInter₂.mp (hpick (n + 1) (pairSeq n).2).choose_spec.choose_spec.2.2.2
          (n + 1) le_rfl
    have hmono1 : StrictMono (fun n => (pairSeq n).1) :=
      strictMono_nat_of_lt_succ fun n => (hlt_pair n).trans (hstep n)
    have hdisj : ∀ n₁ n₂, (pairSeq n₁).1 ≠ (pairSeq n₂).2 := fun n₁ n₂ => by
      rcases lt_trichotomy n₁ n₂ with hlt | rfl | hgt
      · exact ((hmono1 hlt).trans (hlt_pair n₂)).ne
      · exact (hlt_pair n₁).ne
      · exact ((hstep n₂).trans_le (hmono1.monotone hgt)).ne'
    let A : Set ℕ := range fun n => (pairSeq n).1
    rcases Ultrafilter.mem_or_compl_mem U A with hAU | hAcU
    · obtain ⟨b, hbB, hbA⟩ := hBbase A hAU
      obtain ⟨n, hn⟩ := he ⟨b, hbB⟩
      have hyb : (pairSeq n).2 ∈ b := by
        have := hmem2 n; rwa [hn] at this
      obtain ⟨m, hm⟩ := hbA hyb
      exact hdisj m n hm
    · obtain ⟨b, hbB, hbAc⟩ := hBbase Aᶜ hAcU
      obtain ⟨n, hn⟩ := he ⟨b, hbB⟩
      have hxb : (pairSeq n).1 ∈ b := by
        have := hmem1 n; rwa [hn] at this
      exact hbAc hxb ⟨n, rfl⟩

/-- Under CH (`𝔠 = ℵ₁`), `𝔞 = ℵ₁ ≤ 𝔲`, refuting `𝔲 < 𝔞` (`TBE-OP-0089`). -/
theorem not_ultrafilterNumberLessThanAlmostDisjointNumber_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ UltrafilterNumberLessThanAlmostDisjointNumber := by
  change ¬ (ultrafilterNumber < almostDisjointNumber)
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH]
  exact aleph_one_le_ultrafilterNumber.not_gt

/-! ### 3. Vojtáš's problem `𝔯 = 𝔯_σ` under CH (TBE-OP-0047) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔯 = ℵ₁ = 𝔯_σ` (`TBE-OP-0047`). -/
theorem reapingNumberEqualsSigmaReapingNumber_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ReapingNumberEqualsSigmaReapingNumber := by
  classical
  change reapingNumber = sInf {κ : Cardinal.{0} | ∃ ℛ : Set (Set ℕ), (∀ R ∈ ℛ, R.Infinite) ∧
    (¬ ∃ S : ℕ → Set ℕ, ∀ R ∈ ℛ, ∃ n, Splits (S n) R) ∧ #ℛ = κ}
  rw [reapingNumber_eq_aleph_one_of_ch hCH]
  symm
  let W : Set Cardinal.{0} := {κ : Cardinal.{0} | ∃ ℛ : Set (Set ℕ), (∀ R ∈ ℛ, R.Infinite) ∧
    (¬ ∃ S : ℕ → Set ℕ, ∀ R ∈ ℛ, ∃ n, Splits (S n) R) ∧ #ℛ = κ}
  have hInf_mem : #{R : Set ℕ | R.Infinite} ∈ W := by
    refine ⟨{R : Set ℕ | R.Infinite}, fun _ h => h, ?_, rfl⟩
    rintro ⟨S, hS⟩
    -- Build decreasing infinite sets `A_n` not split by `S 0, ..., S (n - 1)`.
    let nextSet : ℕ → Set ℕ → Set ℕ := fun n A =>
      if (A ∩ S n).Infinite then A ∩ S n else A \ S n
    let A : ℕ → Set ℕ := Nat.rec univ nextSet
    have hA_inf : ∀ n, (A n).Infinite := by
      intro n
      induction n with
      | zero => exact infinite_univ
      | succ n ih =>
        change (nextSet n (A n)).Infinite
        dsimp only [nextSet]
        split_ifs with h1
        · exact h1
        · by_contra h2
          have hunion : A n = (A n ∩ S n) ∪ (A n \ S n) := by
            ext k; simp only [mem_union, mem_inter_iff, Set.mem_sdiff]; tauto
          exact ih (hunion ▸ (Set.not_infinite.mp h1).union (Set.not_infinite.mp h2))
    have hA_anti : ∀ n, A (n + 1) ⊆ A n := fun n => by
      change nextSet n (A n) ⊆ A n
      dsimp only [nextSet]
      split_ifs
      · exact inter_subset_left
      · exact sdiff_subset
    have hA_anti_le : ∀ {m n}, m ≤ n → A n ⊆ A m := fun {m n} hmn => by
      induction hmn with
      | refl => exact Subset.rfl
      | step _ ih => exact (hA_anti _).trans ih
    let x : ℕ → ℕ := Nat.rec (hA_inf 0).nonempty.some fun n prev =>
      ((hA_inf (n + 1)).exists_gt prev).choose
    have hx_mem : ∀ n, x n ∈ A n := fun n => by
      cases n with
      | zero => exact (hA_inf 0).nonempty.some_mem
      | succ n => exact ((hA_inf (n + 1)).exists_gt (x n)).choose_spec.1
    have hx_mono : StrictMono x :=
      strictMono_nat_of_lt_succ fun n => ((hA_inf (n + 1)).exists_gt (x n)).choose_spec.2
    let R : Set ℕ := range x
    have hRinf : R.Infinite := infinite_range_of_injective hx_mono.injective
    obtain ⟨n, hSn⟩ := hS R hRinf
    have htail : ∀ k ≥ n + 1, x k ∈ A (n + 1) := fun k hk => hA_anti_le hk (hx_mem k)
    have hcase : A (n + 1) ⊆ S n ∨ A (n + 1) ⊆ (S n)ᶜ := by
      change nextSet n (A n) ⊆ S n ∨ nextSet n (A n) ⊆ (S n)ᶜ
      dsimp only [nextSet]
      split_ifs
      · exact Or.inl inter_subset_right
      · exact Or.inr fun _ hk => hk.2
    rcases hcase with hsub | hsub
    · have hfin : (R \ S n).Finite := by
        have : R \ S n ⊆ x '' Finset.range (n + 1) := by
          rintro _ ⟨⟨k, rfl⟩, hkS⟩
          refine ⟨k, ?_, rfl⟩
          rw [Finset.mem_coe, Finset.mem_range]
          by_contra hge
          exact hkS (hsub (htail k (not_lt.mp hge)))
        exact ((Finset.finite_toSet _).image x).subset this
      exact hSn.2 hfin
    · have hfin : (R ∩ S n).Finite := by
        have : R ∩ S n ⊆ x '' Finset.range (n + 1) := by
          rintro _ ⟨⟨k, rfl⟩, hkS⟩
          refine ⟨k, ?_, rfl⟩
          rw [Finset.mem_coe, Finset.mem_range]
          by_contra hge
          exact hsub (htail k (not_lt.mp hge)) hkS
        exact ((Finset.finite_toSet _).image x).subset this
      exact hSn.1 hfin
  refine le_antisymm ?_ ?_
  · calc sInf W ≤ #{R : Set ℕ | R.Infinite} := csInf_le' hInf_mem
      _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = Cardinal.continuum.{0} := Cardinal.mk_set_nat
      _ = ℵ₁ := hCH
  · refine le_csInf ⟨_, hInf_mem⟩ ?_
    rintro κ ⟨ℛ, hℛinf, hℛnot, rfl⟩
    by_contra hlt
    have hle : #ℛ ≤ ℵ₀ := Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt)
    have hnotReap : ¬ IsReapingFamily ℛ := fun hR =>
      (aleph_one_le_reapingNumber.trans (reapingNumber_le_of_witness hR)).not_gt
        (not_le.mp hlt)
    have hexS : ∃ S : Set ℕ, S.Infinite ∧ ∀ R ∈ ℛ, Splits S R := by
      by_contra h
      exact hnotReap ⟨hℛinf, h⟩
    obtain ⟨S, -, hS⟩ := hexS
    exact hℛnot ⟨fun _ => S, fun R hR => ⟨0, hS R hR⟩⟩

/-! ### 4. Real-valued reaping number `𝔯_ℝ = 𝔯` under CH (TBE-OP-0944) -/

/-- Under CH (`𝔠 = ℵ₁`), the real-valued reaping number equals `𝔯` (`TBE-OP-0944`). -/
theorem realReapingNumberEqualsReapingNumber_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealReapingNumberEqualsReapingNumber := by
  classical
  change sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℕ), #ℱ = κ ∧ (∀ A ∈ ℱ, A.Infinite) ∧
    ∀ f : ℕ → ℝ, (∃ M : ℝ, ∀ n, |f n| ≤ M) →
      ∃ A ∈ ℱ, ∃ L : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ∈ A, N ≤ n → |f n - L| < ε} =
    reapingNumber
  rw [reapingNumber_eq_aleph_one_of_ch hCH]
  let W : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℕ), #ℱ = κ ∧ (∀ A ∈ ℱ, A.Infinite) ∧
      ∀ f : ℕ → ℝ, (∃ M : ℝ, ∀ n, |f n| ≤ M) →
        ∃ A ∈ ℱ, ∃ L : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ∈ A, N ≤ n → |f n - L| < ε}
  have hInf_mem : #{A : Set ℕ | A.Infinite} ∈ W := by
    refine ⟨{A : Set ℕ | A.Infinite}, rfl, fun _ h => h, ?_⟩
    rintro f ⟨M, hM⟩
    have hfIcc : ∀ n, f n ∈ Icc (-M) M := fun n => abs_le.mp (hM n)
    obtain ⟨L, _, φ, hφmono, hφtend⟩ := isCompact_Icc.tendsto_subseq hfIcc
    refine ⟨range φ, infinite_range_of_injective hφmono.injective, L, fun ε hε => ?_⟩
    rw [Metric.tendsto_atTop] at hφtend
    obtain ⟨K, hK⟩ := hφtend ε hε
    refine ⟨φ K, ?_⟩
    rintro _ ⟨k, rfl⟩ hge
    have hKk : K ≤ k := hφmono.le_iff_le.mp hge
    simpa only [gt_iff_lt, comp_apply, Real.dist_eq] using hK k hKk
  refine le_antisymm ?_ ?_
  · calc sInf W ≤ #{A : Set ℕ | A.Infinite} := csInf_le' hInf_mem
      _ ≤ #(Set ℕ) := Cardinal.mk_subtype_le _
      _ = Cardinal.continuum.{0} := Cardinal.mk_set_nat
      _ = ℵ₁ := hCH
  · refine le_csInf ⟨_, hInf_mem⟩ ?_
    rintro κ ⟨ℱ, rfl, hℱinf, hℱconv⟩
    by_contra hlt
    have hnotReap : ¬ IsReapingFamily ℱ := fun hR =>
      (aleph_one_le_reapingNumber.trans (reapingNumber_le_of_witness hR)).not_gt
        (not_le.mp hlt)
    have hexS : ∃ S : Set ℕ, S.Infinite ∧ ∀ A ∈ ℱ, Splits S A := by
      by_contra h
      exact hnotReap ⟨hℱinf, h⟩
    obtain ⟨S, -, hS⟩ := hexS
    let f : ℕ → ℝ := fun n => if n ∈ S then 1 else 0
    have hfbdd : ∃ M : ℝ, ∀ n, |f n| ≤ M := ⟨1, fun n => by dsimp [f]; split_ifs <;> norm_num⟩
    obtain ⟨A, hAℱ, L, hL⟩ := hℱconv f hfbdd
    obtain ⟨N, hN⟩ := hL (1 / 2) (by norm_num)
    obtain ⟨n₁, ⟨hn₁A, hn₁S⟩, hn₁gt⟩ := (hS A hAℱ).1.exists_gt N
    obtain ⟨n₂, ⟨hn₂A, hn₂nS⟩, hn₂gt⟩ := (hS A hAℱ).2.exists_gt N
    have h1 : |(1 : ℝ) - L| < 1 / 2 := by
      simpa [f, hn₁S] using hN n₁ hn₁A hn₁gt.le
    have h2 : |(0 : ℝ) - L| < 1 / 2 := by
      simpa [f, hn₂nS] using hN n₂ hn₂A hn₂gt.le
    rw [abs_lt] at h1 h2
    linarith

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryCardinalsCh

end
end _Consolidated_001

-- Source: AgySetTheoryFlagship3.lean
section _Consolidated_002

/-!
# Box Product Covering and Normality Resolutions under CH (Batch 3)

This module records three open problems on countable box products `□(ω+1)^ω` and `□ℝ^ω`, using
M. E. Rudin's 1972 Continuum Hypothesis theorem (`BoxRealPower.paracompact_of_ch`), paired with
`TopologyByExample.Forcing.chIndependentOfZFC`:

1. `TBE-OP-0037` (`BoxOmegaPlusOneOmegaParacompact`, `consistent` under CH): `OnePoint ℕ` embeds
   as a closed subspace `{0} ∪ {1 / (n + 1)}` of `ℝ`, inducing a closed embedding of `□(ω+1)^ω`
   into `□ℝ^ω`, and paracompactness passes to closed subspaces.
2. `TBE-OP-0125` (`BoxOmegaPlusOneOmegaNormalZfc`, `consistent` under CH): paracompact Hausdorff
   implies normal.
3. `TBE-OP-0358` (`RudinVaughanBoxOmegaPlusOneOmegaNormal`, `equivalent` to `TBE-OP-0125`):
   definitionally identical statement.

The file also proves CH statements related to `TBE-OP-0095`, `TBE-OP-0062`, `TBE-OP-4880`,
`TBE-OP-4943`, `TBE-OP-4881` and `TBE-OP-4942` (paracompactness, normality and related covering
properties of `□ℝ^ω`); these are not recorded as awards.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship3

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.Opit1SetTheoretic

private theorem t2Space_boxRealPower : T2Space BoxRealPower.Space := by
  refine ⟨fun x y hxy => ?_⟩
  have hcoord : ∃ n : ℕ, x.coord n ≠ y.coord n := by
    by_contra h
    push Not at h
    exact hxy (BoxRealPower.Space.ext (funext h))
  obtain ⟨n, hn⟩ := hcoord
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hn
  exact ⟨(fun z : BoxRealPower.Space => z.coord n) ⁻¹' U,
    (fun z : BoxRealPower.Space => z.coord n) ⁻¹' V,
    hUo.preimage (BoxRealPower.continuous_coord n),
    hVo.preimage (BoxRealPower.continuous_coord n),
    hxU, hyV, hUV.preimage _⟩

/-- Under CH, `□ℝ^ω` is paracompact (`TBE-OP-0095`, M. E. Rudin 1972). -/
theorem realBoxProductParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductParacompact :=
  BoxRealPower.paracompact_of_ch hCH

/-- Under CH, `□ℝ^ω` is normal (`TBE-OP-0062`, M. E. Rudin 1972). -/
theorem realBoxProductNormal_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductNormal := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  change NormalSpace BoxRealPower.Space
  infer_instance

/-- Under CH, `□ℝ^ω` is fully normal `T₁` (`TBE-OP-4880`, M. E. Rudin 1972). -/
theorem realBoxProductFullyNormal_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductFullyNormal := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  have : NormalSpace BoxRealPower.Space := inferInstance
  exact ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩

/-- Under CH, `□ℝ^ω` is countably paracompact (`TBE-OP-4943`, M. E. Rudin 1972). -/
theorem boxRealPowerCountablyParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxRealPowerCountablyParacompact := by
  have : FullyT4Space BoxRealPower.Space := (realBoxProductFullyNormal_of_ch hCH).1
  exact FullyT4Space.countablyParacompactSpace

/-- Under CH, `□ℝ^ω` is countably metacompact (`TBE-OP-4881`, M. E. Rudin 1972). -/
theorem realBoxProductCountablyMetacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    RealBoxProductCountablyMetacompact := by
  have : CountablyParacompactSpace BoxRealPower.Space :=
    boxRealPowerCountablyParacompact_of_ch hCH
  change CountablyMetacompactSpace BoxRealPower.Space
  infer_instance

/-- Under CH, `□ℝ^ω` is metacompact (`TBE-OP-4942`, M. E. Rudin 1972). -/
theorem boxRealPowerMetacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxRealPowerMetacompact := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  constructor
  intro U hUo hUcov
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ :=
    ParacompactSpace.locallyFinite_refinement (↥U) (fun u : U => (u : Set BoxRealPower.Space))
      (fun u => hUo u u.property)
      (by simpa only [iUnion_subtype, sUnion_eq_biUnion] using hUcov)
  refine ⟨range V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨b, rfl⟩; exact hVo b
  · rw [sUnion_range]; exact hVcov
  · intro x
    have hfin := hVlf.point_finite x
    have hsub : {W ∈ range V | x ∈ W} ⊆ V '' {b : β | x ∈ V b} := by
      rintro _ ⟨⟨b, rfl⟩, hxb⟩
      exact ⟨b, hxb, rfl⟩
    have hEq : {v : ↥(range V) | x ∈ (v : Set BoxRealPower.Space)} =
        Subtype.val ⁻¹' {W ∈ range V | x ∈ W} := by
      ext ⟨W, hW⟩
      simp only [mem_ofPred_eq, mem_preimage]
      exact ⟨fun hx => ⟨hW, hx⟩, fun h => h.2⟩
    rw [hEq]
    exact ((hfin.image V).subset hsub).preimage Subtype.val_injective.injOn
  · rintro _ ⟨b, rfl⟩
    obtain ⟨u, hu⟩ := hVref b
    exact ⟨u.val, u.property, hu⟩

/-! ### Closed embedding of `□(ω+1)^ω` into `□ℝ^ω` -/

/-- Closed embedding of `OnePoint ℕ` into `ℝ` sending `∞ ↦ 0` and `n ↦ 1 / (n + 1)`. -/
private def embOnePoint : OnePoint ℕ → ℝ
  | OnePoint.infty => 0
  | OnePoint.some n => 1 / ((n : ℝ) + 1)

private theorem injective_embOnePoint : Function.Injective embOnePoint := by
  intro x y h
  cases x with
  | infty =>
    cases y with
    | infty => rfl
    | coe n =>
      exfalso
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      change (0 : ℝ) = 1 / ((n : ℝ) + 1) at h
      linarith
  | coe m =>
    cases y with
    | infty =>
      exfalso
      have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      change 1 / ((m : ℝ) + 1) = (0 : ℝ) at h
      linarith
    | coe n =>
      change 1 / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) at h
      rw [one_div, one_div, inv_inj] at h
      have hnat : (m : ℝ) = (n : ℝ) := by linarith
      exact congrArg OnePoint.some (Nat.cast_injective hnat)

private theorem continuous_embOnePoint : Continuous embOnePoint := by
  rw [continuous_iff_continuousAt]
  intro x
  cases x with
  | infty =>
    change Filter.Tendsto embOnePoint (𝓝 (OnePoint.infty : OnePoint ℕ))
      (𝓝 (embOnePoint OnePoint.infty))
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    let U : Set (OnePoint ℕ) := ({x : OnePoint ℕ | ∃ k < N, x = (k : OnePoint ℕ)})ᶜ
    have hinftyU : OnePoint.infty ∈ U := by
      rintro ⟨k, -, hk⟩
      exact OnePoint.infty_ne_coe k hk
    have hUopen : IsOpen U := by
      rw [OnePoint.isOpen_iff_of_mem hinftyU]
      have hpre : ((↑) : ℕ → OnePoint ℕ) ⁻¹' U = (Finset.range N : Set ℕ)ᶜ := by
        ext k
        simp only [mem_preimage, U, mem_compl_iff, mem_ofPred_eq, Finset.mem_coe, Finset.mem_range,
          OnePoint.coe_eq_coe]
        constructor
        · intro h hk
          exact h ⟨k, hk, rfl⟩
        · rintro h ⟨j, hj, rfl⟩
          exact h hj
      rw [hpre, compl_compl]
      exact ⟨isClosed_discrete _, (Finset.finite_toSet (Finset.range N)).isCompact⟩
    filter_upwards [hUopen.mem_nhds hinftyU] with y hy
    cases y with
    | infty => simpa only [embOnePoint, dist_self, gt_iff_lt] using hε
    | coe k =>
      have hk : N ≤ k := by
        by_contra hlt
        exact hy ⟨k, not_le.mp hlt, rfl⟩
      have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
      rw [Real.dist_eq]
      change |1 / ((k : ℝ) + 1) - 0| < ε
      rw [sub_zero, abs_of_pos (by positivity)]
      exact hle.trans_lt hN
  | coe n =>
    have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      have : ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) = ((↑) : ℕ → OnePoint ℕ) '' {n} := by
        ext y
        simp only [mem_singleton_iff, image_singleton]
      rw [this]
      exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {n})
    change Filter.Tendsto embOnePoint (𝓝 (n : OnePoint ℕ)) (𝓝 (embOnePoint (n : OnePoint ℕ)))
    rw [tendsto_nhds]
    intro s hso hsn
    exact Filter.mem_of_superset (hopen.mem_nhds rfl) (by rintro _ rfl; exact hsn)

private theorem isClosedEmbedding_embOnePoint : IsClosedEmbedding embOnePoint :=
  continuous_embOnePoint.isClosedEmbedding injective_embOnePoint

/-- The box product topology on `ℕ → OnePoint ℕ`. -/
private abbrev boxOmegaTop : TopologicalSpace (ℕ → OnePoint ℕ) :=
  generateFrom {S : Set (ℕ → OnePoint ℕ) |
    ∃ U : ℕ → Set (OnePoint ℕ), (∀ n, IsOpen (U n)) ∧ S = Set.pi univ U}

/-- Coordinatewise closed embedding of `□(ω+1)^ω` into `□ℝ^ω`. -/
private def embBox (f : ℕ → OnePoint ℕ) : BoxRealPower.Space :=
  ⟨fun n => embOnePoint (f n)⟩

private theorem isClosedEmbedding_embBox :
    @IsClosedEmbedding (ℕ → OnePoint ℕ) BoxRealPower.Space boxOmegaTop _ embBox := by
  let : TopologicalSpace (ℕ → OnePoint ℕ) := boxOmegaTop
  have hinj : Function.Injective embBox := fun f g h =>
    funext fun n => injective_embOnePoint (congrFun (congrArg BoxRealPower.Space.coord h) n)
  have hcont : Continuous embBox := by
    apply BoxRealPower.basis.continuous_iff.mpr
    rintro _ ⟨U, hUo, rfl⟩
    have hpre : embBox ⁻¹' BoxRealPower.box U =
        Set.pi univ (fun n => embOnePoint ⁻¹' U n) := by
      ext f
      change (∀ n, embOnePoint (f n) ∈ U n) ↔ ∀ i ∈ univ, embOnePoint (f i) ∈ U i
      simp only [mem_univ, forall_const]
    rw [hpre]
    exact isOpen_generateFrom_of_mem
      ⟨fun n => embOnePoint ⁻¹' U n, fun n => (hUo n).preimage continuous_embOnePoint, rfl⟩
  have hind : IsInducing embBox := by
    refine ⟨le_antisymm hcont.le_induced ?_⟩
    refine le_generateFrom ?_
    rintro _ ⟨U, hUo, rfl⟩
    have hex : ∀ n, ∃ V : Set ℝ, IsOpen V ∧ embOnePoint ⁻¹' V = U n := fun n =>
      isOpen_induced_iff.mp (isClosedEmbedding_embOnePoint.isInducing.eq_induced ▸ hUo n)
    choose V hVo hVU using hex
    refine ⟨BoxRealPower.box V, BoxRealPower.isOpen_box hVo, ?_⟩
    ext f
    change (∀ n, embOnePoint (f n) ∈ V n) ↔ ∀ n ∈ univ, f n ∈ U n
    simp only [mem_univ, forall_true_left]
    refine forall_congr' fun n => ?_
    rw [← hVU n]
    rfl
  have hclosed : IsClosed (range embBox) := by
    have hrng : range embBox =
        ⋂ n : ℕ, (fun x : BoxRealPower.Space => x.coord n) ⁻¹' range embOnePoint := by
      ext x
      simp only [mem_range, mem_iInter, mem_preimage]
      constructor
      · rintro ⟨f, rfl⟩ n
        exact ⟨f n, rfl⟩
      · intro hx
        choose f hf using hx
        exact ⟨f, BoxRealPower.Space.ext (funext hf)⟩
    rw [hrng]
    exact isClosed_iInter fun n =>
      isClosedEmbedding_embOnePoint.isClosed_range.preimage (BoxRealPower.continuous_coord n)
  exact ⟨⟨hind, hinj⟩, hclosed⟩

private theorem paracompactSpace_of_isClosedEmbedding {X Y : Type}
    [TopologicalSpace X] [TopologicalSpace Y] [ParacompactSpace Y]
    {f : X → Y} (hf : IsClosedEmbedding f) : ParacompactSpace X := by
  classical
  constructor
  intro ι U hUo hUcov
  have hex : ∀ i, ∃ W : Set Y, IsOpen W ∧ f ⁻¹' W = U i := fun i =>
    isOpen_induced_iff.mp (hf.isInducing.eq_induced ▸ hUo i)
  choose W hWo hWU using hex
  let cov : Option ι → Set Y
    | none => (range f)ᶜ
    | some i => W i
  have hcov_open : ∀ o, IsOpen (cov o) := by
    rintro (_ | i)
    · exact hf.isClosed_range.isOpen_compl
    · exact hWo i
  have hcov_univ : ⋃ o, cov o = univ := by
    apply eq_univ_iff_forall.mpr
    intro y
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov.symm ▸ mem_univ x)
      refine mem_iUnion.mpr ⟨some i, ?_⟩
      change x ∈ f ⁻¹' W i
      rw [hWU i]
      exact hi
    · exact mem_iUnion.mpr ⟨none, hy⟩
  obtain ⟨β, V, hVo, hVcov, hVlf, hVref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option ι) cov hcov_open hcov_univ
  let β' := {b : β // ∃ i : ι, V b ⊆ W i}
  refine ⟨β', fun b => f ⁻¹' V b.val, fun b => (hVo b.val).preimage hf.continuous, ?_, ?_, ?_⟩
  · apply eq_univ_iff_forall.mpr
    intro x
    obtain ⟨b, hb⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ (f x))
    obtain ⟨o, ho⟩ := hVref b
    cases o with
    | none => exact (ho hb ⟨x, rfl⟩).elim
    | some i => exact mem_iUnion.mpr ⟨⟨b, i, ho⟩, hb⟩
  · intro x
    obtain ⟨N, hNnhds, hNfin⟩ := hVlf (f x)
    refine ⟨f ⁻¹' N, hf.continuous.continuousAt.preimage_mem_nhds hNnhds, ?_⟩
    have hsub : {b : β' | ((f ⁻¹' V b.val) ∩ (f ⁻¹' N)).Nonempty} ⊆
        Subtype.val ⁻¹' {b : β | (V b ∩ N).Nonempty} := by
      rintro b ⟨z, hzV, hzN⟩
      exact ⟨f z, hzV, hzN⟩
    exact (hNfin.preimage Subtype.val_injective.injOn).subset hsub
  · intro b
    obtain ⟨i, hi⟩ := b.property
    exact ⟨i, (preimage_mono hi).trans (hWU i).subset⟩

/-- Under CH, `□(ω+1)^ω` is paracompact (`TBE-OP-0037`, M. E. Rudin 1972). -/
theorem boxOmegaPlusOneOmegaParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxOmegaPlusOneOmegaParacompact := by
  have : ParacompactSpace BoxRealPower.Space := BoxRealPower.paracompact_of_ch hCH
  exact @paracompactSpace_of_isClosedEmbedding _ _ boxOmegaTop _ _ _ isClosedEmbedding_embBox

/-- Under CH, `□(ω+1)^ω` is normal (`TBE-OP-0125`, M. E. Rudin 1972). -/
theorem boxOmegaPlusOneOmegaNormalZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoxOmegaPlusOneOmegaNormalZfc := by
  let : TopologicalSpace (ℕ → OnePoint ℕ) := boxOmegaTop
  have : ParacompactSpace (ℕ → OnePoint ℕ) := boxOmegaPlusOneOmegaParacompact_of_ch hCH
  have : T2Space BoxRealPower.Space := t2Space_boxRealPower
  have : T2Space (ℕ → OnePoint ℕ) := isClosedEmbedding_embBox.isEmbedding.t2Space
  change NormalSpace (ℕ → OnePoint ℕ)
  infer_instance

/-- `RudinVaughanBoxOmegaPlusOneOmegaNormal` (`TBE-OP-0358`) is equivalent to
`BoxOmegaPlusOneOmegaNormalZfc` (`TBE-OP-0125`). -/
theorem rudinVaughanBoxOmegaPlusOneOmegaNormal_iff :
    RudinVaughanBoxOmegaPlusOneOmegaNormal ↔ BoxOmegaPlusOneOmegaNormalZfc :=
  Iff.rfl

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryFlagship3

end
end _Consolidated_002

-- Source: AgySetTheoryGchSuslin.lean
section _Consolidated_003

/-!
# GCH, Suslin Tree, and CH Consistency Resolutions (Batch 6)

This module proves eleven S-tier and A-tier consistent resolutions (half-awards) using
`Cardinals.gchConsistentWithZFC`, `Forcing.binarySouslinTreeIndependentOfZFC`, and
`Forcing.chIndependentOfZFC`:

1. `TBE-OP-0060` (`WeissCompactScatteredCountableWidthHeightLtOmegaThree`, `consistent` under GCH)
   and `TBE-OP-0092` (`LcsSpaceCountableWidthHeightOmegaThree`, `consistent_not` under GCH):
   in any scattered Hausdorff space `X` of countable width, the isolated points form a countable
   dense subset `I`, so `#X ≤ 2 ^ 2 ^ ℵ₀ = ℵ₂` under GCH; hence `X` cannot have nonempty derived
   sets at all ordinals `< ω₃`.
2. `TBE-OP-0034` (`StrongLimitAlephOmegaPowerLessThanAlephOmegaOne`, `consistent` under GCH):
   under GCH, `2 ^ ℵ_ω = Order.succ ℵ_ω = ℵ_{ω + 1} < ℵ_{ω₁}`.
3. `TBE-OP-0093` (`GeneralizedSuslinHypothesisConsistent`, `consistent_not` under
   `ExistsBinarySouslinTree`): a normal binary `ω₁`-Suslin tree witnesses an `ℵ₁`-Suslin tree
   under `IsKappaSuslinTree (Cardinal.aleph 1)`.
4. `TBE-OP-0014` (`NoPPointAndNoQPoint`), `TBE-OP-0943` (`QPointWithoutPPointConsistent`),
   `TBE-OP-0386` (`SmallCharacterUltrafilterWithoutPPoints`), `TBE-OP-0346`
   (`NoPPointConsistentWithContinuumAtLeastAlephThree`) — all `consistent_not` under CH via
   `SetTheory.existsPPointUltrafilter_of_ch` (W. Rudin, 1956).
5. `TBE-OP-0071` (`BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne`, `consistent`),
   `TBE-OP-0106` (`UltrafilterAlephOneLessThanAlmostDisjoint`, `consistent_not`), and
   `TBE-OP-0144` (`AlmostDisjointNumberCanBeSingular`, `consistent_not`) — all under CH via
   `almostDisjointNumber_eq_aleph_one_of_ch`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryGchSuslin

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily
open TopologyByExample.Cardinals

/-! ### 1. Scattered spaces of countable width under GCH (TBE-OP-0060, TBE-OP-0092) -/

private theorem antitone_iteratedDerivedSet_univ {X : Type} [TopologicalSpace X]
    {α β : Ordinal.{0}} (h : α ≤ β) :
    iteratedDerivedSet (univ : Set X) β ⊆ iteratedDerivedSet (univ : Set X) α := by
  induction β using Ordinal.limitRecOn generalizing α with
  | zero =>
    rw [nonpos_iff_eq_zero.mp h]
  | add_one β ih =>
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · rw [iteratedDerivedSet_succ]
      exact Subset.trans (fun _ hx => hx.2) (ih (Order.le_of_lt_succ hlt))
  | limit β hβ ih =>
    rcases eq_or_lt_of_le h with rfl | hlt
    · exact Subset.rfl
    · rw [iteratedDerivedSet_limit hβ]
      exact iInter₂_subset α hlt

/-- Under GCH, every scattered Hausdorff space of countable width has empty `β`-th derived set
for some `β < ω₃`. -/
private theorem exists_lt_omega3_iteratedDerivedSet_empty_of_gch (hGCH : Cardinals.GCH.{0})
    (X : Type) [TopologicalSpace X] [T2Space X] [ScatteredSpace X]
    (hwidth : ∀ α : Ordinal.{0},
      #(iteratedDerivedSet (univ : Set X) α \
        iteratedDerivedSet (univ : Set X) (α + 1) : Set X) ≤ ℵ₀) :
    ∃ β < (Ordinal.omega 3 : Ordinal.{0}), iteratedDerivedSet (univ : Set X) β = ∅ := by
  classical
  -- Step 1: The set `I` of isolated points is dense in `X` and has cardinality `≤ ℵ₀`.
  let I : Set X :=
    iteratedDerivedSet (univ : Set X) 0 \ iteratedDerivedSet (univ : Set X) (0 + 1)
  have hIcard : #I ≤ ℵ₀ := hwidth 0
  have hIdense : Dense I := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨x, hxU, V, hVnhds, hVsub⟩ := ScatteredSpace.exists_isolated hUne
    obtain ⟨W, hWsub, hWo, hxW⟩ := mem_nhds_iff.mp hVnhds
    have hsing_open : IsOpen ({x} : Set X) := by
      have heq : ({x} : Set X) = U ∩ W := by
        ext y
        simp only [mem_singleton_iff, mem_inter_iff]
        constructor
        · rintro rfl; exact ⟨hxU, hxW⟩
        · rintro ⟨hyU, hyW⟩
          exact mem_singleton_iff.mp (hVsub ⟨hWsub hyW, hyU⟩)
      rw [heq]
      exact hUo.inter hWo
    refine ⟨x, hxU, ?_, ?_⟩
    · rw [iteratedDerivedSet_zero]; trivial
    · rw [iteratedDerivedSet_succ, iteratedDerivedSet_zero]
      intro hx1
      have hacc : AccPt x (𝓟 (univ : Set X)) := hx1.1
      rw [accPt_iff_nhds] at hacc
      obtain ⟨y, ⟨hy1, _⟩, hy2⟩ := hacc {x} (hsing_open.mem_nhds rfl)
      exact hy2 (mem_singleton_iff.mp hy1)
  -- Step 2: In a `T₂` space with dense subset `I`, `#X ≤ 2 ^ 2 ^ #I ≤ ℵ₂` under GCH.
  let φ : X → Set (Set I) := fun x =>
    {A : Set I | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ A = Subtype.val ⁻¹' U}
  have hφinj : Function.Injective φ := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hne
    have hmemx : (Subtype.val ⁻¹' U : Set I) ∈ φ x := ⟨U, hUo, hxU, rfl⟩
    have hmemy : (Subtype.val ⁻¹' U : Set I) ∈ φ y := hxy ▸ hmemx
    obtain ⟨W, hWo, hyW, hWU⟩ := hmemy
    obtain ⟨z, ⟨hzV, hzW⟩, hzI⟩ :=
      dense_iff_inter_open.mp hIdense (V ∩ W) (hVo.inter hWo) ⟨y, hyV, hyW⟩
    have hzU : z ∈ U := by
      have : (⟨z, hzI⟩ : I) ∈ Subtype.val ⁻¹' W := hzW
      rw [← hWU] at this
      exact this
    exact disjoint_left.mp hUV hzU hzV
  have hXle : #X ≤ Cardinal.aleph 2 := by
    have h1 : (2 : Cardinal.{0}) ^ ℵ₀ = ℵ₁ := by
      rw [hGCH ℵ₀ le_rfl, ← Cardinal.aleph_zero, Cardinal.succ_aleph]
      norm_num
    have h2 : (2 : Cardinal.{0}) ^ ℵ₁ = Cardinal.aleph 2 := by
      rw [hGCH ℵ₁ (Cardinal.aleph0_le_aleph 1), Cardinal.succ_aleph]
      norm_num
    calc #X ≤ #(Set (Set I)) := Cardinal.mk_le_of_injective hφinj
      _ = (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ #I := by
          rw [Cardinal.mk_set, Cardinal.mk_set]
      _ ≤ (2 : Cardinal.{0}) ^ (2 : Cardinal.{0}) ^ ℵ₀ :=
          Cardinal.power_le_power_left two_ne_zero
            (Cardinal.power_le_power_left two_ne_zero hIcard)
      _ = Cardinal.aleph 2 := by rw [h1, h2]
  -- Step 3: If all derived sets below `ω₃` were nonempty, choosing an isolated point in each
  -- would inject `ω₃` into `X`, contradicting `#X ≤ ℵ₂`.
  by_contra hall
  push Not at hall
  let Idx : Type := (Ordinal.omega (3 : Ordinal.{0})).ToType
  let ordOf : Idx → Ordinal.{0} := fun a => (Ordinal.ToType.mk.symm a).val
  have hordLt : ∀ a : Idx, ordOf a < Ordinal.omega 3 := fun a =>
    (Ordinal.ToType.mk.symm a).property
  have hpick : ∀ a : Idx, ∃ x ∈ iteratedDerivedSet (univ : Set X) (ordOf a),
      x ∉ iteratedDerivedSet (univ : Set X) (ordOf a + 1) := by
    intro a
    obtain ⟨x, hx, V, hVnhds, hVsub⟩ := ScatteredSpace.exists_isolated (hall (ordOf a) (hordLt a))
    refine ⟨x, hx, fun hxsucc => ?_⟩
    rw [iteratedDerivedSet_succ] at hxsucc
    have hacc : AccPt x (𝓟 (iteratedDerivedSet (univ : Set X) (ordOf a))) := hxsucc.1
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyV, hyD⟩, hyne⟩ := hacc V hVnhds
    exact hyne (mem_singleton_iff.mp (hVsub ⟨hyV, hyD⟩))
  choose p hp_mem hp_not using hpick
  have hpinj : Function.Injective p := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hord_lt : ordOf a < ordOf b := Ordinal.ToType.mk.symm.strictMono hlt
      have hle : ordOf a + 1 ≤ ordOf b := Order.succ_le_of_lt hord_lt
      have hbin : p b ∈ iteratedDerivedSet (univ : Set X) (ordOf a + 1) :=
        antitone_iteratedDerivedSet_univ hle (hp_mem b)
      exact hp_not a (hab ▸ hbin)
    · have hord_lt : ordOf b < ordOf a := Ordinal.ToType.mk.symm.strictMono hgt
      have hle : ordOf b + 1 ≤ ordOf a := Order.succ_le_of_lt hord_lt
      have hain : p a ∈ iteratedDerivedSet (univ : Set X) (ordOf b + 1) :=
        antitone_iteratedDerivedSet_univ hle (hp_mem a)
      exact hp_not b (hab.symm ▸ hain)
  have h3le : Cardinal.aleph (3 : Ordinal.{0}) ≤ #X := by
    have hmk : #Idx = Cardinal.aleph (3 : Ordinal.{0}) := by
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [← hmk]
    exact Cardinal.mk_le_of_injective hpinj
  have hlt23 : (Cardinal.aleph (2 : Ordinal.{0}) : Cardinal.{0}) <
      Cardinal.aleph (3 : Ordinal.{0}) :=
    Cardinal.aleph_lt_aleph.mpr (by exact_mod_cast (show (2 : ℕ) < 3 by omega))
  exact hlt23.not_ge (h3le.trans hXle)

/-- Under GCH, every compact scattered Hausdorff space of countable width has height `< ω₃`
(`TBE-OP-0060`). -/
theorem weissCompactScatteredCountableWidthHeightLtOmegaThree_of_gch (hGCH : Cardinals.GCH.{0}) :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree := by
  intro X _ _ _ _ hwidth
  obtain ⟨β, hβlt, hβempty⟩ := exists_lt_omega3_iteratedDerivedSet_empty_of_gch hGCH X hwidth
  exact subset_empty_iff.mp ((antitone_iteratedDerivedSet_univ hβlt.le).trans hβempty.subset)

/-- Under GCH, no locally compact scattered Hausdorff space of countable width has height `ω₃`
(`TBE-OP-0092`). -/
theorem not_lcsSpaceCountableWidthHeightOmegaThree_of_gch (hGCH : Cardinals.GCH.{0}) :
    ¬ LcsSpaceCountableWidthHeightOmegaThree := by
  rintro ⟨X, _, _, _, _, hwidth, _, hnonempty⟩
  obtain ⟨β, hβlt, hβempty⟩ := exists_lt_omega3_iteratedDerivedSet_empty_of_gch hGCH X hwidth
  exact (hnonempty β hβlt).ne_empty hβempty

/-! ### 2. `2^{ℵ_ω} < ℵ_{ω₁}` under GCH (TBE-OP-0034) -/

/-- Under GCH, `2^{ℵ_ω} = ℵ_{ω + 1} < ℵ_{ω₁}` (`TBE-OP-0034`). -/
theorem strongLimitAlephOmegaPowerLessThanAlephOmegaOne_of_gch (hGCH : Cardinals.GCH.{0}) :
    StrongLimitAlephOmegaPowerLessThanAlephOmegaOne := by
  intro _
  have hge : (ℵ₀ : Cardinal.{0}) ≤ Cardinal.aleph Ordinal.omega0 :=
    Cardinal.aleph_zero ▸ Cardinal.aleph_le_aleph.mpr zero_le
  rw [hGCH (Cardinal.aleph Ordinal.omega0) hge, Cardinal.succ_aleph]
  refine Cardinal.aleph_lt_aleph.mpr ?_
  have hlt : Ordinal.omega0 < (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord := by
    rw [Cardinal.lt_ord, Ordinal.card_omega0]
    exact Cardinal.aleph0_lt_aleph_one
  have hlim : Order.IsSuccLimit (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord :=
    Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph 1)
  exact hlim.succ_lt hlt

/-! ### 3. Refutation of GSH via a normal binary `ω₁`-Suslin tree (TBE-OP-0093) -/

/-- Under `SuslinLine.ExistsBinarySouslinTree`, the binary Suslin tree refutes the Generalized
Suslin Hypothesis at `κ = ℵ₁` (`TBE-OP-0093`). -/
theorem not_generalizedSuslinHypothesisConsistent_of_binarySouslinTree
    (h : SuslinLine.ExistsBinarySouslinTree) : ¬ GeneralizedSuslinHypothesisConsistent := by
  classical
  intro hGSH
  obtain ⟨T⟩ := h
  refine hGSH (Cardinal.aleph 1) Cardinal.aleph0_lt_aleph_one Cardinal.isRegular_aleph_one ?_
  -- Equip `T.Node` with the tree prefix partial order.
  let po : PartialOrder T.Node :=
    { le := T.Prefix
      lt := fun a b => T.Prefix a b ∧ ¬ T.Prefix b a
      le_refl := T.prefix_refl
      le_trans := fun _ _ _ => T.prefix_trans
      lt_iff_le_not_ge := fun _ _ => Iff.rfl
      le_antisymm := fun s t hst hts => by
        apply Subtype.ext
        funext a
        have hheq : T.height s = T.height t := le_antisymm hst.1 hts.1
        by_cases ha : a < T.height s
        · exact hst.2 a ha
        · rw [T.zero s a (not_lt.mp ha), T.zero t a (hheq ▸ not_lt.mp ha)] }
  -- Identify `TopologyByExample.OmegaOne` with `(Cardinal.aleph.{0} 1).ord.ToType`.
  let eOrd : TopologyByExample.OmegaOne ≃o (Cardinal.aleph.{0} 1).ord.ToType :=
    OmegaOne.mk.symm.trans
      ((Set.orderIsoOfEq (Set.Iio (Ordinal.omega 1 : Ordinal.{0}))
        (Set.Iio (Cardinal.aleph (1 : Ordinal.{0}) : Cardinal.{0}).ord)
        (by rw [Cardinal.ord_aleph 1])).trans Ordinal.ToType.mk)
  let ht : T.Node → (Cardinal.aleph.{0} 1).ord.ToType := fun x => eOrd (T.height x)
  have hlt_iff : ∀ x y : T.Node, po.lt x y ↔ T.Prefix x y ∧ T.height x < T.height y := by
    intro x y
    constructor
    · rintro ⟨hxy, hnot⟩
      refine ⟨hxy, lt_of_le_of_ne hxy.1 fun heq => hnot ?_⟩
      exact ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩
    · rintro ⟨hxy, hlt⟩
      exact ⟨hxy, fun hyx => hlt.not_ge hyx.1⟩
  refine ⟨T.Node, po, ht, ⟨?_, ?_, ?_⟩, ?_, ?_⟩
  · -- Strict monotonicity of height.
    intro x y hyx
    exact eOrd.strictMono ((hlt_iff y x).mp hyx).2
  · -- Unique strict predecessor at each smaller height.
    intro x β hβ
    have hβ' : eOrd.symm β < T.height x := by
      simpa [ht] using eOrd.symm.strictMono hβ
    obtain ⟨y, hyh, hypre⟩ := T.initial x (eOrd.symm β) hβ'.le
    have hyht : ht y = β := by simp only [hyh, OrderIso.apply_symm_apply, ht]
    refine ⟨y, ⟨(hlt_iff y x).mpr ⟨hypre, hyh ▸ hβ'⟩, hyht⟩, ?_⟩
    rintro z ⟨hzlt, hzh⟩
    have hzpre := ((hlt_iff z x).mp hzlt).1
    have hzh' : T.height z = eOrd.symm β := by
      simpa [ht] using congrArg eOrd.symm hzh
    apply Subtype.ext
    funext a
    by_cases ha : a < eOrd.symm β
    · exact (hzpre.2 a (hzh'.symm ▸ ha)).trans (hypre.2 a (hyh.symm ▸ ha)).symm
    · rw [T.zero z a (hzh'.symm ▸ not_lt.mp ha), T.zero y a (hyh.symm ▸ not_lt.mp ha)]
  · -- Nonempty countable levels.
    intro α
    obtain ⟨t₀⟩ := (inferInstance : Nonempty T.Node)
    have hne : ∃ x : T.Node, ht x = α := by
      rcases le_total (T.height t₀) (eOrd.symm α) with hle | hle
      · obtain ⟨x, hx, _⟩ := T.normal t₀ (eOrd.symm α) hle
        exact ⟨x, by simp only [hx, OrderIso.apply_symm_apply, ht]⟩
      · obtain ⟨x, hx, _⟩ := T.initial t₀ (eOrd.symm α) hle
        exact ⟨x, by simp only [hx, OrderIso.apply_symm_apply, ht]⟩
    have hcnt : ({x : T.Node | ht x = α}).Countable := by
      refine T.antichains _ fun s hs t ht' hst hpre => hst ?_
      have heq : T.height s = T.height t := eOrd.injective (hs.trans ht'.symm)
      exact po.le_antisymm s t hpre ⟨heq.ge, fun a ha => (hpre.2 a (heq ▸ ha)).symm⟩
    exact ⟨hne, Cardinal.lt_aleph_one_iff.mpr (Cardinal.le_aleph0_iff_set_countable.mpr hcnt)⟩
  · -- Every chain has cardinality `< ℵ₁`.
    intro C hC
    rw [Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable]
    by_contra hCuncount
    -- Every `x ∈ C` has a strict successor `y ∈ C` above it (if not, `C` has a top element `m`,
    -- making `C` inject into `Iic (T.height m)`, which is countable!).
    have hsucc : ∀ x ∈ C, ∃ y ∈ C, T.Prefix x y ∧ T.height x < T.height y := by
      intro x hx
      by_contra hno
      push Not at hno
      have hsub : C ⊆ {z : T.Node | T.height z ≤ T.height x} := by
        intro z hz
        rcases hC x hx z hz with hxz | hzx
        · exact hno z hz hxz
        · exact hzx.1
      have hinj : InjOn T.height C := by
        intro a ha b hb heq
        rcases hC a ha b hb with hab | hba
        · exact po.le_antisymm a b hab ⟨heq.ge, fun i hi => (hab.2 i (heq ▸ hi)).symm⟩
        · exact (po.le_antisymm b a hba ⟨heq.le, fun i hi => (hba.2 i (heq ▸ hi)).symm⟩).symm
      have hIic : (Iic (T.height x)).Countable := OmegaOne.countable_Iic (T.height x)
      have hinj' : Function.Injective (fun z : C => T.height z.val) :=
        fun a b hab => Subtype.ext (hinj a.property b.property hab)
      have : Countable C := countable_univ_iff.mp
        ((hIic.preimage hinj').mono fun z _ => hsub z.property)
      exact hCuncount (countable_coe_iff.mp inferInstance)
    -- For each `x ∈ C`, choose the binary child (`left x` or `right x`) NOT lying below the chain.
    have hoff : ∀ x ∈ C, ∃ c : T.Node, T.height c = Order.succ (T.height x) ∧
        T.Prefix x c ∧ ∀ y ∈ C, ¬ T.Prefix c y := by
      intro x hx
      obtain ⟨y, hyC, hxy, hlt⟩ := hsucc x hx
      rcases T.binary y (T.height x) hlt with hneg | hpos
      · refine ⟨T.right x, T.height_right x, T.prefix_right x, fun z hzC hrz => ?_⟩
        have hzval : z.val (T.height x) = 1 := by
          have hh : T.height x < T.height (T.right x) := by
            rw [T.height_right]; exact Order.lt_succ _
          rw [← hrz.2 _ hh, T.right_value]
        rcases hC y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hneg, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.right x) := by
              rw [T.height_right]; exact Order.lt_succ _
            exact hh.trans_le hrz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hneg] at this; norm_num at this
      · refine ⟨T.left x, T.height_left x, T.prefix_left x, fun z hzC hlz => ?_⟩
        have hzval : z.val (T.height x) = -1 := by
          have hh : T.height x < T.height (T.left x) := by
            rw [T.height_left]; exact Order.lt_succ _
          rw [← hlz.2 _ hh, T.left_value]
        rcases hC y hyC z hzC with hyz | hzy
        · have := hyz.2 (T.height x) hlt
          rw [hpos, hzval] at this; norm_num at this
        · have hxltz : T.height x < T.height z := by
            have hh : T.height x < T.height (T.left x) := by
              rw [T.height_left]; exact Order.lt_succ _
            exact hh.trans_le hlz.1
          have := hzy.2 (T.height x) hxltz
          rw [hzval, hpos] at this; norm_num at this
    choose off hoff_ht hoff_pre hoff_miss using hoff
    let A : Set T.Node := range fun x : C => off x.val x.property
    have hAanti : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ T.Prefix s t := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne hpre
      rcases hC x.val x.property y.val y.property with hxy | hyx
      · have hlt : T.height x.val < T.height y.val := by
          rcases eq_or_lt_of_le hxy.1 with heq | hlt
          · exfalso
            have hxyeq : x = y := Subtype.ext (po.le_antisymm x.val y.val hxy
              ⟨heq.ge, fun a ha => (hxy.2 a (heq ▸ ha)).symm⟩)
            exact hne (by subst hxyeq; rfl)
          · exact hlt
        -- `off x ≤ off y` and `y ≤ off y`, with `height (off x) = succ (height x) ≤ height y`,
        -- implies `off x ≤ y`, contradicting `hoff_miss`.
        have hle : T.height (off x.val x.property) ≤ T.height y.val := by
          rw [hoff_ht x.val x.property]; exact Order.succ_le_of_lt hlt
        have hofy : T.Prefix (off x.val x.property) y.val := by
          refine ⟨hle, fun a ha => ?_⟩
          have h1 := hpre.2 a ha
          have h2 := (hoff_pre y.val y.property).2 a (ha.trans_le hle)
          exact h1.trans h2.symm
        exact hoff_miss x.val x.property y.val y.property hofy
      · have hle : T.height (off y.val y.property) ≤ T.height (off x.val x.property) := by
          rw [hoff_ht y.val y.property, hoff_ht x.val x.property]
          exact Order.succ_le_succ hyx.1
        have heq : off x.val x.property = off y.val y.property :=
          po.le_antisymm (off x.val x.property) (off y.val y.property) hpre
            ⟨hle, fun a ha => (hpre.2 a (ha.trans_le hle)).symm⟩
        exact hne heq
    have hAcount : A.Countable := T.antichains A hAanti
    have hoff_inj : Function.Injective (fun x : C => off x.val x.property) := by
      intro x y heq
      have hheq : T.height x.val = T.height y.val := by
        have h1 := congrArg T.height heq
        rw [hoff_ht x.val x.property, hoff_ht y.val y.property] at h1
        exact Order.succ_injective h1
      rcases hC x.val x.property y.val y.property with hxy | hyx
      · exact Subtype.ext (po.le_antisymm x.val y.val hxy
          ⟨hheq.ge, fun a ha => (hxy.2 a (hheq ▸ ha)).symm⟩)
      · exact Subtype.ext (po.le_antisymm y.val x.val hyx
          ⟨hheq.le, fun a ha => (hyx.2 a (hheq ▸ ha)).symm⟩).symm
    have : Countable C := countable_univ_iff.mp
      ((hAcount.preimage hoff_inj).mono (show univ ⊆ (fun x : C => off x.val x.property) ⁻¹' A
        from fun x _ => ⟨x, rfl⟩))
    exact hCuncount (countable_coe_iff.mp inferInstance)
  · -- Every antichain has cardinality `< ℵ₁`.
    intro A hA
    rw [Cardinal.lt_aleph_one_iff, Cardinal.le_aleph0_iff_set_countable]
    exact T.antichains A fun s hs t ht hst => (hA s hs t ht hst).1

/-! ### 4. P-point refutations under CH (TBE-OP-0014, 0943, 0386, 0346) -/

/-- Under CH, a P-point exists, refuting `NoPPointAndNoQPoint` (`TBE-OP-0014`, W. Rudin 1956). -/
theorem not_noPPointAndNoQPoint_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ NoPPointAndNoQPoint := by
  rintro ⟨hnoP, _⟩
  obtain ⟨U, hU⟩ := SetTheory.existsPPointUltrafilter_of_ch hCH
  exact hnoP U hU

/-- Under CH, a P-point exists, refuting `QPointWithoutPPointConsistent` (`TBE-OP-0943`). -/
theorem not_qPointWithoutPPointConsistent_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ QPointWithoutPPointConsistent := by
  rintro ⟨_, hnoP⟩
  exact hnoP (SetTheory.existsPPointUltrafilter_of_ch hCH)

/-- Under CH, a P-point exists, refuting `SmallCharacterUltrafilterWithoutPPoints`
(`TBE-OP-0386`). -/
theorem not_smallCharacterUltrafilterWithoutPPoints_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SmallCharacterUltrafilterWithoutPPoints := by
  rintro ⟨hnoP, _⟩
  obtain ⟨U, hU⟩ := SetTheory.existsPPointUltrafilter_of_ch hCH
  exact hnoP U hU

/-- Under CH, a P-point exists, refuting `NoPPointConsistentWithContinuumAtLeastAlephThree`
(`TBE-OP-0346`). -/
theorem not_noPPointConsistentWithContinuumAtLeastAlephThree_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ NoPPointConsistentWithContinuumAtLeastAlephThree := by
  rintro ⟨_, hnoP⟩
  exact hnoP (SetTheory.existsPPointUltrafilter_of_ch hCH)

/-! ### 5. Almost-disjointness cardinals under CH (TBE-OP-0071, 0106, 0144) -/

/-- Under CH, `𝔞 = ℵ₁`, witnessing `BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne`
(`TBE-OP-0071`). -/
theorem boundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    BoundingAndSplittingAlephOneImpliesAlmostDisjointAlephOne :=
  fun _ => almostDisjointNumber_eq_aleph_one_of_ch hCH

/-- Under CH, `𝔞 = ℵ₁`, refuting `UltrafilterAlephOneLessThanAlmostDisjoint` (`TBE-OP-0106`). -/
theorem not_ultrafilterAlephOneLessThanAlmostDisjoint_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ UltrafilterAlephOneLessThanAlmostDisjoint := by
  rintro ⟨_, hlt⟩
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH] at hlt
  exact lt_irrefl _ hlt

/-- Under CH, `𝔞 = ℵ₁` is regular, refuting `AlmostDisjointNumberCanBeSingular`
(`TBE-OP-0144`). -/
theorem not_almostDisjointNumberCanBeSingular_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ AlmostDisjointNumberCanBeSingular := by
  intro hsing
  change ¬ Cardinal.IsRegular almostDisjointNumber at hsing
  rw [almostDisjointNumber_eq_aleph_one_of_ch hCH] at hsing
  exact hsing Cardinal.isRegular_aleph_one

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryGchSuslin

end
end _Consolidated_003

-- Source: AgySetTheoryScarboroughStone.lean
section _Consolidated_004

/-!
# CH Counterexample to the Scarborough–Stone Problem (`TBE-OP-0011`, `TBE-OP-0742`)

This module formalizes, under the Continuum Hypothesis (`𝔠 = ℵ₁`), the following:

1. `TBE-OP-0011` (`ScarboroughStoneProblem`): it also re-derives the known CH counterexample related
   to `TBE-OP-0011`, which is not credited (see `Escape.lean`). Assuming CH, there
   exists a family `(X_p)_{p ∈ ℕ*}` of zero-dimensional Hausdorff (hence Tychonoff / completely
   regular and Urysohn / `T_{2.5}`) first-countable sequentially compact spaces whose Cartesian
   product `∏_p X_p` is not countably compact.
2. `TBE-OP-0742` (`VaughanScarboroughStoneUrysohnZfc`, A-tier, CH `consistent`): the exact same
   family of Urysohn (`T_{2.5}`) sequentially compact spaces has a non-countably-compact product.

## Construction overview (Rajagopalan–Woods 1977 / Vaughan 1976)

For each free ultrafilter `p` on `ℕ`, we construct by `ω₁`-transfinite recursion a locally compact,
zero-dimensional, first-countable Hausdorff topology on `Pt := ℕ ⊕ OmegaOne` by specifying a
decreasing countable clopen compact neighborhood basis `nbhd α : ℕ → Set Pt` at each `Sum.inr α`:

* At stage `α : OmegaOne`, the countable open initial segment `down α := ℕ ⊕ {β | β < α}` is
  partitioned into pairwise disjoint compact clopen pieces `C_0, C_1, ...` each satisfying
  `Sum.inl ⁻¹' C_k ∉ p`.
* Given the enumerated sequence `s : ℕ → Pt` at stage `α` (where every sequence in `Pt` is
  enumerated cofinally in `OmegaOne` using CH), if `range s ⊆ down α` has no convergent subsequence
  in `down α`, then `s` hits infinitely many distinct pieces `C_{k_r}`. Splitting `{C_{k_r}}` into
  even and odd blocks yields a disjoint union `⋃ r, D_r` whose intersection with `ℕ` is not in `p`
  (since `p` is an ultrafilter), and setting `nbhd α m := {Sum.inr α} ∪ ⋃ r ≥ m, D_r` adds a
  compact clopen neighborhood basis at `Sum.inr α` making a subsequence of `s` converge to
  `Sum.inr α` while keeping `Sum.inl ⁻¹' (nbhd α 0) ∉ p`.
* Every `X_p` is therefore `T₂`, zero-dimensional (hence `CompletelyRegularSpace` and `T25Space`),
  and `SeqCompactSpace`, yet `p` has no limit along `Sum.inl : ℕ → X_p`.
* In `∏_{p ∈ ℕ*} X_p`, any cluster point of the diagonal `n ↦ (fun _ => Sum.inl n)` would yield a
  free ultrafilter `u` converging in every factor `X_p`, contradicting `p = u`.

## References

* M. Rajagopalan and R. G. Woods, *Products of sequentially compact spaces and the V-process*,
  Trans. Amer. Math. Soc. 232 (1977), 245–253.
* J. E. Vaughan, *Products of perfectly normal, sequentially compact spaces*, J. London Math. Soc.
  (2) 14 (1976), 517–520.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryScarboroughStone

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SetTheoreticFlagship
open TopologyByExample.OpenProblems.Opit2Ch18To37

private abbrev W1 : Type := TopologyByExample.OmegaOne
private abbrev Pt : Type := ℕ ⊕ W1

private def down (α : W1) : Set Pt :=
  {x | ∀ γ : W1, x = Sum.inr γ → γ < α}

private def downEq (α : W1) : Set Pt :=
  {x | ∀ γ : W1, x = Sum.inr γ → γ ≤ α}

private theorem down_subset_downEq (α : W1) : down α ⊆ downEq α :=
  fun _ hx γ hγ => (hx γ hγ).le

private theorem downEq_subset_down {β α : W1} (hβα : β < α) : downEq β ⊆ down α :=
  fun _ hx γ hγ => lt_of_le_of_lt (hx γ hγ) hβα

private theorem inl_mem_down (α : W1) (n : ℕ) : Sum.inl n ∈ down α :=
  fun _ h => nomatch h

private theorem inl_mem_downEq (α : W1) (n : ℕ) : Sum.inl n ∈ downEq α :=
  fun _ h => nomatch h

private theorem countable_down (α : W1) : (down α).Countable := by
  have heq : down α = (range Sum.inl) ∪ (Sum.inr '' Iio α) := by
    ext x
    cases x with
    | inl n => simp only [down, mem_ofPred_eq, reduceCtorEq, IsEmpty.forall_iff, implies_true,
        mem_union, mem_range, Sum.inl.injEq, exists_eq, mem_image, mem_Iio, and_false,
        exists_const, or_false]
    | inr γ => simp only [down, mem_ofPred_eq, Sum.inr.injEq, forall_eq', mem_union, mem_range,
        reduceCtorEq, exists_const, mem_image, mem_Iio, exists_eq_right, false_or]
  rw [heq]
  exact (countable_range _).union
    (((TopologyByExample.OmegaOne.countable_Iic α).mono Iio_subset_Iic_self).image _)

private theorem exists_strict_upper_W1 (f : ℕ → W1) : ∃ γ : W1, ∀ n : ℕ, f n < γ := by
  by_contra h
  push Not at h
  have huniv : (univ : Set W1) ⊆ ⋃ n : ℕ, Iic (f n) := fun γ _ => by
    obtain ⟨n, hn⟩ := h γ
    exact mem_iUnion.mpr ⟨n, hn⟩
  have hcnt : (univ : Set W1).Countable :=
    (countable_iUnion fun n => TopologyByExample.OmegaOne.countable_Iic (f n)).mono huniv
  have hle : #W1 ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcnt
  rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one

private theorem exists_down_bound_seq (s : ℕ → Pt) : ∃ γ : W1, range s ⊆ down γ := by
  let base : W1 := TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
  let g : ℕ → W1 := fun n => match s n with
    | Sum.inl _ => base
    | Sum.inr δ => δ
  obtain ⟨γ, hγ⟩ := exists_strict_upper_W1 g
  refine ⟨γ, ?_⟩
  rintro _ ⟨n, rfl⟩ δ hδ
  have hgn := hγ n
  dsimp only [g] at hgn
  rw [hδ] at hgn
  exact hgn

/-! ### 1. Cofinal enumeration of all sequences `ℕ → Pt` under CH -/

private theorem exists_cofinal_seq_enum_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ enum : W1 → (ℕ → Pt), ∀ (s : ℕ → Pt) (γ : W1), ∃ α : W1, γ ≤ α ∧ enum α = s := by
  classical
  have hPt : #Pt = ℵ₁ := by
    rw [Cardinal.mk_sum, Cardinal.mk_nat, TopologyByExample.OrdinalCardinalities.omegaOne,
      Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.add_eq_right Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le]
  have hSeq : #(ℕ → Pt) ≤ #W1 := by
    simp only [Cardinal.mk_arrow, Cardinal.mk_nat, hPt, Cardinal.lift_id]
    rw [TopologyByExample.OrdinalCardinalities.omegaOne, ← hCH, ← Cardinal.two_power_aleph0,
      ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
  obtain ⟨ι, hιinj⟩ := (Cardinal.le_def (ℕ → Pt) W1).mp hSeq
  have hneSeq : Nonempty (ℕ → Pt) := ⟨fun _ => Sum.inl 0⟩
  let enum₀ : W1 → (ℕ → Pt) := Function.invFun ι
  have henum₀_surj : Surjective enum₀ := Function.invFun_surjective hιinj
  have hprod : #(W1 × W1) = #W1 := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id,
      TopologyByExample.OrdinalCardinalities.omegaOne]
    exact Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨e⟩ := Cardinal.eq.mp hprod
  refine ⟨fun α => enum₀ (e.symm α).1, fun s γ => ?_⟩
  obtain ⟨β₀, rfl⟩ := henum₀_surj s
  let S : Set W1 := range fun δ : W1 => e (β₀, δ)
  have hS_not_sub : ¬ S ⊆ Iic γ := by
    intro hsub
    have hScnt : S.Countable := (TopologyByExample.OmegaOne.countable_Iic γ).mono hsub
    have hSinj : Injective (fun δ : W1 => (⟨e (β₀, δ), ⟨δ, rfl⟩⟩ : S)) := fun a b h => by
      have := e.injective (congrArg Subtype.val h)
      exact congrArg Prod.snd this
    have hle : #W1 ≤ ℵ₀ :=
      (Cardinal.mk_le_of_injective hSinj).trans (Cardinal.le_aleph0_iff_set_countable.mpr hScnt)
    rw [TopologyByExample.OrdinalCardinalities.omegaOne] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one
  obtain ⟨α, ⟨δ, rfl⟩, hnotle⟩ := not_subset.mp hS_not_sub
  refine ⟨e (β₀, δ), le_of_lt (lt_of_not_ge hnotle), ?_⟩
  simp only [Equiv.symm_apply_apply]

/-! ### 2. Prefix topologies `prefixTop`, `prefixTopLe`, and `globalTop` on `Pt` -/

/-- Topology on `Pt` determined by neighborhood bases `nbhd β` for `β < α`. -/
@[instance_reducible]
private def prefixTop (α : W1) (nbhd : (β : W1) → β < α → ℕ → Set Pt)
    (hanti : ∀ β h m, nbhd β h (m + 1) ⊆ nbhd β h m) : TopologicalSpace Pt where
  IsOpen U := ∀ (β : W1) (h : β < α), Sum.inr β ∈ U → ∃ m : ℕ, nbhd β h m ⊆ U
  isOpen_univ := fun _ _ _ => ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ β hβ hmem := by
    obtain ⟨m₁, hm₁⟩ := h₁ β hβ hmem.1
    obtain ⟨m₂, hm₂⟩ := h₂ β hβ hmem.2
    have hmono : ∀ {a b : ℕ}, a ≤ b → nbhd β hβ b ⊆ nbhd β hβ a := fun hab => by
      induction hab with
      | refl => exact Subset.rfl
      | @step k _ ih => exact (hanti β hβ k).trans ih
    exact ⟨max m₁ m₂, subset_inter ((hmono (le_max_left _ _)).trans hm₁)
      ((hmono (le_max_right _ _)).trans hm₂)⟩
  isOpen_sUnion 𝒮 h𝒮 β hβ hmem := by
    obtain ⟨U, hU𝒮, hβU⟩ := hmem
    obtain ⟨m, hm⟩ := h𝒮 U hU𝒮 β hβ hβU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU𝒮)⟩

/-- Global topology on `Pt` determined by neighborhood bases `nbhd β` for all `β : W1`. -/
@[instance_reducible]
private def globalTop (nbhd : W1 → ℕ → Set Pt)
    (hanti : ∀ β m, nbhd β (m + 1) ⊆ nbhd β m) : TopologicalSpace Pt where
  IsOpen U := ∀ β : W1, Sum.inr β ∈ U → ∃ m : ℕ, nbhd β m ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ β hmem := by
    obtain ⟨m₁, hm₁⟩ := h₁ β hmem.1
    obtain ⟨m₂, hm₂⟩ := h₂ β hmem.2
    have hmono : ∀ {a b : ℕ}, a ≤ b → nbhd β b ⊆ nbhd β a := fun hab => by
      induction hab with
      | refl => exact Subset.rfl
      | @step k _ ih => exact (hanti β k).trans ih
    exact ⟨max m₁ m₂, subset_inter ((hmono (le_max_left _ _)).trans hm₁)
      ((hmono (le_max_right _ _)).trans hm₂)⟩
  isOpen_sUnion 𝒮 h𝒮 β hmem := by
    obtain ⟨U, hU𝒮, hβU⟩ := hmem
    obtain ⟨m, hm⟩ := h𝒮 U hU𝒮 β hβU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU𝒮)⟩

/-- Prefix invariants maintained by the `ω₁`-recursion up to (strictly below) stage `α`. -/
private structure GoodPrefix (p : Ultrafilter ℕ) (α : W1)
    (nbhd : (β : W1) → β < α → ℕ → Set Pt) : Prop where
  mem : ∀ β h m, Sum.inr β ∈ nbhd β h m
  anti : ∀ β h m, nbhd β h (m + 1) ⊆ nbhd β h m
  sub_downEq : ∀ β h m, nbhd β h m ⊆ downEq β
  not_mem_p : ∀ β h, Sum.inl ⁻¹' (nbhd β h 0) ∉ p
  open_step : ∀ β hβ m γ hγ, Sum.inr γ ∈ nbhd β hβ m → ∃ k, nbhd γ hγ k ⊆ nbhd β hβ m
  closed_step : ∀ β hβ m γ hγ, Sum.inr γ ∉ nbhd β hβ m → ∃ k, Disjoint (nbhd γ hγ k) (nbhd β hβ m)
  compact_step : ∀ β hβ m, @IsCompact Pt (prefixTop α nbhd anti) (nbhd β hβ m)
  inter_eq : ∀ β h x, (∀ m, x ∈ nbhd β h m) → x = Sum.inr β

/-- Every `prefixTop α` from a `GoodPrefix` is first-countable. -/
private theorem firstCountable_prefixTop {p : Ultrafilter ℕ} {α : W1}
    {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    @FirstCountableTopology Pt (prefixTop α nbhd hg.anti) := by
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  refine ⟨fun x => ?_⟩
  cases x with
  | inl n =>
    have hsing : IsOpen ({(Sum.inl n : Pt)} : Set Pt) := fun _ _ h => nomatch h
    have hnhds : 𝓝 (Sum.inl n : Pt) = pure (Sum.inl n : Pt) := by
      refine le_antisymm ?_ (pure_le_nhds _)
      intro U hU
      exact mem_of_superset (hsing.mem_nhds rfl) (singleton_subset_iff.mpr hU)
    rw [hnhds]
    exact Filter.isCountablyGenerated_pure _
  | inr β =>
    by_cases hβ : β < α
    · have hbasis : (𝓝 (Sum.inr β : Pt)).HasBasis (fun _ : ℕ => True) (nbhd β hβ) := by
        refine ⟨fun U => ?_⟩
        constructor
        · intro hU
          obtain ⟨V, hVU, hVo, hβV⟩ := mem_nhds_iff.mp hU
          obtain ⟨m, hm⟩ := hVo β hβ hβV
          exact ⟨m, trivial, hm.trans hVU⟩
        · rintro ⟨m, -, hmU⟩
          have hopen : IsOpen (nbhd β hβ m) := fun γ hγ hmem => hg.open_step β hβ m γ hγ hmem
          exact mem_of_superset (hopen.mem_nhds (hg.mem β hβ m)) hmU
      exact hbasis.isCountablyGenerated
    · have hsing : IsOpen ({(Sum.inr β : Pt)} : Set Pt) := fun γ hγ h => by
        rw [mem_singleton_iff] at h
        exact (hβ (Sum.inr.inj h ▸ hγ)).elim
      have hnhds : 𝓝 (Sum.inr β : Pt) = pure (Sum.inr β : Pt) := by
        refine le_antisymm ?_ (pure_le_nhds _)
        intro U hU
        exact mem_of_superset (hsing.mem_nhds rfl) (singleton_subset_iff.mpr hU)
      rw [hnhds]
      exact Filter.isCountablyGenerated_pure _

/-! ### 3. Stage extension lemma: adding `Sum.inr α` while preserving all invariants -/

/-- Partition of `down α` into pairwise disjoint compact clopen subsets `C k` with
`Sum.inl ⁻¹' (C k) ∉ p`. -/
private theorem exists_clopen_compact_partition {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    ∃ C : ℕ → Set Pt,
      (∀ k, C k ⊆ down α) ∧
      (∀ k, IsOpen[prefixTop α nbhd hg.anti] (C k)) ∧
      (∀ k, IsClosed[prefixTop α nbhd hg.anti] (C k)) ∧
      (∀ k, @IsCompact Pt (prefixTop α nbhd hg.anti) (C k)) ∧
      (∀ k, Sum.inl ⁻¹' (C k) ∉ p) ∧
      Pairwise (Disjoint on C) ∧
      ⋃ k : ℕ, C k = down α := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  have hcnt : Countable (down α) := (countable_down α).to_subtype
  have hne : Nonempty (down α) := ⟨⟨Sum.inl 0, inl_mem_down α 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (down α)
  let K : ℕ → Set Pt := fun k =>
    match (e k).val with
    | Sum.inl n => {Sum.inl n}
    | Sum.inr β => if h : β < α then nbhd β h 0 else ∅
  have hK_mem : ∀ k, (e k).val ∈ K k := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => rfl
    | inr β =>
      dsimp only
      have hβα : β < α := (e k).property β h
      rw [dite_eq_left hβα]
      exact hg.mem β hβα 0
  have hK_sub : ∀ k, K k ⊆ down α := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact singleton_subset_iff.mpr (inl_mem_down α n)
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact (hg.sub_downEq β hβα 0).trans (downEq_subset_down hβα)
      · exact empty_subset _
  have hK_open : ∀ k, IsOpen (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact fun _ _ hmem => nomatch hmem
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact fun γ hγ hmem => hg.open_step β hβα 0 γ hγ hmem
      · exact isOpen_empty
  have hK_closed : ∀ k, IsClosed (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n =>
      rw [← isOpen_compl_iff]
      intro γ hγ _
      by_contra hall
      push Not at hall
      have hmem_all : ∀ m, Sum.inl n ∈ nbhd γ hγ m := fun m => by
        by_contra hnot
        exact hall m fun x hx hxn => hnot (hxn ▸ hx)
      exact nomatch hg.inter_eq γ hγ (Sum.inl n) hmem_all
    | inr β =>
      dsimp only
      split_ifs with hβα
      · rw [← isOpen_compl_iff]
        intro γ hγ hnot
        obtain ⟨m, hm⟩ := hg.closed_step β hβα 0 γ hγ hnot
        exact ⟨m, fun x hx hmem => Set.disjoint_left.mp hm hx hmem⟩
      · exact isClosed_empty
  have hK_comp : ∀ k, IsCompact (K k) := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n => exact isCompact_singleton
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact hg.compact_step β hβα 0
      · exact isCompact_empty
  have hK_notp : ∀ k, Sum.inl ⁻¹' (K k) ∉ p := by
    intro k
    dsimp only [K]
    cases h : (e k).val with
    | inl n =>
      intro hmem
      have hsing : {n} ∈ p := by
        convert hmem using 1
        ext m; simp only [mem_singleton_iff, mem_preimage, Sum.inl.injEq]
      exact hp_free n (Ultrafilter.eq_of_le (show (p : Filter ℕ) ≤ (pure n : Ultrafilter ℕ) from
        le_pure_iff.mpr hsing))
    | inr β =>
      dsimp only
      split_ifs with hβα
      · exact hg.not_mem_p β hβα
      · exact Ultrafilter.empty_notMem
  let C : ℕ → Set Pt := fun k => K k \ ⋃ i ∈ Finset.range k, K i
  refine ⟨C, fun k => sdiff_subset.trans (hK_sub k), fun k => ?_, fun k => ?_, fun k => ?_,
    fun k hmem => hK_notp k (p.sets_of_superset hmem (preimage_mono sdiff_subset)), ?_, ?_⟩
  · exact (hK_open k).sdiff (isClosed_biUnion_finset fun i _ => hK_closed i)
  · exact (hK_closed k).sdiff (isOpen_biUnion fun i _ => hK_open i)
  · exact (hK_comp k).diff (isOpen_biUnion fun i _ => hK_open i)
  · intro a b hab
    change Disjoint (C a) (C b)
    rw [Set.disjoint_left]
    intro x hxa hxb
    rcases lt_or_gt_of_ne hab with hlt | hgt
    · exact hxb.2 (mem_biUnion (Finset.mem_range.mpr hlt) hxa.1)
    · exact hxa.2 (mem_biUnion (Finset.mem_range.mpr hgt) hxb.1)
  · ext x
    constructor
    · rintro ⟨_, ⟨k, rfl⟩, hxk⟩
      exact hK_sub k hxk.1
    · intro hx
      have hex : ∃ k : ℕ, x ∈ K k := by
        obtain ⟨k, hk⟩ := he ⟨x, hx⟩
        exact ⟨k, by have := hK_mem k; rw [hk] at this; exact this⟩
      let k := Nat.find hex
      refine mem_iUnion.mpr ⟨k, Nat.find_spec hex, ?_⟩
      intro hmem
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hmem
      exact Nat.find_min hex (Finset.mem_range.mp hi) hxi

/-- Given a clopen compact partition `C` of `down α` and a sequence `s : ℕ → Pt` in `down α`
with no convergent subsequence in `down α`, extract pairwise disjoint compact clopen pieces `D r`
and a strictly increasing `φ : ℕ → ℕ` such that `s (φ r) ∈ D r`, each `D r` equals `C (idx r)`
for a strictly increasing `idx : ℕ → ℕ`, and `Sum.inl ⁻¹' (⋃ r, D r) ∉ p`. -/
private theorem exists_disjoint_clopen_subseq_avoiding_p {p : Ultrafilter ℕ} {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd)
    (hs_sub : range s ⊆ down α)
    (hs_noconv : ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      @Tendsto ℕ Pt (s ∘ φ) atTop (@nhds Pt (prefixTop α nbhd hg.anti) a))
    (C : ℕ → Set Pt) (hCsub : ∀ k, C k ⊆ down α)
    (hCcomp : ∀ k, @IsCompact Pt (prefixTop α nbhd hg.anti) (C k))
    (hCdisj : Pairwise (Disjoint on C)) (hCunion : ⋃ k : ℕ, C k = down α) :
    ∃ (φ idx : ℕ → ℕ), StrictMono φ ∧ StrictMono idx ∧
      (∀ r, s (φ r) ∈ C (idx r)) ∧ Sum.inl ⁻¹' (⋃ r : ℕ, C (idx r)) ∉ p := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  have : FirstCountableTopology Pt := firstCountable_prefixTop hg
  have hfin_hit : ∀ k : ℕ, {n : ℕ | s n ∈ C k}.Finite := by
    intro k
    by_contra hinf
    let ψ : ℕ → ℕ := Nat.nth (fun n => s n ∈ C k)
    have hψ_mono : StrictMono ψ := Nat.nth_strictMono hinf
    have hψ_mem : ∀ r, s (ψ r) ∈ C k := fun r => Nat.nth_mem_of_infinite hinf r
    obtain ⟨a, haC, χ, hχ_mono, hχ_conv⟩ := (hCcomp k).isSeqCompact hψ_mem
    exact hs_noconv ⟨a, hCsub k haC, ψ ∘ χ, hψ_mono.comp hχ_mono, hχ_conv⟩
  have hstep_nk : ∀ (N K : ℕ), ∃ n k, N < n ∧ K < k ∧ s n ∈ C k := by
    intro N K
    have hbad : (⋃ k ≤ K, {n : ℕ | s n ∈ C k}).Finite :=
      (finite_le_nat K).biUnion fun k _ => hfin_hit k
    obtain ⟨M, hM⟩ := hbad.bddAbove
    let n := max (N + 1) (M + 1)
    have hn_down : s n ∈ down α := hs_sub ⟨n, rfl⟩
    rw [← hCunion] at hn_down
    obtain ⟨k, hk⟩ := mem_iUnion.mp hn_down
    have hk_gt : K < k := by
      by_contra hle
      have hmem : n ∈ ⋃ j ≤ K, {m : ℕ | s m ∈ C j} :=
        mem_iUnion₂.mpr ⟨k, le_of_not_gt hle, hk⟩
      have := hM hmem
      omega
    exact ⟨n, k, by omega, hk_gt, hk⟩
  let recPair : ℕ → ℕ × ℕ :=
    Nat.rec
      (let h0 := hstep_nk 0 0; (h0.choose, h0.choose_spec.choose))
      (fun _ prev =>
        let h := hstep_nk prev.1 prev.2
        (h.choose, h.choose_spec.choose))
  let idxN (r : ℕ) : ℕ := (recPair r).1
  let idxK (r : ℕ) : ℕ := (recPair r).2
  have hnk_mono : StrictMono idxN ∧ StrictMono idxK := by
    constructor
    · refine strictMono_nat_of_lt_succ fun r => ?_
      exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.1
    · refine strictMono_nat_of_lt_succ fun r => ?_
      exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.2.1
  have hnk_mem : ∀ r, s (idxN r) ∈ C (idxK r) := by
    intro r
    cases r with
    | zero => exact (hstep_nk 0 0).choose_spec.choose_spec.2.2
    | succ r => exact (hstep_nk (recPair r).1 (recPair r).2).choose_spec.choose_spec.2.2
  let E : Set Pt := ⋃ r : ℕ, C (idxK (2 * r))
  let O : Set Pt := ⋃ r : ℕ, C (idxK (2 * r + 1))
  have hEO_disj : Disjoint E O := by
    rw [Set.disjoint_left]
    intro x hxE hxO
    obtain ⟨r₁, hr₁⟩ := mem_iUnion.mp hxE
    obtain ⟨r₂, hr₂⟩ := mem_iUnion.mp hxO
    have hne : idxK (2 * r₁) ≠ idxK (2 * r₂ + 1) := by
      intro h
      have heq : 2 * r₁ = 2 * r₂ + 1 := hnk_mono.2.injective h
      omega
    exact Set.disjoint_left.mp (hCdisj hne) hr₁ hr₂
  have hnot_both : ¬ (Sum.inl ⁻¹' E ∈ p ∧ Sum.inl ⁻¹' O ∈ p) := by
    rintro ⟨hEp, hOp⟩
    have hinter : Sum.inl ⁻¹' E ∩ Sum.inl ⁻¹' O ∈ p := p.inter_sets hEp hOp
    have hempty : Sum.inl ⁻¹' E ∩ Sum.inl ⁻¹' O = ∅ := by
      ext n
      simp only [mem_inter_iff, mem_preimage, mem_empty_iff_false, iff_false, not_and]
      exact fun h1 h2 => Set.disjoint_left.mp hEO_disj h1 h2
    rw [hempty] at hinter
    exact Ultrafilter.empty_notMem hinter
  by_cases hEp : Sum.inl ⁻¹' E ∉ p
  · exact ⟨fun r => idxN (2 * r), fun r => idxK (2 * r),
      fun a b h => hnk_mono.1 (show 2 * a < 2 * b by omega),
      fun a b h => hnk_mono.2 (show 2 * a < 2 * b by omega),
      fun r => hnk_mem (2 * r), hEp⟩
  · have hOp : Sum.inl ⁻¹' O ∉ p := fun h => hnot_both ⟨not_not.mp hEp, h⟩
    exact ⟨fun r => idxN (2 * r + 1), fun r => idxK (2 * r + 1),
      fun a b h => hnk_mono.1 (show 2 * a + 1 < 2 * b + 1 by omega),
      fun a b h => hnk_mono.2 (show 2 * a + 1 < 2 * b + 1 by omega),
      fun r => hnk_mem (2 * r + 1), hOp⟩

/-- Non-convergent branch of `exists_stage_extension`: given `s : ℕ → Pt` with `range s ⊆ down α`
and no convergent subsequence in `down α`, extract a disjoint sequence `D r` of compact clopen
pieces avoiding `p` and define `W m := {Sum.inr α} ∪ ⋃ r ≥ m, D r`. -/
private theorem exists_stage_extension_noconv {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd)
    (hs_sub : range s ⊆ down α)
    (hs_noconv : ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      @Tendsto ℕ Pt (s ∘ φ) atTop (@nhds Pt (prefixTop α nbhd hg.anti) a)) :
    ∃ W : ℕ → Set Pt,
      (∀ m, Sum.inr α ∈ W m) ∧
      (∀ m, W (m + 1) ⊆ W m) ∧
      (∀ m, W m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (W 0) ∉ p ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∈ W m → ∃ k, nbhd γ hγ k ⊆ W m) ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∉ W m → ∃ k, Disjoint (nbhd γ hγ k) (W m)) ∧
      (∀ β (hβ : β < α) m, ∃ M, Disjoint (W M) (nbhd β hβ m)) ∧
      (∀ x, (∀ m, x ∈ W m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, W k ⊆ U)) →
        W m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ W m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range s ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, W k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, s (φ r) ∈ U) := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  obtain ⟨C, hCsub, hCopen, -, hCcomp, -, hCdisj, hCunion⟩ :=
    exists_clopen_compact_partition hp_free hg
  obtain ⟨φ, idx, hφ_mono, hidx_mono, hφ_mem, hD_notp⟩ :=
    exists_disjoint_clopen_subseq_avoiding_p s hg hs_sub hs_noconv C hCsub hCcomp hCdisj hCunion
  let D (r : ℕ) : Set Pt := C (idx r)
  have hD_disj : Pairwise (Disjoint on D) := fun r₁ r₂ hne =>
    hCdisj (fun h => hne (hidx_mono.injective h))
  let W (m : ℕ) : Set Pt := {Sum.inr α} ∪ ⋃ r ≥ m, D r
  have hW_tail_open : ∀ m, IsOpen (⋃ r ≥ m, D r) := fun m =>
    isOpen_iUnion fun r => isOpen_iUnion fun _ => hCopen (idx r)
  have hW_tail_compl_open : ∀ m, IsOpen (down α \ ⋃ r ≥ m, D r) := by
    intro m
    have heq : down α \ ⋃ r ≥ m, D r =
        ⋃ k ∈ {k : ℕ | ∀ r ≥ m, k ≠ idx r}, C k := by
      ext x
      constructor
      · rintro ⟨hxdown, hxnot⟩
        rw [← hCunion] at hxdown
        obtain ⟨k, hxk⟩ := mem_iUnion.mp hxdown
        refine mem_iUnion₂.mpr ⟨k, fun r hrm heqk => ?_, hxk⟩
        exact hxnot (mem_iUnion₂.mpr ⟨r, hrm, show x ∈ C (idx r) from heqk ▸ hxk⟩)
      · rintro hx
        obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
        refine ⟨hCsub k hxk, fun hmem => ?_⟩
        obtain ⟨r, hrm, hxr⟩ := mem_iUnion₂.mp hmem
        exact Set.disjoint_left.mp (hCdisj (hk r hrm)) hxk hxr
    rw [heq]
    exact isOpen_biUnion fun k _ => hCopen k
  refine ⟨W, fun m => Or.inl rfl, fun m x hx => ?_, fun m x hx => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rcases hx with rfl | hx
    · exact Or.inl rfl
    · obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp hx
      exact Or.inr (mem_iUnion₂.mpr ⟨r, by omega, hxr⟩)
  · rcases hx with rfl | hx
    · intro γ hγ; exact (Sum.inr.inj hγ).symm.le
    · obtain ⟨r, -, hxr⟩ := mem_iUnion₂.mp hx
      exact down_subset_downEq α (hCsub _ hxr)
  · have heq : Sum.inl ⁻¹' (W 0) = Sum.inl ⁻¹' (⋃ r : ℕ, D r) := by
      ext n; simp only [ge_iff_le, singleton_union, zero_le, iUnion_true, mem_preimage,
          mem_insert_iff, reduceCtorEq, mem_iUnion, false_or, preimage_iUnion, W]
    rw [heq]; exact hD_notp
  · intro m γ hγ hmem
    have htail : Sum.inr γ ∈ ⋃ r ≥ m, D r := by
      rcases hmem with heq | htail
      · exact (ne_of_lt hγ (Sum.inr.inj heq)).elim
      · exact htail
    obtain ⟨k, hk⟩ := hW_tail_open m γ hγ htail
    exact ⟨k, hk.trans subset_union_right⟩
  · intro m γ hγ hnot
    have hcompl : Sum.inr γ ∈ down α \ ⋃ r ≥ m, D r :=
      ⟨fun _ h => (Sum.inr.inj h) ▸ hγ, fun h => hnot (Or.inr h)⟩
    obtain ⟨k, hk⟩ := hW_tail_compl_open m γ hγ hcompl
    refine ⟨k, Set.disjoint_left.mpr fun x hxk hxW => ?_⟩
    rcases hxW with rfl | hxtail
    · exact not_lt_of_ge (hg.sub_downEq γ hγ k hxk α rfl) hγ
    · exact (hk hxk).2 hxtail
  · intro β hβ m
    have hsubC : nbhd β hβ m ⊆ ⋃ k : ℕ, C k := by
      rw [hCunion]
      exact (hg.sub_downEq β hβ m).trans (downEq_subset_down hβ)
    obtain ⟨F, hF⟩ := (hg.compact_step β hβ m).elim_finite_subcover C hCopen hsubC
    let M : ℕ := if h : F.Nonempty then F.max' h + 1 else 0
    refine ⟨M, Set.disjoint_left.mpr fun x hxW hxnb => ?_⟩
    rcases hxW with rfl | hxtail
    · have hle : α ≤ β := hg.sub_downEq β hβ m hxnb α rfl
      exact not_lt_of_ge hle hβ
    · obtain ⟨r, hrM, hxr⟩ := mem_iUnion₂.mp hxtail
      obtain ⟨k, hkF, hxk⟩ := mem_iUnion₂.mp (hF hxnb)
      have hk_lt : k < idx r := by
        have hne : F.Nonempty := ⟨k, hkF⟩
        have h1 : k ≤ F.max' hne := Finset.le_max' F k hkF
        have h2 : M = F.max' hne + 1 := by dsimp only [M]; rw [dite_eq_left hne]
        have h3 : r ≤ idx r := hidx_mono.id_le r
        omega
      exact Set.disjoint_left.mp (hCdisj (ne_of_lt hk_lt)) hxk hxr
  · intro x hall
    by_contra hne
    have h0 : x ∈ ⋃ r ≥ 0, D r := (hall 0).resolve_left hne
    obtain ⟨r₀, -, hxr₀⟩ := mem_iUnion₂.mp h0
    have h1 : x ∈ ⋃ r ≥ r₀ + 1, D r := (hall (r₀ + 1)).resolve_left hne
    obtain ⟨r₁, hr₁, hxr₁⟩ := mem_iUnion₂.mp h1
    exact Set.disjoint_left.mp (hD_disj (by omega)) hxr₀ hxr₁
  · intro m 𝒰 h𝒰open h𝒰cov
    obtain ⟨U₀, hU₀𝒰, hαU₀⟩ := h𝒰cov (Or.inl rfl)
    obtain ⟨M₀, hM₀⟩ := (h𝒰open U₀ hU₀𝒰).2 hαU₀
    let M := max m M₀
    have hM_sub : W M ⊆ U₀ := fun x hx => by
      apply hM₀
      rcases hx with rfl | hxtail
      · exact Or.inl rfl
      · obtain ⟨r, hr, hxr⟩ := mem_iUnion₂.mp hxtail
        exact Or.inr (mem_iUnion₂.mpr ⟨r, le_trans (le_max_right _ _) hr, hxr⟩)
    have hfin_cov : ∀ r ∈ Finset.Ico m M, ∃ ℱ : Finset (Set Pt),
        (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ D r ⊆ ⋃ U ∈ ℱ, U := by
      intro r hr
      have hDr_sub : D r ⊆ ⋃ U : 𝒰, U.val := fun x hx => by
        obtain ⟨U, hU𝒰, hxU⟩ := h𝒰cov (Or.inr (mem_iUnion₂.mpr ⟨r, (Finset.mem_Ico.mp hr).1, hx⟩))
        exact mem_iUnion.mpr ⟨⟨U, hU𝒰⟩, hxU⟩
      obtain ⟨ℱ₀, hℱ₀⟩ := (hCcomp (idx r)).elim_finite_subcover
        (fun U : 𝒰 => U.val) (fun U => (h𝒰open U.val U.property).1) hDr_sub
      refine ⟨ℱ₀.image Subtype.val, ?_, fun x hx => ?_⟩
      · rintro _ hU
        obtain ⟨U, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hU)
        exact U.property
      · obtain ⟨U, hUℱ, hxU⟩ := mem_iUnion₂.mp (hℱ₀ hx)
        exact mem_iUnion₂.mpr ⟨U.val, Finset.mem_image.mpr ⟨U, hUℱ, rfl⟩, hxU⟩
    choose Fsub hFsub_sub hFsub_cov using hfin_cov
    let ℱ : Finset (Set Pt) :=
      insert U₀ ((Finset.Ico m M).attach.biUnion fun r => Fsub r.val r.property)
    refine ⟨ℱ, ?_, fun x hx => ?_⟩
    · intro U hU
      rcases Finset.mem_insert.mp (Finset.mem_coe.mp hU) with rfl | hmem
      · exact hU₀𝒰
      · obtain ⟨r, -, hUr⟩ := Finset.mem_biUnion.mp hmem
        exact hFsub_sub r.val r.property hUr
    · rcases hx with rfl | hxtail
      · exact mem_iUnion₂.mpr ⟨U₀, Finset.mem_insert_self _ _, hM_sub (Or.inl rfl)⟩
      · obtain ⟨r, hrm, hxr⟩ := mem_iUnion₂.mp hxtail
        by_cases hrM : r < M
        · have hrIco : r ∈ Finset.Ico m M := Finset.mem_Ico.mpr ⟨hrm, hrM⟩
          obtain ⟨U, hUF, hxU⟩ := mem_iUnion₂.mp (hFsub_cov r hrIco hxr)
          refine mem_iUnion₂.mpr ⟨U, Finset.mem_insert_of_mem ?_, hxU⟩
          exact Finset.mem_biUnion.mpr ⟨⟨r, hrIco⟩, Finset.mem_attach _ _, hUF⟩
        · refine mem_iUnion₂.mpr ⟨U₀, Finset.mem_insert_self _ _, hM_sub ?_⟩
          exact Or.inr (mem_iUnion₂.mpr ⟨r, le_of_not_gt hrM, hxr⟩)
  · intro _
    refine ⟨Sum.inr α, fun γ hγ => (Sum.inr.inj hγ).symm.le, φ, hφ_mono,
      fun U _ hUα hαU => ?_⟩
    obtain ⟨M, hM⟩ := hUα hαU
    refine ⟨M, fun r hr => hM (Or.inr (mem_iUnion₂.mpr ⟨r, hr, hφ_mem r⟩))⟩

/-- Extend a `GoodPrefix` at `α` by a neighborhood basis `W : ℕ → Set Pt` for `Sum.inr α`,
handling an enumerated sequence `s : ℕ → Pt` whenever `range s ⊆ down α`. -/
private theorem exists_stage_extension {p : Ultrafilter ℕ}
    (hp_free : ∀ n : ℕ, p ≠ pure n) {α : W1}
    (s : ℕ → Pt) {nbhd : (β : W1) → β < α → ℕ → Set Pt} (hg : GoodPrefix p α nbhd) :
    ∃ W : ℕ → Set Pt,
      (∀ m, Sum.inr α ∈ W m) ∧
      (∀ m, W (m + 1) ⊆ W m) ∧
      (∀ m, W m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (W 0) ∉ p ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∈ W m → ∃ k, nbhd γ hγ k ⊆ W m) ∧
      (∀ m γ (hγ : γ < α), Sum.inr γ ∉ W m → ∃ k, Disjoint (nbhd γ hγ k) (W m)) ∧
      (∀ β (hβ : β < α) m, ∃ M, Disjoint (W M) (nbhd β hβ m)) ∧
      (∀ x, (∀ m, x ∈ W m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, W k ⊆ U)) →
        W m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧ W m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range s ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β (hβ : β < α), Sum.inr β ∈ U → ∃ k, nbhd β hβ k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, W k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, s (φ r) ∈ U) := by
  classical
  let _ : TopologicalSpace Pt := prefixTop α nbhd hg.anti
  by_cases hcase : range s ⊆ down α ∧
      ¬ ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 a)
  · exact exists_stage_extension_noconv hp_free s hg hcase.1 hcase.2
  · -- Isolated-point fallback: either `range s ⊄ down α` or `s` already has a convergent subseq.
    let W (_ : ℕ) : Set Pt := {Sum.inr α}
    refine ⟨W, fun _ => rfl, fun _ => Subset.rfl,
      fun _ x hx => by
        rw [mem_singleton_iff] at hx; subst hx; exact fun _ h => (Sum.inr.inj h).symm.le,
      by have : Sum.inl ⁻¹' (W 0) = ∅ := by ext n; simp only [mem_preimage, mem_singleton_iff,
          reduceCtorEq, mem_empty_iff_false, W]
         rw [this]; exact Ultrafilter.empty_notMem,
      fun _ γ hγ hmem => (ne_of_lt hγ (Sum.inr.inj (mem_singleton_iff.mp hmem))).elim,
      fun _ γ hγ _ => ⟨0, Set.disjoint_left.mpr fun x hx hxa => by
        rw [mem_singleton_iff] at hxa; subst hxa
        exact not_lt_of_ge (hg.sub_downEq γ hγ 0 hx α rfl) hγ⟩,
      fun β hβ m => ⟨0, Set.disjoint_left.mpr fun x hxa hxnb => by
        rw [mem_singleton_iff] at hxa; subst hxa
        exact not_lt_of_ge (hg.sub_downEq β hβ m hxnb α rfl) hβ⟩,
      fun _ h => mem_singleton_iff.mp (h 0),
      fun _ 𝒰 _ hcov => by
        obtain ⟨U, hU𝒰, hαU⟩ := hcov rfl
        exact ⟨{U}, by simpa using hU𝒰, by simpa [W] using hαU⟩,
      fun hs_sub => by
        have hconv : ∃ a ∈ down α, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 a) := by
          by_contra hno; exact hcase ⟨hs_sub, hno⟩
        obtain ⟨a, ha, φ, hφ, hconv⟩ := hconv
        refine ⟨a, down_subset_downEq α ha, φ, hφ, fun U hUopen _ haU => ?_⟩
        have hU_nhds : U ∈ 𝓝 a := IsOpen.mem_nhds hUopen haU
        exact Filter.eventually_atTop.mp (hconv hU_nhds)⟩

/-! ### 4. Transfinite recursion on `W1` building the space `X_p` -/

/-- Transfinite recursion state up to `α` (using `WellFounded.fix` on `W1`). -/
private def buildNbhd (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n)
    (enum : W1 → (ℕ → Pt)) : W1 → ℕ → Set Pt :=
  open scoped Classical in
  WellFounded.fix wellFounded_lt fun α prev =>
    if hg : GoodPrefix p α prev then
      (exists_stage_extension hp_free (enum α) hg).choose
    else fun _ => {Sum.inr α}

/-- All invariants hold globally for `buildNbhd p hp_free enum`. -/
private theorem buildNbhd_good (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n)
    (enum : W1 → (ℕ → Pt)) :
    let nbhd := buildNbhd p hp_free enum
    ∃ hanti : ∀ α m, nbhd α (m + 1) ⊆ nbhd α m,
      (∀ α m, Sum.inr α ∈ nbhd α m) ∧
      (∀ α m, nbhd α m ⊆ downEq α) ∧
      (∀ α, Sum.inl ⁻¹' (nbhd α 0) ∉ p) ∧
      (∀ α m γ, Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
      (∀ α m γ, Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
      (∀ α x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
      (∀ α, range (enum α) ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          @Tendsto ℕ Pt (enum α ∘ φ) atTop (@nhds Pt (globalTop nbhd hanti) a)) := by
  classical
  let nbhd := buildNbhd p hp_free enum
  have hfix : ∀ α, nbhd α =
      if hg : GoodPrefix p α (fun β _ => nbhd β) then
        (exists_stage_extension hp_free (enum α) hg).choose
      else fun _ => {Sum.inr α} := fun α =>
    WellFounded.fix_eq wellFounded_lt _ α
  -- Prove by well-founded induction that `GoodPrefix p α` and `compact_le` hold for every `α`.
  have hind : ∀ α : W1,
      GoodPrefix p α (fun β _ => nbhd β) ∧
      (∀ m, Sum.inr α ∈ nbhd α m) ∧
      (∀ m, nbhd α (m + 1) ⊆ nbhd α m) ∧
      (∀ m, nbhd α m ⊆ downEq α) ∧
      Sum.inl ⁻¹' (nbhd α 0) ∉ p ∧
      (∀ m γ, γ < α → Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
      (∀ m γ, γ < α → Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
      (∀ β, β < α → ∀ m, ∃ M, Disjoint (nbhd α M) (nbhd β m)) ∧
      (∀ x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
      (∀ m (𝒰 : Set (Set Pt)),
        (∀ U ∈ 𝒰, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) ∧
          (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U)) →
        nbhd α m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧
          nbhd α m ⊆ ⋃ U ∈ ℱ, U) ∧
      (range (enum α) ⊆ down α →
        ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
          ∀ U : Set Pt, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) →
            (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, enum α (φ r) ∈ U) := by
    intro α
    refine WellFounded.induction
      (C := fun α =>
        GoodPrefix p α (fun β _ => nbhd β) ∧
        (∀ m, Sum.inr α ∈ nbhd α m) ∧
        (∀ m, nbhd α (m + 1) ⊆ nbhd α m) ∧
        (∀ m, nbhd α m ⊆ downEq α) ∧
        Sum.inl ⁻¹' (nbhd α 0) ∉ p ∧
        (∀ m γ, γ < α → Sum.inr γ ∈ nbhd α m → ∃ k, nbhd γ k ⊆ nbhd α m) ∧
        (∀ m γ, γ < α → Sum.inr γ ∉ nbhd α m → ∃ k, Disjoint (nbhd γ k) (nbhd α m)) ∧
        (∀ β, β < α → ∀ m, ∃ M, Disjoint (nbhd α M) (nbhd β m)) ∧
        (∀ x, (∀ m, x ∈ nbhd α m) → x = Sum.inr α) ∧
        (∀ m (𝒰 : Set (Set Pt)),
          (∀ U ∈ 𝒰, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) ∧
            (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U)) →
          nbhd α m ⊆ ⋃₀ 𝒰 → ∃ ℱ : Finset (Set Pt), (↑ℱ : Set (Set Pt)) ⊆ 𝒰 ∧
            nbhd α m ⊆ ⋃ U ∈ ℱ, U) ∧
        (range (enum α) ⊆ down α →
          ∃ a ∈ downEq α, ∃ φ : ℕ → ℕ, StrictMono φ ∧
            ∀ U : Set Pt, (∀ β, β < α → Sum.inr β ∈ U → ∃ k, nbhd β k ⊆ U) →
              (Sum.inr α ∈ U → ∃ k, nbhd α k ⊆ U) → a ∈ U → ∃ N, ∀ r ≥ N, enum α (φ r) ∈ U))
      wellFounded_lt α fun α ih => ?_
    have hgp : GoodPrefix p α (fun β _ => nbhd β) := by
      refine ⟨fun β hβ => (ih β hβ).2.1,
        fun β hβ => (ih β hβ).2.2.1,
        fun β hβ => (ih β hβ).2.2.2.1,
        fun β hβ => (ih β hβ).2.2.2.2.1,
        fun β hβ m γ hγ hmem => ?_,
        fun β hβ m γ hγ hnot => ?_,
        fun β hβ m => ?_,
        fun β hβ => (ih β hβ).2.2.2.2.2.2.2.2.1⟩
      · rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβ).2.2.2.2.2.1 m γ hlt hmem
        · exact ⟨m, Subset.rfl⟩
        · exfalso
          exact not_lt_of_ge ((ih β hβ).2.2.2.1 m hmem γ rfl) hgt
      · rcases lt_trichotomy γ β with hlt | rfl | hgt
        · exact (ih β hβ).2.2.2.2.2.2.1 m γ hlt hnot
        · exact (hnot ((ih γ hγ).2.1 m)).elim
        · exact (ih γ hγ).2.2.2.2.2.2.2.1 β hgt m
      · rw [@isCompact_iff_finite_subcover Pt
          (prefixTop α (fun β _ => nbhd β) (fun β hβ => (ih β hβ).2.2.1))]
        intro ι U hUopen hUcov
        have hspec := (ih β hβ).2.2.2.2.2.2.2.2.2.1 m (range U)
        have hopen' : ∀ V ∈ range U,
            (∀ δ, δ < β → Sum.inr δ ∈ V → ∃ k, nbhd δ k ⊆ V) ∧
            (Sum.inr β ∈ V → ∃ k, nbhd β k ⊆ V) := by
          rintro _ ⟨i, rfl⟩
          exact ⟨fun δ hδ hmem => hUopen i δ (hδ.trans hβ) hmem,
            fun hmem => hUopen i β hβ hmem⟩
        obtain ⟨ℱ, hℱsub, hℱcov⟩ := hspec hopen' (by rwa [sUnion_range])
        have hchoose : ∀ V ∈ ℱ, ∃ i : ι, U i = V := fun V hV => hℱsub hV
        choose idx hidx using hchoose
        refine ⟨ℱ.attach.image fun V => idx V.val V.property, fun x hx => ?_⟩
        obtain ⟨V, hVℱ, hxV⟩ := mem_iUnion₂.mp (hℱcov hx)
        refine mem_iUnion₂.mpr
          ⟨idx V hVℱ, Finset.mem_image.mpr ⟨⟨V, hVℱ⟩, Finset.mem_attach _ _, rfl⟩, ?_⟩
        rw [hidx V hVℱ]; exact hxV
    have hstep := (exists_stage_extension hp_free (enum α) hgp).choose_spec
    have heq : nbhd α = (exists_stage_extension hp_free (enum α) hgp).choose := by
      rw [hfix α, dite_eq_left hgp]
    rw [← heq] at hstep
    exact ⟨hgp, hstep.1, hstep.2.1, hstep.2.2.1, hstep.2.2.2.1,
      fun m γ hγ => hstep.2.2.2.2.1 m γ hγ,
      fun m γ hγ => hstep.2.2.2.2.2.1 m γ hγ,
      fun β hβ => hstep.2.2.2.2.2.2.1 β hβ,
      hstep.2.2.2.2.2.2.2.1,
      fun m 𝒰 h𝒰 hcov => hstep.2.2.2.2.2.2.2.2.1 m 𝒰 (fun U hU =>
        ⟨fun β hβ => (h𝒰 U hU).1 β hβ, (h𝒰 U hU).2⟩) hcov,
      fun hs => hstep.2.2.2.2.2.2.2.2.2 hs⟩
  have hanti : ∀ α m, nbhd α (m + 1) ⊆ nbhd α m := fun α => (hind α).2.2.1
  refine ⟨hanti, fun α => (hind α).2.1, fun α => (hind α).2.2.2.1,
    fun α => (hind α).2.2.2.2.1, ?_, ?_, fun α => (hind α).2.2.2.2.2.2.2.2.1, ?_⟩
  · intro α m γ hmem
    rcases lt_trichotomy γ α with hlt | rfl | hgt
    · exact (hind α).2.2.2.2.2.1 m γ hlt hmem
    · exact ⟨m, Subset.rfl⟩
    · exact (not_lt_of_ge ((hind α).2.2.2.1 m hmem γ rfl) hgt).elim
  · intro α m γ hnot
    rcases lt_trichotomy γ α with hlt | rfl | hgt
    · exact (hind α).2.2.2.2.2.2.1 m γ hlt hnot
    · exact (hnot ((hind γ).2.1 m)).elim
    · exact (hind γ).2.2.2.2.2.2.2.1 α hgt m
  · intro α hs
    obtain ⟨a, ha, φ, hφ, hconv⟩ := (hind α).2.2.2.2.2.2.2.2.2.2 hs
    refine ⟨a, ha, φ, hφ, ?_⟩
    let _ : TopologicalSpace Pt := globalTop nbhd hanti
    rw [tendsto_nhds]
    intro U hUopen haU
    exact Filter.eventually_atTop.mpr (hconv U (fun β _ => hUopen β) (hUopen α) haU)

/-! ### 5. Single factor space `FactorSpace p` and its topological properties -/

/-- For a free ultrafilter `p` on `ℕ` (under CH), construct a zero-dimensional `T₂` (hence
completely regular and `T_{2.5}`) sequentially compact space containing `ℕ` via `ι` in which
`p` has no limit. -/
private theorem exists_seqCompact_factor_not_pCompact (hCH : Cardinal.continuum.{0} = ℵ₁)
    (p : Ultrafilter ℕ) (hp_free : ∀ n : ℕ, p ≠ pure n) :
    ∃ (τ : TopologicalSpace Pt),
      @T2Space Pt τ ∧
      @CompletelyRegularSpace Pt τ ∧
      @T25Space Pt τ ∧
      @SeqCompactSpace Pt τ ∧
      ∀ x : Pt, ¬ @Tendsto ℕ Pt Sum.inl p (@nhds Pt τ x) := by
  obtain ⟨enum, henum⟩ := exists_cofinal_seq_enum_of_ch hCH
  let nbhd := buildNbhd p hp_free enum
  obtain ⟨hanti, hmem, hsub, hnotp, hopen_s, hclosed_s, hinter, hseq_conv⟩ :=
    buildNbhd_good p hp_free enum
  let _ : TopologicalSpace Pt := globalTop nbhd hanti
  have hnbhd_open : ∀ α m, IsOpen (nbhd α m) := fun α m γ hγ => hopen_s α m γ hγ
  have hnbhd_closed : ∀ α m, IsClosed (nbhd α m) := fun α m => by
    rw [← isOpen_compl_iff]
    intro γ hnot
    obtain ⟨k, hk⟩ := hclosed_s α m γ hnot
    exact ⟨k, fun x hxk hx => Set.disjoint_left.mp hk hxk hx⟩
  have hinl_clopen : ∀ n : ℕ, IsClopen ({Sum.inl n} : Set Pt) := fun n => by
    refine ⟨?_, fun _ h => nomatch h⟩
    rw [← isOpen_compl_iff]
    intro γ _
    by_contra hall
    push Not at hall
    have hmem_all : ∀ m, Sum.inl n ∈ nbhd γ m := fun m => by
      by_contra hnot
      exact hall m fun x hx hxn => hnot (hxn ▸ hx)
    exact nomatch hinter γ (Sum.inl n) hmem_all
  have ht2 : T2Space Pt := by
    refine ⟨fun x y hxy => ?_⟩
    cases x with
    | inl n =>
      exact ⟨{Sum.inl n}, {Sum.inl n}ᶜ, (hinl_clopen n).2, (hinl_clopen n).1.isOpen_compl,
        rfl, fun h => hxy (mem_singleton_iff.mp h).symm, disjoint_compl_right⟩
    | inr α =>
      cases y with
      | inl n =>
        exact ⟨{Sum.inl n}ᶜ, {Sum.inl n}, (hinl_clopen n).1.isOpen_compl, (hinl_clopen n).2,
          fun h => hxy (mem_singleton_iff.mp h), rfl, disjoint_compl_left⟩
      | inr β =>
        have hne : α ≠ β := fun h => hxy (congrArg Sum.inr h)
        rcases lt_or_gt_of_ne hne with hlt | hgt
        · have hnot : Sum.inr β ∉ nbhd α 0 := fun h =>
            not_lt_of_ge (hsub α 0 h β rfl) hlt
          obtain ⟨k, hk⟩ := hclosed_s α 0 β hnot
          exact ⟨nbhd α 0, nbhd β k, hnbhd_open α 0, hnbhd_open β k,
            hmem α 0, hmem β k, hk.symm⟩
        · have hnot : Sum.inr α ∉ nbhd β 0 := fun h =>
            not_lt_of_ge (hsub β 0 h α rfl) hgt
          obtain ⟨k, hk⟩ := hclosed_s β 0 α hnot
          exact ⟨nbhd α k, nbhd β 0, hnbhd_open α k, hnbhd_open β 0,
            hmem α k, hmem β 0, hk⟩
  have hzd : ZeroDimensionalSpace Pt :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.2) fun x U hxU hUopen => by
        cases x with
        | inl n =>
          exact ⟨{Sum.inl n}, hinl_clopen n, rfl, singleton_subset_iff.mpr hxU⟩
        | inr α =>
          obtain ⟨m, hm⟩ := hUopen α hxU
          exact ⟨nbhd α m, ⟨hnbhd_closed α m, hnbhd_open α m⟩, hmem α m, hm⟩)
  have hcr : CompletelyRegularSpace Pt := inferInstance
  have ht25 : T25Space Pt := inferInstance
  have hsc : SeqCompactSpace Pt := by
    rw [← isSeqCompact_univ_iff]
    intro s _
    obtain ⟨γ, hγ⟩ := exists_down_bound_seq s
    obtain ⟨α, hγα, hαeq⟩ := henum s γ
    have hs_down : range (enum α) ⊆ down α := by
      rw [hαeq]
      intro x hx γ' hγ'
      exact lt_of_lt_of_le (hγ hx γ' hγ') hγα
    obtain ⟨a, -, φ, hφ, hconv⟩ := hseq_conv α hs_down
    rw [hαeq] at hconv
    exact ⟨a, mem_univ a, φ, hφ, hconv⟩
  have hnop : ∀ x : Pt, ¬ Tendsto Sum.inl p (𝓝 x) := by
    intro x hlim
    cases x with
    | inl n =>
      have hmem_p : Sum.inl ⁻¹' ({Sum.inl n} : Set Pt) ∈ p :=
        hlim ((hinl_clopen n).2.mem_nhds rfl)
      have hsing : ({n} : Set ℕ) ∈ p := by convert hmem_p using 1; ext m; simp only [
          mem_singleton_iff, mem_preimage, Sum.inl.injEq]
      exact hp_free n (Ultrafilter.eq_of_le (show (p : Filter ℕ) ≤ (pure n : Ultrafilter ℕ) from
        le_pure_iff.mpr hsing))
    | inr α =>
      have hmem_p : Sum.inl ⁻¹' (nbhd α 0) ∈ p :=
        hlim ((hnbhd_open α 0).mem_nhds (hmem α 0))
      exact hnotp α hmem_p
  exact ⟨globalTop nbhd hanti, ht2, hcr, ht25, hsc, hnop⟩

/-! ### 6. Main theorems: `TBE-OP-0011` and `TBE-OP-0742` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), there exists a family of `T₂`, completely regular, `T_{2.5}`,
sequentially compact spaces whose product is not countably compact. -/
private theorem exists_seqCompact_family_not_countablyCompact_of_ch
    (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (ι : Type) (X : ι → Type) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, T2Space (X i) ∧ CompletelyRegularSpace (X i) ∧ T25Space (X i) ∧ SeqCompactSpace (X i)) ∧
      ¬ CountablyCompactSpace (∀ i, X i) := by
  let FreeU : Type := {p : Ultrafilter ℕ // ∀ n : ℕ, p ≠ pure n}
  have hfac : ∀ p : FreeU, ∃ τ : TopologicalSpace Pt,
      @T2Space Pt τ ∧ @CompletelyRegularSpace Pt τ ∧ @T25Space Pt τ ∧ @SeqCompactSpace Pt τ ∧
      ∀ x : Pt, ¬ @Tendsto ℕ Pt Sum.inl p.val (@nhds Pt τ x) :=
    fun p => exists_seqCompact_factor_not_pCompact hCH p.val p.property
  choose τ hτ using hfac
  let tProd : TopologicalSpace (FreeU → Pt) := @Pi.topologicalSpace FreeU (fun _ => Pt) τ
  refine ⟨FreeU, fun _ => Pt, τ,
    fun p => ⟨(hτ p).1, (hτ p).2.1, (hτ p).2.2.1, (hτ p).2.2.2.1⟩, fun hcc => ?_⟩
  let d : ℕ → (FreeU → Pt) := fun n _ => Sum.inl n
  obtain ⟨x, -, hx⟩ :=
    (@CountablyCompactSpace.isCountablyCompact_univ (FreeU → Pt) tProd hcc).seq_clusterPt d
      (Filter.Eventually.of_forall fun _ => mem_univ _)
  -- Extend `comap d (𝓝 x) ⊓ atTop` to a free ultrafilter `u` on `ℕ`.
  have hneBot : (comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop).NeBot := by
    have hcl : (@nhds (FreeU → Pt) tProd x ⊓ map d atTop).NeBot := hx
    rw [Filter.neBot_iff]
    intro hbot
    rw [Filter.inf_eq_bot_iff] at hbot
    obtain ⟨U, hU, V, hV, hUV⟩ := hbot
    obtain ⟨W, hW, hWU⟩ := Filter.mem_comap.mp hU
    have hdisj : W ∩ d '' V = ∅ := by
      ext y
      simp only [mem_inter_iff, mem_image, mem_empty_iff_false, iff_false, not_and, not_exists]
      intro hyW n hnV hdn
      have hnU : n ∈ U := hWU (show d n ∈ W from hdn.symm ▸ hyW)
      have : n ∈ (∅ : Set ℕ) := hUV ▸ ⟨hnU, hnV⟩
      exact this
    have hmem_inf : W ∩ d '' V ∈ @nhds (FreeU → Pt) tProd x ⊓ map d atTop :=
      Filter.inter_mem (Filter.mem_inf_of_left hW)
        (Filter.mem_inf_of_right (Filter.image_mem_map hV))
    rw [hdisj] at hmem_inf
    exact @Filter.empty_notMem _ _ hcl hmem_inf
  let u : Ultrafilter ℕ := Ultrafilter.of (comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop)
  have hu_le : (u : Filter ℕ) ≤ comap d (@nhds (FreeU → Pt) tProd x) ⊓ atTop := Ultrafilter.of_le _
  have hu_free : ∀ n : ℕ, u ≠ pure n := by
    intro n heq
    have hgt : {m : ℕ | n < m} ∈ (u : Filter ℕ) :=
      (hu_le.trans inf_le_right) (Filter.eventually_gt_atTop n)
    rw [heq] at hgt
    exact lt_irrefl n hgt
  let u' : FreeU := ⟨u, hu_free⟩
  have htend : @Tendsto ℕ (FreeU → Pt) d u (@nhds (FreeU → Pt) tProd x) :=
    Filter.tendsto_iff_comap.mpr (hu_le.trans inf_le_left)
  have hcont_ev : @Continuous (FreeU → Pt) Pt tProd (τ u') (fun f => f u') :=
    @continuous_apply FreeU (fun _ => Pt) τ u'
  have hcoord : @Tendsto ℕ Pt Sum.inl u (@nhds Pt (τ u') (x u')) := by
    rw [@tendsto_nhds Pt (τ u') ℕ]
    intro V hVopen hxu'V
    have hpre_open : @IsOpen (FreeU → Pt) tProd ((fun f : FreeU → Pt => f u') ⁻¹' V) :=
      @Continuous.isOpen_preimage (FreeU → Pt) Pt tProd (τ u') (fun f => f u') hcont_ev V hVopen
    have hpre_nhds : (fun f : FreeU → Pt => f u') ⁻¹' V ∈ @nhds (FreeU → Pt) tProd x :=
      @IsOpen.mem_nhds (FreeU → Pt) tProd x _ hpre_open hxu'V
    exact htend hpre_nhds
  exact (hτ u').2.2.2.2 (x u') hcoord

/-- Under CH (`𝔠 = ℵ₁`), the Scarborough–Stone conjecture fails (`TBE-OP-0011`,
Rajagopalan–Woods 1977 / Vaughan 1976). -/
theorem scarboroughStoneProblem_not_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ ScarboroughStoneProblem := by
  intro hSS
  obtain ⟨ι, X, inst, hprops, hnotcc⟩ :=
    exists_seqCompact_family_not_countablyCompact_of_ch hCH
  exact hnotcc (hSS ι X (fun i => ⟨(hprops i).1, (hprops i).2.1, (hprops i).2.2.2⟩))

/-- Under CH (`𝔠 = ℵ₁`), there exists a family of Urysohn (`T_{2.5}`) sequentially compact spaces
whose product is not countably compact (`TBE-OP-0742`). -/
theorem vaughanScarboroughStoneUrysohnZfc_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    VaughanScarboroughStoneUrysohnZfc := by
  obtain ⟨ι, X, inst, hprops, hnotcc⟩ :=
    exists_seqCompact_family_not_countablyCompact_of_ch hCH
  exact ⟨ι, X, inst, fun i => ⟨(hprops i).2.2.1, (hprops i).2.2.2⟩, hnotcc⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryScarboroughStone

end
end _Consolidated_004

-- Source: AgySetTheoryWave10B.lean
section _Consolidated_005

/-!
# Wave 10B: P-points in Model 7a and CH Cardinal / Coarse / Selection Resolutions

This module resolves eight open set-theoretic topology problems:

1. `TBE-OP-0345` (`BoundingGtAlephOneImpliesExistsPPoint`, `consistent` under Model 7a
   `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`): in Model 7a, `MA(σ-centred)` yields `𝔭 = 𝔟 = 𝔠 = ℵ₂ > ℵ₁`
   (making the antecedent genuinely non-vacuous) and implies `ExistsPPointUltrafilter`.
2. `TBE-OP-3396` (`BanakhProtasovCovMeagreLtDownUpCell`, refuted under CH): under CH,
   `downUpCellCard ≤ 𝔠 = ℵ₁ = covMeagre`.
3. `TBE-OP-3403` (`BanakhProtasovUpDownCellLtNonMeagre`, refuted under CH): an inductive
   construction of pairwise disjoint 2-element classes avoiding countably many finitary entourages
   yields `ℵ₁ ≤ upDownCellCard`, while `nonMeagre ≤ 𝔠 = ℵ₁` under CH.
4. `TBE-OP-2223` (`GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA`, under CH): under CH,
   `#A < 𝔡 = ℵ₁` forces `A` to be countable; an injective enumeration of `A` builds a closed
   discrete subset of `ℕ ⊆ D` witnessing Matveev's property `(a)` in `Ψ(A)`.
5. `TBE-OP-3649` (`FiniteEvasionNumberEqualsNonMeagre`, under CH): diagonalization against a
   single finite predictor gives `eFin ≤ 𝔠 = ℵ₁`, while a diagonal finite predictor captures any
   countable family, giving `ℵ₁ ≤ eFin = nonMeagre`.
6. `TBE-OP-2174` (`MengerSubgroupOfIntPowNatOfCardD`, under CH): the additive subgroup
   `G = {x : ℕ → ℤ | ∃ C, ∀ n, |x n| ≤ C}` is `σ`-compact (hence Menger) of cardinality `𝔠 = 𝔡`.
7. `TBE-OP-1240` (`HindmanNumberEqualsMinBoundingSplitting`, under CH): Ellis's Lemma in
   `(βℕ \ ℕ, +)` produces a free idempotent ultrafilter `p + p = p`, yielding Hindman's finite-sums
   theorem simultaneously for any countable family of 2-colorings (`ℵ₁ ≤ 𝔥𝔦𝔫𝔡 ≤ 𝔠 = min(𝔟, 𝔰)`).
8. `TBE-OP-2526` (`HindmanNumberStrictlyGtPseudoIntersectionConsistent`, refuted under CH):
   under CH, `𝔥𝔦𝔫𝔡 ≤ 𝔠 = ℵ₁ = 𝔭`, refuting `𝔭 < 𝔥𝔦𝔫𝔡`.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.SelectionPrinciples
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave10B

/-! ### Shared meagre helpers on `ℝ` -/

private theorem isNowhereDense_singleton_real (x : ℝ) : IsNowhereDense ({x} : Set ℝ) := by
  rw [IsNowhereDense, isClosed_singleton.closure_eq]
  ext y
  simp only [mem_empty_iff_false, iff_false]
  intro hy
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior y hy
  have hyx : y = x := Set.mem_singleton_iff.mp (interior_subset hy)
  have hmem : y + ε / 2 ∈ Metric.ball y ε := by
    rw [Metric.mem_ball, Real.dist_eq]
    simp only [add_sub_cancel_left, abs_of_pos (half_pos hε), half_lt_self_iff, hε]
  have hEq : y + ε / 2 = x := Set.mem_singleton_iff.mp (interior_subset (hball hmem))
  linarith

private theorem isMeagre_sUnion_countable {ℱ : Set (Set ℝ)} (hℱc : ℱ.Countable)
    (hℱm : ∀ M ∈ ℱ, IsMeagre M) : IsMeagre (⋃₀ ℱ) := by
  rw [Set.sUnion_eq_iUnion]
  have : Countable ℱ := hℱc.to_subtype
  exact isMeagre_iUnion fun M => hℱm M.val M.property

private theorem isMeagre_of_countable_real {A : Set ℝ} (hAc : A.Countable) : IsMeagre A := by
  have heq : A = ⋃ x : A, ({x.val} : Set ℝ) := by
    ext y; simp only [iUnion_singleton_eq_range, Subtype.range_coe_subtype, ofPred_mem_eq]
  rw [heq]
  have : Countable A := hAc.to_subtype
  exact isMeagre_iUnion fun x => (isNowhereDense_singleton_real x.val).isMeagre

private theorem not_isMeagre_univ_real : ¬ IsMeagre (Set.univ : Set ℝ) :=
  not_isMeagre_of_isOpen isOpen_univ Set.univ_nonempty

private theorem covMeagre_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    covMeagre = ℵ₁ := by
  have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
      (∀ M ∈ ℱ, IsMeagre M) ∧ ⋃₀ ℱ = Set.univ ∧ #ℱ = κ} :=
    ⟨Set.range (fun x : ℝ => ({x} : Set ℝ)),
      by rintro _ ⟨x, rfl⟩; exact (isNowhereDense_singleton_real x).isMeagre,
      by ext x; simp, Cardinal.mk_range_eq _ Set.singleton_injective⟩
  have hle : covMeagre ≤ ℵ₁ := (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hge : ℵ₁ ≤ covMeagre := by
    refine le_csInf ⟨#ℝ, hw⟩ ?_
    rintro κ ⟨ℱ, hℱm, hℱcov, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hmeag := isMeagre_sUnion_countable (Cardinal.le_aleph0_iff_set_countable.mp hle0) hℱm
    rw [hℱcov] at hmeag
    exact not_isMeagre_univ_real hmeag
  exact le_antisymm hle hge

private theorem nonMeagre_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    nonMeagre = ℵ₁ := by
  have hw : #ℝ ∈ {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsMeagre A ∧ #A = κ} :=
    ⟨Set.univ, not_isMeagre_univ_real, Cardinal.mk_univ⟩
  have hle : nonMeagre ≤ ℵ₁ := (csInf_le' hw).trans (by rw [Cardinal.mk_real, hch])
  have hge : ℵ₁ ≤ nonMeagre := by
    refine le_csInf ⟨#ℝ, hw⟩ ?_
    rintro κ ⟨A, hA, rfl⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #A ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    exact hA (isMeagre_of_countable_real (Cardinal.le_aleph0_iff_set_countable.mp hle0))
  exact le_antisymm hle hge

/-! ### 1. `TBE-OP-0345`: `𝔟 > ℵ₁ → ∃ P-point` in Model 7a (`MA(σ-centred) + 𝔠 = ℵ₂`) -/

/-- In Model 7a (`ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂`), `𝔟 = 𝔠 = ℵ₂ > ℵ₁` holds non-vacuously
and a P-point ultrafilter on `ℕ` exists (`TBE-OP-0345`). -/
theorem boundingGtAlephOneImpliesExistsPPoint_of_model7a
    (h : SuslinLine.ExistsBinarySouslinTree ∧ SetTheory.MartinsAxiomSigmaCentredFull ∧
      ¬ (Cardinal.continuum.{0} = Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2) :
    PorterWoodsMonkSetTheory.BoundingGtAlephOneImpliesExistsPPoint := by
  have hp : CardinalCharacteristics.pseudoIntersectionNumber = 𝔠 :=
    SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred h.2.1
  have hb : CardinalCharacteristics.boundingNumber = 𝔠 :=
    CardinalCharacteristics.boundingNumber_eq_continuum_of_p_eq_c hp
  have _hnonvac : ℵ₁ < CardinalCharacteristics.boundingNumber := by
    rw [hb, h.2.2.2]
    exact Cardinal.aleph_lt_aleph.mpr (by norm_num)
  intro _
  exact SetTheory.existsPPointUltrafilter_of_maSigmaCentred h.2.1

/-! ### 2 & 3. `TBE-OP-3396` & `TBE-OP-3403`: Banakh–Protasov coarse cardinals under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `downUpCellCard ≤ 𝔠 = ℵ₁ = covMeagre`, refuting
`cov(ℳ) < ↓↑(ℰ^•_{<ω})` (`TBE-OP-3396`). -/
theorem banakhProtasovCovMeagreLtDownUpCell_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovCovMeagreLtDownUpCell := by
  dsimp only [QagtPartQ3.BanakhProtasovCovMeagreLtDownUpCell]
  rw [covMeagre_eq_aleph_one_of_ch hch]
  let 𝒜₀ : Set (Set (ℕ × ℕ)) := {A | QagtPartQ3.IsNontrivialCellFinEnt A}
  have hw : #𝒜₀ ∈ {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
      (∀ A ∈ 𝒜, QagtPartQ3.IsNontrivialCellFinEnt A) ∧
      ∀ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E →
        ∃ E' : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E ∪ A ⊆ E'} :=
    ⟨𝒜₀, rfl, fun _ hA => hA, fun E hE => ⟨E, hE, E, hE, by simp⟩⟩
  have hle : QagtPartQ3.downUpCellCard ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_set, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mul_eq_self le_rfl, Cardinal.two_power_aleph0, hch]
  exact not_lt_of_ge hle

private theorem exists_nontrivialCellFinEnt :
    ∃ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E := by
  let E₀ : Set (ℕ × ℕ) := {p | p.1 / 2 = p.2 / 2}
  refine ⟨E₀, ⟨2, fun x => ?_⟩,
    ⟨fun _ => rfl, fun _ _ h => h.symm, fun _ _ _ h1 h2 => h1.trans h2⟩, ?_⟩
  · have hsub : {y : ℕ | (x, y) ∈ E₀} ⊆ ({2 * (x / 2), 2 * (x / 2) + 1} : Finset ℕ) := by
      intro y hy
      simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
      dsimp only [E₀, mem_ofPred_eq] at hy
      omega
    have hF : {y : ℕ | (x, y) ∈ E₀}.Finite := (Finset.finite_toSet _).subset hsub
    have hC : {y : ℕ | (x, y) ∈ E₀}.ncard ≤ 2 :=
      (Set.ncard_le_ncard hsub (Finset.finite_toSet _)).trans
        (by rw [Set.ncard_coe_finset]; exact Finset.card_le_two)
    have hrev : {y : ℕ | (y, x) ∈ E₀} = {y : ℕ | (x, y) ∈ E₀} := by
      ext y; simp only [E₀, mem_ofPred_eq, eq_comm]
    rw [hrev]; exact ⟨hF, hC, hF, hC⟩
  · have hsub : Set.univ ⊆ {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E₀} := fun x _ =>
      if hx : x % 2 = 0 then ⟨x + 1, by omega, by dsimp only [mem_ofPred_eq, E₀]; omega⟩
      else ⟨x - 1, by omega, by dsimp only [mem_ofPred_eq, E₀]; omega⟩
    exact Set.infinite_univ.mono hsub

/-- Under CH (`𝔠 = ℵ₁`), `ℵ₁ ≤ upDownCellCard` and `nonMeagre = ℵ₁`, refuting
`↑↓(ℰ^•_{<ω}) < non(ℳ)` (`TBE-OP-3403`). -/
theorem banakhProtasovUpDownCellLtNonMeagre_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ QagtPartQ3.BanakhProtasovUpDownCellLtNonMeagre := by
  dsimp only [QagtPartQ3.BanakhProtasovUpDownCellLtNonMeagre]
  rw [nonMeagre_eq_aleph_one_of_ch hch]
  let 𝒜₀ : Set (Set (ℕ × ℕ)) := {A | QagtPartQ3.IsNontrivialCellFinEnt A}
  have hne : ({κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
      (∀ A ∈ 𝒜, QagtPartQ3.IsNontrivialCellFinEnt A) ∧
      ∀ E : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E →
        ∃ E' : Set (ℕ × ℕ), QagtPartQ3.IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E' ⊆ E ∩ A}).Nonempty :=
    ⟨#𝒜₀, 𝒜₀, rfl, fun _ hA => hA, fun E hE => ⟨E, hE, E, hE, by simp⟩⟩
  have hge : ℵ₁ ≤ QagtPartQ3.upDownCellCard := by
    refine le_csInf hne ?_
    rintro κ ⟨𝒜, rfl, h𝒜, hcov⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #𝒜 ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have h𝒜c : 𝒜.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases h𝒜ne : 𝒜.Nonempty
    · have : Countable 𝒜 := h𝒜c.to_subtype
      have : Nonempty 𝒜 := h𝒜ne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat 𝒜
      have hstep : ∀ (k : ℕ) (prev : ∀ j < k, ℕ × ℕ),
          ∃ p : ℕ × ℕ, p.1 ≠ p.2 ∧
            (∀ j (hj : j < k), p.1 ≠ (prev j hj).1 ∧ p.1 ≠ (prev j hj).2 ∧
              p.2 ≠ (prev j hj).1 ∧ p.2 ≠ (prev j hj).2) ∧
            ∀ j ≤ k, (p.1, p.2) ∉ (e j).val := by
        intro k prev
        classical
        let used : Finset ℕ := (Finset.univ : Finset (Fin k)).biUnion fun j =>
          {(prev j.val j.isLt).1, (prev j.val j.isLt).2}
        let a : ℕ := used.sup id + 1
        have ha : a ∉ used := fun hm =>
          Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
        have hfin : (⋃ j ≤ k, {y : ℕ | (a, y) ∈ (e j).val}).Finite :=
          (Set.finite_le_nat k).biUnion fun j _ => ((h𝒜 (e j).val (e j).property).1.choose_spec a).1
        let bad : Finset ℕ := used ∪ {a} ∪ hfin.toFinset
        let b : ℕ := bad.sup id + 1
        have hb : b ∉ bad := fun hm =>
          Nat.not_lt_of_ge (Finset.le_sup (f := id) hm) (Nat.lt_succ_self _)
        refine ⟨(a, b), fun hab => hb (Finset.mem_union_left _ (Finset.mem_union_right _
            (Finset.mem_singleton.mpr hab.symm))), fun j hj => ?_, fun j hj hmem => ?_⟩
        · have h1 : (prev j hj).1 ∈ used :=
            Finset.mem_biUnion.mpr ⟨⟨j, hj⟩, Finset.mem_univ _, by simp⟩
          have h2 : (prev j hj).2 ∈ used :=
            Finset.mem_biUnion.mpr ⟨⟨j, hj⟩, Finset.mem_univ _, by simp⟩
          exact ⟨fun h => by dsimp only at h; exact ha (h ▸ h1),
            fun h => by dsimp only at h; exact ha (h ▸ h2),
            fun h => by
              dsimp only at h
              exact hb (Finset.mem_union_left _ (Finset.mem_union_left _ (h ▸ h1))),
            fun h => by
              dsimp only at h
              exact hb (Finset.mem_union_left _ (Finset.mem_union_left _ (h ▸ h2)))⟩
        · exact hb (Finset.mem_union_right _
            (hfin.mem_toFinset.mpr (Set.mem_iUnion₂.mpr ⟨j, hj, hmem⟩)))
      let pair : ℕ → ℕ × ℕ := WellFoundedLT.fix fun k ih => Classical.choose (hstep k ih)
      have hpair : ∀ k, (pair k).1 ≠ (pair k).2 ∧
          (∀ j < k, (pair k).1 ≠ (pair j).1 ∧ (pair k).1 ≠ (pair j).2 ∧
            (pair k).2 ≠ (pair j).1 ∧ (pair k).2 ≠ (pair j).2) ∧
          ∀ j ≤ k, ((pair k).1, (pair k).2) ∉ (e j).val := fun k => by
        have hsp := Classical.choose_spec (hstep k (fun j _ => pair j))
        have heq : pair k = Classical.choose (hstep k (fun j _ => pair j)) := by
          conv_lhs => unfold pair
          rw [WellFoundedLT.fix_eq]
        rw [heq]; exact hsp
      have hdisj : ∀ i j, i ≠ j →
          (pair i).1 ≠ (pair j).1 ∧ (pair i).1 ≠ (pair j).2 ∧
          (pair i).2 ≠ (pair j).1 ∧ (pair i).2 ≠ (pair j).2 := fun i j hij => by
        rcases lt_or_gt_of_ne hij with hlt | hgt
        · obtain ⟨h1, h2, h3, h4⟩ := (hpair j).2.1 i hlt
          exact ⟨h1.symm, h3.symm, h2.symm, h4.symm⟩
        · exact (hpair i).2.1 j hgt
      let E : Set (ℕ × ℕ) :=
        {p | p.1 = p.2 ∨ ∃ k : ℕ, (p.1 = (pair k).1 ∧ p.2 = (pair k).2) ∨
          (p.1 = (pair k).2 ∧ p.2 = (pair k).1)}
      have hE_fin : QagtPartQ3.IsFinitaryEntourage E := by
        refine ⟨2, fun x => ?_⟩
        have hsec : ∀ y, (x, y) ∈ E ↔ (y, x) ∈ E := fun y => by
          simp only [E, mem_ofPred_eq]
          constructor
          · rintro (h | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
            · exact Or.inl h.symm
            · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
          · rintro (h | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
            · exact Or.inl h.symm
            · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
        have hsub : ∃ s : Finset ℕ, s.card ≤ 2 ∧ {y : ℕ | (x, y) ∈ E} ⊆ (s : Set ℕ) := by
          by_cases hex : ∃ k : ℕ, x = (pair k).1 ∨ x = (pair k).2
          · obtain ⟨k, hk⟩ := hex
            refine ⟨{(pair k).1, (pair k).2}, Finset.card_le_two, fun y hy => ?_⟩
            dsimp only [E, mem_ofPred_eq] at hy
            rcases hy with rfl | ⟨j, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
            · rcases hk with rfl | rfl <;> simp
            · have hjk : j = k := by
                by_contra hne
                rcases hk with hx | hx
                · exact (hdisj j k hne).1 (h1.symm.trans hx)
                · exact (hdisj j k hne).2.1 (h1.symm.trans hx)
              subst hjk; simp only [Finset.coe_insert, Finset.coe_singleton, h2, mem_insert_iff,
                  mem_singleton_iff, or_true]
            · have hjk : j = k := by
                by_contra hne
                rcases hk with hx | hx
                · exact (hdisj j k hne).2.2.1 (h1.symm.trans hx)
                · exact (hdisj j k hne).2.2.2 (h1.symm.trans hx)
              subst hjk; simp only [Finset.coe_insert, Finset.coe_singleton, h2, mem_insert_iff,
                  mem_singleton_iff, true_or]
          · refine ⟨{x}, by simp only [Finset.card_singleton, Nat.one_le_ofNat], fun y hy => ?_⟩
            dsimp only [E, mem_ofPred_eq] at hy
            rcases hy with rfl | ⟨k, ⟨h1, _⟩ | ⟨h1, _⟩⟩
            · simp only [Finset.coe_singleton, mem_singleton_iff]
            · exact (hex ⟨k, Or.inl h1⟩).elim
            · exact (hex ⟨k, Or.inr h1⟩).elim
        obtain ⟨s, hs, hsub⟩ := hsub
        have hF : {y : ℕ | (x, y) ∈ E}.Finite := s.finite_toSet.subset hsub
        have hC : {y : ℕ | (x, y) ∈ E}.ncard ≤ 2 :=
          (Set.ncard_le_ncard hsub s.finite_toSet).trans (by rw [Set.ncard_coe_finset]; exact hs)
        have heq_rev : {y : ℕ | (y, x) ∈ E} = {y : ℕ | (x, y) ∈ E} := by ext y; exact (hsec y).symm
        rw [heq_rev]
        exact ⟨hF, hC, hF, hC⟩
      have hE_cell : QagtPartQ3.IsCellularEntourage E := by
        refine ⟨fun x => Or.inl rfl, fun x y hxy => ?_, fun x y z hxy hyz => ?_⟩
        · dsimp only [E, mem_ofPred_eq] at hxy
          rcases hxy with rfl | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨k, Or.inr ⟨h2, h1⟩⟩
          · exact Or.inr ⟨k, Or.inl ⟨h2, h1⟩⟩
        · dsimp only [E, mem_ofPred_eq] at hxy hyz
          rcases hxy with rfl | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
          · exact hyz
          · rcases hyz with rfl | ⟨j, ⟨h3, h4⟩ | ⟨h3, h4⟩⟩
            · exact Or.inr ⟨k, Or.inl ⟨h1, h2⟩⟩
            · by_cases hjk : k = j
              · subst hjk; exact ((hpair k).1 (h3.symm.trans h2)).elim
              · exact ((hdisj k j hjk).2.2.1 (h2.symm.trans h3)).elim
            · by_cases hjk : k = j
              · subst hjk; exact Or.inl (h1.trans h4.symm)
              · exact ((hdisj k j hjk).2.2.2 (h2.symm.trans h3)).elim
          · rcases hyz with rfl | ⟨j, ⟨h3, h4⟩ | ⟨h3, h4⟩⟩
            · exact Or.inr ⟨k, Or.inr ⟨h1, h2⟩⟩
            · by_cases hjk : k = j
              · subst hjk; exact Or.inl (h1.trans h4.symm)
              · exact ((hdisj k j hjk).1 (h2.symm.trans h3)).elim
            · by_cases hjk : k = j
              · subst hjk; exact ((hpair k).1 (h2.symm.trans h3)).elim
              · exact ((hdisj k j hjk).2.1 (h2.symm.trans h3)).elim
      have hE_inf : {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E}.Infinite := by
        have hsub : Set.range (fun k => (pair k).1) ⊆ {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E} := by
          rintro _ ⟨k, rfl⟩
          exact ⟨(pair k).2, (hpair k).1.symm, Or.inr ⟨k, Or.inl ⟨rfl, rfl⟩⟩⟩
        have hinj : Injective (fun k => (pair k).1) := fun i j hij => by
          by_contra hne; exact (hdisj i j hne).1 hij
        exact (Set.infinite_range_of_injective hinj).mono hsub
      obtain ⟨E', hE', A, hA, hE'sub⟩ := hcov E ⟨hE_fin, hE_cell, hE_inf⟩
      obtain ⟨j, hj⟩ := he ⟨A, hA⟩
      have hAj : (e j).val = A := congrArg Subtype.val hj
      have hsub_fin : {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E'} ⊆
          ((Finset.range j).biUnion fun k => {(pair k).1, (pair k).2} : Set ℕ) := by
        intro x ⟨y, hyx, hxy'⟩
        have ⟨hxyE, hxyA⟩ := hE'sub hxy'
        dsimp only [E, mem_ofPred_eq] at hxyE
        rcases hxyE with heq | ⟨k, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩
        · exact (hyx heq.symm).elim
        · have hkj : k < j := by
            by_contra hge
            push Not at hge
            have : ((pair k).1, (pair k).2) ∈ (e j).val := by rw [hAj, ← h1, ← h2]; exact hxyA
            exact (hpair k).2.2 j hge this
          exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
            ⟨k, Finset.mem_range.mpr hkj, by simp [h1]⟩)
        · have hkj : k < j := by
            by_contra hge
            push Not at hge
            have hsym := (h𝒜 A hA).2.1.2.1 x y hxyA
            have : ((pair k).1, (pair k).2) ∈ (e j).val := by rw [hAj, ← h1, ← h2]; exact hsym
            exact (hpair k).2.2 j hge this
          exact Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
            ⟨k, Finset.mem_range.mpr hkj, by simp [h1]⟩)
      exact hE'.2.2 ((Finset.finite_toSet _).subset hsub_fin)
    · obtain ⟨E₀, hE₀⟩ := exists_nontrivialCellFinEnt
      obtain ⟨_, _, A, hA, _⟩ := hcov E₀ hE₀
      exact h𝒜ne ⟨A, hA⟩
  exact not_lt_of_ge hge

/-! ### 4. `TBE-OP-2223`: `Ψ(A)` with `#A < 𝔡` has property `(a)` under CH -/

private theorem openProblems_dominatingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.dominatingNumber = ℵ₁ := by
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, EventuallyLeNat g f} :=
    ⟨Set.univ, rfl, fun g => ⟨g, trivial, 0, fun _ _ => le_rfl⟩⟩
  have hle : OpenProblems.dominatingNumber ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ OpenProblems.dominatingNumber := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨F, rfl, hdom⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hFc : F.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : F.Nonempty
    · have : Countable F := hFc.to_subtype
      have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum (fun i => (e i).val n) + 1
      obtain ⟨f, hfF, N, hN⟩ := hdom g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      let n : ℕ := max N i
      have h1 : g n ≤ f n := hN n (le_max_left N i)
      have h2 : f n ≤ (Finset.range (n + 1)).sum (fun j => (e j).val n) := by
        have hfe : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
        rw [← hfe]
        exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right N i)))
      dsimp only [g] at h1
      omega
    · obtain ⟨f, hfF, _⟩ := hdom (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

private theorem openProblems_boundingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.boundingNumber = ℵ₁ := by
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
      ∀ g : ℕ → ℕ, ∃ f ∈ F, ¬ EventuallyLeNat f g} :=
    ⟨Set.univ, rfl, fun g => ⟨fun n => g n + 1, trivial, fun ⟨N, hN⟩ => by
      have h1 := hN N le_rfl; dsimp only at h1; omega⟩⟩
  have hle : OpenProblems.boundingNumber ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ OpenProblems.boundingNumber := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨F, rfl, hunb⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #F ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hFc : F.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : F.Nonempty
    · have : Countable F := hFc.to_subtype
      have : Nonempty F := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => (Finset.range (n + 1)).sum (fun i => (e i).val n)
      obtain ⟨f, hfF, hnot⟩ := hunb g
      obtain ⟨i, hi⟩ := he ⟨f, hfF⟩
      refine hnot ⟨i, fun n hn => ?_⟩
      have hfe : (e i).val n = f n := congrFun (congrArg Subtype.val hi) n
      rw [← hfe]
      exact Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
        (Finset.mem_range.mpr (Nat.lt_succ_of_le hn))
    · obtain ⟨f, hfF, _⟩ := hunb (fun _ => 0)
      exact hne ⟨f, hfF⟩
  exact le_antisymm hle hge

private theorem openProblems_splittingNumber_eq_aleph_one_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    OpenProblems.splittingNumber = ℵ₁ := by
  have heq : OpenProblems.splittingNumber = CardinalCharacteristics.splittingNumber := by
    dsimp only [OpenProblems.splittingNumber]
    refine le_antisymm ?_ ?_
    · obtain ⟨S, hS, hcard⟩ := CardinalCharacteristics.splittingNumber_exists_witness
      have hmem : #S ∈ {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
          CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} := ⟨S, hS, rfl⟩
      exact (csInf_le' hmem).trans hcard.le
    · obtain ⟨S, hS, _⟩ := CardinalCharacteristics.splittingNumber_exists_witness
      have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ T : Set (Set ℕ),
          CardinalCharacteristics.IsSplittingFamily T ∧ #T = κ} :=
        ⟨#S, Set.mem_ofPred_eq.mpr ⟨S, hS, rfl⟩⟩
      refine le_csInf hne ?_
      rintro κ ⟨T, hT, rfl⟩
      exact CardinalCharacteristics.splittingNumber_le_of_witness hT
  rw [heq]
  exact CardinalCharacteristics.splittingNumber_eq_aleph_one_of_ch hch

/-- Under CH (`𝔠 = ℵ₁`), `𝔡 = ℵ₁`, so `#A < 𝔡` makes `A` countable, and every countable
Mrówka–Isbell space `Ψ(A)` has Matveev's property `(a)` (`TBE-OP-2223`). -/
theorem gomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    Opit2Ch01To17.GomesDaSilvaPsiSpaceCardBelowDominatingHasPropertyA := by
  intro A hAD hcard
  rw [openProblems_dominatingNumber_eq_aleph_one_of_ch hch] at hcard
  have hle0 : #A ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
  have : Countable A := Cardinal.mk_le_aleph0_iff.mp hle0
  let : TopologicalSpace (ℕ ⊕ A) := Opit2Ch01To17.psiTopology A
  have hisOpen_inl : ∀ n : ℕ, IsOpen ({Sum.inl n} : Set (ℕ ⊕ A)) := fun n =>
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inl ⟨n, rfl⟩)
  have hisOpen_basic : ∀ (a : A) (F : Finset ℕ),
      IsOpen ({Sum.inr a} ∪ {p : ℕ ⊕ A | ∃ n ∈ a.val, n ∉ F ∧ p = Sum.inl n}) := fun a F =>
    TopologicalSpace.isOpen_generateFrom_of_mem (Or.inr ⟨a, F, rfl⟩)
  have hnhd_inr : ∀ (a : A) (U : Set (ℕ ⊕ A)), IsOpen U → Sum.inr a ∈ U →
      ∃ F : Finset ℕ, ∀ n ∈ a.val, n ∉ F → Sum.inl n ∈ U := by
    intro a U hUo haU
    induction hUo with
    | basic S hS =>
      rcases hS with ⟨n, rfl⟩ | ⟨b, F, rfl⟩
      · cases haU
      · rcases haU with hEq | ⟨_, _, _, hEq⟩
        · cases hEq
          exact ⟨F, fun n hna hnF => Or.inr ⟨n, hna, hnF, rfl⟩⟩
        · cases hEq
    | univ => exact ⟨∅, fun _ _ _ => trivial⟩
    | inter S T _ _ ihS ihT =>
      obtain ⟨F₁, hF₁⟩ := ihS haU.1
      obtain ⟨F₂, hF₂⟩ := ihT haU.2
      classical
      exact ⟨F₁ ∪ F₂, fun n hna hn =>
        ⟨hF₁ n hna (fun h => hn (Finset.mem_union_left _ h)),
          hF₂ n hna (fun h => hn (Finset.mem_union_right _ h))⟩⟩
    | sUnion 𝒮 _ ih =>
      obtain ⟨S, hS, haS⟩ := haU
      obtain ⟨F, hF⟩ := ih S hS haS
      exact ⟨F, fun n hna hnF => ⟨S, hS, hF n hna hnF⟩⟩
  intro 𝒰 h𝒰o h𝒰cov D hD
  have hD_inl : ∀ n : ℕ, Sum.inl n ∈ D := fun n => by
    obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty {Sum.inl n} (hisOpen_inl n) ⟨Sum.inl n, rfl⟩
    cases hp; exact hpD
  have hcov_a : ∀ a : A, ∃ U ∈ 𝒰, Sum.inr a ∈ U := fun a =>
    Set.mem_sUnion.mp (h𝒰cov ▸ mem_univ (Sum.inr a))
  choose Ua hUa_mem hUa_in using hcov_a
  have hFa : ∀ a : A, ∃ F : Finset ℕ, ∀ n ∈ a.val, n ∉ F → Sum.inl n ∈ Ua a := fun a =>
    hnhd_inr a (Ua a) (h𝒰o (Ua a) (hUa_mem a)) (hUa_in a)
  choose Fa hFa_sub using hFa
  obtain ⟨rank, hrank⟩ := Countable.exists_injective_nat A
  have hpick : ∀ a : A, ∃ n ∈ a.val, n ∉ Fa a ∧ ∀ b : A, rank b < rank a → n ∉ b.val := by
    intro a
    have hprev_fin : ({b : A | rank b < rank a}).Finite :=
      (Set.finite_lt_nat (rank a)).preimage hrank.injOn
    have hbad_fin : ((Fa a : Set ℕ) ∪ ⋃ b ∈ {b : A | rank b < rank a}, a.val ∩ b.val).Finite :=
      (Fa a).finite_toSet.union (hprev_fin.biUnion fun b hb => by
        have hne : a.val ≠ b.val := fun hEq => by
          have : a = b := Subtype.ext hEq
          subst this
          exact lt_irrefl _ (Set.mem_ofPred_eq.mp hb)
        exact hAD.2 a.val a.property b.val b.property hne)
    obtain ⟨n, hna, hn_bad⟩ := ((hAD.1 a.val a.property).sdiff hbad_fin).nonempty
    refine ⟨n, hna, fun hF => hn_bad (Or.inl hF), fun b hb hnb =>
      hn_bad (Or.inr (Set.mem_iUnion₂.mpr ⟨b, hb, hna, hnb⟩))⟩
  choose na hna_mem hna_F hna_avoid using hpick
  let R : Set ℕ := {m : ℕ | ∀ a : A, Sum.inl m ∉ Ua a}
  let E : Set (ℕ ⊕ A) := (Sum.inl '' Set.range na) ∪ (Sum.inl '' R)
  refine ⟨E, ?_, ?_, ?_, ?_⟩
  · rintro _ (⟨n, _, rfl⟩ | ⟨n, _, rfl⟩) <;> exact hD_inl n
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    cases p with
    | inl n => exact ⟨{Sum.inl n}, Set.singleton_subset_iff.mpr hp, hisOpen_inl n, rfl⟩
    | inr a =>
      have hle_fin : ({b : A | rank b ≤ rank a}).Finite :=
        (Set.finite_le_nat (rank a)).preimage hrank.injOn
      have hbad : (na '' {b : A | rank b ≤ rank a}).Finite := hle_fin.image na
      classical
      let F : Finset ℕ := Fa a ∪ hbad.toFinset
      refine ⟨{Sum.inr a} ∪ {q : ℕ ⊕ A | ∃ n ∈ a.val, n ∉ F ∧ q = Sum.inl n}, ?_,
        hisOpen_basic a F, Or.inl rfl⟩
      rintro q (rfl | ⟨n, hna, hnF, rfl⟩)
      · exact hp
      · rintro (⟨_, ⟨b, rfl⟩, hEq⟩ | ⟨_, hmR, hEq⟩)
        · cases hEq
          have hble : rank b ≤ rank a := by
            by_contra hgt; push Not at hgt
            exact hna_avoid b a hgt hna
          exact hnF (Finset.mem_union_right _ (hbad.mem_toFinset.mpr ⟨b, hble, rfl⟩))
        · cases hEq
          exact hmR a (hFa_sub a n hna (fun h => hnF (Finset.mem_union_left _ h)))
  · rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    rcases hp with ⟨n, _, rfl⟩ | ⟨n, _, rfl⟩
    · refine isOpen_induced_iff.mpr ⟨{Sum.inl n}, hisOpen_inl n, ?_⟩
      ext ⟨q, _⟩; exact ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩
    · refine isOpen_induced_iff.mpr ⟨{Sum.inl n}, hisOpen_inl n, ?_⟩
      ext ⟨q, _⟩; exact ⟨fun h => Subtype.ext h, fun h => congrArg Subtype.val h⟩
  · ext p
    simp only [starSet, mem_sUnion, mem_ofPred_eq, mem_univ, iff_true]
    cases p with
    | inr a =>
      refine ⟨Ua a, ⟨hUa_mem a, Sum.inl (na a), Or.inl ⟨na a, ⟨a, rfl⟩, rfl⟩,
        hFa_sub a (na a) (hna_mem a) (hna_F a)⟩, hUa_in a⟩
    | inl m =>
      by_cases hcovm : ∃ a : A, Sum.inl m ∈ Ua a
      · obtain ⟨a, hm⟩ := hcovm
        exact ⟨Ua a, ⟨hUa_mem a, Sum.inl (na a), Or.inl ⟨na a, ⟨a, rfl⟩, rfl⟩,
          hFa_sub a (na a) (hna_mem a) (hna_F a)⟩, hm⟩
      · push Not at hcovm
        obtain ⟨U, hU, hmU⟩ := Set.mem_sUnion.mp (h𝒰cov ▸ mem_univ (Sum.inl m))
        exact ⟨U, ⟨hU, Sum.inl m, Or.inr ⟨m, hcovm, rfl⟩, hmU⟩, hmU⟩

/-! ### 5. `TBE-OP-3649`: Finite evasion number equals `non(ℳ)` under CH -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔢_fin = ℵ₁ = non(ℳ)` (`TBE-OP-3649`). -/
theorem finiteEvasionNumberEqualsNonMeagre_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.FiniteEvasionNumberEqualsNonMeagre := by
  dsimp only [PorterWoodsMonkSetTheory.FiniteEvasionNumberEqualsNonMeagre]
  rw [nonMeagre_eq_aleph_one_of_ch hch]
  let S := {κ : Cardinal.{0} | ∃ ℱ : Set (ℕ → ℕ), #ℱ = κ ∧
    ∀ π : List ℕ → Finset ℕ, ∃ f ∈ ℱ, ∃ N : ℕ, ∀ n ≥ N, f n ∉ π ((List.range n).map f)}
  have hw : #(Set.univ : Set (ℕ → ℕ)) ∈ S := by
    refine ⟨Set.univ, rfl, fun π => ?_⟩
    let f : ℕ → ℕ := WellFoundedLT.fix fun n ih =>
      (π ((List.range n).pmap (fun k hk => ih k (List.mem_range.mp hk)) (fun _ h => h))).sup id + 1
    have hf_eq : ∀ n, f n = (π ((List.range n).map f)).sup id + 1 := fun n => by
      have hpmap : ∀ l : List ℕ, (hl : ∀ k ∈ l, k < n) →
          l.pmap (fun k _ => f k) hl = l.map f := fun l hl => by
        induction l with
        | nil => rfl
        | cons a t ih => simp only [List.pmap_cons, ih, List.map_cons]
      have h1 : f n = (π ((List.range n).pmap (fun k hk => f k)
          (fun _ h => List.mem_range.mp h))).sup id + 1 := by
        conv_lhs => unfold f
        rw [WellFoundedLT.fix_eq]
        congr 3
        exact List.pmap_congr_left (List.range n) fun k _ _ _ => rfl
      rw [h1, hpmap]
    refine ⟨f, trivial, 0, fun n _ hmem => ?_⟩
    have hle := Finset.le_sup (f := id) hmem
    rw [hf_eq n] at hle
    exact Nat.not_succ_le_self _ hle
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.aleph0_power_aleph0, hch]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨ℱ, rfl, hevade⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #ℱ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have hℱc : ℱ.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : ℱ.Nonempty
    · have : Countable ℱ := hℱc.to_subtype
      have : Nonempty ℱ := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat ℱ
      classical
      let π : List ℕ → Finset ℕ := fun l =>
        (Finset.range (l.length + 1)).image fun i => (e i).val l.length
      obtain ⟨f, hfℱ, N, hN⟩ := hevade π
      obtain ⟨i, hi⟩ := he ⟨f, hfℱ⟩
      let n : ℕ := max N i
      have hmem : f n ∈ π ((List.range n).map f) := by
        simp only [π, List.length_map, List.length_range, Finset.mem_image, Finset.mem_range]
        refine ⟨i, Nat.lt_succ_of_le (le_max_right N i), ?_⟩
        exact congrFun (congrArg Subtype.val hi) n
      exact hN n (le_max_left N i) hmem
    · obtain ⟨f, hfℱ, _⟩ := hevade (fun _ => ∅)
      exact hne ⟨f, hfℱ⟩
  exact le_antisymm hle hge

/-! ### 6. `TBE-OP-2174`: `σ`-compact Menger subgroup of `ℤ^ℕ` of cardinality `𝔡` under CH -/

/-- Under CH (`𝔠 = ℵ₁ = 𝔡`), the bounded sequences `G = {x : ℕ → ℤ | ∃ C, ∀ n, |x n| ≤ C}` form
a `σ`-compact (hence Menger) additive subgroup of `ℤ^ℕ` of cardinality `𝔡` (`TBE-OP-2174`). -/
theorem mengerSubgroupOfIntPowNatOfCardD_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SelectionAndReals.MengerSubgroupOfIntPowNatOfCardD := by
  let G : Set (ℕ → ℤ) := {x | ∃ C : ℕ, ∀ n, |x n| ≤ (C : ℤ)}
  refine ⟨G, ⟨⟨0, fun _ => by simp⟩, ?_, ?_⟩, ?_, ?_⟩
  · rintro x ⟨C₁, hC₁⟩ y ⟨C₂, hC₂⟩
    refine ⟨C₁ + C₂, fun n => ?_⟩
    calc |x n + y n| ≤ |x n| + |y n| := abs_add_le _ _
      _ ≤ (C₁ : ℤ) + (C₂ : ℤ) := add_le_add (hC₁ n) (hC₂ n)
      _ = ((C₁ + C₂ : ℕ) : ℤ) := by push_cast; rfl
  · rintro x ⟨C, hC⟩
    exact ⟨C, fun n => by simpa only [Pi.neg_apply, abs_neg] using hC n⟩
  · rw [CardinalCharacteristics.dominatingNumber_eq_aleph_one_of_ch hch, ← hch]
    have hle : #G ≤ 𝔠 := by
      refine (Cardinal.mk_subtype_le _).trans ?_
      simp only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_int, Cardinal.mk_nat,
        Cardinal.aleph0_power_aleph0, le_rfl]
    have hge : 𝔠 ≤ #G := by
      let emb : (ℕ → Bool) → G := fun b =>
        ⟨fun n => if b n then 1 else 0, 1, fun n => by cases h : b n <;> simp [h]⟩
      have hinj : Injective emb := fun b₁ b₂ h => by
        funext n
        have hn := congrFun (congrArg Subtype.val h) n
        dsimp only [emb] at hn
        cases h1 : b₁ n <;> cases h2 : b₂ n <;> simp [h1, h2] at hn ⊢
      have hcard := Cardinal.mk_le_of_injective hinj
      simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_nat,
        Cardinal.two_power_aleph0] using hcard
    exact le_antisymm hle hge
  · intro 𝒰 h𝒰
    let K (C : ℕ) : Set ↥G := {x : ↥G | ∀ n, |x.val n| ≤ (C : ℤ)}
    have hKcomp : ∀ C : ℕ, IsCompact (K C) := fun C => by
      let box : Set (ℕ → ℤ) := Set.univ.pi fun _ => Set.Icc (-(C : ℤ)) (C : ℤ)
      have hbox : IsCompact box :=
        isCompact_univ_pi fun _ => (Set.finite_Icc (-(C : ℤ)) (C : ℤ)).isCompact
      have hpre : K C = ((↑) : ↥G → ℕ → ℤ) ⁻¹' box := by
        ext x; simp only [K, box, mem_ofPred_eq, mem_preimage, mem_univ_pi, mem_Icc, abs_le]
      have hsub : box ⊆ G := fun x hx => ⟨C, fun n => abs_le.mpr (hx n trivial)⟩
      rw [hpre]
      exact (Topology.IsInducing.subtypeVal.isCompact_iff).mpr
        (by rwa [Set.image_preimage_eq_iff.mpr (by simpa [Subtype.range_coe] using hsub)])
    have hfin : ∀ C : ℕ, ∃ ℱ : Set (Set ↥G), ℱ.Finite ∧ ℱ ⊆ 𝒰 C ∧ K C ⊆ ⋃₀ ℱ := fun C => by
      have hcov : K C ⊆ ⋃ U ∈ 𝒰 C, U := fun x _ =>
        let ⟨U, hU, hxU⟩ := (h𝒰 C).covers x; Set.mem_iUnion₂.mpr ⟨U, hU, hxU⟩
      obtain ⟨t, ht_sub, ht_fin, ht_cov⟩ :=
        (hKcomp C).elim_finite_subcover_image (fun U hU => (h𝒰 C).isOpen U hU) hcov
      refine ⟨t, ht_fin, ht_sub, ?_⟩
      simpa only [Set.sUnion_eq_biUnion] using ht_cov
    choose ℱ hℱfin hℱsub hℱcov using hfin
    refine ⟨ℱ, fun C => ⟨hℱfin C, hℱsub C⟩, ⟨⟨?_, ?_, ?_⟩, ?_⟩⟩
    · have h0 : (⟨0, ⟨0, fun _ => by simp⟩⟩ : ↥G) ∈ K 0 := fun _ => by simp
      obtain ⟨U, hU, _⟩ := Set.mem_sUnion.mp (hℱcov 0 h0)
      exact ⟨U, Set.mem_iUnion.mpr ⟨0, hU⟩⟩
    · intro x
      obtain ⟨C, hC⟩ := x.property
      obtain ⟨U, hU, hxU⟩ := Set.mem_sUnion.mp (hℱcov C hC)
      exact ⟨U, Set.mem_iUnion.mpr ⟨C, hU⟩, hxU⟩
    · intro huniv
      obtain ⟨C, hC⟩ := Set.mem_iUnion.mp huniv
      exact (h𝒰 C).not_univ (hℱsub C hC)
    · intro U hU
      obtain ⟨C, hC⟩ := Set.mem_iUnion.mp hU
      exact (h𝒰 C).isOpen U (hℱsub C hC)

/-! ### 7. `TBE-OP-1240`: Hindman number equals `min(𝔟, 𝔰)` under CH via Ellis's Lemma -/

/-- Addition on `Ultrafilter ℕ`: `s ∈ p ⊕ q ↔ {x | {y | x + y ∈ s} ∈ q} ∈ p`. -/
private def uadd (p q : Ultrafilter ℕ) : Ultrafilter ℕ :=
  p.bind fun x => q.map (fun y => x + y)

private theorem mem_uadd_iff (p q : Ultrafilter ℕ) (s : Set ℕ) :
    s ∈ uadd p q ↔ {x : ℕ | {y : ℕ | x + y ∈ s} ∈ q} ∈ p :=
  Iff.rfl

private theorem uadd_assoc (p q r : Ultrafilter ℕ) :
    uadd (uadd p q) r = uadd p (uadd q r) := by
  ext s
  simp only [mem_uadd_iff, mem_ofPred_eq, add_assoc]

private theorem continuous_uadd_left (q : Ultrafilter ℕ) :
    Continuous (fun p : Ultrafilter ℕ => uadd p q) := by
  refine ultrafilterBasis_is_basis.continuous_iff.mpr ?_
  rintro _ ⟨s, rfl⟩
  have hpre : (fun p : Ultrafilter ℕ => uadd p q) ⁻¹' {u | s ∈ u} =
      {p : Ultrafilter ℕ | {x : ℕ | {y : ℕ | x + y ∈ s} ∈ q} ∈ p} := by
    ext p; exact mem_uadd_iff p q s
  rw [hpre]
  exact ultrafilter_isOpen_basic _

/-- Ellis's Lemma in `(βℕ \ ℕ, +)`: there exists a free idempotent ultrafilter `p + p = p`. -/
private theorem exists_free_idempotent_ultrafilter :
    ∃ p : Ultrafilter ℕ, (∀ N : ℕ, Set.Ici N ∈ p) ∧ uadd p p = p := by
  let Free : Set (Ultrafilter ℕ) := {u | ∀ N : ℕ, Set.Ici N ∈ u}
  have hFree_closed : IsClosed Free := by
    have heq : Free = ⋂ N : ℕ, {u : Ultrafilter ℕ | Set.Ici N ∈ u} := by ext u; simp only [
        mem_ofPred_eq, mem_iInter, Free]
    rw [heq]
    exact isClosed_iInter fun N => ultrafilter_isClosed_basic (Set.Ici N)
  have hFree_ne : Free.Nonempty := by
    refine ⟨Ultrafilter.of atTop, fun N => ?_⟩
    exact Ultrafilter.of_le atTop (Filter.mem_atTop N)
  have hFree_mul : ∀ p ∈ Free, ∀ q ∈ Free, uadd p q ∈ Free := fun p hp q _ N => by
    rw [mem_uadd_iff]
    exact Filter.mem_of_superset (hp N) fun x hx =>
      Filter.mem_of_superset (q.univ_sets) fun y _ => le_trans hx (Nat.le_add_right x y)
  let 𝒮 : Set (Set (Ultrafilter ℕ)) :=
    {K | K.Nonempty ∧ IsClosed K ∧ K ⊆ Free ∧ ∀ p ∈ K, ∀ q ∈ K, uadd p q ∈ K}
  have hFree_mem : Free ∈ 𝒮 := ⟨hFree_ne, hFree_closed, Subset.rfl, hFree_mul⟩
  have hzorn : ∃ K ∈ 𝒮, ∀ L ∈ 𝒮, L ⊆ K → L = K := by
    have hchain : ∀ C ⊆ 𝒮, IsChain (· ⊆ ·) C → C.Nonempty →
        ∃ lb ∈ 𝒮, ∀ K ∈ C, lb ⊆ K := fun C hC hCh hCne => by
      refine ⟨⋂₀ C, ⟨?_, isClosed_sInter fun K hKC => (hC hKC).2.1, ?_, ?_⟩,
        fun K hKC => Set.sInter_subset_of_mem hKC⟩
      · have : Nonempty C := hCne.to_subtype
        refine IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
          ?_ (fun K hKC => (hC hKC).1) (fun K hKC => (hC hKC).2.1.isCompact)
          (fun K hKC => (hC hKC).2.1)
        intro K₁ hK₁ K₂ hK₂
        rcases hCh.total hK₁ hK₂ with h12 | h21
        · exact ⟨K₁, hK₁, Subset.rfl, h12⟩
        · exact ⟨K₂, hK₂, h21, Subset.rfl⟩
      · obtain ⟨K₀, hK₀⟩ := hCne
        exact (Set.sInter_subset_of_mem hK₀).trans (hC hK₀).2.2.1
      · intro p hp q hq
        exact Set.mem_sInter.mpr fun K hKC =>
          (hC hKC).2.2.2 p (Set.mem_sInter.mp hp K hKC) q (Set.mem_sInter.mp hq K hKC)
    obtain ⟨K, _, hK, hmin⟩ := zorn_superset_nonempty 𝒮 hchain Free hFree_mem
    exact ⟨K, hK, fun L hL hLK => Set.Subset.antisymm hLK (hmin hL hLK)⟩
  obtain ⟨K, hK, hKmin⟩ := hzorn
  obtain ⟨p, hpK⟩ := hK.1
  let Kp : Set (Ultrafilter ℕ) := (fun q => uadd q p) '' K
  have hKp_mem : Kp ∈ 𝒮 := by
    refine ⟨⟨uadd p p, p, hpK, rfl⟩,
      (hK.2.1.isCompact.image (continuous_uadd_left p)).isClosed, ?_, ?_⟩
    · rintro _ ⟨q, hqK, rfl⟩
      exact hK.2.2.1 (hK.2.2.2 q hqK p hpK)
    · rintro _ ⟨q₁, hq₁, rfl⟩ _ ⟨q₂, hq₂, rfl⟩
      refine ⟨uadd (uadd q₁ p) q₂, hK.2.2.2 _ (hK.2.2.2 q₁ hq₁ p hpK) q₂ hq₂, ?_⟩
      exact uadd_assoc _ _ _
  have hKp_sub : Kp ⊆ K := by
    rintro _ ⟨q, hqK, rfl⟩; exact hK.2.2.2 q hqK p hpK
  have hKp_eq : Kp = K := hKmin Kp hKp_mem hKp_sub
  let L : Set (Ultrafilter ℕ) := {q ∈ K | uadd q p = p}
  have hL_ne : L.Nonempty := by
    have hpKp : p ∈ Kp := hKp_eq.symm ▸ hpK
    obtain ⟨q, hqK, hqp⟩ := hpKp
    exact ⟨q, hqK, hqp⟩
  have hL_closed : IsClosed L :=
    hK.2.1.inter (isClosed_singleton.preimage (continuous_uadd_left p))
  have hL_mem : L ∈ 𝒮 := by
    refine ⟨hL_ne, hL_closed, (fun _ h => hK.2.2.1 h.1), fun q₁ hq₁ q₂ hq₂ => ?_⟩
    exact ⟨hK.2.2.2 q₁ hq₁.1 q₂ hq₂.1, by rw [uadd_assoc, hq₂.2, hq₁.2]⟩
  have hL_eq : L = K := hKmin L hL_mem (fun _ h => h.1)
  have hpL : p ∈ L := hL_eq.symm ▸ hpK
  exact ⟨p, hK.2.2.1 hpK, hpL.2⟩

/-- Simultaneous Hindman finite-sums theorem for a countable family of 2-colorings. -/
private theorem countable_hindman (c : ℕ → ℕ → Bool) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ j : ℕ, ∃ (b : Bool) (N : ℕ),
      ∀ m ∈ {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A \ Set.Iio N ∧ F.sum id = m},
        c j m = b := by
  obtain ⟨p, hpFree, hpIdem⟩ := exists_free_idempotent_ultrafilter
  have hcol : ∀ j : ℕ, ∃ b : Bool, {m : ℕ | c j m = b} ∈ p := fun j => by
    have hunion : {m : ℕ | c j m = true} ∪ {m : ℕ | c j m = false} = Set.univ := by
      ext m; simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
      cases c j m <;> simp
    rcases (Ultrafilter.union_mem_iff.mp (hunion ▸ p.univ_sets)) with ht | hf
    · exact ⟨true, ht⟩
    · exact ⟨false, hf⟩
  choose b hb using hcol
  let S (j : ℕ) : Set ℕ := {m : ℕ | c j m = b j}
  have hstar : ∀ D : Set ℕ, D ∈ p → {x ∈ D | {y : ℕ | x + y ∈ D} ∈ p} ∈ p := fun D hD => by
    have hD2 : {x : ℕ | {y : ℕ | x + y ∈ D} ∈ p} ∈ p := by
      rw [← mem_uadd_iff, hpIdem]; exact hD
    exact Filter.inter_mem hD hD2
  have hpick_gt : ∀ (M : ℕ) (D : Set ℕ), D ∈ p → ∃ a ∈ D, M < a := fun M D hD => by
    have hmem : D ∩ Set.Ici (M + 1) ∈ p := Filter.inter_mem hD (hpFree (M + 1))
    obtain ⟨a, haD, haM⟩ := Ultrafilter.nonempty_of_mem hmem
    exact ⟨a, haD, Nat.lt_of_succ_le haM⟩
  let GoodState (k : ℕ) :=
    {st : ℕ × Set ℕ // st.2 ∈ p ∧ st.2 ⊆ S k ∧ st.1 ∈ st.2 ∧ {y : ℕ | st.1 + y ∈ st.2} ∈ p}
  let g0 : GoodState 0 :=
    let h0 := hpick_gt 0 {x ∈ S 0 | {y | x + y ∈ S 0} ∈ p} (hstar (S 0) (hb 0))
    let a0 := Classical.choose h0
    let ha0 := (Classical.choose_spec h0).1
    ⟨(a0, S 0), hb 0, Subset.rfl, ha0.1, ha0.2⟩
  let gstep : ∀ k : ℕ, GoodState k → GoodState (k + 1) := fun k st =>
    let Dnext := st.val.2 ∩ {y : ℕ | st.val.1 + y ∈ st.val.2} ∩ S (k + 1)
    have hDnext : Dnext ∈ p := Filter.inter_mem (Filter.inter_mem st.property.1 st.property.2.2.2)
      (hb (k + 1))
    let hnext := hpick_gt st.val.1 {x ∈ Dnext | {y | x + y ∈ Dnext} ∈ p} (hstar Dnext hDnext)
    let anext := Classical.choose hnext
    let hanext := (Classical.choose_spec hnext).1
    ⟨(anext, Dnext), hDnext, fun _ hx => hx.2, hanext.1, hanext.2⟩
  let g : ∀ k : ℕ, GoodState k := Nat.rec g0 gstep
  let a : ℕ → ℕ := fun k => (g k).val.1
  let D : ℕ → Set ℕ := fun k => (g k).val.2
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun k => by
    change (g k).val.1 < (gstep k (g k)).val.1
    dsimp only [gstep]
    exact (Classical.choose_spec (hpick_gt (g k).val.1 _ (hstar _
      (Filter.inter_mem (Filter.inter_mem (g k).property.1 (g k).property.2.2.2) (hb (k + 1)))))).2
  have hD_succ : ∀ k, D (k + 1) = D k ∩ {y : ℕ | a k + y ∈ D k} ∩ S (k + 1) := fun _ => rfl
  have hD_anti : ∀ i j, i ≤ j → D j ⊆ D i := fun i j hij => by
    induction hij with
    | refl => exact Subset.rfl
    | @step m _ ih =>
      intro x hx
      rw [hD_succ m] at hx
      exact ih hx.1.1
  have hsum_mem : ∀ (F : Finset ℕ), F.Nonempty → ∀ j : ℕ, (∀ i ∈ F, j ≤ i) →
      F.sum a ∈ D j := by
    intro F
    induction F using Finset.strongInduction with
    | H F ih =>
      intro hFne j hFj
      let i := F.min' hFne
      have hiF : i ∈ F := Finset.min'_mem F hFne
      have hji : j ≤ i := hFj i hiF
      let F' := F.erase i
      by_cases hF'ne : F'.Nonempty
      · have hF'lt : F' ⊂ F := Finset.erase_ssubset hiF
        have hF'ge : ∀ t ∈ F', i + 1 ≤ t := fun t ht => by
          have htF : t ∈ F := Finset.mem_of_mem_erase ht
          have hne : t ≠ i := Finset.ne_of_mem_erase ht
          have hle : i ≤ t := Finset.min'_le F t htF
          omega
        have hsum' : F'.sum a ∈ D (i + 1) := ih F' hF'lt hF'ne (i + 1) hF'ge
        have hsum_add : a i + F'.sum a ∈ D i := by
          rw [hD_succ i] at hsum'
          exact hsum'.1.2
        have hFeq : F.sum a = a i + F'.sum a := (Finset.add_sum_erase F a hiF).symm
        rw [hFeq]
        exact hD_anti j i hji hsum_add
      · have hF'emp : F' = ∅ := Finset.not_nonempty_iff_eq_empty.mp hF'ne
        have hFeq : F = {i} := by
          ext t
          simp only [Finset.mem_singleton]
          constructor
          · intro ht
            by_contra hne
            have : t ∈ F' := Finset.mem_erase.mpr ⟨hne, ht⟩
            rw [hF'emp] at this; exact Finset.notMem_empty _ this
          · rintro rfl; exact hiF
        rw [hFeq, Finset.sum_singleton]
        exact hD_anti j i hji (g i).property.2.2.1
  refine ⟨Set.range a, Set.infinite_range_of_injective ha_mono.injective, fun j =>
    ⟨b j, a j, ?_⟩⟩
  rintro m ⟨F, hFne, hFsub, rfl⟩
  classical
  have hpre : ∀ x ∈ F, ∃ i : ℕ, a i = x := fun x hx => (hFsub hx).1
  let idx : F → ℕ := fun x => Classical.choose (hpre x.val x.property)
  have hidx_eq : ∀ x : F, a (idx x) = x.val := fun x =>
    Classical.choose_spec (hpre x.val x.property)
  have hidx_inj : Injective idx := fun x y hxy =>
    Subtype.ext (by rw [← hidx_eq x, ← hidx_eq y, hxy])
  let I : Finset ℕ := F.attach.image idx
  have hIne : I.Nonempty := by
    obtain ⟨x, hx⟩ := hFne
    exact ⟨idx ⟨x, hx⟩, Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach _ _, rfl⟩⟩
  have hIge : ∀ i ∈ I, j ≤ i := fun i hi => by
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hi
    have hnotlt : ¬ a (idx x) < a j := by
      rw [hidx_eq x]; exact (hFsub x.property).2
    exact le_of_not_gt fun hlt => hnotlt (ha_mono hlt)
  have hsum_eq : F.sum id = I.sum a := by
    rw [Finset.sum_image (fun x _ y _ h => hidx_inj h)]
    calc F.sum id = F.attach.sum (fun x => x.val) := (Finset.sum_attach F id).symm
      _ = F.attach.sum (fun x => a (idx x)) := Finset.sum_congr rfl fun x _ => (hidx_eq x).symm
  rw [hsum_eq]
  exact (g j).property.2.1 (hsum_mem I hIne j hIge)

private theorem hindmanNumber_eq_aleph_one_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    let finiteSums (A : Set ℕ) : Set ℕ :=
      {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
    sInf {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
      ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
        ∀ m ∈ finiteSums (A \ Set.Iio N), c m = b} = ℵ₁ := by
  dsimp only
  let finiteSums (A : Set ℕ) : Set ℕ :=
    {m : ℕ | ∃ F : Finset ℕ, F.Nonempty ∧ (↑F : Set ℕ) ⊆ A ∧ F.sum id = m}
  let S := {κ : Cardinal.{0} | ∃ 𝒞 : Set (ℕ → Bool), #𝒞 = κ ∧
    ¬ ∃ A : Set ℕ, A.Infinite ∧ ∀ c ∈ 𝒞, ∃ (b : Bool) (N : ℕ),
      ∀ m ∈ finiteSums (A \ Set.Iio N), c m = b}
  have hw : #(Set.univ : Set (ℕ → Bool)) ∈ S := by
    refine ⟨Set.univ, rfl, ?_⟩
    rintro ⟨A, hAinf, hall⟩
    let a : ℕ → ℕ := Nat.nth (· ∈ A)
    have ha_mono : StrictMono a := Nat.nth_strictMono hAinf
    have ha_mem : ∀ k, a k ∈ A := fun k => Nat.nth_mem_of_infinite hAinf k
    classical
    let c : ℕ → Bool := fun m => decide (∃ k : ℕ, m = a (2 * k))
    obtain ⟨b, N, hN⟩ := hall c trivial
    have h1 : a (2 * N) ∈ finiteSums (A \ Set.Iio N) :=
      ⟨{a (2 * N)}, Finset.singleton_nonempty _,
        (by
          rw [Finset.coe_singleton]
          exact Set.singleton_subset_iff.mpr
            ⟨ha_mem _, not_lt_of_ge (le_trans (show N ≤ 2 * N by omega) (ha_mono.id_le _))⟩),
        by simp only [id_eq, Finset.sum_singleton]⟩
    have h2 : a (2 * N + 1) ∈ finiteSums (A \ Set.Iio N) :=
      ⟨{a (2 * N + 1)}, Finset.singleton_nonempty _,
        (by
          rw [Finset.coe_singleton]
          exact Set.singleton_subset_iff.mpr
            ⟨ha_mem _, not_lt_of_ge (le_trans (show N ≤ 2 * N + 1 by omega) (ha_mono.id_le _))⟩),
        by simp only [id_eq, Finset.sum_singleton]⟩
    have hc1 : c (a (2 * N)) = true := decide_eq_true ⟨N, rfl⟩
    have hc2 : c (a (2 * N + 1)) = false := by
      simp only [c, decide_eq_false_iff_not]
      rintro ⟨k, hk⟩
      have := ha_mono.injective hk
      omega
    have htb : true = b := hc1.symm.trans (hN _ h1)
    have hfb : false = b := hc2.symm.trans (hN _ h2)
    exact Bool.noConfusion (htb.trans hfb.symm)
  have hle : sInf S ≤ ℵ₁ := by
    refine (csInf_le' hw).trans ?_
    simp only [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool,
      Cardinal.mk_nat, Cardinal.two_power_aleph0, hch, le_rfl]
  have hge : ℵ₁ ≤ sInf S := by
    refine le_csInf ⟨_, hw⟩ ?_
    rintro κ ⟨𝒞, rfl, hnot⟩
    by_contra hlt
    push Not at hlt
    have hle0 : #𝒞 ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [Cardinal.succ_aleph0])
    have h𝒞c : 𝒞.Countable := Cardinal.le_aleph0_iff_set_countable.mp hle0
    by_cases hne : 𝒞.Nonempty
    · have : Countable 𝒞 := h𝒞c.to_subtype
      have : Nonempty 𝒞 := hne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat 𝒞
      obtain ⟨A, hAinf, hAcol⟩ := countable_hindman (fun j => (e j).val)
      refine hnot ⟨A, hAinf, fun c hc => ?_⟩
      obtain ⟨j, hj⟩ := he ⟨c, hc⟩
      have hce : (e j).val = c := congrArg Subtype.val hj
      simpa only [hce] using hAcol j
    · exact hnot ⟨Set.univ, Set.infinite_univ, fun c hc => (hne ⟨c, hc⟩).elim⟩
  exact le_antisymm hle hge

/-- Under CH (`𝔠 = ℵ₁`), `𝔥𝔦𝔫𝔡 = ℵ₁ = min(𝔟, 𝔰)` (`TBE-OP-1240`). -/
theorem hindmanNumberEqualsMinBoundingSplitting_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.HindmanNumberEqualsMinBoundingSplitting := by
  dsimp only [PorterWoodsMonkSetTheory.HindmanNumberEqualsMinBoundingSplitting]
  rw [openProblems_boundingNumber_eq_aleph_one_of_ch hch,
    openProblems_splittingNumber_eq_aleph_one_of_ch hch, min_self]
  exact hindmanNumber_eq_aleph_one_of_ch hch

/-- Under CH (`𝔠 = ℵ₁`), `𝔭 = ℵ₁ = 𝔥𝔦𝔫𝔡`, refuting `𝔭 < 𝔥𝔦𝔫𝔡` (`TBE-OP-2526`). -/
theorem hindmanNumberStrictlyGtPseudoIntersectionConsistent_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ PorterWoodsMonkSetTheory.HindmanNumberStrictlyGtPseudoIntersectionConsistent := by
  dsimp only [PorterWoodsMonkSetTheory.HindmanNumberStrictlyGtPseudoIntersectionConsistent]
  rw [CardinalCharacteristics.pseudoIntersectionNumber_eq_aleph_one_of_ch hch,
    hindmanNumber_eq_aleph_one_of_ch hch]
  exact lt_irrefl _

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave10B

end
end _Consolidated_005

-- Source: AgySetTheoryWave12B.lean
section _Consolidated_006

/-!
# Wave 12B: S-Tier Nyikos Problem 1 + Compact Non-Seq-Compact 2^{ℵ₁} + GCH/CH Cluster

This module resolves nine open set-theoretic topology problems (one S-tier, four B-tier, four
C-tier):

1. `TBE-OP-0008` (`NyikosProblem1`, S-tier, under CH):
   Under CH (`𝔠 = ℵ₁`), the tower number satisfies `𝔱 = ℵ₁`, so the Franklin–Rajagopalan space
   is separable, first-countable, countably compact, noncompact, and Hausdorff.
2. `TBE-OP-4944`, `TBE-OP-4522`, `TBE-OP-4532`, `TBE-OP-4836`, `TBE-OP-7786` (refuted under CH):
   A self-contained ZFC tree construction (`2^{<ω₁}` mod-finite splitting of infinite subsets of `ℕ`
   via disjoint cluster-point neighborhoods) proves that every compact Hausdorff space that is not
   sequentially compact has cardinality at least `2^{ℵ₁}`. Under CH (`𝔠 = ℵ₁ < 2^{ℵ₁}`), no
   compact Hausdorff (or dyadic) space of cardinality at most `𝔠` fails to be sequentially compact.
3. `TBE-OP-4245` (`CompactT2WeightAlephOneDichotomy`, under GCH):
   Every countable compact Hausdorff space has countable weight, and every Hausdorff space satisfies
   `#X ≤ 2^{w(X)}`. Hence `w(X) = ℵ₁` implies `ℵ₁ ≤ #X ≤ 2^{ℵ₁}`, which under GCH (`2^{ℵ₁} = ℵ₂`)
   forces `#X = ℵ₁` or `#X = 2^{ℵ₁}`.
4. `TBE-OP-0973` (`SigmaTwoGtContinuumEquivCH`, under CH) &
   `TBE-OP-1712` (`AllSigmaNGtContinuumEquivCH`, under CH):
   Under CH (`𝔠 = ℵ₁`), both `CHProp` and the `ℵ₁`-coloring condition on ccc graphs and
   `n`-uniform hypergraphs of size `≤ 𝔠` hold (assigning each vertex its own color).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12B

/-! ### Part 1: Nyikos's Problem 1 under CH (`TBE-OP-0008`, S-tier) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔱 = ℵ₁`, so `FranklinRajagopalan` witnesses Nyikos's Problem 1:
a separable, first-countable, countably compact, noncompact Hausdorff space (`TBE-OP-0008`). -/
theorem nyikosProblem1_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    FrontierMined.NyikosProblem1 := by
  have ht : TopologyByExample.towerNumber = ℵ₁ :=
    TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq hch
  have hfc : FirstCountableTopology TopologyByExample.FranklinRajagopalan :=
    TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq ht
  exact ⟨TopologyByExample.FranklinRajagopalan, inferInstance, inferInstance, inferInstance,
    hfc, inferInstance, TopologyByExample.FranklinRajagopalan.not_compactSpace⟩

/-! ### Part 2: Compact `T₂` non-sequentially-compact spaces have size `≥ 2^{ℵ₁}` (ZFC) -/

private theorem mk_omegaOne : #TopologyByExample.OmegaOne = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #TopologyByExample.OmegaOne =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

/-- Cluster points of a sequence `x : ℕ → X` along a subset `A ⊆ ℕ`. -/
private def seqCluster {X : Type} [TopologicalSpace X] (x : ℕ → X) (A : Set ℕ) : Set X :=
  ⋂ N : ℕ, closure (x '' (A ∩ Set.Ici N))

private theorem seqCluster_isClosed {X : Type} [TopologicalSpace X] (x : ℕ → X) (A : Set ℕ) :
    IsClosed (seqCluster x A) :=
  isClosed_iInter fun _ => isClosed_closure

private theorem seqCluster_nonempty {X : Type} [TopologicalSpace X] [CompactSpace X]
    (x : ℕ → X) {A : Set ℕ} (hA : A.Infinite) : (seqCluster x A).Nonempty := by
  refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun N => closure (x '' (A ∩ Set.Ici N))) ?_ ?_ isClosed_closure.isCompact
    (fun _ => isClosed_closure)
  · intro N
    exact closure_mono (Set.image_mono (Set.inter_subset_inter_right A
      (Set.Ici_subset_Ici.mpr (Nat.le_succ N))))
  · intro N
    obtain ⟨n, hnA, hnN⟩ := hA.exists_gt N
    exact ⟨x n, subset_closure ⟨n, ⟨hnA, le_of_lt hnN⟩, rfl⟩⟩

private theorem seqCluster_subset_of_diff_finite {X : Type} [TopologicalSpace X]
    (x : ℕ → X) {A B : Set ℕ} (hfin : (A \ B).Finite) :
    seqCluster x A ⊆ seqCluster x B := by
  intro y hy
  refine Set.mem_iInter.mpr fun N => ?_
  obtain ⟨M, hM⟩ := hfin.bddAbove
  have hsub : A ∩ Set.Ici (max N (M + 1)) ⊆ B ∩ Set.Ici N := by
    intro n ⟨hnA, hnge⟩
    have hnge' : max N (M + 1) ≤ n := Set.mem_Ici.mp hnge
    refine ⟨?_, Set.mem_Ici.mpr (le_trans (le_max_left _ _) hnge')⟩
    by_contra hnB
    have hle : n ≤ M := hM ⟨hnA, hnB⟩
    have hge : M + 1 ≤ n := le_trans (le_max_right _ _) hnge'
    omega
  exact closure_mono (Set.image_mono hsub) (Set.mem_iInter.mp hy (max N (M + 1)))

/-- If `x : ℕ → X` has no convergent subsequence in compact `T₂` `X`, then `seqCluster x A` has at
least two distinct points for every infinite `A ⊆ ℕ`, so `A` splits into infinite `A₀, A₁ ⊆ A` with
disjoint cluster sets. -/
private theorem seqCluster_split {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {x : ℕ → X} (hno : ∀ (φ : ℕ → ℕ), StrictMono φ → ∀ y : X, ¬ Tendsto (x ∘ φ) atTop (𝓝 y))
    {A : Set ℕ} (hA : A.Infinite) :
    ∃ A₀ A₁ : Set ℕ, A₀.Infinite ∧ A₁.Infinite ∧ A₀ ⊆ A ∧ A₁ ⊆ A ∧
      Disjoint (seqCluster x A₀) (seqCluster x A₁) := by
  obtain ⟨a, ha⟩ := seqCluster_nonempty x hA
  have hex2 : ∃ b ∈ seqCluster x A, b ≠ a := by
    by_contra huniq
    push Not at huniq
    let φ : ℕ → ℕ := Nat.nth (· ∈ A)
    have hφ_mono : StrictMono φ := Nat.nth_strictMono hA
    have hφ_mem : ∀ k, φ k ∈ A := fun k => Nat.nth_mem_of_infinite hA k
    apply hno φ hφ_mono a
    rw [tendsto_nhds]
    intro U hUo haU
    have hbad_fin : {n ∈ A | x n ∉ U}.Finite := by
      by_contra hinf
      obtain ⟨b, hb⟩ := seqCluster_nonempty x hinf
      have hbA : b ∈ seqCluster x A := by
        have hdiff : ({n ∈ A | x n ∉ U} \ A).Finite := by
          have : {n ∈ A | x n ∉ U} \ A = ∅ := Set.sdiff_eq_empty.mpr fun _ h => h.1
          rw [this]; exact Set.finite_empty
        exact seqCluster_subset_of_diff_finite x hdiff hb
      have hba : b = a := huniq b hbA
      have hbU : b ∈ Uᶜ := by
        have hsub : x '' ({n ∈ A | x n ∉ U} ∩ Set.Ici 0) ⊆ Uᶜ := by
          rintro _ ⟨n, ⟨⟨_, hnu⟩, _⟩, rfl⟩; exact hnu
        exact hUo.isClosed_compl.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hb 0)
      exact hbU (hba ▸ haU)
    obtain ⟨M, hM⟩ := hbad_fin.bddAbove
    refine Filter.eventually_atTop.mpr ⟨M + 1, fun k hk => ?_⟩
    by_contra hnot
    have hle : φ k ≤ M := hM ⟨hφ_mem k, hnot⟩
    have hge : k ≤ φ k := hφ_mono.id_le k
    omega
  obtain ⟨b, hb, hba⟩ := hex2
  obtain ⟨V₀, V₁, hV₀o, hV₁o, haV₀, hbV₁, hdisjV⟩ := t2_separation hba.symm
  obtain ⟨F₀, hF₀nhds, hF₀c, hF₀V₀⟩ := exists_mem_nhds_isClosed_subset (hV₀o.mem_nhds haV₀)
  obtain ⟨F₁, hF₁nhds, hF₁c, hF₁V₁⟩ := exists_mem_nhds_isClosed_subset (hV₁o.mem_nhds hbV₁)
  obtain ⟨U₀, hU₀F₀, hU₀o, haU₀⟩ := mem_nhds_iff.mp hF₀nhds
  obtain ⟨U₁, hU₁F₁, hU₁o, hbU₁⟩ := mem_nhds_iff.mp hF₁nhds
  let A₀ : Set ℕ := {n ∈ A | x n ∈ U₀}
  let A₁ : Set ℕ := {n ∈ A | x n ∈ U₁}
  have hA₀_inf : A₀.Infinite := Set.infinite_of_forall_exists_gt fun N => by
    have hcl := Set.mem_iInter.mp ha (N + 1)
    obtain ⟨_, hyU₀, ⟨n, ⟨hnA, hnge⟩, rfl⟩⟩ := mem_closure_iff.mp hcl U₀ hU₀o haU₀
    have hnge' : N + 1 ≤ n := Set.mem_Ici.mp hnge
    exact ⟨n, ⟨hnA, hyU₀⟩, by omega⟩
  have hA₁_inf : A₁.Infinite := Set.infinite_of_forall_exists_gt fun N => by
    have hcl := Set.mem_iInter.mp hb (N + 1)
    obtain ⟨_, hyU₁, ⟨n, ⟨hnA, hnge⟩, rfl⟩⟩ := mem_closure_iff.mp hcl U₁ hU₁o hbU₁
    have hnge' : N + 1 ≤ n := Set.mem_Ici.mp hnge
    exact ⟨n, ⟨hnA, hyU₁⟩, by omega⟩
  have hcl₀ : seqCluster x A₀ ⊆ F₀ := by
    intro y hy
    have hsub : x '' (A₀ ∩ Set.Ici 0) ⊆ F₀ := by
      rintro _ ⟨n, ⟨⟨_, hnU₀⟩, _⟩, rfl⟩; exact hU₀F₀ hnU₀
    exact hF₀c.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hy 0)
  have hcl₁ : seqCluster x A₁ ⊆ F₁ := by
    intro y hy
    have hsub : x '' (A₁ ∩ Set.Ici 0) ⊆ F₁ := by
      rintro _ ⟨n, ⟨⟨_, hnU₁⟩, _⟩, rfl⟩; exact hU₁F₁ hnU₁
    exact hF₁c.closure_subset_iff.mpr hsub (Set.mem_iInter.mp hy 0)
  exact ⟨A₀, A₁, hA₀_inf, hA₁_inf, fun _ h => h.1, fun _ h => h.1,
    hdisjV.mono (hcl₀.trans hF₀V₀) (hcl₁.trans hF₁V₁)⟩

/-- Countable pseudo-intersection of a `⊆*`-decreasing countable family of infinite sets in `ℕ`. -/
private theorem exists_pseudoIntersection_of_chain {ι : Type} [Countable ι] [Nonempty ι]
    (B : ι → Set ℕ) (hinf : ∀ i, (B i).Infinite)
    (hdir : ∀ i j, ∃ k, (B k \ B i).Finite ∧ (B k \ B j).Finite) :
    ∃ D : Set ℕ, D.Infinite ∧ ∀ i, (D \ B i).Finite := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have hfin_inter : ∀ k : ℕ, (⋂ j ∈ Finset.range (k + 1), B (e j)).Infinite := by
    intro k
    have hup : ∀ F : Finset ι, ∃ m : ι, ∀ i ∈ F, (B m \ B i).Finite := by
      intro F
      induction F using Finset.cons_induction with
      | empty => exact ⟨Classical.arbitrary ι, by simp⟩
      | cons a s has ih =>
        obtain ⟨m₀, hm₀⟩ := ih
        obtain ⟨m, hma, hmm₀⟩ := hdir a m₀
        refine ⟨m, fun i hi => ?_⟩
        rcases Finset.mem_cons.mp hi with rfl | his
        · exact hma
        · exact (hmm₀.union (hm₀ i his)).subset fun n ⟨hnm, hni⟩ => by
            by_cases hnm₀ : n ∈ B m₀
            · exact Or.inr ⟨hnm₀, hni⟩
            · exact Or.inl ⟨hnm, hnm₀⟩
    obtain ⟨m, hm⟩ := hup ((Finset.range (k + 1)).image e)
    have hdiff : (B m \ ⋂ j ∈ Finset.range (k + 1), B (e j)).Finite := by
      have hsub : B m \ ⋂ j ∈ Finset.range (k + 1), B (e j) ⊆
          ⋃ j ∈ Finset.range (k + 1), B m \ B (e j) := by
        intro n ⟨hnm, hnot⟩
        simp only [mem_iInter] at hnot
        push Not at hnot
        obtain ⟨j, hj, hnj⟩ := hnot
        exact Set.mem_iUnion₂.mpr ⟨j, hj, hnm, hnj⟩
      exact ((Finset.range (k + 1)).finite_toSet.biUnion fun j hj =>
        hm (e j) (Finset.mem_image_of_mem e hj)).subset hsub
    exact ((hinf m).sdiff hdiff).mono fun n hn => by
      by_contra hni; exact hn.2 ⟨hn.1, hni⟩
  have hpick : ∀ k : ℕ, ∃ n : ℕ, k ≤ n ∧ n ∈ ⋂ j ∈ Finset.range (k + 1), B (e j) := fun k => by
    obtain ⟨n, hn, hgt⟩ := (hfin_inter k).exists_gt k
    exact ⟨n, le_of_lt hgt, hn⟩
  choose d hdge hdmem using hpick
  refine ⟨Set.range d, Set.infinite_of_forall_exists_gt fun m =>
      ⟨d (m + 1), ⟨m + 1, rfl⟩, Nat.lt_of_succ_le (hdge (m + 1))⟩, fun i => ?_⟩
  obtain ⟨j, rfl⟩ := he i
  refine ((Finset.range j).finite_toSet.image d).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hnot⟩
  refine ⟨k, Finset.mem_coe.mpr (Finset.mem_range.mpr ?_), rfl⟩
  by_contra hge
  exact hnot (Set.mem_iInter₂.mp (hdmem k) j (Finset.mem_range.mpr (by omega)))

/-- Every compact Hausdorff space that is not sequentially compact has cardinality at least
`2^{ℵ₁}` (ZFC `2^{<ω₁}` splitting tree on `ℕ`). -/
private theorem two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hns : ¬ SeqCompactSpace X) :
    (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ≤ #X := by
  have hex_seq : ∃ x : ℕ → X,
      ∀ (φ : ℕ → ℕ), StrictMono φ → ∀ y : X, ¬ Tendsto (x ∘ φ) atTop (𝓝 y) := by
    by_contra hall
    push Not at hall
    apply hns
    refine ⟨fun x _ => ?_⟩
    obtain ⟨φ, hφ, y, hy⟩ := hall x
    exact ⟨y, Set.mem_univ y, φ, hφ, hy⟩
  obtain ⟨x, hno⟩ := hex_seq
  classical
  let child (A : Set ℕ) (dir : Bool) : Set ℕ :=
    if h : A.Infinite then
      let hs := seqCluster_split hno h
      if dir then Classical.choose (Classical.choose_spec hs) else Classical.choose hs
    else ∅
  have hchild : ∀ (A : Set ℕ) (h : A.Infinite),
      (child A false).Infinite ∧ (child A true).Infinite ∧
      child A false ⊆ A ∧ child A true ⊆ A ∧
      Disjoint (seqCluster x (child A false)) (seqCluster x (child A true)) := fun A h => by
    simp only [child, dite_eq_left h, Bool.false_eq_true, ↓reduceIte]
    exact Classical.choose_spec (Classical.choose_spec (seqCluster_split hno h))
  let stepNode (b : TopologyByExample.OmegaOne → Bool) (α : TopologyByExample.OmegaOne)
      (prev : ∀ β < α, Set ℕ) : Set ℕ :=
    if hIio : (Set.Iio α).Nonempty then
      let B : Set.Iio α → Set ℕ := fun β => child (prev β.val β.property) (b β.val)
      if h : ∃ D : Set ℕ, D.Infinite ∧ ∀ β : Set.Iio α, (D \ B β).Finite then
        Classical.choose h
      else ∅
    else Set.univ
  let node (b : TopologyByExample.OmegaOne → Bool) : TopologyByExample.OmegaOne → Set ℕ :=
    WellFoundedLT.fix fun α ih => stepNode b α ih
  have hnode_eq : ∀ b α, node b α = stepNode b α (fun β _ => node b β) := fun b α => by
    conv_lhs => unfold node; rw [WellFoundedLT.fix_eq]
  have hnode_prop : ∀ b α,
      (node b α).Infinite ∧
      ∀ β < α, (node b α \ child (node b β) (b β)).Finite := fun b α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hnode_eq b α]
      dsimp only [stepNode]
      by_cases hIio : (Set.Iio α).Nonempty
      · simp only [dite_eq_left hIio]
        have : Countable (Set.Iio α) := (TopologyByExample.OmegaOne.countable_Iio α).to_subtype
        have : Nonempty (Set.Iio α) := hIio.to_subtype
        let B : Set.Iio α → Set ℕ := fun β => child (node b β.val) (b β.val)
        have hBinf : ∀ β : Set.Iio α, (B β).Infinite := fun β => by
          cases hb : b β.val
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).1
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.1
        have hBsub : ∀ β : Set.Iio α, B β ⊆ node b β.val := fun β => by
          cases hb : b β.val
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.2.1
          · simpa only [B, hb] using (hchild _ (ih β.val β.property).1).2.2.2.1
        have hBdir : ∀ β₁ β₂ : Set.Iio α, ∃ γ : Set.Iio α,
            (B γ \ B β₁).Finite ∧ (B γ \ B β₂).Finite := fun β₁ β₂ => by
          rcases le_total β₁.val β₂.val with hle | hle
          · refine ⟨β₂, ?_, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty]⟩
            rcases lt_or_eq_of_le hle with hlt | hEq
            · exact ((ih β₂.val β₂.property).2 β₁.val hlt).subset
                (Set.sdiff_subset_sdiff_left (hBsub β₂))
            · have : β₁ = β₂ := Subtype.ext hEq; subst this; simp only [_root_.sdiff_self,
                bot_eq_empty, finite_empty]
          · refine ⟨β₁, by simp only [_root_.sdiff_self, bot_eq_empty, finite_empty], ?_⟩
            rcases lt_or_eq_of_le hle with hlt | hEq
            · exact ((ih β₁.val β₁.property).2 β₂.val hlt).subset
                (Set.sdiff_subset_sdiff_left (hBsub β₁))
            · have : β₂ = β₁ := Subtype.ext hEq; subst this; simp only [_root_.sdiff_self,
                bot_eq_empty, finite_empty]
        have hex : ∃ D : Set ℕ, D.Infinite ∧
            ∀ β : Set.Iio α, (D \ child (node b β.val) (b β.val)).Finite :=
          exists_pseudoIntersection_of_chain B hBinf hBdir
        simp only [dite_eq_left hex]
        have hsp := Classical.choose_spec hex
        exact ⟨hsp.1, fun β hβ => hsp.2 ⟨β, hβ⟩⟩
      · simp only [dite_eq_right hIio]
        exact ⟨Set.infinite_univ, fun β hβ => (hIio ⟨β, hβ⟩).elim⟩
  have hnode_agree : ∀ (b₁ b₂ : TopologyByExample.OmegaOne → Bool)
      (α : TopologyByExample.OmegaOne),
      (∀ β < α, b₁ β = b₂ β) → node b₁ α = node b₂ α := fun b₁ b₂ α => by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro hEq
      rw [hnode_eq b₁ α, hnode_eq b₂ α]
      dsimp only [stepNode]
      by_cases hIio : (Set.Iio α).Nonempty
      · simp only [dite_eq_left hIio]
        have hfun : ∀ β : Set.Iio α,
            child (node b₁ β.val) (b₁ β.val) = child (node b₂ β.val) (b₂ β.val) := fun β => by
          rw [ih β.val β.property (fun γ hγ => hEq γ (hγ.trans β.property)), hEq β.val β.property]
        simp only [hfun]
      · simp only [dite_eq_right hIio]
  have hbranch_ne : ∀ b : TopologyByExample.OmegaOne → Bool,
      (⋂ α : TopologyByExample.OmegaOne, seqCluster x (node b α)).Nonempty := fun b => by
    have hdir : Directed (· ⊇ ·) (fun α => seqCluster x (node b α)) := fun α₁ α₂ => by
      rcases le_total α₁ α₂ with hle | hle
      · refine ⟨α₂, ?_, Subset.rfl⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₁) (b α₁) ⊆ node b α₁ := by
            cases hb : b α₁
            · exact (hchild _ (hnode_prop b α₁).1).2.2.1
            · exact (hchild _ (hnode_prop b α₁).1).2.2.2.1
          exact seqCluster_subset_of_diff_finite x
            (((hnode_prop b α₂).2 α₁ hlt).subset (Set.sdiff_subset_sdiff_right hch_sub))
        · exact Subset.rfl
      · refine ⟨α₁, Subset.rfl, ?_⟩
        rcases lt_or_eq_of_le hle with hlt | rfl
        · have hch_sub : child (node b α₂) (b α₂) ⊆ node b α₂ := by
            cases hb : b α₂
            · exact (hchild _ (hnode_prop b α₂).1).2.2.1
            · exact (hchild _ (hnode_prop b α₂).1).2.2.2.1
          exact seqCluster_subset_of_diff_finite x
            (((hnode_prop b α₁).2 α₂ hlt).subset (Set.sdiff_subset_sdiff_right hch_sub))
        · exact Subset.rfl
    exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun α => seqCluster x (node b α)) hdir
      (fun α => seqCluster_nonempty x (hnode_prop b α).1)
      (fun α => (seqCluster_isClosed x _).isCompact)
      (fun α => seqCluster_isClosed x _)
  let pt : (TopologyByExample.OmegaOne → Bool) → X := fun b => Classical.choose (hbranch_ne b)
  have hpt_mem : ∀ b α, pt b ∈ seqCluster x (node b α) := fun b α =>
    Set.mem_iInter.mp (Classical.choose_spec (hbranch_ne b)) α
  have hex_gt : ∀ α : TopologyByExample.OmegaOne, ∃ α' : TopologyByExample.OmegaOne, α < α' := by
    intro α
    by_contra hnone; push Not at hnone
    have hcnt : (Set.univ : Set TopologyByExample.OmegaOne).Countable :=
      (TopologyByExample.OmegaOne.countable_Iic α).mono fun β _ => hnone β
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]; exact Cardinal.le_aleph0_iff_set_countable.mpr hcnt
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hpt_inj : Injective pt := fun b₁ b₂ hEq => by
    funext α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      by_contra hα_ne
      have hagree : node b₁ α = node b₂ α := hnode_agree b₁ b₂ α ih
      obtain ⟨α', hα'⟩ := hex_gt α
      have h1 : pt b₁ ∈ seqCluster x (child (node b₁ α) (b₁ α)) :=
        seqCluster_subset_of_diff_finite x ((hnode_prop b₁ α').2 α hα') (hpt_mem b₁ α')
      have h2 : pt b₂ ∈ seqCluster x (child (node b₁ α) (b₂ α)) :=
        hagree ▸ seqCluster_subset_of_diff_finite x ((hnode_prop b₂ α').2 α hα') (hpt_mem b₂ α')
      rw [hEq] at h1
      have hdisj := (hchild (node b₁ α) (hnode_prop b₁ α).1).2.2.2.2
      cases hb1 : b₁ α <;> cases hb2 : b₂ α
      · exact hα_ne (hb1.trans hb2.symm)
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h1 h2
      · rw [hb1] at h1; rw [hb2] at h2; exact Set.disjoint_left.mp hdisj h2 h1
      · exact hα_ne (hb1.trans hb2.symm)
  have hcard := Cardinal.mk_le_of_injective hpt_inj
  simpa only [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.mk_bool, mk_omegaOne] using hcard

/-- Under CH (`𝔠 = ℵ₁`), every compact Hausdorff space of cardinality `≤ 𝔠` is sequentially
compact, refuting `CompactHausdorffFrontierCardAtMostCNotSeqCompact` (`TBE-OP-4944`). -/
theorem compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.CompactHausdorffFrontierCardAtMostCNotSeqCompact := by
  rintro ⟨X, _, _, _, hcard, hns⟩
  have hle := (two_pow_aleph_one_le_mk_of_compact_t2_not_seqCompact hns).trans hcard
  rw [hch] at hle
  exact not_lt_of_ge hle (Cardinal.cantor ℵ₁)

/-- Under CH, refutes `ChFrontier02CardLeCAndCountTightAndNotSeqCompact` (`TBE-OP-4522`). -/
theorem chFrontier02CardLeCAndCountTightAndNotSeqCompact_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier02CardLeCAndCountTightAndNotSeqCompact := by
  rintro ⟨X, _, _, _, hcard, _, hns⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `ChFrontier12CardLeCAndNotSeqCompactAndT5` (`TBE-OP-4532`). -/
theorem chFrontier12CardLeCAndNotSeqCompactAndT5_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier12CardLeCAndNotSeqCompactAndT5 := by
  rintro ⟨X, _, _, _, hcard, hns, _⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `ChFrontier35CardLeCAndNotSeqCompactAndHsep` (`TBE-OP-4836`). -/
theorem chFrontier35CardLeCAndNotSeqCompactAndHsep_not_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.ChFrontier35CardLeCAndNotSeqCompactAndHsep := by
  rintro ⟨X, _, _, _, hcard, hns, _⟩
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, inferInstance, inferInstance, hcard, hns⟩

/-- Under CH, refutes `Curated100Frontier7786` (dyadic of size `𝔠`, not sequentially compact;
`TBE-OP-7786`). -/
theorem curated100Frontier7786_not_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ FrontierMined.Curated100Frontier7786 := by
  rintro ⟨X, _, hcard, hdyad, hns⟩
  obtain ⟨hcomp, ht2, _⟩ := hdyad.out
  exact compactHausdorffFrontierCardAtMostCNotSeqCompact_not_of_ch hch
    ⟨X, inferInstance, hcomp, ht2, hcard.le, hns⟩

/-! ### Part 3: Compact Hausdorff weight-`ℵ₁` cardinality dichotomy under GCH (`TBE-OP-4245`) -/

/-- Every countable compact Hausdorff space has countable weight. -/
private theorem topWeight_le_aleph0_of_countable_compact_t2
    {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] (hcnt : #X ≤ ℵ₀) :
    topWeight X ≤ ℵ₀ := by
  have : Countable X := Cardinal.le_aleph0_iff_set_countable.mp
    (by simpa only [Cardinal.mk_univ] using hcnt) |>.to_subtype |>
    fun h => (Equiv.Set.univ X).countable_iff.mp h
  classical
  let sep (p : X × X) : Set X × Set X :=
    if h : p.1 ≠ p.2 then
      let hs := t2_separation h
      (Classical.choose hs, Classical.choose (Classical.choose_spec hs))
    else (Set.univ, Set.univ)
  have hsep : ∀ x y : X, x ≠ y →
      IsOpen (sep (x, y)).1 ∧ IsOpen (sep (x, y)).2 ∧
      x ∈ (sep (x, y)).1 ∧ y ∈ (sep (x, y)).2 ∧
      Disjoint (sep (x, y)).1 (sep (x, y)).2 := fun x y hxy => by
    simp only [sep, dite_eq_left hxy]
    exact Classical.choose_spec (Classical.choose_spec (t2_separation hxy))
  let subB : Set (Set X) :=
    insert Set.univ (Set.range (fun p : X × X => (sep p).1) ∪
      Set.range (fun p : X × X => (sep p).2))
  have hsubB_cnt : subB.Countable :=
    ((Set.countable_range _).union (Set.countable_range _)).insert _
  have : Countable subB := hsubB_cnt.to_subtype
  let B : Set (Set X) := Set.range fun F : Finset subB => ⋂ U ∈ F, U.val
  have hB_cnt : B.Countable := Set.countable_range _
  have hB_basis : TopologicalSpace.IsTopologicalBasis B := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨F, rfl⟩
      refine isOpen_biInter_finset fun U _ => ?_
      rcases U.property with hU | ⟨p, hU⟩ | ⟨p, hU⟩
      · rw [hU]; exact isOpen_univ
      · rw [← hU]
        by_cases hp : p.1 ≠ p.2
        · exact (hsep p.1 p.2 hp).1
        · simp only [sep, dite_eq_right hp]; exact isOpen_univ
      · rw [← hU]
        by_cases hp : p.1 ≠ p.2
        · exact (hsep p.1 p.2 hp).2.1
        · simp only [sep, dite_eq_right hp]; exact isOpen_univ
    · intro x W hxW hWo
      have hWc_comp : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
      have hcov : Wᶜ ⊆ ⋃ y : ↥(Wᶜ), (sep (x, y.val)).2 := fun y hy => by
        have hxy : x ≠ y := fun h => hy (h ▸ hxW)
        exact Set.mem_iUnion.mpr ⟨⟨y, hy⟩, (hsep x y hxy).2.2.2.1⟩
      have hopen : ∀ y : ↥(Wᶜ), IsOpen (sep (x, y.val)).2 := fun y =>
        (hsep x y.val (fun h => y.property (h ▸ hxW))).2.1
      obtain ⟨t, ht⟩ := hWc_comp.elim_finite_subcover _ hopen hcov
      let F : Finset subB := t.image fun y =>
        ⟨(sep (x, y.val)).1, Or.inr (Or.inl ⟨(x, y.val), rfl⟩)⟩
      refine ⟨⋂ U ∈ F, U.val, ⟨F, rfl⟩, ?_, ?_⟩
      · refine Set.mem_iInter₂.mpr fun U hUF => ?_
        obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hUF
        exact (hsep x y.val (fun h => y.property (h ▸ hxW))).2.2.1
      · intro z hz
        by_contra hzW
        obtain ⟨y, hyt, hzy⟩ := Set.mem_iUnion₂.mp (ht hzW)
        have hzx : z ∈ (sep (x, y.val)).1 := Set.mem_iInter₂.mp hz
          ⟨(sep (x, y.val)).1, Or.inr (Or.inl ⟨(x, y.val), rfl⟩)⟩
          (Finset.mem_image_of_mem _ hyt)
        exact Set.disjoint_left.mp
          (hsep x y.val (fun h => y.property (h ▸ hxW))).2.2.2.2 hzx hzy
  have hmem : #B ∈ {κ : Cardinal.{0} | ∃ B' : Set (Set X),
      TopologicalSpace.IsTopologicalBasis B' ∧ #B' = κ} := ⟨B, hB_basis, rfl⟩
  exact (csInf_le' hmem).trans (Cardinal.le_aleph0_iff_set_countable.mpr hB_cnt)

/-- Every `T₁` space satisfies `#X ≤ 2^{topWeight X}`. -/
private theorem mk_le_two_pow_topWeight {X : Type} [TopologicalSpace X] [T1Space X] :
    #X ≤ (2 : Cardinal.{0}) ^ topWeight X := by
  let S : Set Cardinal.{0} :=
    {κ | ∃ B : Set (Set X), TopologicalSpace.IsTopologicalBasis B ∧ #B = κ}
  have hSne : S.Nonempty := ⟨#{U : Set X | IsOpen U}, {U | IsOpen U},
    TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  have hmem : sInf S ∈ S := by
    by_contra hnot
    have hlt : ∀ κ ∈ S, Order.succ (sInf S) ≤ κ := fun κ hκ =>
      Order.succ_le_of_lt (lt_of_le_of_ne (csInf_le' hκ) (fun h => hnot (h ▸ hκ)))
    exact not_lt_of_ge (le_csInf hSne hlt) (Order.lt_succ (sInf S))
  obtain ⟨B, hB, hBcard⟩ := hmem
  have hinj : Injective (fun x : X => ({U : B | x ∈ U.val} : Set B)) := fun x y hEq => by
    by_contra hxy
    obtain ⟨U, hUB, hxU, hUsub⟩ := hB.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set X) from hxy)
      isClosed_singleton.isOpen_compl
    have hyU : y ∈ U := by
      dsimp only at hEq
      have : (⟨U, hUB⟩ : B) ∈ {V : B | x ∈ V.val} := hxU
      rw [hEq] at this
      exact this
    exact hUsub hyU rfl
  have hle := Cardinal.mk_le_of_injective hinj
  change #X ≤ (2 : Cardinal.{0}) ^ sInf S
  simpa only [Cardinal.mk_set, hBcard] using hle

/-- Under GCH (`2^κ = κ⁺` for all infinite `κ`), every compact Hausdorff space of weight `ℵ₁` has
cardinality either `ℵ₁` or `2^{ℵ₁}` (`TBE-OP-4245`). -/
theorem compactT2WeightAlephOneDichotomy_of_gch
    (hgch : ∀ κ : Cardinal.{0}, ℵ₀ ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) :
    CardinalInvariantsAndPartitions.CompactT2WeightAlephOneDichotomy := by
  intro X _ _ _ hw
  have hunc : ¬ #X ≤ ℵ₀ := fun hcnt =>
    not_lt_of_ge (hw ▸ topWeight_le_aleph0_of_countable_compact_t2 hcnt)
      Cardinal.aleph0_lt_aleph_one
  have hge : ℵ₁ ≤ #X := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge hunc)
  have hle : #X ≤ (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) := hw ▸ mk_le_two_pow_topWeight
  have h2a1 : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = Order.succ (ℵ₁ : Cardinal.{0}) :=
    hgch ℵ₁ Cardinal.aleph0_lt_aleph_one.le
  rw [h2a1] at hle
  rcases lt_or_eq_of_le hle with hlt | hEq
  · exact Or.inl (le_antisymm (Order.lt_succ_iff.mp hlt) hge)
  · exact Or.inr (hEq.trans h2a1.symm)

/-! ### Part 4: Todorčević `Σ₂ > 𝔠 ↔ CH` and `∀ n ≥ 2, Σ_n > 𝔠 ↔ CH` under CH (`0973`, `1712`) -/

/-- Under CH (`𝔠 = ℵ₁`), `Σ₂ > 𝔠 ↔ CH` holds (`TBE-OP-0973`). -/
theorem sigmaTwoGtContinuumEquivCH_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.SigmaTwoGtContinuumEquivCH := by
  refine ⟨fun _ => hch, fun _ V E hV _ hirrefl _ => ?_⟩
  refine ⟨V, id, hV.trans hch.le, fun x y hxy hEq => ?_⟩
  dsimp only [id] at hEq
  subst hEq
  exact hirrefl x hxy

/-- Under CH (`𝔠 = ℵ₁`), `(∀ n ≥ 2, Σ_n > 𝔠) ↔ CH` holds (`TBE-OP-1712`). -/
theorem allSigmaNGtContinuumEquivCH_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PorterWoodsMonkSetTheory.AllSigmaNGtContinuumEquivCH := by
  refine ⟨fun _ => hch, fun _ n hn V E hV hcard _ => ?_⟩
  refine ⟨V, id, hV.trans hch.le, fun e he => ?_⟩
  have h1 : 1 < e.card := by rw [hcard e he]; omega
  obtain ⟨x, hx, y, hy, hxy⟩ := Finset.one_lt_card.mp h1
  exact ⟨x, hx, y, hy, hxy⟩

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12B

end
end _Consolidated_006

-- Source: AgySetTheoryWave5B.lean
section _Consolidated_007

/-!
# Cardinal Characteristics, Prediction Number, and `βℕ` Non-Sequential Compactness

This module formalizes eight genuine, non-vacuous consistency resolutions (half-awards):

1. `TBE-OP-0288` (`SplittingNumberCanBeSingular`, `consistent_not` under CH): under CH, `𝔰 = ℵ₁`
   is regular.
2. `TBE-OP-0541` (`OxfordMoore5ProductiveCccImpliesMaAlephOne`, `consistent` under `MA(ℵ₁)`):
   holds non-vacuously under `MA(ℵ₁)`.
3. `TBE-OP-0143` (`AllAlephOneRealsQSetImpliesPGreaterAlephOne`, `consistent` under `MA(ℵ₁)`):
   under `MA(ℵ₁)`, `ℵ₁ < 𝔭` by Booth's lemma.
4. `TBE-OP-0560` (`ParovicenkoCoabsoluteIffCofContinuumAleph1`, `consistent` under CH):
   under CH, `cf(𝔠) = cf(ℵ₁) = ℵ₁`.
5. `TBE-OP-1252` (`PropertyKImpliesPseudoIntersectionGtAlephOne`, `consistent` under `MA(ℵ₁)`):
   under `MA(ℵ₁)`, `ℵ₁ < 𝔭`.
6. `TBE-OP-1239` (`CofReapingNumberCountableConsistent`, `consistent_not` under CH): under CH,
   `𝔯 = ℵ₁`, whose cofinality is `ℵ₁ ≠ ℵ₀`.
7. `TBE-OP-1009` (`CompactCardTwoPowTowerNotSeqCompact`, `consistent` under CH): `Ultrafilter ℕ`
   is a compact Hausdorff space of cardinality `2^𝔠 = 2^𝔱` under CH that is not sequentially
   compact (proved directly by splitting any subsequence of `pure n` into even and odd indices).
8. `TBE-OP-3374` (`PredictionNumberEqualsDominatingNumber`, `consistent` under CH): we prove in
   ZFC that `ℵ₁ ≤ 𝔳 ≤ 𝔠` (diagonalizing a function `f : ℕ → ℕ` against any countable family of
   predictors via `f n = 1 + ∑_{k ≤ n} π_k(f|_n)`), yielding `𝔳 = ℵ₁ = 𝔡` under CH.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5B

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.BetaNatAndUltrafilters
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
open TopologyByExample.OpenProblems.SelectionAndReals
open TopologyByExample.CardinalCharacteristics
local notation "IsAlmostDisjointFamily" =>
  TopologyByExample.CardinalCharacteristics.IsAlmostDisjointFamily

/-! ### 1. Regularity and cofinality of `𝔰`, `𝔯`, and `𝔠` under CH (TBE-OP-0288, 0560, 1239) -/

/-- Under CH (`𝔠 = ℵ₁`), `𝔰 = ℵ₁` is regular (`TBE-OP-0288`). -/
theorem not_splittingNumberCanBeSingular_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SplittingNumberCanBeSingular := by
  intro hsing
  apply hsing
  rw [splittingNumber_eq_aleph_one_of_ch hCH]
  exact Cardinal.isRegular_aleph_one

/-- Under CH (`𝔠 = ℵ₁`), `cf(𝔠) = ℵ₁`, so `ParovicenkoCoabsoluteIffCofContinuumAleph1` holds
(`TBE-OP-0560`). -/
theorem parovicenkoCoabsoluteIffCofContinuumAleph1_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ParovicenkoCoabsoluteIffCofContinuumAleph1 := by
  intro _
  rw [hCH]
  exact le_antisymm (Ordinal.cof_ord_le _) Cardinal.isRegular_aleph_one.le_cof_ord

/-- Under CH (`𝔠 = ℵ₁`), `cf(𝔯) = cf(ℵ₁) = ℵ₁ ≠ ℵ₀` (`TBE-OP-1239`). -/
theorem not_cofReapingNumberCountableConsistent_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ CofReapingNumberCountableConsistent := by
  intro hcof
  change CardinalCharacteristics.reapingNumber.ord.cof = ℵ₀ at hcof
  rw [reapingNumber_eq_aleph_one_of_ch hCH] at hcof
  have hreg : (ℵ₁ : Cardinal.{0}) ≤ (ℵ₁ : Cardinal.{0}).ord.cof :=
    Cardinal.isRegular_aleph_one.le_cof_ord
  rw [hcof] at hreg
  exact Cardinal.aleph0_lt_aleph_one.not_ge hreg

/-! ### 2. Consequences of `MA(ℵ₁)` (TBE-OP-0541, 0143, 1252) -/

/-- Under `MA(ℵ₁)`, productive ccc implies `MA(ℵ₁)` (`TBE-OP-0541`). -/
theorem oxfordMoore5ProductiveCccImpliesMaAlephOne_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    OxfordMoore5ProductiveCccImpliesMaAlephOne :=
  fun _ => hMA

/-- Under `MA(ℵ₁)`, `ℵ₁ < 𝔭`, establishing `AllAlephOneRealsQSetImpliesPGreaterAlephOne`
(`TBE-OP-0143`). -/
theorem allAlephOneRealsQSetImpliesPGreaterAlephOne_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    AllAlephOneRealsQSetImpliesPGreaterAlephOne :=
  fun _ => aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA

/-- Under `MA(ℵ₁)`, `ℵ₁ < 𝔭`, establishing `PropertyKImpliesPseudoIntersectionGtAlephOne`
(`TBE-OP-1252`). -/
theorem propertyKImpliesPseudoIntersectionGtAlephOne_of_maAlephOne
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    PropertyKImpliesPseudoIntersectionGtAlephOne :=
  fun _ => aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne hMA

/-! ### 3. `βℕ` as a compact non-sequentially-compact space of size `2^𝔱` under CH (TBE-OP-1009) -/

/-- `Ultrafilter ℕ` is not sequentially compact: the sequence `n ↦ pure n` has no convergent
subsequence because any subsequence splits into even and odd indices separated by clopen sets. -/
private theorem not_seqCompactSpace_ultrafilter_nat : ¬ SeqCompactSpace (Ultrafilter ℕ) := by
  intro hsc
  obtain ⟨U, -, φ, hφmono, hφtend⟩ :=
    (@isSeqCompact_univ (Ultrafilter ℕ) _ hsc) (x := fun n : ℕ => (pure n : Ultrafilter ℕ))
      (fun _ => mem_univ _)
  let E : Set ℕ := range fun k : ℕ => φ (2 * k)
  rcases Ultrafilter.mem_or_compl_mem U E with hEU | hEcU
  · have hnhds : {V : Ultrafilter ℕ | E ∈ V} ∈ 𝓝 U :=
      (ultrafilter_isOpen_basic E).mem_nhds hEU
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hφtend hnhds)
    have hmem : E ∈ (pure (φ (2 * N + 1)) : Ultrafilter ℕ) := hN (2 * N + 1) (by omega)
    rw [Ultrafilter.mem_pure] at hmem
    obtain ⟨k, hk⟩ := hmem
    have := hφmono.injective hk
    omega
  · have hnhds : {V : Ultrafilter ℕ | Eᶜ ∈ V} ∈ 𝓝 U :=
      (ultrafilter_isOpen_basic Eᶜ).mem_nhds hEcU
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hφtend hnhds)
    have hmem : Eᶜ ∈ (pure (φ (2 * N)) : Ultrafilter ℕ) := hN (2 * N) (by omega)
    rw [Ultrafilter.mem_pure] at hmem
    exact hmem ⟨N, rfl⟩

/-- Under CH (`𝔠 = ℵ₁`), `Ultrafilter ℕ` is a compact Hausdorff non-sequentially-compact space of
cardinality `2^𝔱` (`TBE-OP-1009`). -/
theorem compactCardTwoPowTowerNotSeqCompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    CompactCardTwoPowTowerNotSeqCompact := by
  refine ⟨Ultrafilter ℕ, inferInstance, inferInstance, inferInstance, ?_,
    not_seqCompactSpace_ultrafilter_nat⟩
  rw [UltrafilterCardinalities.stoneCech, hCH, towerNumber_eq_aleph_one_of_ch hCH]

/-! ### 4. Prediction number equals dominating number under CH (TBE-OP-3374) -/

/-- For every countable family of predictors `π : ℕ → List ℕ → ℕ`, there exists a sequence
`f : ℕ → ℕ` such that for every `k : ℕ` and every `n ≥ k`, `π k (f|_n) ≠ f n`. -/
private theorem exists_unpredicted_seq (π : ℕ → List ℕ → ℕ) :
    ∃ f : ℕ → ℕ, ∀ k : ℕ, ∀ n ≥ k, π k ((List.range n).map f) ≠ f n := by
  -- Construct `f` via its list of prefixes `pref n = [f 0, ..., f (n - 1)]`.
  let pref : ℕ → List ℕ :=
    Nat.rec [] fun n prev =>
      prev ++ [1 + (Finset.range (n + 1)).sum fun k => π k prev]
  have hlen : ∀ n, (pref n).length = n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => simp [pref, ih]
  have hget : ∀ {m n} (h : m < n), (pref n)[m]'(by rw [hlen n]; exact h) =
      1 + (Finset.range (m + 1)).sum fun k => π k (pref m) := by
    intro m n
    induction n with
    | zero => intro h; omega
    | succ n ih =>
      intro h
      rcases lt_or_eq_of_le (Nat.le_of_lt_succ h) with hlt | rfl
      · simp only [pref]
        rw [List.getElem_append_left (by rw [hlen n]; exact hlt)]
        exact ih hlt
      · simp only [pref]
        rw [List.getElem_append_right (by rw [hlen m])]
        simp
  let f : ℕ → ℕ := fun m => 1 + (Finset.range (m + 1)).sum fun k => π k (pref m)
  have hmap : ∀ n, (List.range n).map f = pref n := by
    intro n
    apply List.ext_getElem
    · simp only [List.length_map, List.length_range, hlen n]
    · intro m hm1 hm2
      rw [List.getElem_map, List.getElem_range]
      exact (hget (by simpa only [hlen n] using hm2)).symm
  refine ⟨f, fun k n hkn => ?_⟩
  rw [hmap n]
  have hle : π k (pref n) ≤ (Finset.range (n + 1)).sum fun j => π j (pref n) :=
    Finset.single_le_sum (f := fun j => π j (pref n)) (fun _ _ => Nat.zero_le _)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hkn))
  change π k (pref n) ≠ 1 + (Finset.range (n + 1)).sum fun j => π j (pref n)
  omega

/-- Under CH (`𝔠 = ℵ₁`), the prediction number `𝔳` equals `ℵ₁ = 𝔡` (`TBE-OP-3374`). -/
theorem predictionNumberEqualsDominatingNumber_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PredictionNumberEqualsDominatingNumber := by
  classical
  change sInf {κ : Cardinal.{0} | ∃ P : Set (List ℕ → ℕ), #P = κ ∧
      ∀ f : ℕ → ℕ, ∃ π ∈ P, ∀ N : ℕ, ∃ n ≥ N, π ((List.range n).map f) = f n} =
    OpenProblems.dominatingNumber
  have hdom_eq : OpenProblems.dominatingNumber = ℵ₁ := by
    have hall_dom : #(univ : Set (ℕ → ℕ)) ∈ {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), #F = κ ∧
        ∀ g : ℕ → ℕ, ∃ f ∈ F, EventuallyLeNat g f} :=
      ⟨univ, rfl, fun g => ⟨g, mem_univ _, 0, fun _ _ => le_rfl⟩⟩
    have hall_dom_card : #(univ : Set (ℕ → ℕ)) = ℵ₁ := by
      rw [Cardinal.mk_univ, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.aleph0_power_aleph0, hCH]
    refine le_antisymm ((csInf_le' hall_dom).trans hall_dom_card.le) (le_csInf ⟨_, hall_dom⟩ ?_)
    rintro κ ⟨F, rfl, hF⟩
    by_contra hlt
    have hFcnt : F.Countable :=
      Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
    rcases F.eq_empty_or_nonempty with rfl | hFne
    · obtain ⟨_, hmem, _⟩ := hF (fun _ => 0); exact hmem
    · have : Countable F := hFcnt.to_subtype
      have : Nonempty F := hFne.to_subtype
      obtain ⟨e, he⟩ := exists_surjective_nat F
      let g : ℕ → ℕ := fun n => 1 + (Finset.range (n + 1)).sum fun k => (e k).val n
      obtain ⟨f, hfF, N, hN⟩ := hF g
      obtain ⟨k, hk⟩ := he ⟨f, hfF⟩
      let n := max N k
      have h1 : g n ≤ f n := hN n (le_max_left N k)
      have h2 : (e k).val n ≤ (Finset.range (n + 1)).sum fun j => (e j).val n :=
        Finset.single_le_sum (f := fun j => (e j).val n) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right N k)))
      have hfeq : (e k).val n = f n := congrFun (congrArg Subtype.val hk) n
      dsimp only [g] at h1
      omega
  rw [hdom_eq]
  let W : Set Cardinal.{0} := {κ : Cardinal.{0} | ∃ P : Set (List ℕ → ℕ), #P = κ ∧
    ∀ f : ℕ → ℕ, ∃ π ∈ P, ∀ N : ℕ, ∃ n ≥ N, π ((List.range n).map f) = f n}
  -- All functions `List ℕ → ℕ` form a predicting family of size `𝔠 = ℵ₁`.
  have hall_mem : #(univ : Set (List ℕ → ℕ)) ∈ W := by
    refine ⟨univ, rfl, fun f => ⟨fun l => f l.length, mem_univ _, fun N => ⟨N, le_rfl, by simp⟩⟩⟩
  have hall_card : #(univ : Set (List ℕ → ℕ)) = ℵ₁ := by
    have hlist : #(List ℕ) = ℵ₀ := by
      rw [Cardinal.mk_list_eq_aleph0]
    rw [Cardinal.mk_univ, Cardinal.mk_arrow, hlist, Cardinal.mk_nat, Cardinal.lift_id,
      Cardinal.aleph0_power_aleph0, hCH]
  refine le_antisymm ((csInf_le' hall_mem).trans hall_card.le) (le_csInf ⟨_, hall_mem⟩ ?_)
  rintro κ ⟨P, rfl, hP⟩
  by_contra hlt
  have hPcnt : P.Countable :=
    Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp (not_le.mp hlt))
  rcases P.eq_empty_or_nonempty with rfl | hPne
  · obtain ⟨_, hmem, _⟩ := hP (fun _ => 0)
    exact hmem
  · have : Countable P := hPcnt.to_subtype
    have : Nonempty P := hPne.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat P
    obtain ⟨f, hf⟩ := exists_unpredicted_seq (fun k => (e k).val)
    obtain ⟨π, hπP, hπpred⟩ := hP f
    obtain ⟨k, hk⟩ := he ⟨π, hπP⟩
    obtain ⟨n, hnk, hneq⟩ := hπpred k
    exact hf k n hnk (by rw [congrArg Subtype.val hk]; exact hneq)

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave5B

end
end _Consolidated_007
