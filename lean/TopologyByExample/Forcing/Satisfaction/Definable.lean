/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PureTags
public import TopologyByExample.Forcing.Satisfaction.Basic
public import TopologyByExample.Forcing.Satisfaction.CodedFormulasDefinable

/-!
# Parameter-free definitions of codes and satisfaction

The bounded characterizations of the coded formulas, finite sequences and the satisfaction relation
are `PureDelta0`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

theorem pureDelta0_isFormationSeq (w g x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormationSeq (ρ w) (ρ g) (ρ x)) := by
  have hStep' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ i ∈ ρ (w + 3), ∃ j ∈ ρ (w + 3),
        ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
        ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
      (∃ m₁ ∈ ρ 1, ∃ y₁ ∈ ran (ρ (g + 3)), ZFSet.pair m₁ y₁ ∈ ρ (g + 3) ∧
        (ρ 0 = ZFSet.pair (zfNat 2) y₁ ∨ ρ 0 = ZFSet.pair (zfNat 4) y₁)) ∨
      (∃ m₁ ∈ ρ 1, ∃ m₂ ∈ ρ 1, ∃ y₁ ∈ ran (ρ (g + 3)), ∃ y₂ ∈ ran (ρ (g + 3)),
        ZFSet.pair m₁ y₁ ∈ ρ (g + 3) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 3) ∧
        ρ 0 = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))) :=
    (PureDelta0.bex (w + 3) (PureDelta0.bex (w + 4)
      ((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2)))).or
    ((PureDelta0.bex 1 (PureDelta0.bex_ran (g + 4)
      ((PureDelta0.pair_mem 1 0 (g + 5)).and
        ((PureDelta0.isTagged 2 0 2).or (PureDelta0.isTagged 4 0 2))))).or
     (PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex_ran (g + 5) (PureDelta0.bex_ran (g + 6)
      ((PureDelta0.pair_mem 3 1 (g + 7)).and
        ((PureDelta0.pair_mem 2 0 (g + 7)).and (PureDelta0.isTaggedPair 3 1 0 4))))))))
  have hFuncSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ p ∈ ρ (g + 1), ∃ m y, p = ZFSet.pair m y ∧ (m = ρ 0 ∨ m ∈ ρ 0)) ∧
      (∃ y ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y ∈ ρ (g + 1) ∧
        ∀ y' ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y' ∈ ρ (g + 1) → y' = y) ∧
      (∀ m ∈ ρ 0, ∃ y ∈ ran (ρ (g + 1)), ZFSet.pair m y ∈ ρ (g + 1) ∧
        ∀ y' ∈ ran (ρ (g + 1)), ZFSet.pair m y' ∈ ρ (g + 1) → y' = y)) :=
    (PureDelta0.ball (g + 1) (PureDelta0.bex_pair 0
      ((PureDelta0.eq 1 3).or (PureDelta0.mem 1 3)))).and
      ((PureDelta0.bex_ran (g + 1) ((PureDelta0.pair_mem 1 0 (g + 2)).and
        (PureDelta0.ball_ran (g + 2)
          ((PureDelta0.pair_mem 2 0 (g + 3)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball 0 (PureDelta0.bex_ran (g + 2) ((PureDelta0.pair_mem 1 0 (g + 3)).and
        (PureDelta0.ball_ran (g + 3)
          ((PureDelta0.pair_mem 2 0 (g + 4)).imp (PureDelta0.eq 0 1)))))))
  have hAllStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ y ∈ ran (ρ (g + 1)), ZFSet.pair (ρ 0) y ∈ ρ (g + 1) →
        (∃ i ∈ ρ (w + 1), ∃ j ∈ ρ (w + 1),
          y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
          y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
        (∃ m₁ ∈ ρ 0, ∃ y₁ ∈ ran (ρ (g + 1)), ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧
          (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
        (∃ m₁ ∈ ρ 0, ∃ m₂ ∈ ρ 0, ∃ y₁ ∈ ran (ρ (g + 1)), ∃ y₂ ∈ ran (ρ (g + 1)),
          ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 1) ∧
          y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂))) ∧
      (∀ m ∈ ρ 0, ∀ y ∈ ran (ρ (g + 1)), ZFSet.pair m y ∈ ρ (g + 1) →
        (∃ i ∈ ρ (w + 1), ∃ j ∈ ρ (w + 1),
          y = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨
          y = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∨
        (∃ m₁ ∈ m, ∃ y₁ ∈ ran (ρ (g + 1)), ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧
          (y = ZFSet.pair (zfNat 2) y₁ ∨ y = ZFSet.pair (zfNat 4) y₁)) ∨
        (∃ m₁ ∈ m, ∃ m₂ ∈ m, ∃ y₁ ∈ ran (ρ (g + 1)), ∃ y₂ ∈ ran (ρ (g + 1)),
          ZFSet.pair m₁ y₁ ∈ ρ (g + 1) ∧ ZFSet.pair m₂ y₂ ∈ ρ (g + 1) ∧
          y = ZFSet.pair (zfNat 3) (ZFSet.pair y₁ y₂)))) :=
    (PureDelta0.ball_ran (g + 1) ((PureDelta0.pair_mem 1 0 (g + 2)).imp
      (hStep'.reindex fun | 0 => 0 | 1 => 1 | n + 2 => n + 1))).and
      (PureDelta0.ball 0 (PureDelta0.ball_ran (g + 2)
        ((PureDelta0.pair_mem 1 0 (g + 3)).imp hStep')))
  have hMain := PureDelta0.bex w
    (hFuncSucc.and ((PureDelta0.pair_mem 0 (x + 1) (g + 1)).and hAllStep))
  refine hMain.of_iff fun ρ => exists_congr fun k => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨⟨hSub, hK, hLt⟩, hkx, hS0, hSLt⟩
    refine ⟨⟨fun p hp => ?_, fun m hm => ?_⟩, hkx, fun m hm y hy hmy => ?_⟩
    · obtain ⟨m, y, rfl, hm⟩ := hSub p hp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hm, mem_ran.mpr ⟨m, hp⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
      · obtain ⟨y, _, hky, hu⟩ := hK
        exact ⟨y, hky, fun y' hy' => hu y' (mem_ran.mpr ⟨m, hy'⟩) hy'⟩
      · obtain ⟨y, _, hmy, hu⟩ := hLt m hmk
        exact ⟨y, hmy, fun y' hy' => hu y' (mem_ran.mpr ⟨m, hy'⟩) hy'⟩
    · rcases ZFSet.mem_insert_iff.mp hm with rfl | hmk
      · exact hS0 y hy hmy
      · exact hSLt m hmk y hy hmy
  · rintro ⟨⟨hSub, hTot⟩, hkx, hS⟩
    refine ⟨⟨fun p hp => ?_, ?_, fun m hmk => ?_⟩, hkx,
      fun y hy hky => hS k (ZFSet.mem_insert k k) y hy hky,
      fun m hmk y hy hmy => hS m (ZFSet.mem_insert_of_mem k hmk) y hy hmy⟩
    · obtain ⟨m, hm, y, _, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
      exact ⟨m, y, rfl, ZFSet.mem_insert_iff.mp hm⟩
    · obtain ⟨y, hky, hu⟩ := hTot k (ZFSet.mem_insert k k)
      exact ⟨y, mem_ran.mpr ⟨k, hky⟩, hky, fun y' _ hy' => hu y' hy'⟩
    · obtain ⟨y, hmy, hu⟩ := hTot m (ZFSet.mem_insert_of_mem k hmk)
      exact ⟨y, mem_ran.mpr ⟨m, hmy⟩, hmy, fun y' _ hy' => hu y' hy'⟩

theorem pureFormula_isCodedFormulas (w C : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsCodedFormulas T (ρ w) (ρ C)) := by
  have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ w, ∀ j ∈ ρ w,
        ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ ρ C ∧
        ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ ρ C) ∧
      (∀ φ ∈ ρ C, ZFSet.pair (zfNat 2) φ ∈ ρ C ∧ ZFSet.pair (zfNat 4) φ ∈ ρ C) ∧
      (∀ φ ∈ ρ C, ∀ ψ ∈ ρ C, ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∈ ρ C)) :=
    (PureDelta0.ball w (PureDelta0.ball (w + 1)
      ((PureDelta0.taggedPair_mem 0 1 0 (C + 2)).and
       (PureDelta0.taggedPair_mem 1 1 0 (C + 2))))).and
    ((PureDelta0.ball C
      ((PureDelta0.tagged_mem 2 0 (C + 1)).and
       (PureDelta0.tagged_mem 4 0 (C + 1)))).and
     (PureDelta0.ball C (PureDelta0.ball (C + 1)
      (PureDelta0.taggedPair_mem 3 1 0 (C + 2)))))
  have h2 : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ ρ C, ∃ g ∈ T, IsFormationSeq (ρ w) g x) :=
    PureFormula.ball C (PureFormula.ex (pureDelta0_isFormationSeq (w + 2) 0 1).toPureFormula)
  exact (h1.toPureFormula.and h2).of_iff fun _ _ _ _ => by
    unfold IsCodedFormulas; tauto

theorem pureDelta0_isFormDepth (w C D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormDepth (ρ w) (ρ C) (ρ D)) := by
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ i ∈ ρ w, ∀ j ∈ ρ w,
        ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) (zfNat 0) ∈ ρ D ∧
        ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) (zfNat 0) ∈ ρ D) :=
    PureDelta0.ball w (PureDelta0.ball (w + 1)
      ((PureDelta0.taggedPair_nat_mem 0 1 0 0 (D + 2)).and
       (PureDelta0.taggedPair_nat_mem 1 1 0 0 (D + 2))))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ φ ∈ ρ C, ∀ d ∈ ρ w, ZFSet.pair φ d ∈ ρ D →
        ZFSet.pair (ZFSet.pair (zfNat 2) φ) (insert d d) ∈ ρ D ∧
        ZFSet.pair (ZFSet.pair (zfNat 4) φ) (insert d d) ∈ ρ D) :=
    PureDelta0.ball C (PureDelta0.ball (w + 1) ((PureDelta0.pair_mem 1 0 (D + 2)).imp
      ((PureDelta0.tagged_succ_mem 2 1 0 (D + 2)).and
       (PureDelta0.tagged_succ_mem 4 1 0 (D + 2)))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ φ ∈ ρ C, ∀ ψ ∈ ρ C, ∀ d₁ ∈ ρ w, ∀ d₂ ∈ ρ w,
        ZFSet.pair φ d₁ ∈ ρ D → ZFSet.pair ψ d₂ ∈ ρ D →
        ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) (insert (d₁ ∪ d₂) (d₁ ∪ d₂)) ∈ ρ D) :=
    PureDelta0.ball C (PureDelta0.ball (C + 1) (PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
      ((PureDelta0.pair_mem 3 1 (D + 4)).imp ((PureDelta0.pair_mem 2 0 (D + 4)).imp
        (PureDelta0.taggedPair_succUnion_mem 3 3 2 1 0 (D + 4)))))))
  exact ((PureDelta0.isFunc C w D).and (hAt.and (hUn.and hBin))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isFormOrder (w C D O : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFormOrder (ρ w) (ρ C) (ρ D) (ρ O)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ O, ∃ φ ∈ ρ C, ∃ ψ ∈ ρ C, p = ZFSet.pair φ ψ) :=
    PureDelta0.ball O (PureDelta0.bex (C + 1) (PureDelta0.bex (C + 2) (PureDelta0.isPair 1 0 2)))
  -- Inside `φ` (3), `ψ` (2), `d₁` (1), `d₂` (0), outer `n` at `n + 4`:
  have hTagLt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ t₁ ∈ zfNat.{u} 5, ∃ a₁, ρ 3 = ZFSet.pair t₁ a₁ ∧
        ∃ t₂ ∈ zfNat.{u} 5, ∃ a₂, ρ 2 = ZFSet.pair t₂ a₂ ∧ t₁ ∈ t₂) := by
    have h := PureDelta0.bex_pair 3
      (((PureDelta0.isNat 0 1).or ((PureDelta0.isNat 1 1).or
        ((PureDelta0.isNat 2 1).or ((PureDelta0.isNat 3 1).or (PureDelta0.isNat 4 1))))).and
      (PureDelta0.bex_pair 4
        (((PureDelta0.isNat 0 1).or ((PureDelta0.isNat 1 1).or
          ((PureDelta0.isNat 2 1).or ((PureDelta0.isNat 3 1).or (PureDelta0.isNat 4 1))))).and
         (PureDelta0.mem 3 1))))
    have h5iff : ∀ t : ZFSet.{u}, t ∈ zfNat.{u} 5 ↔
        t = zfNat 0 ∨ t = zfNat 1 ∨ t = zfNat 2 ∨ t = zfNat 3 ∨ t = zfNat 4 := fun t => by
      simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]; tauto
    exact h.of_iff fun ρ => by
      constructor
      · rintro ⟨t₁, a₁, h1, ht₁, t₂, a₂, h2, ht₂, hlt⟩
        exact ⟨t₁, (h5iff t₁).mpr ht₁, a₁, h1, t₂, (h5iff t₂).mpr ht₂, a₂, h2, hlt⟩
      · rintro ⟨t₁, ht₁, a₁, h1, t₂, ht₂, a₂, h2, hlt⟩
        exact ⟨t₁, a₁, h1, (h5iff t₁).mp ht₁, t₂, a₂, h2, (h5iff t₂).mp ht₂, hlt⟩
  have hAt : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ i₁ ∈ ρ (w + 4), ∃ j₁ ∈ ρ (w + 4), ∃ i₂ ∈ ρ (w + 4), ∃ j₂ ∈ ρ (w + 4),
        ((ρ 3 = ZFSet.pair (zfNat 0) (ZFSet.pair i₁ j₁) ∧
          ρ 2 = ZFSet.pair (zfNat 0) (ZFSet.pair i₂ j₂)) ∨
         (ρ 3 = ZFSet.pair (zfNat 1) (ZFSet.pair i₁ j₁) ∧
          ρ 2 = ZFSet.pair (zfNat 1) (ZFSet.pair i₂ j₂))) ∧
        (i₁ ∈ i₂ ∨ (i₁ = i₂ ∧ j₁ ∈ j₂))) :=
    PureDelta0.bex (w + 4) (PureDelta0.bex (w + 5) (PureDelta0.bex (w + 6) (PureDelta0.bex (w + 7)
      ((((PureDelta0.isTaggedPair 0 3 2 7).and (PureDelta0.isTaggedPair 0 1 0 6)).or
        ((PureDelta0.isTaggedPair 1 3 2 7).and (PureDelta0.isTaggedPair 1 1 0 6))).and
       ((PureDelta0.mem 3 1).or ((PureDelta0.eq 3 1).and (PureDelta0.mem 2 0)))))))
  have hUn : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ φ' ∈ ρ (C + 4), ∃ ψ' ∈ ρ (C + 4),
        ((ρ 3 = ZFSet.pair (zfNat 2) φ' ∧ ρ 2 = ZFSet.pair (zfNat 2) ψ') ∨
         (ρ 3 = ZFSet.pair (zfNat 4) φ' ∧ ρ 2 = ZFSet.pair (zfNat 4) ψ')) ∧
        ZFSet.pair φ' ψ' ∈ ρ (O + 4)) :=
    PureDelta0.bex (C + 4) (PureDelta0.bex (C + 5)
      ((((PureDelta0.isTagged 2 1 5).and (PureDelta0.isTagged 2 0 4)).or
        ((PureDelta0.isTagged 4 1 5).and (PureDelta0.isTagged 4 0 4))).and
       (PureDelta0.pair_mem 1 0 (O + 6))))
  have hBin : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ φ₁ ∈ ρ (C + 4), ∃ φ₂ ∈ ρ (C + 4), ∃ ψ₁ ∈ ρ (C + 4), ∃ ψ₂ ∈ ρ (C + 4),
        ρ 3 = ZFSet.pair (zfNat 3) (ZFSet.pair φ₁ φ₂) ∧
        ρ 2 = ZFSet.pair (zfNat 3) (ZFSet.pair ψ₁ ψ₂) ∧
        (ZFSet.pair φ₁ ψ₁ ∈ ρ (O + 4) ∨ (φ₁ = ψ₁ ∧ ZFSet.pair φ₂ ψ₂ ∈ ρ (O + 4)))) :=
    PureDelta0.bex (C + 4) (PureDelta0.bex (C + 5) (PureDelta0.bex (C + 6) (PureDelta0.bex (C + 7)
      ((PureDelta0.isTaggedPair 3 3 2 7).and ((PureDelta0.isTaggedPair 3 1 0 6).and
        ((PureDelta0.pair_mem 3 1 (O + 8)).or
          ((PureDelta0.eq 3 1).and (PureDelta0.pair_mem 2 0 (O + 8)))))))))
  have hRel := PureDelta0.ball C (PureDelta0.ball (C + 1)
    (PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
      ((PureDelta0.pair_mem 3 1 (D + 4)).imp ((PureDelta0.pair_mem 2 0 (D + 4)).imp
        ((PureDelta0.pair_mem 3 2 (O + 4)).iff
          ((PureDelta0.mem 1 0).or
            ((PureDelta0.eq 1 0).and (hTagLt.or (hAt.or (hUn.or hBin)))))))))))
  exact (hSub.and hRel).of_iff fun _ => Iff.rfl

theorem pureDelta0_isFinSeqs (w A F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFinSeqs (ρ w) (ρ A) (ρ F)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ F, ∃ n ∈ ρ w, ZFSet.IsFunc n (ρ A) s) :=
    PureDelta0.ball F (PureDelta0.bex (w + 1) (PureDelta0.isFunc 0 (A + 2) 1))
  have hEmpty : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => (∅ : ZFSet.{u}) ∈ ρ F) :=
    (PureDelta0.bex F (PureDelta0.isEmpty 0)).of_iff fun _ =>
      ⟨fun ⟨_, hm, h0⟩ => h0 ▸ hm, fun h => ⟨∅, h, rfl⟩⟩
  have hStep : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ F, ∀ n ∈ ρ w, ZFSet.IsFunc n (ρ A) s → ∀ a ∈ ρ A,
        insert (ZFSet.pair n a) s ∈ ρ F) := by
    have hInsMem : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        insert (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2) ∈ ρ (F + 3)) :=
      (PureDelta0.bex (F + 3) (PureDelta0.bex 0
        ((PureDelta0.isPair 3 2 0).and (PureDelta0.isInsert 0 4 1)))).of_iff fun ρ =>
          ⟨fun ⟨u, hm, p, _, hp, hi⟩ => by
            simp only [envCons_zero, envCons_succ] at hp hi; rw [hi, hp] at hm; exact hm,
           fun h => ⟨insert (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2), h,
             ZFSet.pair (ρ 1) (ρ 0), ZFSet.mem_insert _ _, rfl, rfl⟩⟩
    exact PureDelta0.ball F (PureDelta0.ball (w + 1) ((PureDelta0.isFunc 0 (A + 2) 1).imp
      (PureDelta0.ball (A + 2) hInsMem)))
  exact (hSub.and (hEmpty.and hStep)).of_iff fun _ => Iff.rfl

theorem pureDelta0_isConsFinSeq (w A x s s' : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsConsFinSeq (ρ w) (ρ A) (ρ x) (ρ s) (ρ s')) := by
  -- Inside `bex w`, `n` is at `0` and outer `k` is at `k + 1`.
  have hFuncSucc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (insert (ρ 0) (ρ 0)) (ρ (A + 1)) (ρ (s' + 1))) := by
    have h := (PureDelta0.ball (s' + 1) (PureDelta0.bex_pair 0
      (((PureDelta0.eq 1 3).or (PureDelta0.mem 1 3)).and (PureDelta0.mem 0 (A + 4))))).and
      ((PureDelta0.bex (A + 1) ((PureDelta0.pair_mem 1 0 (s' + 2)).and
        (PureDelta0.ball (A + 2)
          ((PureDelta0.pair_mem 2 0 (s' + 3)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball 0 (PureDelta0.bex (A + 2) ((PureDelta0.pair_mem 1 0 (s' + 3)).and
        (PureDelta0.ball (A + 3)
          ((PureDelta0.pair_mem 2 0 (s' + 4)).imp (PureDelta0.eq 0 1)))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, ⟨v0, hv0A, hv0, hu0⟩, hLt⟩
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, v, rfl, hk, hvA⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hk, hvA⟩
      · rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
        · refine ⟨v0, hv0, fun w hw => ?_⟩
          obtain ⟨_, w', hp, _, hw'A⟩ := hSub _ hw
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
          exact hu0 w hw'A hw
        · obtain ⟨v, _, hkv, hu⟩ := hLt k hkn
          refine ⟨v, hkv, fun w hw => ?_⟩
          obtain ⟨_, w', hp, _, hw'A⟩ := hSub _ hw
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
          exact hu w hw'A hw
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, ?_, fun k hkn => ?_⟩
      · obtain ⟨k, hk, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨k, v, rfl, ZFSet.mem_insert_iff.mp hk, hvA⟩
      · obtain ⟨v, hv, hu⟩ := hTot (ρ 0) (ZFSet.mem_insert _ _)
        exact ⟨v, (ZFSet.pair_mem_prod.mp (hSub hv)).2, hv, fun w _ hw => hu w hw⟩
      · obtain ⟨v, hv, hu⟩ := hTot k (ZFSet.mem_insert_of_mem _ hkn)
        exact ⟨v, (ZFSet.pair_mem_prod.mp (hSub hv)).2, hv, fun w _ hw => hu w hw⟩
  have h0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (zfNat.{u} 0) (ρ (x + 1)) ∈ ρ (s' + 1)) :=
    (PureDelta0.bex_pair_mem (s' + 1)
      ((PureDelta0.isNat 0 1).and (PureDelta0.eq 0 (x + 3)))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hp, h1, h2⟩ => by
          simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
         fun hp => ⟨_, _, hp, rfl, rfl⟩⟩
  have hShift : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 0, ∀ v ∈ ρ (A + 1), ZFSet.pair k v ∈ ρ (s + 1) →
        ZFSet.pair (insert k k) v ∈ ρ (s' + 1)) := by
    have hPairS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (insert (ρ 1) (ρ 1)) (ρ 0) ∈ ρ (s' + 3)) :=
      (PureDelta0.bex_pair_mem (s' + 3)
        ((PureDelta0.isSucc 3 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨a, b, hp, h1, h2⟩ => by
            simp only [envCons_zero, envCons_succ] at h1 h2; rw [h1, h2] at hp; exact hp,
           fun hp => ⟨_, _, hp, rfl, rfl⟩⟩
    exact PureDelta0.ball 0 (PureDelta0.ball (A + 2) ((PureDelta0.pair_mem 1 0 (s + 3)).imp hPairS))
  exact (PureDelta0.bex w ((PureDelta0.isFunc 0 (A + 1) (s + 1)).and
    (hFuncSucc.and (h0.and hShift)))).of_iff fun _ => Iff.rfl

theorem pureDelta0_isSatRel (w A F C S : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsSatRel (ρ w) (ρ A) (ρ F) (ρ C) (ρ S)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ S, ∃ φ ∈ ρ C, ∃ s ∈ ρ F, p = ZFSet.pair φ s) :=
    PureDelta0.ball S (PureDelta0.bex (C + 1) (PureDelta0.bex (F + 2) (PureDelta0.isPair 1 0 2)))
  -- Inside `s` (3), `n` (2), `i` (1), `j` (0), outer `k` at `k + 4`:
  have hMemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₁ ∈ v₂) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ ∃ z ∈ v₂, z = ∅)) :=
    ((PureDelta0.mem 1 2).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) (PureDelta0.bex (A + 5)
        ((PureDelta0.pair_mem 3 1 5).and ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.mem 1 0))))))).or
    (((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 0 (PureDelta0.isEmpty 0))))))
  have hEqRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ∃ v₂ ∈ ρ (A + 4),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₁ = v₂) ∨
      (ρ 1 ∈ ρ 2 ∧ ρ 0 ∉ ρ 2 ∧ ∃ v₁ ∈ ρ (A + 4), ZFSet.pair (ρ 1) v₁ ∈ ρ 3 ∧ v₁ = ∅) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∈ ρ 2 ∧ ∃ v₂ ∈ ρ (A + 4), ZFSet.pair (ρ 0) v₂ ∈ ρ 3 ∧ v₂ = ∅) ∨
      (ρ 1 ∉ ρ 2 ∧ ρ 0 ∉ ρ 2)) :=
    ((PureDelta0.mem 1 2).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) (PureDelta0.bex (A + 5)
        ((PureDelta0.pair_mem 3 1 5).and ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.eq 1 0))))))).or
    (((PureDelta0.mem 1 2).and (((PureDelta0.mem 0 2).not).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.isEmpty 0))))).or
     ((((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).and
      (PureDelta0.bex (A + 4) ((PureDelta0.pair_mem 1 0 4).and (PureDelta0.isEmpty 0))))).or
      (((PureDelta0.mem 1 2).not).and ((PureDelta0.mem 0 2).not))))
  have hAtRaw := PureDelta0.ball (w + 2) (PureDelta0.ball (w + 3)
    (((PureDelta0.taggedPair_pair_mem 0 1 0 3 (S + 4)).iff hMemRaw).and
     ((PureDelta0.taggedPair_pair_mem 1 1 0 3 (S + 4)).iff hEqRaw)))
  have hUn := PureDelta0.ball (C + 2)
    (((PureDelta0.tagged_pair_mem 2 0 2 (S + 3)).iff (PureDelta0.pair_mem 0 2 (S + 3)).not).and
     ((PureDelta0.tagged_pair_mem 4 0 2 (S + 3)).iff
       (PureDelta0.bex (A + 3) (PureDelta0.bex (F + 4)
         ((pureDelta0_isConsFinSeq (w + 5) (A + 5) 1 4 0).and
           (PureDelta0.pair_mem 2 0 (S + 5)))))))
  have hBin := PureDelta0.ball (C + 2) (PureDelta0.ball (C + 3)
    ((PureDelta0.taggedPair_pair_mem 3 1 0 3 (S + 4)).iff
      ((PureDelta0.pair_mem 1 3 (S + 4)).and (PureDelta0.pair_mem 0 3 (S + 4)))))
  have hBody := PureDelta0.ball F (PureDelta0.ball (w + 1)
    ((PureDelta0.isFunc 0 (A + 2) 1).imp (hAtRaw.and (hUn.and hBin))))
  refine (hSub.and hBody).of_iff fun ρ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ =>
    forall_congr' fun n => imp_congr_right fun _ =>
    imp_congr_right fun hsF => and_congr_left fun _ =>
    forall_congr' fun i => imp_congr_right fun _ =>
    forall_congr' fun j => imp_congr_right fun _ => and_congr (iff_congr Iff.rfl ?_)
      (iff_congr Iff.rfl ?_)
  · constructor
    · rintro (⟨hi, hj, v₁, hv₁A, v₂, hv₂A, h1, h2, hlt⟩ | ⟨hni, hj, v₂, hv₂A, h2, z, hzv₂, hz0⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, hlt⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inr ⟨hni, rfl⟩, Or.inl ⟨hj, h2⟩, hz0 ▸ hzv₂⟩
    · rintro ⟨v₁, _, v₂, _, (⟨hi, h1⟩ | ⟨hni, rfl⟩), (⟨hj, h2⟩ | ⟨_, rfl⟩), hlt⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, hlt⟩
      · exact (ZFSet.notMem_empty _ hlt).elim
      · exact Or.inr ⟨hni, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, ∅, hlt, rfl⟩
      · exact (ZFSet.notMem_empty _ hlt).elim
  · constructor
    · rintro (⟨hi, hj, v₁, hv₁A, v₂, hv₂A, h1, h2, heq⟩ | ⟨hi, hnj, v₁, hv₁A, h1, heq⟩ |
        ⟨hni, hj, v₂, hv₂A, h2, heq⟩ | ⟨hni, hnj⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, heq⟩
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁A, ∅, ZFSet.mem_insert _ _,
          Or.inl ⟨hi, h1⟩, Or.inr ⟨hnj, rfl⟩, heq⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂A,
          Or.inr ⟨hni, rfl⟩, Or.inl ⟨hj, h2⟩, heq.symm⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, ∅, ZFSet.mem_insert _ _,
          Or.inr ⟨hni, rfl⟩, Or.inr ⟨hnj, rfl⟩, rfl⟩
    · rintro ⟨v₁, _, v₂, _, (⟨hi, h1⟩ | ⟨hni, rfl⟩), (⟨hj, h2⟩ | ⟨hnj, rfl⟩), heq⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, heq⟩
      · exact Or.inr (Or.inl ⟨hi, hnj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2, h1, heq⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hni, hj, v₂,
          (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, heq.symm⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨hni, hnj⟩))

end TopologyByExample.Forcing
