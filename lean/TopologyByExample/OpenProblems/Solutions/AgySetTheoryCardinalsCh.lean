/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SelectionAndReals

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
open TopologyByExample.SetTheory

/-! ### 1. `ℵ₁ ≤ 𝔦` and `¬(𝔦 < 𝔞)` under CH (TBE-OP-0046) -/

private def bitmask (l : List ℕ) : ℕ :=
  l.foldl (fun acc k => acc ||| 2 ^ k) 0

private theorem testBit_bitmask_aux (l : List ℕ) (acc k : ℕ) :
    (l.foldl (fun a j => a ||| 2 ^ j) acc).testBit k = (acc.testBit k || decide (k ∈ l)) := by
  induction l generalizing acc with
  | nil => simp
  | cons a t ih =>
    simp only [List.foldl_cons, ih, Nat.testBit_or, Nat.testBit_two_pow, List.mem_cons]
    by_cases hka : k = a
    · subst hka; simp
    · simp [hka, Ne.symm hka]

private theorem testBit_bitmask (l : List ℕ) (k : ℕ) :
    (bitmask l).testBit k = decide (k ∈ l) := by
  simp [bitmask, testBit_bitmask_aux]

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
      have hj : 2 ^ j ∈ {n : ℕ | n.testBit j = true} := by simp
      have hk : 2 ^ j ∈ {n : ℕ | n.testBit k = true} := by
        have hmem : (2 ^ j : ℕ) ∈ (fun m : ℕ => {n : ℕ | n.testBit m = true}) j := hj
        rw [hjk] at hmem
        exact hmem
      simpa [Nat.testBit_two_pow] using hk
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
            exact ⟨ℐ₀, hℐ₀, by simp⟩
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
            · simp [σ, hkF]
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
            · simp [σ, hkNotF]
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
          ext x; simp
        rw [this]
        exact (Filter.biInter_finset_mem _).mpr fun i _ => hBU (e i).val (e i).property
      rw [Set.infinite_iff_exists_gt]
      intro m
      have hcompl : ((Finset.range (m + 1) : Set ℕ)ᶜ) ∈ U :=
        hUfree (by simp [Filter.mem_cofinite])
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
    simpa [Real.dist_eq] using hK k hKk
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
