/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Constructible.StageFormulas

/-!
# Satisfaction in the constructible hierarchy

If `A` is an element of `L_(γ+1)` with `γ` infinite, then the finite sequences from `A` and the
satisfaction relation of `A` are elements of a level finitely many steps later.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then `finSeqs A ∈ lStage (γ + 4)`. -/
theorem finSeqs_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    finSeqs A ∈ lStage (ordAddNat γ 4) := by
  have hAsub : A ⊆ lStage γ := by rw [lStage_succ] at hA; exact (mem_defPowerset.mp hA).1
  have hSub3 : finSeqs A ⊆ lStage (ordAddNat γ 3) := by
    intro s hs
    obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
    refine finite_mem_lStage_succ
      ⟨(List.range m).map (fun r => ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r))),
        fun p => ?_⟩ fun p hp => ?_
    · rw [List.mem_map]
      constructor
      · intro hp
        obtain ⟨k, hkm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hkm (zfNat_mem_omega m))
        exact ⟨r, List.mem_range.mpr (zfNat_mem_iff.mp hkm),
          congrArg (ZFSet.pair _) (apply_eq_of_mem (isFunction_of_isFunc hsF) hp)⟩
      · rintro ⟨r, hr, rfl⟩
        have hrm : zfNat.{u} r ∈ zfNat.{u} m := zfNat_mem_iff.mpr (List.mem_range.mp hr)
        exact pair_apply_mem (isFunction_of_isFunc hsF) ((dom_eq_of_isFunc hsF).symm ▸ hrm)
    · obtain ⟨k, hkm, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
      have hkG : k ∈ lStage γ :=
        lStage_mono hγ (isTransitive_lStage Ordinal.omega0 _
          (zfNat_mem_lStage_omega m) hkm)
      exact pair_mem_lStage_add_two hkG (hAsub hvA)
  have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 2) (ρ 0)) :=
    PureDelta0.bex 1 (PureDelta0.isFunc 0 3 1)
  have hEq : finSeqs A =
      ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s) (lStage (ordAddNat γ 3)) := by
    ext s; rw [ZFSet.mem_sep, mem_finSeqs]
    exact ⟨fun h => ⟨hSub3 (mem_finSeqs.mpr h), h⟩, And.right⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hP [ZFSet.omega, A]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 3)))
            omega_mem_lStage_omega_succ
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 3)) hA)

/-- Helper combinator for evaluating `envOfFinSeq (ρ si) i` inside a `PureDelta0` predicate:
given `P` expecting the value `v` at index `0` and the remaining environment shifted by `+1`,
`withEnvVal i si wi P` asserts `P (envCons (envOfFinSeq (ρ si) i) ρ)` whenever `ρ si` is a
function and `ρ wi = ZFSet.omega`. -/
private theorem pureDelta0_withEnvVal (i si wi : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : PureDelta0 P) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ si ∧ k = zfNat.{u} i ∧ P (envCons v ρ)) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ si → k ≠ zfNat.{u} i) ∧
        ∃ e ∈ ρ wi, e = ∅ ∧ P (envCons e ρ))) := by
  have hLeft : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ k v, ZFSet.pair k v ∈ ρ si ∧ k = zfNat.{u} i ∧ P (envCons v ρ)) :=
    (PureDelta0.bex_pair_mem si ((PureDelta0.isNat i 1).and
      (hP.reindex fun | 0 => 0 | n + 1 => n + 2))).of_iff fun ρ => by
        have heq : ∀ k v, (envCons v (envCons k ρ) ∘
            fun m => match m with | 0 => 0 | n + 1 => n + 2) = envCons v ρ := fun k v => by
          funext m; cases m <;> rfl
        constructor
        · rintro ⟨k, v, hkv, hk, hp⟩
          exact ⟨k, v, hkv, hk, (heq k v) ▸ hp⟩
        · rintro ⟨k, v, hkv, hk, hp⟩
          exact ⟨k, v, hkv, hk, (heq k v).symm ▸ hp⟩
  have hNone : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k v, ZFSet.pair k v ∈ ρ si → k ≠ zfNat.{u} i) :=
    PureDelta0.ball_pair_mem si (PureDelta0.isNat i 1).not
  have hRight : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ e ∈ ρ wi, e = ∅ ∧ P (envCons e ρ)) :=
    PureDelta0.bex wi ((PureDelta0.isEmpty 0).and hP)
  exact hLeft.or (hNone.and hRight)

/-- For each fixed formula `φ : ZFFormula`, there is a `PureDelta0` predicate on `[s, A, F, ω]`
matching `Realize {x | x ∈ A} φ (envOfFinSeq s)` when `s ∈ F = finSeqs A` and `ω = ZFSet.omega`. -/
private theorem pureDelta0_realize_finSeq (φ : ZFFormula) :
    ∃ P : (ℕ → ZFSet.{u}) → Prop, PureDelta0 P ∧
      ∀ (A s : ZFSet.{u}), s ∈ finSeqs A →
        (P (envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}])) ↔
          Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) := by
  induction φ with
  | mem i j =>
    let Q := fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ 1 ∧ k = zfNat.{u} j ∧ ρ 0 ∈ v) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ 1 → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ρ 4, e = ∅ ∧ ρ 0 ∈ e)
    have hQ : PureDelta0 Q :=
      (pureDelta0_withEnvVal j 1 4 (PureDelta0.mem 1 0)).of_iff fun ρ => Iff.rfl
    have hP := pureDelta0_withEnvVal i 0 3 hQ
    refine ⟨_, hP, fun A s hs => ?_⟩
    obtain ⟨n, _, hsF⟩ := mem_finSeqs.mp hs
    have hStep : ∀ (idx : ℕ) (R : ZFSet.{u} → Prop),
        ((∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} idx ∧ R v) ∨
          ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} idx) ∧
            ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ R e)) ↔ R (envOfFinSeq s idx) := by
      intro idx R
      unfold envOfFinSeq
      split_ifs with hdom
      · have hpair := pair_apply_mem (isFunction_of_isFunc hsF) hdom
        constructor
        · rintro (⟨k, v, hkv, rfl, hR⟩ | ⟨hnone, _⟩)
          · rwa [apply_eq_of_mem (isFunction_of_isFunc hsF) hkv]
          · exact (hnone _ _ hpair rfl).elim
        · intro hR
          exact Or.inl ⟨zfNat idx, apply s (zfNat idx), hpair, rfl, hR⟩
      · constructor
        · rintro (⟨k, v, hkv, rfl, _⟩ | ⟨_, e, _, rfl, hR⟩)
          · exact (hdom (mem_dom.mpr ⟨v, hkv⟩)).elim
          · exact hR
        · intro hR
          exact Or.inr ⟨fun k v hkv heq => hdom (heq ▸ mem_dom.mpr ⟨v, hkv⟩),
            ∅, zfNat_mem_omega 0, rfl, hR⟩
    simp only [Q, envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, realize_mem]
    rw [hStep i (fun u => (∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} j ∧ u ∈ v) ∨
      ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ u ∈ e)),
      hStep j (fun v => envOfFinSeq s i ∈ v)]
  | eq i j =>
    let Q := fun ρ : ℕ → ZFSet.{u} =>
      (∃ k v, ZFSet.pair k v ∈ ρ 1 ∧ k = zfNat.{u} j ∧ ρ 0 = v) ∨
      ((∀ k v, ZFSet.pair k v ∈ ρ 1 → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ρ 4, e = ∅ ∧ ρ 0 = e)
    have hQ : PureDelta0 Q :=
      (pureDelta0_withEnvVal j 1 4 (PureDelta0.eq 1 0)).of_iff fun ρ => Iff.rfl
    have hP := pureDelta0_withEnvVal i 0 3 hQ
    refine ⟨_, hP, fun A s hs => ?_⟩
    obtain ⟨n, _, hsF⟩ := mem_finSeqs.mp hs
    have hStep : ∀ (idx : ℕ) (R : ZFSet.{u} → Prop),
        ((∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} idx ∧ R v) ∨
          ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} idx) ∧
            ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ R e)) ↔ R (envOfFinSeq s idx) := by
      intro idx R
      unfold envOfFinSeq
      split_ifs with hdom
      · have hpair := pair_apply_mem (isFunction_of_isFunc hsF) hdom
        constructor
        · rintro (⟨k, v, hkv, rfl, hR⟩ | ⟨hnone, _⟩)
          · rwa [apply_eq_of_mem (isFunction_of_isFunc hsF) hkv]
          · exact (hnone _ _ hpair rfl).elim
        · intro hR
          exact Or.inl ⟨zfNat idx, apply s (zfNat idx), hpair, rfl, hR⟩
      · constructor
        · rintro (⟨k, v, hkv, rfl, _⟩ | ⟨_, e, _, rfl, hR⟩)
          · exact (hdom (mem_dom.mpr ⟨v, hkv⟩)).elim
          · exact hR
        · intro hR
          exact Or.inr ⟨fun k v hkv heq => hdom (heq ▸ mem_dom.mpr ⟨v, hkv⟩),
            ∅, zfNat_mem_omega 0, rfl, hR⟩
    simp only [Q, envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, realize_eq]
    rw [hStep i (fun u => (∃ k v, ZFSet.pair k v ∈ s ∧ k = zfNat.{u} j ∧ u = v) ∨
      ((∀ k v, ZFSet.pair k v ∈ s → k ≠ zfNat.{u} j) ∧
        ∃ e ∈ ZFSet.omega.{u}, e = ∅ ∧ u = e)),
      hStep j (fun v => envOfFinSeq s i = v)]
  | not ψ ih =>
    obtain ⟨P, hP, hIff⟩ := ih
    exact ⟨_, hP.not, fun A s hs => by rw [realize_not, ← hIff A s hs]⟩
  | and ψ₁ ψ₂ ih1 ih2 =>
    obtain ⟨P₁, hP₁, hIff1⟩ := ih1
    obtain ⟨P₂, hP₂, hIff2⟩ := ih2
    exact ⟨_, hP₁.and hP₂, fun A s hs => by rw [realize_and, ← hIff1 A s hs, ← hIff2 A s hs]⟩
  | ex ψ ih =>
    obtain ⟨P, hP, hIff⟩ := ih
    have hEx : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ s' ∈ ρ 2, IsConsFinSeq (ρ 3) (ρ 1) x (ρ 0) s' ∧
          P (envCons s' (fun k => ρ (k + 1)))) :=
      (PureDelta0.bex 1 (PureDelta0.bex 3
        ((pureDelta0_isConsFinSeq 5 3 1 2 0).and
          (hP.reindex fun | 0 => 0 | n + 1 => n + 3)))).of_iff fun ρ => by
        have heq : ∀ x s', (envCons s' (envCons x ρ) ∘
            fun m => match m with | 0 => 0 | n + 1 => n + 3) =
            envCons s' (fun k => ρ (k + 1)) := fun x s' => by
          funext m; cases m <;> rfl
        constructor
        · rintro ⟨x, hx, s', hs', hc, hp⟩
          exact ⟨x, hx, s', hs', hc, (heq x s') ▸ hp⟩
        · rintro ⟨x, hx, s', hs', hc, hp⟩
          exact ⟨x, hx, s', hs', hc, (heq x s').symm ▸ hp⟩
    refine ⟨_, hEx, fun A s hs => ?_⟩
    obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
    have hShift : ∀ s', (envCons s' (fun k =>
        envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}]) (k + 1))) =
        envCons s' (envOfList [A, finSeqs A, ZFSet.omega.{u}]) := fun s' => by
      funext k; cases k <;> rfl
    rw [realize_ex]
    constructor
    · rintro ⟨x, hxA, s', hs'F, hcons, hPs'⟩
      simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
        List.getElem?_cons_succ, Option.getD_some] at hxA hs'F hcons
      rw [hShift s', hIff A s' hs'F] at hPs'
      have hs'Eq := isConsFinSeq_unique hcons
      rw [hs'Eq, envOfFinSeq_consFinSeq hxA hnw hsF] at hPs'
      exact ⟨x, hxA, hPs'⟩
    · rintro ⟨x, hxA, hReal⟩
      refine ⟨x, by simpa [envOfList] using hxA,
        consFinSeq x s, by simpa [envOfList] using consFinSeq_mem_finSeqs hxA hs,
        by simpa [envOfList] using consFinSeq_isConsFinSeq hxA hnw hsF, ?_⟩
      rw [hShift, hIff A _ (consFinSeq_mem_finSeqs hxA hs), envOfFinSeq_consFinSeq hxA hnw hsF]
      exact hReal

/-- For each fixed `φ : ZFFormula`, its satisfaction slice over `A` lies in `lStage (γ + 5)`. -/
private theorem satSlice_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ)
    {A : ZFSet.{u}} (hA : A ∈ lStage (Order.succ γ)) (φ : ZFFormula) :
    ZFSet.sep (fun s => Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) (finSeqs A) ∈
      lStage (ordAddNat γ 5) := by
  obtain ⟨P, hP, hIff⟩ := pureDelta0_realize_finSeq.{u} φ
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 ∈ ρ 2 ∧ P ρ) :=
    (PureDelta0.mem 0 2).and hP
  have hEq : ZFSet.sep (fun s => Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s)) (finSeqs A) =
      ZFSet.sep (fun s => s ∈ finSeqs A ∧
        P (envCons s (envOfList [A, finSeqs A, ZFSet.omega.{u}]))) (lStage (ordAddNat γ 4)) := by
    ext s; simp only [ZFSet.mem_sep]
    constructor
    · rintro ⟨hs, hR⟩
      exact ⟨isTransitive_lStage _ _ hF hs, hs, (hIff A s hs).mpr hR⟩
    · rintro ⟨_, hs, hPs⟩
      exact ⟨hs, (hIff A s hs).mp hPs⟩
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 hQ [A, finSeqs A, ZFSet.omega]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 4)) hA
        · exact hF
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 4)))
            omega_mem_lStage_omega_succ)

/-- Local satisfaction relation over a subformula-closed finite set `U` of formula codes. -/
private def IsLocalSatRel (w A F U W : ZFSet.{u}) : Prop :=
  (∀ p ∈ W, ∃ c ∈ U, ∃ s ∈ F, p = ZFSet.pair c s) ∧
  (∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s →
    (∀ c ∈ U, ∀ i ∈ w, ∀ j ∈ w,
      (c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) →
        (ZFSet.pair c s ∈ W ↔
          ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
            IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂)) ∧
      (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) →
        (ZFSet.pair c s ∈ W ↔
          ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
            IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂))) ∧
    (∀ c ∈ U, ∀ φ ∈ U,
      (c = ZFSet.pair (zfNat 2) φ → (ZFSet.pair c s ∈ W ↔ ZFSet.pair φ s ∉ W)) ∧
      (c = ZFSet.pair (zfNat 4) φ →
        (ZFSet.pair c s ∈ W ↔
          ∃ x ∈ A, ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ W))) ∧
    (∀ c ∈ U, ∀ φ ∈ U, ∀ ψ ∈ U,
      c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) →
        (ZFSet.pair c s ∈ W ↔ ZFSet.pair φ s ∈ W ∧ ZFSet.pair ψ s ∈ W)))

private theorem pureDelta0_isLocalSatRel (w A F U W : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsLocalSatRel (ρ w) (ρ A) (ρ F) (ρ U) (ρ W)) := by
  have hSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ W, ∃ c ∈ ρ U, ∃ s ∈ ρ F, p = ZFSet.pair c s) :=
    PureDelta0.ball W (PureDelta0.bex (U + 1) (PureDelta0.bex (F + 2) (PureDelta0.isPair 1 0 2)))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `i ∈ w` (+4), `j ∈ w` (+5):
  -- `j=0, i=1, c=2, n=3, s=4`, outer `k` at `k + 5`.
  have hMemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₁ ∈ v₂) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ ∃ z ∈ v₂, z = ∅)) :=
    ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) (PureDelta0.bex (A + 6)
        ((PureDelta0.pair_mem 3 1 6).and ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.mem 1 0))))))).or
    (((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.bex 0 (PureDelta0.isEmpty 0))))))
  have hEqRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ∃ v₂ ∈ ρ (A + 5),
        ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₁ = v₂) ∨
      (ρ 1 ∈ ρ 3 ∧ ρ 0 ∉ ρ 3 ∧ ∃ v₁ ∈ ρ (A + 5), ZFSet.pair (ρ 1) v₁ ∈ ρ 4 ∧ v₁ = ∅) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∈ ρ 3 ∧ ∃ v₂ ∈ ρ (A + 5), ZFSet.pair (ρ 0) v₂ ∈ ρ 4 ∧ v₂ = ∅) ∨
      (ρ 1 ∉ ρ 3 ∧ ρ 0 ∉ ρ 3)) :=
    ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) (PureDelta0.bex (A + 6)
        ((PureDelta0.pair_mem 3 1 6).and ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.eq 1 0))))))).or
    (((PureDelta0.mem 1 3).and (((PureDelta0.mem 0 3).not).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isEmpty 0))))).or
     ((((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).and
      (PureDelta0.bex (A + 5) ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.isEmpty 0))))).or
      (((PureDelta0.mem 1 3).not).and ((PureDelta0.mem 0 3).not))))
  have hAtoms := PureDelta0.ball (U + 2) (PureDelta0.ball (w + 3) (PureDelta0.ball (w + 4)
    (((PureDelta0.isTaggedPair 0 1 0 2).imp
        ((PureDelta0.pair_mem 2 4 (W + 5)).iff hMemRaw)).and
     ((PureDelta0.isTaggedPair 1 1 0 2).imp
        ((PureDelta0.pair_mem 2 4 (W + 5)).iff hEqRaw)))))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `φ ∈ U` (+4): `φ=0, c=1, n=2, s=3`
  have hUnary := PureDelta0.ball (U + 2) (PureDelta0.ball (U + 3)
    (((PureDelta0.isTagged 2 0 1).imp
        ((PureDelta0.pair_mem 1 3 (W + 4)).iff (PureDelta0.pair_mem 0 3 (W + 4)).not)).and
     ((PureDelta0.isTagged 4 0 1).imp
        ((PureDelta0.pair_mem 1 3 (W + 4)).iff
          (PureDelta0.bex (A + 4) (PureDelta0.bex (F + 5)
            ((pureDelta0_isConsFinSeq (w + 6) (A + 6) 1 5 0).and
              (PureDelta0.pair_mem 2 0 (W + 6)))))))))
  -- Under `s ∈ F` (+1), `n ∈ w` (+2), `c ∈ U` (+3), `φ ∈ U` (+4), `ψ ∈ U` (+5):
  -- `ψ=0, φ=1, c=2, n=3, s=4`
  have hAnd := PureDelta0.ball (U + 2) (PureDelta0.ball (U + 3) (PureDelta0.ball (U + 4)
    ((PureDelta0.isTaggedPair 3 1 0 2).imp
      ((PureDelta0.pair_mem 2 4 (W + 5)).iff
        ((PureDelta0.pair_mem 1 4 (W + 5)).and (PureDelta0.pair_mem 0 4 (W + 5)))))))
  have hBody := PureDelta0.ball F (PureDelta0.ball (w + 1)
    ((PureDelta0.isFunc 0 (A + 2) 1).imp (hAtoms.and (hUnary.and hAnd))))
  refine (hSub.and hBody).of_iff fun ρ => and_congr_right fun _ =>
    forall_congr' fun s => imp_congr_right fun _ =>
    forall_congr' fun n => imp_congr_right fun _ =>
    imp_congr_right fun hsF => and_congr_left fun _ =>
    forall_congr' fun c => imp_congr_right fun _ =>
    forall_congr' fun i => imp_congr_right fun _ =>
    forall_congr' fun j => imp_congr_right fun _ => ?_
  have hMemIff :
      ((i ∈ n ∧ j ∈ n ∧ ∃ v₁ ∈ ρ A, ∃ v₂ ∈ ρ A,
          ZFSet.pair i v₁ ∈ s ∧ ZFSet.pair j v₂ ∈ s ∧ v₁ ∈ v₂) ∨
        (i ∉ n ∧ j ∈ n ∧ ∃ v₂ ∈ ρ A, ZFSet.pair j v₂ ∈ s ∧ ∃ z ∈ v₂, z = ∅)) ↔
      (∃ v₁ ∈ insert (∅ : ZFSet.{u}) (ρ A), ∃ v₂ ∈ insert (∅ : ZFSet.{u}) (ρ A),
        IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂) := by
    constructor
    · rintro (⟨hi, hj, v₁, hv₁, v₂, hv₂, h1, h2, h12⟩ | ⟨hi, hj, v₂, hv₂, h2, z, hzv₂, rfl⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, h12⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inr ⟨hi, rfl⟩, Or.inl ⟨hj, h2⟩, hzv₂⟩
    · rintro ⟨v₁, hv₁, v₂, hv₂, (⟨hi, h1⟩ | ⟨hi, rfl⟩), (⟨hj, h2⟩ | ⟨hj, rfl⟩), h12⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, h12⟩
      · exact (ZFSet.notMem_empty _ h12).elim
      · exact Or.inr ⟨hi, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h2, ∅, h12, rfl⟩
      · exact (ZFSet.notMem_empty _ h12).elim
  have hEqIff :
      ((i ∈ n ∧ j ∈ n ∧ ∃ v₁ ∈ ρ A, ∃ v₂ ∈ ρ A,
          ZFSet.pair i v₁ ∈ s ∧ ZFSet.pair j v₂ ∈ s ∧ v₁ = v₂) ∨
        (i ∈ n ∧ j ∉ n ∧ ∃ v₁ ∈ ρ A, ZFSet.pair i v₁ ∈ s ∧ v₁ = ∅) ∨
        (i ∉ n ∧ j ∈ n ∧ ∃ v₂ ∈ ρ A, ZFSet.pair j v₂ ∈ s ∧ v₂ = ∅) ∨
        (i ∉ n ∧ j ∉ n)) ↔
      (∃ v₁ ∈ insert (∅ : ZFSet.{u}) (ρ A), ∃ v₂ ∈ insert (∅ : ZFSet.{u}) (ρ A),
        IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂) := by
    constructor
    · rintro (⟨hi, hj, v₁, hv₁, v₂, hv₂, h1, h2, h12⟩ |
        ⟨hi, hj, v₁, hv₁, h1, h10⟩ | ⟨hi, hj, v₂, hv₂, h2, h20⟩ | ⟨hi, hj⟩)
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inl ⟨hi, h1⟩, Or.inl ⟨hj, h2⟩, h12⟩
      · exact ⟨v₁, ZFSet.mem_insert_of_mem _ hv₁, ∅, ZFSet.mem_insert _ _,
          Or.inl ⟨hi, h1⟩, Or.inr ⟨hj, rfl⟩, h10⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, v₂, ZFSet.mem_insert_of_mem _ hv₂,
          Or.inr ⟨hi, rfl⟩, Or.inl ⟨hj, h2⟩, h20.symm⟩
      · exact ⟨∅, ZFSet.mem_insert _ _, ∅, ZFSet.mem_insert _ _,
          Or.inr ⟨hi, rfl⟩, Or.inr ⟨hj, rfl⟩, rfl⟩
    · rintro ⟨v₁, hv₁, v₂, hv₂, (⟨hi, h1⟩ | ⟨hi, rfl⟩), (⟨hj, h2⟩ | ⟨hj, rfl⟩), h12⟩
      · exact Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2,
          v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2, h1, h2, h12⟩
      · exact Or.inr (Or.inl ⟨hi, hj, v₁, (ZFSet.pair_mem_prod.mp (hsF.1 h1)).2, h1, h12⟩)
      · exact Or.inr (Or.inr (Or.inl ⟨hi, hj, v₂, (ZFSet.pair_mem_prod.mp (hsF.1 h2)).2,
          h2, h12.symm⟩))
      · exact Or.inr (Or.inr (Or.inr ⟨hi, hj⟩))
  exact and_congr (imp_congr_right fun _ => iff_congr Iff.rfl hMemIff)
    (imp_congr_right fun _ => iff_congr Iff.rfl hEqIff)

/-- A finite list of pairs `(c_r, S_r)` in `lStage β` produces `⋃_r ({c_r} × S_r)` in
`lStage (Order.succ β)` provided every pair `⟨c_r, s⟩` with `s ∈ S_r` lies in `lStage β`. -/
private theorem finite_tagged_union_mem_lStage_succ {β : Ordinal.{u}}
    (L : List (ZFSet.{u} × ZFSet.{u}))
    (hL : ∀ p ∈ L, p.1 ∈ lStage β ∧ p.2 ∈ lStage β) :
    ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ p ∈ L, c = p.1 ∧ s ∈ p.2) (lStage β) ∈
      lStage (Order.succ β) := by
  have hPred : ∀ k : ℕ, PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧ ∃ j < k, c = ρ (2 * j + 1) ∧ s ∈ ρ (2 * j + 2)) := by
    intro k
    have hInner : ∀ m : ℕ, PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ j < m, ρ 1 = ρ (2 * j + 3) ∧ ρ 0 ∈ ρ (2 * j + 4)) := by
      intro m; induction m with
      | zero =>
        exact (PureDelta0.eq 0 0).not.of_iff fun _ => by simp only [not_true_eq_false, not_lt_zero,
            false_and, exists_const]
      | succ m ih =>
        exact (((PureDelta0.eq 1 (2 * m + 3)).and (PureDelta0.mem 0 (2 * m + 4))).or ih).of_iff
          fun ρ => by
            constructor
            · rintro (⟨h1, h2⟩ | ⟨j, hj, h1, h2⟩)
              · exact ⟨m, Nat.lt_succ_self m, h1, h2⟩
              · exact ⟨j, Nat.lt_succ_of_lt hj, h1, h2⟩
            · rintro ⟨j, hj, h1, h2⟩
              rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
              · exact Or.inr ⟨j, hlt, h1, h2⟩
              · exact Or.inl ⟨h1, h2⟩
    exact PureDelta0.bex_pair 0 (hInner k)
  let flat : List ZFSet.{u} := L.flatMap fun p => [p.1, p.2]
  have hFlatLen : flat.length = 2 * L.length := by
    induction L with
    | nil => simp only [List.flatMap_nil, List.length_nil, mul_zero, flat]
    | cons p t ih => simp [flat] at ih ⊢; omega
  have hFlatGet : ∀ (M : List (ZFSet.{u} × ZFSet.{u})) (j : ℕ) (hj : j < M.length),
      (M.flatMap fun p => [p.1, p.2]).getD (2 * j) ∅ = M[j].1 ∧
      (M.flatMap fun p => [p.1, p.2]).getD (2 * j + 1) ∅ = M[j].2 := by
    intro M; induction M with
    | nil => intro j hj; simp only [List.length_nil, not_lt_zero] at hj
    | cons p t ih =>
      intro j hj
      cases j with
      | zero => simp only [List.getD, List.flatMap_cons, List.cons_append, List.nil_append,
          mul_zero, List.length_cons, List.length_flatMap, List.length_nil, zero_add,
          Nat.reduceAdd, List.map_const', List.sum_replicate, Nat.nsmul_eq_mul,
          Order.lt_add_one_iff, zero_le, getElem?_pos, List.getElem_cons_zero, Option.getD_some,
          lt_add_iff_pos_left, List.getElem_cons_succ, and_self]
      | succ j =>
        have hj' : j < t.length := Nat.lt_of_succ_lt_succ hj
        have h1 : 2 * (j + 1) = (2 * j) + 2 := by omega
        have h2 : 2 * (j + 1) + 1 = (2 * j + 1) + 2 := by omega
        simpa only [List.getD, List.flatMap_cons, List.cons_append, List.nil_append, h1,
            List.getElem?_cons_succ, List.getElem_cons_succ] using ih j hj'
  have hFlatMem : ∀ x ∈ flat, x ∈ lStage β := by
    intro x hx
    obtain ⟨p, hp, hxp⟩ := List.mem_flatMap.mp hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hxp
    rcases hxp with rfl | rfl
    · exact (hL p hp).1
    · exact (hL p hp).2
  have hEq : ZFSet.sep
        (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ p ∈ L, c = p.1 ∧ s ∈ p.2) (lStage β) =
      ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧ ∃ j < L.length,
        c = envCons q (envOfList flat) (2 * j + 1) ∧
        s ∈ envCons q (envOfList flat) (2 * j + 2)) (lStage β) := by
    ext q; simp only [ZFSet.mem_sep]
    apply and_congr_right; intro _
    apply exists_congr; intro c; apply exists_congr; intro s; apply and_congr_right; intro _
    constructor
    · rintro ⟨p, hp, rfl, hs⟩
      obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hp
      obtain ⟨hg1, hg2⟩ := hFlatGet L j hj
      refine ⟨j, hj, ?_, ?_⟩
      · simp only [envCons_succ, envOfList]; exact hg1.symm
      · simp only [envCons_succ, envOfList]; rw [hg2]; exact hs
    · rintro ⟨j, hj, hc, hs⟩
      obtain ⟨hg1, hg2⟩ := hFlatGet L j hj
      refine ⟨L[j], List.getElem_mem hj, ?_, ?_⟩
      · simp only [envCons_succ, envOfList] at hc; rwa [hg1] at hc
      · simp only [envCons_succ, envOfList] at hs; rwa [hg2] at hs
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureDelta0 (hPred L.length) flat hFlatMem

/-- Any `W` satisfying `IsLocalSatRel` on `ran g` agrees with `Realize` on `ran g × finSeqs A`. -/
private theorem isLocalSatRel_agree {A g x W : ZFSet.{u}}
    (hg : IsFormationSeq ZFSet.omega g x)
    (hW : IsLocalSatRel ZFSet.omega A (finSeqs A) (ran g) W) :
    ∀ ψ : ZFFormula, codeFormula.{u} ψ ∈ ran g →
      ∀ t ∈ finSeqs A,
        (ZFSet.pair (codeFormula.{u} ψ) t ∈ W ↔
          Realize { x : ZFSet.{u} | x ∈ A } ψ (envOfFinSeq t)) := by
  have hSubCl := ran_formationSeq_subformula_closed hg
  intro ψ; induction ψ with
  | mem i j =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    rw [((hW.2 t htF n hnw htFunc).1 _ hψG _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1 rfl]
    have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
    rw [← ((hFull.2 t htF n hnw htFunc).1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).1]
    exact pair_mem_satRel (φ := .mem i j) htF
  | eq i j =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    rw [((hW.2 t htF n hnw htFunc).1 _ hψG _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2 rfl]
    have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
    rw [← ((hFull.2 t htF n hnw htFunc).1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j)).2]
    exact pair_mem_satRel (φ := .eq i j) htF
  | not ψ ih =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    have hSub := hSubCl.1 ψ hψG
    rw [((hW.2 t htF n hnw htFunc).2.1 _ hψG _ hSub).1 rfl, ih hSub t htF, realize_not]
  | and ψ₁ ψ₂ ih1 ih2 =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    obtain ⟨h1, h2⟩ := hSubCl.2.2 ψ₁ ψ₂ hψG
    rw [(hW.2 t htF n hnw htFunc).2.2 _ hψG _ h1 _ h2 rfl, ih1 h1 t htF, ih2 h2 t htF,
      realize_and]
  | ex ψ ih =>
    intro hψG t htF
    obtain ⟨n, hnw, htFunc⟩ := mem_finSeqs.mp htF
    have hSub := hSubCl.2.1 ψ hψG
    rw [((hW.2 t htF n hnw htFunc).2.1 _ hψG _ hSub).2 rfl, realize_ex]
    constructor
    · rintro ⟨x, hxA, t', ht'F, hcons, hW'⟩
      have ht'Eq := isConsFinSeq_unique hcons
      rw [ih hSub t' ht'F, ht'Eq, envOfFinSeq_consFinSeq hxA hnw htFunc] at hW'
      exact ⟨x, hxA, hW'⟩
    · rintro ⟨x, hxA, hReal⟩
      refine ⟨x, hxA, consFinSeq x t, consFinSeq_mem_finSeqs hxA htF,
        consFinSeq_isConsFinSeq hxA hnw htFunc, ?_⟩
      rw [ih hSub _ (consFinSeq_mem_finSeqs hxA htF), envOfFinSeq_consFinSeq hxA hnw htFunc]
      exact hReal

/-- If `Ordinal.omega0 ≤ γ` and `A ∈ lStage (Order.succ γ)`, then `satRel A ∈ lStage (γ + 7)`. -/
theorem satRel_mem_lStage {γ : Ordinal.{u}} (hγ : Ordinal.omega0.{u} ≤ γ) {A : ZFSet.{u}}
    (hA : A ∈ lStage (Order.succ γ)) :
    satRel A ∈ lStage (ordAddNat γ 7) := by
  have hF : finSeqs A ∈ lStage (ordAddNat γ 4) := finSeqs_mem_lStage hγ hA
  have hIsRan : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ran (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
      (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2⟩; ext z; exact ⟨h1 z, h2 z⟩
        · intro heq; rw [heq]; exact ⟨fun _ h => h, fun _ h => h⟩
  have hP : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧
        ∃ g ∈ ρ 4, ∃ U ∈ ρ 4, ∃ W ∈ T,
          IsFormationSeq (ρ 1) g c ∧ U = ran g ∧
          IsLocalSatRel (ρ 1) (ρ 2) (ρ 3) U W ∧ ρ 0 ∈ W) :=
    PureFormula.bex_pair 0 (PureFormula.bex 6 (PureFormula.bex 7 (PureFormula.ex
      ((pureDelta0_isFormationSeq 6 2 4).and
        ((hIsRan.reindex fun | 0 => 1 | 1 => 2 | n => n).and
          ((pureDelta0_isLocalSatRel 6 7 8 1 0).and (PureDelta0.mem 5 0)))).toPureFormula)))
  have hEq : satRel A =
      ZFSet.sep (fun q => ∃ c s, q = ZFSet.pair c s ∧
        ∃ g ∈ lStage Ordinal.omega0.{u}, ∃ U ∈ lStage Ordinal.omega0.{u},
        ∃ W ∈ lStage (ordAddNat γ 6),
          IsFormationSeq ZFSet.omega g c ∧ U = ran g ∧
          IsLocalSatRel ZFSet.omega A (finSeqs A) U W ∧ q ∈ W) (lStage (ordAddNat γ 6)) := by
    ext q; rw [ZFSet.mem_sep]
    constructor
    · intro hq
      obtain ⟨c, hcC, s, hsF, rfl, φ, rfl, hReal⟩ := ZFSet.mem_pairSep.mp hq
      have hqL : ZFSet.pair (codeFormula.{u} φ) s ∈ lStage (ordAddNat γ 6) := by
        have hc3 : codeFormula.{u} φ ∈ lStage (ordAddNat γ 3) :=
          lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 3)))
            (codeFormula_mem_lStage_omega φ)
        have hs4 : s ∈ lStage (ordAddNat γ 4) := isTransitive_lStage _ _ hF hsF
        exact pair_mem_lStage_add_two (lStage_mono (Order.le_succ _) hc3) hs4
      obtain ⟨g, _, hg⟩ := exists_formationSeq_in (T := Set.univ)
        (fun _ _ _ _ => trivial) trivial (fun _ _ _ _ => trivial) (fun _ _ => trivial) φ
      have hgL := formationSeq_mem_lStage_omega hg
      have hUL : ran g ∈ lStage Ordinal.omega0.{u} :=
        finite_mem_lStage_omega (ran_formationSeq_finite hg) fun d hd => by
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hd)
          exact codeFormula_mem_lStage_omega χ
      obtain ⟨l, hl⟩ := ran_formationSeq_finite hg
      let mkPair : ZFSet.{u} → ZFSet.{u} × ZFSet.{u} := fun d =>
        (d, ZFSet.sep (fun t => ZFSet.pair d t ∈ satRel A) (finSeqs A))
      let L := l.map mkPair
      let W := ZFSet.sep (fun p => ∃ d t, p = ZFSet.pair d t ∧ ∃ r ∈ L, d = r.1 ∧ t ∈ r.2)
        (lStage (ordAddNat γ 5))
      have hWL : W ∈ lStage (ordAddNat γ 6) := by
        refine finite_tagged_union_mem_lStage_succ L fun r hr => ?_
        obtain ⟨d, hdl, rfl⟩ := List.mem_map.mp hr
        obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp
          (ran_formationSeq_subset_codedFormulas hg ((hl d).mpr hdl))
        refine ⟨lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 5)))
          (codeFormula_mem_lStage_omega χ), ?_⟩
        have hSliceEq : ZFSet.sep (fun t => ZFSet.pair (codeFormula.{u} χ) t ∈ satRel A)
            (finSeqs A) =
            ZFSet.sep (fun t => Realize { x : ZFSet.{u} | x ∈ A } χ (envOfFinSeq t))
              (finSeqs A) := by
          ext t; simp only [ZFSet.mem_sep]
          exact and_congr_right fun ht => pair_mem_satRel ht
        dsimp only [mkPair]
        rw [hSliceEq]
        exact satSlice_mem_lStage hγ hA χ
      have hWMem : ∀ p, p ∈ W ↔ ∃ d ∈ ran g, ∃ t ∈ finSeqs A,
          p = ZFSet.pair d t ∧ ZFSet.pair d t ∈ satRel A := by
        intro p; simp only [W, ZFSet.mem_sep]
        constructor
        · rintro ⟨_, d, t, rfl, r, hr, rfl, ht⟩
          obtain ⟨d', hd'l, rfl⟩ := List.mem_map.mp hr
          dsimp only [mkPair] at ht
          obtain ⟨htF, htSat⟩ := ZFSet.mem_sep.mp ht
          exact ⟨d', (hl d').mpr hd'l, t, htF, rfl, htSat⟩
        · rintro ⟨d, hdG, t, htF, rfl, hSat⟩
          obtain ⟨χ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hdG)
          have ht3 : t ∈ lStage (ordAddNat γ 3) :=
            (mem_defPowerset.mp (lStage_succ (ordAddNat γ 3) ▸ hF)).1 htF
          have hpair5 : ZFSet.pair (codeFormula.{u} χ) t ∈ lStage (ordAddNat γ 5) :=
            pair_mem_lStage_add_two
              (lStage_mono (le_trans hγ (ordAddNat_le_of_le (by omega : 0 ≤ 3)))
                (codeFormula_mem_lStage_omega χ)) ht3
          exact ⟨hpair5, _, _, rfl, mkPair (codeFormula χ),
            List.mem_map.mpr ⟨codeFormula χ, (hl _).mp hdG, rfl⟩, rfl,
            by dsimp only [mkPair]; exact ZFSet.mem_sep.mpr ⟨htF, hSat⟩⟩
      have hWLocal : IsLocalSatRel ZFSet.omega A (finSeqs A) (ran g) W := by
        have hFull := (isSatRel_iff (A := A) (S := satRel A)).mpr rfl
        have hPairW : ∀ d ∈ ran g, ∀ t ∈ finSeqs A,
            ZFSet.pair d t ∈ W ↔ ZFSet.pair d t ∈ satRel A := fun d hd t ht => by
          rw [hWMem]
          exact ⟨fun ⟨_, _, _, _, hp, hS⟩ => hp ▸ hS, fun hS => ⟨d, hd, t, ht, rfl, hS⟩⟩
        refine ⟨fun p hp => ?_, fun t htF n hnw htFunc => ⟨?_, ?_, ?_⟩⟩
        · obtain ⟨d, hd, t, ht, rfl, _⟩ := (hWMem p).mp hp
          exact ⟨d, hd, t, ht, rfl⟩
        · intro d hd i hi j hj
          constructor
          · rintro rfl
            exact (hPairW _ hd t htF).trans ((hFull.2 t htF n hnw htFunc).1 i hi j hj).1
          · rintro rfl
            exact (hPairW _ hd t htF).trans ((hFull.2 t htF n hnw htFunc).1 i hi j hj).2
        · intro d hd e he
          have heC := ran_formationSeq_subset_codedFormulas hg he
          constructor
          · rintro rfl
            rw [hPairW _ hd t htF, hPairW _ he t htF]
            exact ((hFull.2 t htF n hnw htFunc).2.1 e heC).1
          · rintro rfl
            rw [hPairW _ hd t htF, ((hFull.2 t htF n hnw htFunc).2.1 e heC).2]
            exact exists_congr fun x => and_congr_right fun _ =>
              exists_congr fun t' => and_congr_right fun ht'F =>
                and_congr_right fun _ => (hPairW _ he t' ht'F).symm
        · intro d hd e₁ he₁ e₂ he₂ rfl
          rw [hPairW _ hd t htF, hPairW _ he₁ t htF, hPairW _ he₂ t htF]
          exact (hFull.2 t htF n hnw htFunc).2.2 e₁
            (ran_formationSeq_subset_codedFormulas hg he₁) e₂
            (ran_formationSeq_subset_codedFormulas hg he₂)
      have hφRan : codeFormula.{u} φ ∈ ran g :=
        mem_ran.mpr ⟨hg.choose, hg.choose_spec.2.2.1⟩
      exact ⟨hqL, codeFormula φ, s, rfl, g, hgL, ran g, hUL, W, hWL, hg, rfl, hWLocal,
        (hWMem _).mpr ⟨_, hφRan, s, hsF, rfl, hq⟩⟩
    · rintro ⟨_, c, s, rfl, g, _, U, _, W, _, hg, rfl, hW, hmem⟩
      obtain ⟨c', hc'G, s', hs'F, hp⟩ := hW.1 _ hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp (ran_formationSeq_subset_codedFormulas hg hc'G)
      exact (pair_mem_satRel hs'F).mpr ((isLocalSatRel_agree hg hW φ hc'G s hs'F).mp hmem)
  rw [hEq]
  exact sep_mem_lStage_succ_of_pureFormula hP [ZFSet.omega, A, finSeqs A, lStage Ordinal.omega0]
    (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl | rfl | rfl
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 6)))
            omega_mem_lStage_omega_succ
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 1 ≤ 6)) hA
        · exact lStage_mono (ordAddNat_le_of_le (by omega : 4 ≤ 6)) hF
        · exact lStage_mono
            (le_trans (Order.succ_le_succ hγ) (ordAddNat_le_of_le (by omega : 1 ≤ 6)))
            (lStage_mem_lStage_succ Ordinal.omega0))

end TopologyByExample.Forcing
