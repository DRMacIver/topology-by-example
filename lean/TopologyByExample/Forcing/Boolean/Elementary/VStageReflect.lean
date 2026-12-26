/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Reflect

/-!
# Montague–Lévy reflection on `vStageIn`

Proves `exists_vStage_reflecting` for any `M : CTM.{u}`, `φ : ZFFormula`, and `A ∈ M.carrier`
using `PureFormula` and `PureDelta0` directly (zero `Capture*` imports).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel ZFFormula FormulaMeta

/-- The set of all functions `zfNat m → S` inside `V`. -/
private def tupleSpace (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ZFSet.IsFunc (zfNat m) S t) (powersetIn V (ZFSet.prod (zfNat m) S))

private theorem tupleSpace_mem {V : Set ZFSet.{u}} [TransitiveModel V] {m : ℕ} {S : ZFSet.{u}}
    (hSV : S ∈ V) : tupleSpace V m S ∈ V := by
  have hz : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  have hdef : Definable1 V fun t ↦ ZFSet.IsFunc (zfNat m) S t :=
    (((PureDelta0.isFunc 0 1 2).toDefinablePred.spec hz).spec hSV).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  exact sep_mem_of_definable hdef (powersetIn_mem (prod_mem hz hSV))

private theorem mem_tupleSpace {V : Set ZFSet.{u}} [TransitiveModel V] {m : ℕ} {S t : ZFSet.{u}}
    (hSV : S ∈ V) : t ∈ tupleSpace V m S ↔ t ∈ V ∧ ZFSet.IsFunc (zfNat m) S t := by
  have hz : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  rw [tupleSpace, ZFSet.mem_sep, mem_powersetIn (prod_mem hz hSV)]
  exact ⟨fun ⟨⟨ht, _⟩, hf⟩ ↦ ⟨ht, hf⟩, fun ⟨ht, hf⟩ ↦ ⟨⟨ht, hf.1⟩, hf⟩⟩

private theorem tuple_mem_tupleSpace {M : CTM.{u}} {m : ℕ} {S : ZFSet.{u}} (hSM : S ∈ M.carrier)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i < m, ρ i ∈ S) :
    let t := ZFSet.range fun i : Fin m ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
    t ∈ tupleSpace M.carrier m S ∧ ∀ i < m, ZFSet.pair (zfNat i) (ρ i) ∈ t := by
  intro t
  have htM : t ∈ M.carrier := by
    have heq : (List.ofFn fun i : Fin m ↦ ZFSet.pair (zfNat i.val) (ρ i.val)).foldr
        insert (∅ : ZFSet.{u}) = t := ZFSet.ext fun p ↦ by
      rw [mem_list_foldr_insert, List.mem_ofFn, ZFSet.mem_range]
    exact heq ▸ list_foldr_insert_mem _ fun _ hp ↦ by
      obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
      exact pair_mem (trans omega_mem (zfNat_mem_omega i.val)) (trans hSM (hρ i.val i.isLt))
  have hff : ZFSet.IsFunc (zfNat m) S t :=
    ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
        he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, hρ i.val i.isLt⟩,
     fun _ hk ↦ by
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hk)
      exact ⟨ρ i, ZFSet.mem_range.mpr ⟨⟨i, zfNat_mem_iff.mp hk⟩, rfl⟩, fun _ hy ↦ by
        obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
        rw [← h2, zfNat_injective h1]⟩⟩
  exact ⟨(mem_tupleSpace hSM).mpr ⟨htM, hff⟩,
    fun i hi ↦ ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩⟩

@[nolint unusedArguments]
private def tupleSat (V : Set ZFSet.{u}) [TransitiveModel V] (χ : ZFFormula)
    (t x : ZFSet.{u}) : Prop :=
  ∃ y : ℕ → ZFSet.{u}, (∀ i < χ.freeBound, y i ∈ V ∧ ZFSet.pair (zfNat i) (y i) ∈ t) ∧
    Realize V χ (envCons x y)

private theorem tupleSat_iff_of_isFunc {V : Set ZFSet.{u}} [TransitiveModel V] {χ : ZFFormula}
    {S t x : ZFSet.{u}} (hSV : S ∈ V) (hft : ZFSet.IsFunc (zfNat χ.freeBound) S t) :
    tupleSat V χ t x ↔ Realize V χ (envCons x fun i ↦ apply t (zfNat i)) := by
  have hfn := isFunction_of_isFunc hft
  exact ⟨fun ⟨y, hy, hR⟩ ↦ (realize_congr fun i hi ↦ by
        cases i with
        | zero => rfl
        | succ k => exact (apply_eq_of_mem hfn (hy k (by omega)).2).symm).mp hR,
    fun hR ↦ ⟨fun i ↦ apply t (zfNat i), fun i hi ↦ by
        have hm := zfNat_mem_iff.mpr hi
        have ha : apply t (zfNat i) ∈ S := apply_mem_codomain hft hm
        exact ⟨trans hSV ha, pair_apply_mem hfn (dom_eq_of_isFunc hft ▸ hm)⟩, hR⟩⟩

private theorem definable_tupleSat {V : Set ZFSet.{u}} [TransitiveModel V] (χ : ZFFormula) :
    Definable2 V (tupleSat V χ) := by
  have hbuild : ∀ (n : ℕ), DefinablePred V fun ρ ↦
      ∃ y : ℕ → ZFSet.{u}, (∀ i < n, y i ∈ V ∧ ZFSet.pair (zfNat i) (y i) ∈ ρ 0) ∧
        Realize V χ (envCons (ρ 1) fun i ↦ if i < n then y i else ρ (i + 2)) := by
    intro n; induction n with
    | zero =>
      have h0 : DefinablePred V fun ρ ↦ Realize V χ ρ :=
        ⟨χ.reindex (fun i ↦ 2 * i), fun _ ↦ ∅, fun _ ↦ empty_mem _, fun ρ _ ↦ by
          rw [realize_reindex]
          exact iff_of_eq (congrArg (Realize V χ) (funext fun i ↦ by
            simp [interleave]))⟩
      exact (h0.reindex fun | 0 => 1 | i + 1 => i + 2).of_iff fun ρ _ ↦
        ⟨fun hR ↦ ⟨fun _ ↦ ∅, fun _ h ↦ (Nat.not_lt_zero _ h).elim,
            (realize_congr fun i _ ↦ by cases i <;> rfl).mp hR⟩,
         fun ⟨_, _, hR⟩ ↦ (realize_congr fun i _ ↦ by cases i <;> rfl).mp hR⟩
    | succ n ih =>
      have hzn : zfNat.{u} n ∈ V := trans omega_mem (zfNat_mem_omega n)
      have hmem : DefinablePred V fun ρ ↦ ZFSet.pair (zfNat n) (ρ 0) ∈ ρ 1 :=
        ((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hzn).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
      let fsh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | k + 2 => if k = n then 0 else k + 3
      refine (DefinablePred.ex (hmem.and (ih.reindex fsh))).of_iff fun ρ _ ↦ ?_
      refine ⟨fun ⟨v, hvV, hpair, y, hy, hR⟩ ↦
          ⟨fun i ↦ if i = n then v else y i,
           fun i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim
             (fun h ↦ by simp only [Nat.ne_of_lt h, ↓reduceIte]; exact hy i h)
             (fun h ↦ by subst h; simpa [hvV] using hpair),
           (realize_congr fun i _ ↦ by
             cases i with
             | zero => rfl
             | succ k =>
               simp only [envCons_succ, Function.comp_apply, fsh]
               by_cases hk : k < n
               · simp [hk, Nat.ne_of_lt hk, Nat.lt_succ_of_lt hk]
               · by_cases he : k = n
                 · subst he; simp
                 · have hnl : ¬ k ≤ n := by omega
                   simp [hk, he, hnl]).mp hR⟩,
        fun ⟨y, hy, hR⟩ ↦
          ⟨y n, (hy n (Nat.lt_succ_self n)).1, (hy n (Nat.lt_succ_self n)).2,
           y, fun i hi ↦ hy i (Nat.lt_succ_of_lt hi),
           (realize_congr fun i _ ↦ by
             cases i with
             | zero => rfl
             | succ k =>
               simp only [envCons_succ, Function.comp_apply, fsh]
               by_cases hk : k < n
               · simp [hk, Nat.lt_succ_of_lt hk]
               · by_cases he : k = n
                 · subst he; simp
                 · have hnl : ¬ k ≤ n := by omega
                   simp [hk, he, hnl]).mp hR⟩⟩
  exact (hbuild χ.freeBound).of_iff fun _ _ ↦ by
    exact exists_congr fun y ↦ and_congr_right fun _ ↦
      realize_congr fun i hi ↦ by
        cases i with
        | zero => rfl
        | succ k => simp [(by omega : k < χ.freeBound)]

/-!
Note: `exists_vStage_reflecting` is a single self-contained Montague–Lévy recursion;
disabling `linter.longDeclaration` keeps its local definitions (`Good`, `st`, `stepFn`, `seq`)
scoped together without leaking module-level scaffolding.
-/
set_option linter.longDeclaration false in
/-- For any `M : CTM.{u}`, `φ : ZFFormula`, and `A ∈ M.carrier`, there exists an ordinal
`α ∈ M.carrier` such that `A ∈ vStageIn M.carrier α` and `vStageIn M.carrier α` reflects `φ`. -/
theorem exists_vStage_reflecting (M : CTM.{u}) (φ : ZFFormula)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    ∃ α ∈ M.carrier, α.IsOrdinal ∧ A ∈ vStageIn M.carrier α ∧
      ∀ ψ ∈ subformulas φ, ∀ ρ : ℕ → ZFSet.{u},
        (∀ i, ρ i ∈ vStageIn M.carrier α) →
        (Realize { z | z ∈ vStageIn M.carrier α } ψ ρ ↔ Realize M.carrier ψ ρ) := by
  let : TransitiveModel M.carrier := M.model
  have hord_le {a b : Ordinal.{u}} (h : a ≤ b) : a.toZFSet ⊆ b.toZFSet :=
    ((ZFSet.isOrdinal_toZFSet _).subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet _)).mpr <|
      (lt_or_eq_of_le h).elim
        (fun h' ↦ .inr (Ordinal.toZFSet_mem_toZFSet_iff.mpr h'))
        (fun h' ↦ .inl (congrArg Ordinal.toZFSet h'))
  have hO : Definable1 M.carrier ZFSet.IsOrdinal :=
    (PureDelta0.isOrdinal 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl
  have hRk := definable2_rank (M := M.carrier)
  have hdef_vS : Definable2 M.carrier fun α S ↦ α.IsOrdinal ∧ S = vStageIn M.carrier α := by
    have hmemS : DefinablePred M.carrier fun ρ ↦
        ∀ x ∈ M.carrier, x ∈ ρ 1 ↔ ∃ r ∈ M.carrier, r = x.rank.toZFSet ∧ r ∈ ρ 0 :=
      DefinablePred.all ((PureDelta0.mem 0 2).toDefinablePred.iff
        (DefinablePred.ex ((hRk.reindex fun | 0 => 1 | _ => 0).and
          (PureDelta0.mem 0 2).toDefinablePred)))
    exact (hO.and hmemS).of_iff fun ρ hρ ↦ and_congr_right fun hαO ↦
      ⟨fun hiff ↦ ZFSet.ext fun x ↦ by
          by_cases hx : x ∈ M.carrier
          · rw [hiff x hx, mem_vStageIn_iff (hρ 0) hαO, and_iff_right hx]
            exact ⟨fun ⟨_, _, he, hlt⟩ ↦ by
                rw [he, ← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hlt
                exact let ⟨_, hr, e⟩ := hlt
                (by simpa [Ordinal.rank_toZFSet] using congrArg ZFSet.rank e : _ = x.rank) ▸ hr,
              fun hlt ↦ ⟨x.rank.toZFSet, rank_toZFSet_mem hx, rfl, by
                rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨_, hlt, rfl⟩⟩⟩
          · exact ⟨fun h ↦ (hx (trans (hρ 1) h)).elim,
              fun h ↦ (hx ((mem_vStageIn_iff (hρ 0) hαO).mp h).1).elim⟩,
       fun he x hx ↦ by
          rw [he, mem_vStageIn_iff (hρ 0) hαO, and_iff_right hx]
          exact ⟨fun hlt ↦ ⟨x.rank.toZFSet, rank_toZFSet_mem hx, rfl, by
              rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨_, hlt, rfl⟩⟩,
            fun ⟨_, _, he', hlt⟩ ↦ by
              rw [he', ← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff] at hlt
              exact let ⟨_, hr, e⟩ := hlt
                (by simpa [Ordinal.rank_toZFSet] using congrArg ZFSet.rank e : _ = x.rank) ▸ hr⟩⟩
  have hleast {P : ZFSet.{u} → Prop} (hex : ∃ x ∈ M.carrier, P x) :
      ∃ x₀ ∈ M.carrier, P x₀ ∧ ∀ y ∈ M.carrier, P y → x₀.rank ≤ y.rank := by
    let S : Set Ordinal.{u} := {γ | ∃ x ∈ M.carrier, P x ∧ x.rank = γ}
    have hne : S.Nonempty := let ⟨x, hxM, hxP⟩ := hex; ⟨x.rank, x, hxM, hxP, rfl⟩
    obtain ⟨x₀, hx₀M, hx₀P, hx₀r⟩ := WellFounded.min_mem Ordinal.lt_wf S hne
    exact ⟨x₀, hx₀M, hx₀P, fun y hyM hyP ↦ le_of_not_gt fun hlt ↦
      WellFounded.not_lt_min Ordinal.lt_wf S (show y.rank ∈ S from ⟨y, hyM, hyP, rfl⟩)
        (hx₀r ▸ hlt)⟩
  have hone : ∀ (χ : ZFFormula) {α : ZFSet.{u}}, α ∈ M.carrier → α.IsOrdinal →
      ∃ β ∈ M.carrier, β.IsOrdinal ∧ α ∈ β ∧
        ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
          (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
          ∃ x ∈ vStageIn M.carrier β, Realize M.carrier χ (envCons x ρ) := fun χ {α} hαM hαO ↦ by
    let S := vStageIn M.carrier α; have hSM := vStageIn_mem hαM
    let D := tupleSpace M.carrier χ.freeBound S
    have hDM := tupleSpace_mem (m := χ.freeBound) hSM
    have hR := definable_tupleSat (V := M.carrier) χ
    have h1 : Definable1 M.carrier fun t ↦ ∃ x ∈ M.carrier, tupleSat M.carrier χ t x :=
      DefinablePred.ex (hR.reindex fun | 0 => 1 | _ => 0)
    have h2 : Definable2 M.carrier fun t b ↦
        ∃ x ∈ M.carrier, tupleSat M.carrier χ t x ∧ b = x.rank.toZFSet :=
      DefinablePred.ex ((hR.reindex fun | 0 => 1 | _ => 0).and
        (hRk.reindex fun | 0 => 0 | _ => 2))
    have h3 : Definable2 M.carrier fun t b ↦
        ∀ y ∈ M.carrier, tupleSat M.carrier χ t y → b ⊆ y.rank.toZFSet :=
      (DefinablePred.all ((hR.reindex fun | 0 => 1 | _ => 0).imp
        (DefinablePred.ex ((hRk.reindex fun | 0 => 1 | _ => 0).and
          (PureDelta0.subset 3 0).toDefinablePred)))).of_iff fun _ _ ↦
        forall₂_congr fun y hy ↦ imp_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hs⟩ ↦ he ▸ hs, fun hs ↦ ⟨_, rank_toZFSet_mem hy, rfl, hs⟩⟩
    have hdef : Definable2 M.carrier fun t b ↦
        ((∃ x ∈ M.carrier, tupleSat M.carrier χ t x) ∧
          (∃ x ∈ M.carrier, tupleSat M.carrier χ t x ∧ b = x.rank.toZFSet) ∧
          (∀ y ∈ M.carrier, tupleSat M.carrier χ t y → b ⊆ y.rank.toZFSet)) ∨
        ((¬ ∃ x ∈ M.carrier, tupleSat M.carrier χ t x) ∧ b = ∅) :=
      (h1.and (h2.and h3)).or (h1.not.and (PureDelta0.isEmpty 1).toDefinablePred)
    obtain ⟨R, hRM, hRiff⟩ := replacement_of_definable hdef hDM fun t _ ↦ by
      by_cases hex : ∃ x ∈ M.carrier, tupleSat M.carrier χ t x
      · obtain ⟨x₀, hx₀M, hx₀R, hmin⟩ := hleast hex
        refine ⟨x₀.rank.toZFSet, ⟨rank_toZFSet_mem hx₀M, .inl ⟨hex, ⟨x₀, hx₀M, hx₀R, rfl⟩,
          fun y hyM hyR ↦ hord_le (hmin y hyM hyR)⟩⟩, fun b ⟨_, hb⟩ ↦ ?_⟩
        rcases hb with ⟨-, ⟨x₁, hx₁M, hx₁R, rfl⟩, hbmin⟩ | ⟨hn, -⟩
        · exact ZFSet.ext fun z ↦ ⟨fun h ↦ hbmin x₀ hx₀M hx₀R h,
            fun h ↦ hord_le (hmin x₁ hx₁M hx₁R) h⟩
        · exact (hn hex).elim
      · exact ⟨∅, ⟨empty_mem _, .inr ⟨hex, rfl⟩⟩, fun _ ⟨_, hb⟩ ↦
          hb.elim (fun h ↦ (hex h.1).elim) And.right⟩
    let u := ZFSet.sUnion (insert α R); let β := insert u u
    have huM := sUnion_mem (insert_mem hαM hRM)
    have huO : u.IsOrdinal := isOrdinal_sUnion fun b hb ↦
      (ZFSet.mem_insert_iff.mp hb).elim (· ▸ hαO) fun hbR ↦ by
        obtain ⟨_, _, _, hb'⟩ := (hRiff b).mp hbR
        exact hb'.elim (fun ⟨_, ⟨_, _, _, he⟩, _⟩ ↦ he ▸ ZFSet.isOrdinal_toZFSet _)
          fun h ↦ h.2 ▸ ZFSet.isOrdinal_empty
    refine ⟨β, insert_mem huM huM, ZFSet.isOrdinal_succ huO,
      ((hαO.subset_iff_eq_or_mem huO).mp fun _ hz ↦
        ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_insert _ _, hz⟩).elim
        (· ▸ ZFSet.mem_insert u u) (ZFSet.mem_insert_of_mem u),
      fun ρ hρ ⟨x, hxM, hxR⟩ ↦ ?_⟩
    obtain ⟨htD, hpairs⟩ := tuple_mem_tupleSpace hSM ρ fun i _ ↦ hρ i
    let t := ZFSet.range fun i : Fin χ.freeBound ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
    have hsat : tupleSat M.carrier χ t x :=
      ⟨ρ, fun i hi ↦ ⟨trans hSM (hρ i), hpairs i hi⟩, hxR⟩
    obtain ⟨x₀, hx₀M, hx₀S, hmin⟩ := hleast ⟨x, hxM, hsat⟩
    have hbR : x₀.rank.toZFSet ∈ R := (hRiff _).mpr ⟨rank_toZFSet_mem hx₀M, t, htD,
      .inl ⟨⟨x, hxM, hsat⟩, ⟨x₀, hx₀M, hx₀S, rfl⟩, fun y hyM hyR ↦ hord_le (hmin y hyM hyR)⟩⟩
    have hx₀β : x₀.rank.toZFSet ∈ β :=
      (((ZFSet.isOrdinal_toZFSet _).subset_iff_eq_or_mem huO).mp fun _ hz ↦
        ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_insert_of_mem α hbR, hz⟩).elim
        (· ▸ ZFSet.mem_insert u u) (ZFSet.mem_insert_of_mem u)
    obtain ⟨y, hy, hx₀R⟩ := hx₀S
    refine ⟨x₀, (mem_vStageIn_iff (insert_mem huM huM) (ZFSet.isOrdinal_succ huO)).mpr
        ⟨hx₀M, by
          have := ZFSet.rank_lt_of_mem hx₀β
          rwa [Ordinal.rank_toZFSet] at this⟩,
      (realize_congr fun i hi ↦ ?_).mp hx₀R⟩
    cases i with
    | zero => rfl
    | succ k =>
      obtain ⟨j, hj⟩ := ZFSet.mem_range.mp (hy k (by omega)).2
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
      change y k = ρ k; rw [← h2, zfNat_injective h1]
  have hlist : ∀ (l : List ZFFormula) {α : ZFSet.{u}}, α ∈ M.carrier → α.IsOrdinal →
      ∃ β ∈ M.carrier, β.IsOrdinal ∧ α ∈ β ∧
        ∀ χ, .ex χ ∈ l → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ vStageIn M.carrier α) →
          (∃ x ∈ M.carrier, Realize M.carrier χ (envCons x ρ)) →
          ∃ x ∈ vStageIn M.carrier β, Realize M.carrier χ (envCons x ρ) := by
    intro l; induction l with
    | nil => intro α hαM hαO; exact ⟨insert α α, insert_mem hαM hαM,
        ZFSet.isOrdinal_succ hαO, ZFSet.mem_insert α α, fun _ h ↦ nomatch h⟩
    | cons ψ l ih =>
      intro α hαM hαO
      obtain ⟨β₁, hβ₁M, hβ₁O, hαβ₁, h1⟩ := ih hαM hαO
      cases ψ with
      | ex χ =>
        obtain ⟨β₂, hβ₂M, hβ₂O, hαβ₂, h2⟩ := hone χ hαM hαO
        have hlift {a b : ZFSet.{u}} (haM : a ∈ M.carrier) (haO : a.IsOrdinal)
            (hbM : b ∈ M.carrier) (hbO : b.IsOrdinal) (hab : a ∈ b)
            {x : ZFSet.{u}} (hx : x ∈ vStageIn M.carrier a) : x ∈ vStageIn M.carrier b :=
          (mem_vStageIn_iff hbM hbO).mpr
            ⟨trans (vStageIn_mem haM) hx,
             lt_trans ((mem_vStageIn_iff haM haO).mp hx).2 (ZFSet.rank_lt_of_mem hab)⟩
        rcases hβ₁O.mem_trichotomous hβ₂O with hlt | rfl | hgt
        · exact ⟨β₂, hβ₂M, hβ₂O, hαβ₂, fun χ' hm ρ hρ hex ↦
            (List.mem_cons.mp hm).elim (fun e ↦ by injection e with e; subst e; exact h2 ρ hρ hex)
              fun hl ↦ let ⟨x, hx, hR⟩ := h1 χ' hl ρ hρ hex
                ⟨x, hlift hβ₁M hβ₁O hβ₂M hβ₂O hlt hx, hR⟩⟩
        · exact ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hm ρ hρ hex ↦
            (List.mem_cons.mp hm).elim (fun e ↦ by injection e with e; subst e; exact h2 ρ hρ hex)
              fun hl ↦ h1 χ' hl ρ hρ hex⟩
        · exact ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hm ρ hρ hex ↦
            (List.mem_cons.mp hm).elim
              (fun e ↦ by injection e with e; subst e
                          let ⟨x, hx, hR⟩ := h2 ρ hρ hex
                          exact ⟨x, hlift hβ₂M hβ₂O hβ₁M hβ₁O hgt hx, hR⟩)
              fun hl ↦ h1 χ' hl ρ hρ hex⟩
      | eq | mem | and | not =>
        exact ⟨β₁, hβ₁M, hβ₁O, hαβ₁, fun χ' hm ↦
          h1 χ' ((List.mem_cons.mp hm).resolve_left fun h ↦ nomatch h)⟩
  let l := subformulas φ
  let Good α β := α.IsOrdinal ∧ β.IsOrdinal ∧ α ∈ β ∧ ∅ ∈ α ∧
    ∀ χ, .ex χ ∈ l → ∀ t ∈ tupleSpace M.carrier χ.freeBound (vStageIn M.carrier α),
      (∃ x ∈ M.carrier, tupleSat M.carrier χ t x) →
      ∃ x ∈ vStageIn M.carrier β, tupleSat M.carrier χ t x
  have hone_def (χ : ZFFormula) : Definable2 M.carrier fun α β ↦
      α.IsOrdinal ∧ β.IsOrdinal ∧
      ∀ t ∈ tupleSpace M.carrier χ.freeBound (vStageIn M.carrier α),
        (∃ x ∈ M.carrier, tupleSat M.carrier χ t x) →
        ∃ x ∈ vStageIn M.carrier β, tupleSat M.carrier χ t x := by
    have hR := definable_tupleSat (V := M.carrier) χ
    have hz : zfNat.{u} χ.freeBound ∈ M.carrier := trans omega_mem (zfNat_mem_omega _)
    have hTS : Definable2 M.carrier fun S t ↦ ZFSet.IsFunc (zfNat χ.freeBound) S t :=
      ((PureDelta0.isFunc 0 1 2).toDefinablePred.spec hz).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.ex ((hdef_vS.reindex fun | 0 => 1 | _ => 0).and
      (DefinablePred.ex ((hdef_vS.reindex fun | 0 => 3 | _ => 0).and
        (DefinablePred.all ((hTS.reindex fun | 0 => 2 | _ => 0).imp
          ((DefinablePred.ex (hR.reindex fun | 0 => 1 | _ => 0)).imp
            (DefinablePred.bex trans 1 (hR.reindex fun | 0 => 1 | _ => 0))))))))).of_iff
      fun ρ hρ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, ⟨hαO, rfl⟩, _, _, ⟨hβO, rfl⟩, hall⟩ ↦
            ⟨hαO, hβO, fun t ht hex ↦
              have ⟨htM, hf⟩ := (mem_tupleSpace (vStageIn_mem (hρ 0))).mp ht
              hall t htM hf hex⟩,
          fun ⟨hαO, hβO, hall⟩ ↦
            ⟨_, vStageIn_mem (hρ 0), ⟨hαO, rfl⟩, _, vStageIn_mem (hρ 1), ⟨hβO, rfl⟩,
              fun t htM hf hex ↦
                hall t ((mem_tupleSpace (vStageIn_mem (hρ 0))).mpr ⟨htM, hf⟩) hex⟩⟩
  have hconj : ∀ (m : List ZFFormula), Definable2 M.carrier fun α β ↦
      α.IsOrdinal ∧ β.IsOrdinal ∧
      ∀ χ, .ex χ ∈ m → ∀ t ∈ tupleSpace M.carrier χ.freeBound (vStageIn M.carrier α),
        (∃ x ∈ M.carrier, tupleSat M.carrier χ t x) →
        ∃ x ∈ vStageIn M.carrier β, tupleSat M.carrier χ t x := by
    intro m; induction m with
    | nil => exact (hO.and (hO.reindex fun _ ↦ 1)).of_iff fun _ _ ↦ by simp
    | cons ψ m ih =>
      cases ψ with
      | ex χ => exact ((hone_def χ).and ih).of_iff fun _ _ ↦
          ⟨fun ⟨⟨hαO, hβO, h1⟩, ⟨_, _, h2⟩⟩ ↦ ⟨hαO, hβO, fun χ' hm ↦
              (List.mem_cons.mp hm).elim
                (fun e ↦ by injection e with e; subst e; exact h1) (h2 χ')⟩,
           fun ⟨hαO, hβO, h⟩ ↦ ⟨⟨hαO, hβO, h χ (by simp)⟩,
              ⟨hαO, hβO, fun χ' hm ↦ h χ' (List.mem_cons_of_mem _ hm)⟩⟩⟩
      | eq _ _ | mem _ _ | and _ _ | not _ =>
        exact ih.of_iff fun _ _ ↦ by simp only [List.mem_cons, reduceCtorEq, false_or]
  have hGoodDef : Definable2 M.carrier Good :=
    ((PureDelta0.mem 0 1).toDefinablePred.and
      ((PureDelta0.bex 0 (PureDelta0.isEmpty 0)).toDefinablePred.and (hconj l))).of_iff
      fun _ _ ↦ by
        simp only [Good]
        exact ⟨fun ⟨h1, ⟨_, h2, h3⟩, h4, h5, h6⟩ ↦ ⟨h4, h5, h1, h3 ▸ h2, h6⟩,
          fun ⟨h1, h2, h3, h4, h5⟩ ↦ ⟨h3, ⟨∅, h4, rfl⟩, h1, h2, h5⟩⟩
  classical
  let st (α : ZFSet.{u}) : ZFSet.{u} :=
    if h : ∃ β ∈ M.carrier, Good α β then
      (WellFounded.min Ordinal.lt_wf {γ | ∃ β ∈ M.carrier, Good α β ∧ β = γ.toZFSet}
        (let ⟨β, hβM, hG⟩ := h; ⟨β.rank, β, hβM, hG, hG.2.1.toZFSet_rank_eq.symm⟩)).toZFSet
    else ∅
  have hst : ∀ α ∈ M.carrier, α.IsOrdinal → ∅ ∈ α → Good α (st α) ∧ st α ∈ M.carrier :=
    fun α hαM hαO h0α ↦ by
    obtain ⟨β₀, hβ₀M, hβ₀O, hαβ₀, hR₀⟩ := hlist l hαM hαO
    have hex : ∃ β ∈ M.carrier, Good α β :=
      ⟨β₀, hβ₀M, hαO, hβ₀O, hαβ₀, h0α, fun χ hm t ht ⟨x, hxM, hxS⟩ ↦ by
      have hft := ((mem_tupleSpace (vStageIn_mem hαM)).mp ht).2
      have hSM := vStageIn_mem hαM
      have h0_in : ∅ ∈ vStageIn M.carrier α :=
        (mem_vStageIn_iff hαM hαO).mpr ⟨empty_mem _, by simpa using ZFSet.rank_lt_of_mem h0α⟩
      have hρ : ∀ i, (if i < χ.freeBound then apply t (zfNat i) else ∅) ∈ vStageIn M.carrier α :=
        fun i ↦ by
          by_cases hi : i < χ.freeBound
          · simp only [hi, ↓reduceIte]; exact apply_mem_codomain hft (zfNat_mem_iff.mpr hi)
          · simp only [hi, ↓reduceIte]; exact h0_in
      have hxR := (tupleSat_iff_of_isFunc hSM hft).mp hxS
      have hxR' : Realize M.carrier χ
          (envCons x fun i ↦ if i < χ.freeBound then apply t (zfNat i) else ∅) :=
        (realize_congr fun i hi ↦ by
          cases i with
          | zero => rfl
          | succ k => simp [(by omega : k < χ.freeBound)]).mp hxR
      obtain ⟨x₀, hx₀β, hx₀R⟩ := hR₀ χ hm _ hρ ⟨x, hxM, hxR'⟩
      refine ⟨x₀, hx₀β, (tupleSat_iff_of_isFunc hSM hft).mpr ?_⟩
      exact (realize_congr fun i hi ↦ by
        cases i with
        | zero => rfl
        | succ k => simp [(by omega : k < χ.freeBound)]).mp hx₀R⟩
    obtain ⟨β, hβM, hG, hβe⟩ := WellFounded.min_mem Ordinal.lt_wf
      {γ | ∃ β ∈ M.carrier, Good α β ∧ β = γ.toZFSet}
      (let ⟨β, hβM, hG⟩ := hex; ⟨β.rank, β, hβM, hG, hG.2.1.toZFSet_rank_eq.symm⟩)
    simp only [st, hex, ↓reduceDIte, ← hβe]; exact ⟨hG, hβM⟩
  have hstD : Definable2 M.carrier fun α β ↦ β = st α := by
    have hne_d := DefinablePred.ex (hGoodDef.reindex fun | 0 => 1 | _ => 0)
    exact ((hGoodDef.and (DefinablePred.all ((hGoodDef.reindex fun | 0 => 1 | _ => 0).imp
        (PureDelta0.mem 0 2).toDefinablePred.not))).or
      (hne_d.not.and (PureDelta0.isEmpty 1).toDefinablePred)).of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ, st]
      by_cases hex : ∃ β ∈ M.carrier, Good (ρ 0) β
      · simp only [hex, ↓reduceDIte]
        let T : Set Ordinal.{u} := {γ | ∃ β ∈ M.carrier, Good (ρ 0) β ∧ β = γ.toZFSet}
        obtain ⟨β, hβM, hG, hβe⟩ := WellFounded.min_mem Ordinal.lt_wf T
          (let ⟨β, hβM, hG⟩ := hex; ⟨β.rank, β, hβM, hG, hG.2.1.toZFSet_rank_eq.symm⟩)
        exact ⟨fun h ↦ h.elim (fun ⟨h1, hmin⟩ ↦
            (h1.2.1.mem_trichotomous hG.2.1).elim
              (fun hlt ↦ (WellFounded.not_lt_min Ordinal.lt_wf T
                (show (ρ 1).rank ∈ T from ⟨ρ 1, hρ 1, h1, h1.2.1.toZFSet_rank_eq.symm⟩)
                (by simpa [hβe, Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hlt)).elim)
              fun he ↦ (he.elim (fun e ↦ e.trans hβe) fun hgt ↦ (hmin β hβM hG hgt).elim) |>
                fun e ↦ e)
            fun ⟨hn, _⟩ ↦ (hn hex).elim,
          fun he ↦ .inl ⟨by rwa [he, ← hβe], fun γ hγM hGγ hlt ↦
            WellFounded.not_lt_min Ordinal.lt_wf T
              (show γ.rank ∈ T from ⟨γ, hγM, hGγ, hGγ.2.1.toZFSet_rank_eq.symm⟩)
              (by rw [he] at hlt
                  have h' := ZFSet.rank_lt_of_mem hlt
                  rwa [Ordinal.rank_toZFSet] at h')⟩⟩
      · simp only [hex, ↓reduceDIte]
        exact ⟨fun h ↦ h.elim (fun ⟨hG, _⟩ ↦ (hex ⟨ρ 1, hρ 1, hG⟩).elim) And.right,
          fun he ↦ .inr ⟨hex, he⟩⟩
  let α₀ := insert (insert A.rank.toZFSet A.rank.toZFSet) (insert A.rank.toZFSet A.rank.toZFSet)
  have hα₀M := insert_mem (insert_mem (rank_toZFSet_mem hAM) (rank_toZFSet_mem hAM))
    (insert_mem (rank_toZFSet_mem hAM) (rank_toZFSet_mem hAM))
  have hα₀O : α₀.IsOrdinal :=
    ZFSet.isOrdinal_succ (ZFSet.isOrdinal_succ (ZFSet.isOrdinal_toZFSet _))
  have h0α₀ : ∅ ∈ α₀ :=
    ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem (ZFSet.isOrdinal_toZFSet A.rank)).mp
      (ZFSet.empty_subset _)).elim
      (fun he ↦ ZFSet.mem_insert_of_mem _ (he ▸ ZFSet.mem_insert _ _))
      fun hlt ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hlt)
  let stepFn (n prev : ZFSet.{u}) : ZFSet.{u} :=
    if n = ∅ then α₀ else st (ZFSet.sUnion (ran prev))
  have hstepM : ∀ n ∈ M.carrier, ∀ prev ∈ M.carrier, stepFn n prev ∈ M.carrier :=
    fun n _ prev hp ↦ by
    by_cases h0 : n = ∅
    · dsimp only [stepFn]; rw [ite_eq_left h0]; exact hα₀M
    · simp only [stepFn, h0, ↓reduceIte]
      by_cases hO' : (ZFSet.sUnion (ran prev)).IsOrdinal
      · by_cases h0' : ∅ ∈ ZFSet.sUnion (ran prev)
        · exact (hst _ (sUnion_mem (ran_mem hp)) hO' h0').2
        · simp only [st, show ¬ ∃ β ∈ M.carrier, Good (ZFSet.sUnion (ran prev)) β from
            fun ⟨_, _, hG⟩ ↦ h0' hG.2.2.2.1, ↓reduceDIte]
          exact empty_mem _
      · simp only [st, show ¬ ∃ β ∈ M.carrier, Good (ZFSet.sUnion (ran prev)) β from
          fun ⟨_, _, hG⟩ ↦ hO' hG.1, ↓reduceDIte]
        exact empty_mem _
  have hstepD : Definable3 M.carrier fun n prev b ↦ b = stepFn n prev := by
    have h0 := (PureDelta0.isEmpty 0).toDefinablePred (M := M.carrier)
    have hsr : Definable2 M.carrier fun prev u ↦ u = ZFSet.sUnion (ran prev) :=
      (DefinablePred.all ((PureDelta0.mem 0 2).toDefinablePred.iff
        (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
          ((PureDelta0.pair_mem 1 2 4).toDefinablePred.and
            (PureDelta0.mem 3 2).toDefinablePred)))))).of_iff fun ρ hρ ↦
        ⟨fun hiff ↦ ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ M.carrier
            · simp only [envCons_zero, envCons_succ] at hiff
              rw [hiff z hz, ZFSet.mem_sUnion]
              exact ⟨fun ⟨w, _, x, _, _, _, hpw, hzw⟩ ↦ ⟨w, mem_ran.mpr ⟨x, hpw⟩, hzw⟩,
                fun ⟨w, hw, hzw⟩ ↦ let ⟨x, hx⟩ := mem_ran.mp hw
                  have hwM := trans (trans (trans (hρ 0) hx)
                    (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
                  have hxM := trans (trans (trans (hρ 0) hx)
                    (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inl rfl))
                  ⟨w, hwM, x, hxM, _, empty_mem _, hx, hzw⟩⟩
            · exact ⟨fun h ↦ (hz (trans (hρ 1) h)).elim,
                fun h ↦ (hz (trans (sUnion_mem (ran_mem (hρ 0))) h)).elim⟩,
         fun he z _ ↦ by
            simp only [envCons_zero, envCons_succ]
            rw [he, ZFSet.mem_sUnion]
            exact ⟨fun ⟨w, hw, hzw⟩ ↦ let ⟨x, hx⟩ := mem_ran.mp hw
                have hwM := trans (trans (trans (hρ 0) hx)
                  (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
                have hxM := trans (trans (trans (hρ 0) hx)
                  (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inl rfl))
                ⟨w, hwM, x, hxM, _, empty_mem _, hx, hzw⟩,
              fun ⟨w, _, x, _, _, _, hpw, hzw⟩ ↦ ⟨w, mem_ran.mpr ⟨x, hpw⟩, hzw⟩⟩⟩
    exact ((h0.and ((PureDelta0.eq 0 1).toDefinablePred.spec hα₀M |>.reindex fun _ ↦ 2)).or
      (h0.not.and (DefinablePred.ex ((hsr.reindex fun | 0 => 2 | _ => 0).and
        (hstD.reindex fun | 0 => 0 | _ => 3))))).of_iff fun ρ hρ ↦ by
      simp only [stepFn, Function.comp_apply, envCons_zero, envCons_succ]
      by_cases hn : ρ 0 = ∅
      · simp only [hn, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
        exact eq_comm
      · simp only [hn, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
        exact ⟨fun ⟨_, _, he, hst⟩ ↦ he ▸ hst,
          fun he ↦ ⟨_, sUnion_mem (ran_mem (hρ 1)), rfl, he⟩⟩
  let seq := wfRecGraph stepFn ZFSet.omega.{u}
  have hseqM := wfRecGraph_mem hstepM hstepD omega_mem
  have hprop : ∀ k : ℕ, (wfRec stepFn (zfNat k)).IsOrdinal ∧ ∅ ∈ wfRec stepFn (zfNat k) ∧
      (∀ j ≤ k, wfRec stepFn (zfNat j) ⊆ wfRec stepFn (zfNat k)) ∧
      wfRec stepFn (zfNat (k + 1)) = st (wfRec stepFn (zfNat k)) := fun k ↦ by
    induction k with
    | zero =>
      have hz : wfRec stepFn (zfNat 0) = α₀ := by rw [wfRec_eq]; simp [stepFn, zfNat]
      have hs : wfRec stepFn (zfNat 1) = st (wfRec stepFn (zfNat 0)) := by
        rw [wfRec_eq]
        have hne : zfNat.{u} 1 ≠ ∅ :=
          fun h ↦ ZFSet.notMem_empty (zfNat 0) (h ▸ ZFSet.mem_insert _ _)
        simp only [stepFn, hne, ↓reduceIte]; congr 1
        refine ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_sUnion]
          exact ⟨fun ⟨_, hv, hzv⟩ ↦ by
              obtain ⟨_, hm⟩ := mem_ran.mp hv; obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨j, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1) hm')
              have : j = 0 := by have := zfNat_mem_iff.mp hm'; omega
              subst this; exact hzv,
            fun hz ↦ ⟨_, mem_ran.mpr ⟨zfNat 0, mem_wfRecGraph.mpr
              ⟨zfNat 0, zfNat_mem_iff.mpr Nat.zero_lt_one, rfl⟩⟩, hz⟩⟩
      exact ⟨hz ▸ hα₀O, hz ▸ h0α₀, fun j hj ↦ (Nat.eq_zero_of_le_zero hj) ▸ subset_rfl, hs⟩
    | succ k ih =>
      have hwm := wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega k))
      have hsk := (hst _ hwm ih.1 ih.2.1).1
      have hOk1 : (wfRec stepFn (zfNat (k + 1))).IsOrdinal := ih.2.2.2 ▸ hsk.2.1
      have h0k1 : ∅ ∈ wfRec stepFn (zfNat (k + 1)) :=
        ih.2.2.2 ▸ hsk.2.1.isTransitive _ hsk.2.2.1 ih.2.1
      have hsubk1 : ∀ j ≤ k + 1, wfRec stepFn (zfNat j) ⊆ wfRec stepFn (zfNat (k + 1)) :=
        fun j hj ↦ if hjk : j = k + 1 then hjk ▸ subset_rfl
          else fun _ hz ↦ ih.2.2.2 ▸ hsk.2.1.isTransitive _ hsk.2.2.1 (ih.2.2.1 j (by omega) hz)
      have hs : wfRec stepFn (zfNat (k + 2)) = st (wfRec stepFn (zfNat (k + 1))) := by
        rw [wfRec_eq]
        have hne : zfNat.{u} (k + 2) ≠ ∅ :=
          fun h ↦ ZFSet.notMem_empty (zfNat (k + 1)) (h ▸ ZFSet.mem_insert _ _)
        simp only [stepFn, hne, ↓reduceIte]; congr 1
        refine ZFSet.ext fun z ↦ by
          rw [ZFSet.mem_sUnion]
          exact ⟨fun ⟨_, hv, hzv⟩ ↦ by
              obtain ⟨_, hm⟩ := mem_ran.mp hv; obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨j, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2)) hm')
              exact hsubk1 j (Nat.le_of_lt_succ (zfNat_mem_iff.mp hm')) hzv,
            fun hz ↦ ⟨_, mem_ran.mpr ⟨zfNat (k + 1), mem_wfRecGraph.mpr
              ⟨zfNat (k + 1), zfNat_mem_iff.mpr (Nat.lt_succ_self (k + 1)), rfl⟩⟩, hz⟩⟩
      exact ⟨hOk1, h0k1, hsubk1, hs⟩
  let α := ZFSet.sUnion (ran seq); have hαM := sUnion_mem (ran_mem hseqM)
  have hαO : α.IsOrdinal := isOrdinal_sUnion fun b hb ↦ by
    obtain ⟨_, hm⟩ := mem_ran.mp hb; obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'; exact (hprop n).1
  have hmem_α (n : ℕ) : wfRec stepFn (zfNat n) ∈ α :=
    (((hprop n).1.subset_iff_eq_or_mem hαO).mp fun _ hz ↦ ZFSet.mem_sUnion.mpr
      ⟨_, mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hz⟩).elim
      (fun he ↦ by
        have hlt := (hst _ (wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega n)))
          (hprop n).1 (hprop n).2.1).1.2.2.1
        have h2 : wfRec stepFn (zfNat (n + 1)) ⊆ α := fun _ hz ↦ ZFSet.mem_sUnion.mpr
          ⟨_, mem_ran.mpr ⟨zfNat (n + 1),
            mem_wfRecGraph.mpr ⟨zfNat (n + 1), zfNat_mem_omega (n + 1), rfl⟩⟩, hz⟩
        exact (ZFSet.mem_irrefl _ (he ▸ h2 ((hprop n).2.2.2 ▸ hlt))).elim) id
  have hV_eq {x : ZFSet.{u}} :
      x ∈ vStageIn M.carrier α ↔ ∃ n : ℕ, x ∈ vStageIn M.carrier (wfRec stepFn (zfNat n)) :=
    ⟨fun hx ↦ by
      obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff hαM hαO).mp hx
      have hlt : x.rank.toZFSet ∈ α := by
        rw [← hαO.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]; exact ⟨x.rank, hxrk, rfl⟩
      obtain ⟨_, hv, hxv⟩ := ZFSet.mem_sUnion.mp hlt
      obtain ⟨_, hm⟩ := mem_ran.mp hv; obtain ⟨m', hm', hp⟩ := mem_wfRecGraph.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'
      exact ⟨n, (mem_vStageIn_iff (wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega n)))
        (hprop n).1).mpr ⟨hxM, by simpa [Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem hxv⟩⟩,
     fun ⟨n, hx⟩ ↦ by
      obtain ⟨hxM, hxrk⟩ := (mem_vStageIn_iff
        (wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega n))) (hprop n).1).mp hx
      exact (mem_vStageIn_iff hαM hαO).mpr ⟨hxM, lt_trans hxrk (ZFSet.rank_lt_of_mem (hmem_α n))⟩⟩
  refine ⟨α, hαM, hαO, (mem_vStageIn_iff hαM hαO).mpr ⟨hAM, by
      have : A.rank.toZFSet ∈ α := hαO.isTransitive _ (hmem_α 0)
        ((by rw [wfRec_eq]; simp [stepFn, zfNat] : wfRec stepFn (zfNat 0) = α₀) ▸
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
      simpa [Ordinal.rank_toZFSet] using ZFSet.rank_lt_of_mem this⟩, fun ψ hm ↦ ?_⟩
  induction ψ with
  | eq _ _ | mem _ _ => intro _ _; exact Iff.rfl
  | and _ _ ih₁ ih₂ =>
    intro ρ hρ
    exact and_congr (ih₁ (mem_subformulas_of_and hm).1 ρ hρ)
      (ih₂ (mem_subformulas_of_and hm).2 ρ hρ)
  | not _ ih => intro ρ hρ; exact not_congr (ih (mem_subformulas_of_not hm) ρ hρ)
  | ex χ ih =>
    intro ρ hρ
    refine ⟨fun ⟨x, hxα, hR⟩ ↦ ⟨x, trans (vStageIn_mem hαM) hxα,
        (ih (mem_subformulas_of_ex hm) (envCons x ρ)
          fun i ↦ by cases i <;> [exact hxα; exact hρ _]).mp hR⟩,
      fun ⟨x, hxM, hR⟩ ↦ ?_⟩
    have hfin : ∃ n : ℕ, ∀ i < χ.freeBound, ρ i ∈ vStageIn M.carrier (wfRec stepFn (zfNat n)) := by
      have haux : ∀ k : ℕ, ∃ n : ℕ, ∀ i < k, ρ i ∈ vStageIn M.carrier (wfRec stepFn (zfNat n)) := by
        intro k; induction k with
        | zero => exact ⟨0, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ihk =>
          obtain ⟨n₁, hn₁⟩ := ihk; obtain ⟨n₂, hn₂⟩ := hV_eq.mp (hρ k)
          refine ⟨max n₁ n₂, fun i hi ↦ ?_⟩
          have hle {a b : ℕ} (hab : a ≤ b) {y}
              (hy : y ∈ vStageIn M.carrier (wfRec stepFn (zfNat a))) :
              y ∈ vStageIn M.carrier (wfRec stepFn (zfNat b)) := by
            have hwa := wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega a))
            have hwb := wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega b))
            obtain ⟨hyM, hyrk⟩ := (mem_vStageIn_iff hwa (hprop a).1).mp hy
            refine (mem_vStageIn_iff hwb (hprop b).1).mpr ⟨hyM, ?_⟩
            rcases ((hprop a).1.subset_iff_eq_or_mem (hprop b).1).mp ((hprop b).2.2.1 a hab) with
              he | hlt
            · rwa [← he]
            · exact lt_trans hyrk (ZFSet.rank_lt_of_mem hlt)
          exact (Nat.lt_succ_iff_lt_or_eq.mp hi).elim
            (fun h ↦ hle (Nat.le_max_left n₁ n₂) (hn₁ i h))
            (fun h ↦ h ▸ hle (Nat.le_max_right n₁ n₂) hn₂)
      exact haux χ.freeBound
    obtain ⟨n, hn⟩ := hfin
    have hwn := wfRec_mem hstepM hstepD (trans omega_mem (zfNat_mem_omega n))
    obtain ⟨htD, hpairs⟩ := tuple_mem_tupleSpace (vStageIn_mem hwn) ρ hn
    let t := ZFSet.range fun i : Fin χ.freeBound ↦ ZFSet.pair (zfNat i.val) (ρ i.val)
    have hsat : tupleSat M.carrier χ t x :=
      ⟨ρ, fun i hi ↦ ⟨trans (vStageIn_mem hwn) (hn i hi), hpairs i hi⟩, hR⟩
    obtain ⟨x₀, hx₀n1, y, hy, hx₀R⟩ :=
      (hst _ hwn (hprop n).1 (hprop n).2.1).1.2.2.2.2 χ hm t htD ⟨x, hxM, hsat⟩
    have hx₀α : x₀ ∈ vStageIn M.carrier α := hV_eq.mpr ⟨n + 1, (hprop n).2.2.2.symm ▸ hx₀n1⟩
    exact ⟨x₀, hx₀α, (ih (mem_subformulas_of_ex hm) (envCons x₀ ρ)
      fun i ↦ by cases i <;> [exact hx₀α; exact hρ _]).mpr
      ((realize_congr fun i hi ↦ by
        cases i with
        | zero => rfl
        | succ k =>
          obtain ⟨j, hj⟩ := ZFSet.mem_range.mp (hy k (by omega)).2
          obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
          change y k = ρ k; rw [← h2, zfNat_injective h1]).mp hx₀R)⟩

end TopologyByExample.Forcing.Elementary
