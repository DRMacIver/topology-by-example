/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Satisfaction.CodedFormulas

/-!
# Satisfaction as a set

Finite sequences of elements of a set `A`, and the satisfaction relation of `A` as a set of pairs of
a coded formula and a finite sequence. Both are characterized by formulas with bounded quantifiers.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The set of all finite sequences (functions `zfNat n → A` for `n ∈ ω`) with entries in `A`. -/
def finSeqs (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s)
    (ZFSet.prod ZFSet.omega.{u} A).powerset

theorem mem_finSeqs {A s : ZFSet.{u}} :
    s ∈ finSeqs A ↔ ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A s := by
  rw [finSeqs, ZFSet.mem_sep, ZFSet.mem_powerset]
  refine ⟨And.right, fun ⟨n, hn, hF⟩ => ⟨fun p hp => ?_, n, hn, hF⟩⟩
  obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hk hn, ha⟩

/-- Total assignment `ℕ → ZFSet.{u}` determined by a finite sequence `s` (padding with `∅`). -/
def envOfFinSeq (s : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  open Classical in
  fun i => if zfNat.{u} i ∈ dom s then apply s (zfNat.{u} i) else ∅

/-- Prepend `x` at index `0` to a finite sequence `s : n → A`, shifting existing entries by `1`. -/
def consFinSeq (x s : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat.{u} 0) x)
    (ZFSet.sep (fun p => ∃ k ∈ dom s, ∃ v ∈ ran s,
        ZFSet.pair k v ∈ s ∧ p = ZFSet.pair (insert k k) v)
      (ZFSet.prod ZFSet.omega.{u} (ran s)))

theorem mem_consFinSeq {x s p : ZFSet.{u}} (hs : ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n (ran s) s) :
    p ∈ consFinSeq x s ↔ p = ZFSet.pair (zfNat.{u} 0) x ∨
      ∃ k v, ZFSet.pair k v ∈ s ∧ p = ZFSet.pair (insert k k) v := by
  rw [consFinSeq, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right ⟨fun ⟨_, k, _, v, _, hkv, hp⟩ => ⟨k, v, hkv, hp⟩, ?_⟩
  rintro ⟨k, v, hkv, rfl⟩
  obtain ⟨n, hn, hF⟩ := hs
  obtain ⟨k', hk'n, v', hv', hp⟩ := ZFSet.mem_prod.mp (hF.1 hkv)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hkw : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive.mem_trans hk'n hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkw
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega (m + 1), mem_ran.mpr ⟨zfNat m, hkv⟩⟩,
    zfNat m, mem_dom.mpr ⟨v, hkv⟩, v, mem_ran.mpr ⟨zfNat m, hkv⟩, hkv, rfl⟩

/-- `Δ₀` predicate: `s'` is the result of prepending `x` to `s` (for `s : n → A`). -/
def IsConsFinSeq (w A x s s' : ZFSet.{u}) : Prop :=
  ∃ n ∈ w, ZFSet.IsFunc n A s ∧ ZFSet.IsFunc (insert n n) A s' ∧
    ZFSet.pair (zfNat.{u} 0) x ∈ s' ∧
    ∀ k ∈ n, ∀ v ∈ A, ZFSet.pair k v ∈ s → ZFSet.pair (insert k k) v ∈ s'

theorem consFinSeq_isConsFinSeq {A x s : ZFSet.{u}} (hx : x ∈ A)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hsF : ZFSet.IsFunc n A s) :
    IsConsFinSeq ZFSet.omega A x s (consFinSeq x s) := by
  have hsRan : ZFSet.IsFunc n (ran s) s :=
    ⟨fun p hp => let ⟨k, hk, v, _, heq⟩ := ZFSet.mem_prod.mp (hsF.1 hp);
       heq ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, heq ▸ hp⟩⟩, hsF.2⟩
  have hmem := fun p => mem_consFinSeq (x := x) (p := p) ⟨n, hn, hsRan⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨zfNat m, zfNat_mem_omega m, hsF, ⟨fun p hp => ?_, fun j hj => ?_⟩,
    (hmem _).mpr (Or.inl rfl), fun k hk v _ hkv => (hmem _).mpr (Or.inr ⟨k, v, hkv, rfl⟩)⟩
  · rcases (hmem p).mp hp with rfl | ⟨k, v, hkv, rfl⟩
    · exact ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (Nat.zero_lt_succ m), hx⟩
    · obtain ⟨k', hk', v', hv', hp'⟩ := ZFSet.mem_prod.mp (hsF.1 hkv)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega m))
      have hr : r < m := zfNat_mem_iff.mp hk'
      exact ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (Nat.succ_lt_succ hr), hv'⟩
  · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    have hr : r < m + 1 := zfNat_mem_iff.mp hj
    cases r with
    | zero =>
      refine ⟨x, (hmem _).mpr (Or.inl rfl), fun y hy => ?_⟩
      rcases (hmem _).mp hy with hp | ⟨k, v, _, hp⟩
      · exact (ZFSet.pair_inj.mp hp).2
      · exfalso
        have h0 : (∅ : ZFSet.{u}) = insert k k := (ZFSet.pair_inj.mp hp).1
        exact ZFSet.notMem_empty k (h0 ▸ ZFSet.mem_insert k k)
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m := (zfNat_mem_iff (m := r) (n := m)).mpr (by omega)
      obtain ⟨v, hrv, huniq⟩ := hsF.2 (zfNat r) hrm
      refine ⟨v, (hmem _).mpr (Or.inr ⟨zfNat r, v, hrv, rfl⟩), fun y hy => ?_⟩
      rcases (hmem _).mp hy with hp | ⟨k, v', hkv', hp⟩
      · exfalso
        exact zfNat_ne_of_ne (Nat.succ_ne_zero r) (ZFSet.pair_inj.mp hp).1
      · obtain ⟨hk, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨k', hk'm, _, _, hp'⟩ := ZFSet.mem_prod.mp (hsF.1 hkv')
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hk'm (zfNat_mem_omega m))
        have hjeq : j' = r := Nat.succ.inj (zfNat_injective hk).symm
        exact huniq y (hjeq ▸ hkv')

theorem isConsFinSeq_unique {A x s s' : ZFSet.{u}}
    (h : IsConsFinSeq ZFSet.omega A x s s') : s' = consFinSeq x s := by
  obtain ⟨n, hn, hsF, hs'F, h0, hsucc⟩ := h
  have hxA : x ∈ A := (ZFSet.pair_mem_prod.mp (hs'F.1 h0)).2
  have hc := consFinSeq_isConsFinSeq hxA hn hsF
  obtain ⟨w, _, hwF, hcF, hc0, hcsucc⟩ := hc
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  ext p
  constructor
  · intro hp
    obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hs'F.1 hp)
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    cases r with
    | zero =>
      have hv : v = x := (isFunction_of_isFunc hs'F).2 _ _ _ hp h0
      exact hv ▸ hc0
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m :=
        zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hj))
      obtain ⟨w, hrw, _⟩ := hsF.2 (zfNat r) hrm
      have hwA : w ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrw)).2
      have hvw : v = w := (isFunction_of_isFunc hs'F).2 _ _ _ hp (hsucc _ hrm _ hwA hrw)
      exact hvw ▸ hcsucc _ hrm _ hwA hrw
  · intro hp
    obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hcF.1 hp)
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    cases r with
    | zero =>
      have hv : v = x := (isFunction_of_isFunc hcF).2 _ _ _ hp hc0
      exact hv ▸ h0
    | succ r =>
      have hrm : zfNat.{u} r ∈ zfNat.{u} m :=
        zfNat_mem_iff.mpr (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hj))
      obtain ⟨w, hrw, _⟩ := hsF.2 (zfNat r) hrm
      have hwA : w ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hrw)).2
      have hvw : v = w := (isFunction_of_isFunc hcF).2 _ _ _ hp (hcsucc _ hrm _ hwA hrw)
      exact hvw ▸ hsucc _ hrm _ hwA hrw

theorem consFinSeq_mem_finSeqs {A x s : ZFSet.{u}} (hx : x ∈ A) (hs : s ∈ finSeqs A) :
    consFinSeq x s ∈ finSeqs A := by
  obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨w, _, hwF, hcF, _, _⟩ := consFinSeq_isConsFinSeq hx (zfNat_mem_omega m) hsF
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  exact mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), hcF⟩

theorem envOfFinSeq_consFinSeq {A x s : ZFSet.{u}} (hx : x ∈ A)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hsF : ZFSet.IsFunc n A s) :
    envOfFinSeq (consFinSeq x s) = envCons x (envOfFinSeq s) := by
  obtain ⟨w, _, hwF, hcF, hc0, hcsucc⟩ := consFinSeq_isConsFinSeq hx hn hsF
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hweq : w = zfNat m := (dom_eq_of_isFunc hwF).symm.trans (dom_eq_of_isFunc hsF)
  subst hweq
  have hdomS : dom s = zfNat m := dom_eq_of_isFunc hsF
  have hdomC : dom (consFinSeq x s) = zfNat (m + 1) := dom_eq_of_isFunc hcF
  funext i
  cases i with
  | zero =>
    unfold envOfFinSeq
    rw [envCons_zero, hdomC]
    have h0m : zfNat.{u} 0 ∈ zfNat.{u} (m + 1) :=
      zfNat_mem_iff.mpr (Nat.zero_lt_succ m)
    split_ifs
    exact apply_eq_of_mem (isFunction_of_isFunc hcF) hc0
  | succ i =>
    unfold envOfFinSeq
    rw [envCons_succ, hdomC, hdomS]
    by_cases hi : i < m
    · have hi1 : zfNat.{u} i ∈ zfNat.{u} m := zfNat_mem_iff.mpr hi
      have hi2 : zfNat.{u} (i + 1) ∈ zfNat.{u} (m + 1) :=
        zfNat_mem_iff.mpr (Nat.succ_lt_succ hi)
      split_ifs
      have hpair : ZFSet.pair (zfNat i) (apply s (zfNat i)) ∈ s :=
        pair_apply_mem (isFunction_of_isFunc hsF) (hdomS.symm ▸ hi1)
      have hvA : apply s (zfNat i) ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hpair)).2
      exact apply_eq_of_mem (isFunction_of_isFunc hcF) (hcsucc _ hi1 _ hvA hpair)
    · have hi1 : zfNat.{u} i ∉ zfNat.{u} m := fun h => hi (zfNat_mem_iff.mp h)
      have hi2 : zfNat.{u} (i + 1) ∉ zfNat.{u} (m + 1) := fun h =>
        hi (Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp h))
      split_ifs
      rfl

/-- `Δ₀` characterization of `F = finSeqs A` (relative to `w = ω`). -/
def IsFinSeqs (w A F : ZFSet.{u}) : Prop :=
  (∀ s ∈ F, ∃ n ∈ w, ZFSet.IsFunc n A s) ∧
  (∅ : ZFSet.{u}) ∈ F ∧
  ∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s → ∀ a ∈ A,
    insert (ZFSet.pair n a) s ∈ F

theorem isFinSeqs_iff {A F : ZFSet.{u}} :
    IsFinSeqs ZFSet.omega A F ↔ F = finSeqs A := by
  constructor
  · rintro ⟨hSub, hEmpty, hStep⟩
    have hAll : ∀ (n : ℕ) (s : ZFSet.{u}), ZFSet.IsFunc (zfNat.{u} n) A s → s ∈ F := by
      intro n; induction n with
      | zero =>
        intro s hsF
        have hs0 : s = ∅ := by
          ext p; simp only [ZFSet.notMem_empty, iff_false]
          intro hp
          obtain ⟨k, hk, _, _, _⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
          exact ZFSet.notMem_empty k hk
        exact hs0 ▸ hEmpty
      | succ n ih =>
        intro s hsF
        let s' := restrict s (zfNat.{u} n)
        have hsub : zfNat.{u} n ⊆ zfNat.{u} (n + 1) := fun k hk => ZFSet.mem_insert_of_mem _ hk
        have hs'F : ZFSet.IsFunc (zfNat.{u} n) A s' := by
          refine ⟨fun p hp => ?_, fun k hk => ?_⟩
          · obtain ⟨hps, k, hkn, v, rfl⟩ := mem_restrict.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨hkn, (ZFSet.pair_mem_prod.mp (hsF.1 hps)).2⟩
          · obtain ⟨v, hkv, huniq⟩ := hsF.2 k (hsub hk)
            refine ⟨v, mem_restrict.mpr ⟨hkv, k, hk, v, rfl⟩,
              fun w hw => huniq w (mem_restrict.mp hw).1⟩
        obtain ⟨a, hna, _⟩ := hsF.2 (zfNat.{u} n) (ZFSet.mem_insert _ _)
        have haA : a ∈ A := (ZFSet.pair_mem_prod.mp (hsF.1 hna)).2
        have hSeq : s = insert (ZFSet.pair (zfNat.{u} n) a) s' := by
          ext p; rw [ZFSet.mem_insert_iff, mem_restrict]
          constructor
          · intro hp
            obtain ⟨k, hk, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
            rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
            · exact Or.inl (congrArg (ZFSet.pair _) ((isFunction_of_isFunc hsF).2 _ _ _ hp hna))
            · exact Or.inr ⟨hp, k, hkn, v, rfl⟩
          · rintro (rfl | ⟨hp, _⟩)
            · exact hna
            · exact hp
        rw [hSeq]
        exact hStep s' (ih s' hs'F) (zfNat n) (zfNat_mem_omega n) hs'F a haA
    ext s; rw [mem_finSeqs]
    constructor
    · exact hSub s
    · rintro ⟨n, hnw, hsF⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
      exact hAll m s hsF
  · rintro rfl
    refine ⟨fun s hs => mem_finSeqs.mp hs,
      mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ hp => (ZFSet.notMem_empty _ hp).elim, fun _ hx => (ZFSet.notMem_empty _ hx).elim⟩⟩,
      fun s _ n hnw hsF a ha => ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnw
    refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun p hp => ?_, fun k hk => ?_⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | hps
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ha⟩
      · obtain ⟨k, hkm, v, hvA, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hps)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hkm, hvA⟩
    · rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · refine ⟨a, ZFSet.mem_insert _ _, fun v hv => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hv with hp | hps
        · exact (ZFSet.pair_inj.mp hp).2
        · exfalso
          exact ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hps)).1
      · obtain ⟨v, hkv, huniq⟩ := hsF.2 k hkm
        refine ⟨v, ZFSet.mem_insert_of_mem _ hkv, fun w hw => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hw with hp | hps
        · exfalso
          exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hkm)
        · exact huniq w hps

/-- Internal Tarski satisfaction relation `satRel A ⊆ codedFormulas × finSeqs A`. -/
def satRel (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun c s => ∃ φ : ZFFormula,
      c = codeFormula.{u} φ ∧ Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s))
    codedFormulas.{u} (finSeqs A)

theorem pair_mem_satRel {A s : ZFSet.{u}} {φ : ZFFormula} (hs : s ∈ finSeqs A) :
    ZFSet.pair (codeFormula.{u} φ) s ∈ satRel A ↔
      Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s) := by
  rw [satRel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨c, _, s', _, hp, φ', rfl, hreal⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp
    rw [codeFormula_injective h1]; exact hreal
  · intro hreal
    exact ⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl, φ, rfl, hreal⟩

/-- `Δ₀` evaluation predicate `v = evalAt s i` (given `s : n → A`). -/
def IsEvalAt (n s i v : ZFSet.{u}) : Prop :=
  (i ∈ n ∧ ZFSet.pair i v ∈ s) ∨ (i ∉ n ∧ v = ∅)

theorem isEvalAt_iff {A n s : ZFSet.{u}} (hsF : ZFSet.IsFunc n A s) (i : ℕ) (v : ZFSet.{u}) :
    IsEvalAt n s (zfNat.{u} i) v ↔ v = envOfFinSeq s i := by
  have hdom : dom s = n := dom_eq_of_isFunc hsF
  unfold IsEvalAt envOfFinSeq
  rw [hdom]
  by_cases hi : zfNat.{u} i ∈ n
  · simp only [hi, true_and, not_true_eq_false, false_and, or_false, ↓reduceIte]
    constructor
    · intro hp; exact (apply_eq_of_mem (isFunction_of_isFunc hsF) hp).symm
    · rintro rfl; exact pair_apply_mem (isFunction_of_isFunc hsF) (hdom.symm ▸ hi)
  · simp only [hi, false_and, not_false_eq_true, true_and, false_or, ↓reduceIte]

/-- `Δ₀` characterization of `S = satRel A` given `w = ω`, `F = finSeqs A`, `C = codedFormulas`. -/
def IsSatRel (w A F C S : ZFSet.{u}) : Prop :=
  (∀ p ∈ S, ∃ φ ∈ C, ∃ s ∈ F, p = ZFSet.pair φ s) ∧
  (∀ s ∈ F, ∀ n ∈ w, ZFSet.IsFunc n A s →
    (∀ i ∈ w, ∀ j ∈ w,
      (ZFSet.pair (ZFSet.pair (zfNat 0) (ZFSet.pair i j)) s ∈ S ↔
        ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
          IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ ∈ v₂) ∧
      (ZFSet.pair (ZFSet.pair (zfNat 1) (ZFSet.pair i j)) s ∈ S ↔
        ∃ v₁ ∈ insert ∅ A, ∃ v₂ ∈ insert ∅ A,
          IsEvalAt n s i v₁ ∧ IsEvalAt n s j v₂ ∧ v₁ = v₂)) ∧
    (∀ φ ∈ C,
      (ZFSet.pair (ZFSet.pair (zfNat 2) φ) s ∈ S ↔ ZFSet.pair φ s ∉ S) ∧
      (ZFSet.pair (ZFSet.pair (zfNat 4) φ) s ∈ S ↔
        ∃ x ∈ A, ∃ s' ∈ F, IsConsFinSeq w A x s s' ∧ ZFSet.pair φ s' ∈ S)) ∧
    (∀ φ ∈ C, ∀ ψ ∈ C,
      (ZFSet.pair (ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ)) s ∈ S ↔
        ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S)))

theorem isSatRel_iff {A S : ZFSet.{u}} :
    IsSatRel ZFSet.omega A (finSeqs A) codedFormulas S ↔ S = satRel A := by
  have hEvalMem : ∀ {n s}, ZFSet.IsFunc n A s → ∀ i : ℕ, envOfFinSeq s i ∈ insert ∅ A := by
    intro n s hsF i
    unfold envOfFinSeq
    split_ifs with h
    · exact ZFSet.mem_insert_of_mem _ (apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ h))
    · exact ZFSet.mem_insert _ _
  constructor
  · rintro ⟨hSub, hClauses⟩
    have hInd : ∀ φ : ZFFormula, ∀ s ∈ finSeqs A,
        ZFSet.pair (codeFormula.{u} φ) s ∈ S ↔
          Realize { x : ZFSet.{u} | x ∈ A } φ (envOfFinSeq s) := by
      intro φ; induction φ with
      | mem i j =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).1 _ (zfNat_mem_omega i) _
          (zfNat_mem_omega j)).1, realize_mem]
        constructor
        · rintro ⟨v₁, _, v₂, _, h1, h2, hlt⟩
          rw [(isEvalAt_iff hsF i v₁).mp h1, (isEvalAt_iff hsF j v₂).mp h2] at hlt; exact hlt
        · intro hlt
          exact ⟨envOfFinSeq s i, hEvalMem hsF i, envOfFinSeq s j, hEvalMem hsF j,
            (isEvalAt_iff hsF i _).mpr rfl, (isEvalAt_iff hsF j _).mpr rfl, hlt⟩
      | eq i j =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).1 _ (zfNat_mem_omega i) _
          (zfNat_mem_omega j)).2, realize_eq]
        constructor
        · rintro ⟨v₁, _, v₂, _, h1, h2, heq⟩
          rw [(isEvalAt_iff hsF i v₁).mp h1, (isEvalAt_iff hsF j v₂).mp h2] at heq; exact heq
        · intro heq
          exact ⟨envOfFinSeq s i, hEvalMem hsF i, envOfFinSeq s j, hEvalMem hsF j,
            (isEvalAt_iff hsF i _).mpr rfl, (isEvalAt_iff hsF j _).mpr rfl, heq⟩
      | not φ ih =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).2.1 _ (codeFormula_mem_codedFormulas φ)).1,
          realize_not, ih s hs]
      | and φ ψ ih₁ ih₂ =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, (hClauses s hs n hnw hsF).2.2 _ (codeFormula_mem_codedFormulas φ) _
          (codeFormula_mem_codedFormulas ψ), realize_and, ih₁ s hs, ih₂ s hs]
      | ex φ ih =>
        intro s hs
        obtain ⟨n, hnw, hsF⟩ := mem_finSeqs.mp hs
        rw [codeFormula, ((hClauses s hs n hnw hsF).2.1 _ (codeFormula_mem_codedFormulas φ)).2,
          realize_ex]
        constructor
        · rintro ⟨x, hxA, s', hs'F, hcons, hmem⟩
          refine ⟨x, hxA, ?_⟩
          have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
          rw [hs'eq] at hmem hs'F
          have hreal := (ih _ hs'F).mp hmem
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
        · rintro ⟨x, hxA, hreal⟩
          have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine ⟨x, hxA, consFinSeq x s, hcMem, hcons, (ih _ hcMem).mpr ?_⟩
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF]
    ext p
    constructor
    · intro hp
      obtain ⟨c, hcC, s, hsF, rfl⟩ := hSub p hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      exact (pair_mem_satRel hsF).mpr ((hInd φ s hsF).mp hp)
    · intro hp
      obtain ⟨c, hcC, s, hsF, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hcC
      exact (hInd φ s hsF).mpr ((pair_mem_satRel hsF).mp hp)
  · rintro rfl
    refine ⟨fun p hp => ?_, fun s hs n hnw hsF => ⟨fun i hi j hj => ?_, fun c hc => ?_,
      fun c₁ hc₁ c₂ hc₂ => ?_⟩⟩
    · obtain ⟨c, hc, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨c, hc, s, hs, rfl⟩
    · obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi; obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      refine ⟨?_, ?_⟩
      · change ZFSet.pair (codeFormula (.mem i' j')) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_mem]
        constructor
        · intro hlt
          exact ⟨envOfFinSeq s i', hEvalMem hsF i', envOfFinSeq s j', hEvalMem hsF j',
            (isEvalAt_iff hsF i' _).mpr rfl, (isEvalAt_iff hsF j' _).mpr rfl, hlt⟩
        · rintro ⟨v₁, _, v₂, _, h1, h2, hlt⟩
          rw [(isEvalAt_iff hsF i' v₁).mp h1, (isEvalAt_iff hsF j' v₂).mp h2] at hlt; exact hlt
      · change ZFSet.pair (codeFormula (.eq i' j')) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_eq]
        constructor
        · intro heq
          exact ⟨envOfFinSeq s i', hEvalMem hsF i', envOfFinSeq s j', hEvalMem hsF j',
            (isEvalAt_iff hsF i' _).mpr rfl, (isEvalAt_iff hsF j' _).mpr rfl, heq⟩
        · rintro ⟨v₁, _, v₂, _, h1, h2, heq⟩
          rw [(isEvalAt_iff hsF i' v₁).mp h1, (isEvalAt_iff hsF j' v₂).mp h2] at heq; exact heq
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc
      refine ⟨?_, ?_⟩
      · change ZFSet.pair (codeFormula (.not φ)) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, pair_mem_satRel hs, realize_not]
      · change ZFSet.pair (codeFormula (.ex φ)) s ∈ satRel A ↔ _
        rw [pair_mem_satRel hs, realize_ex]
        constructor
        · rintro ⟨x, hxA, hreal⟩
          have hcons := consFinSeq_isConsFinSeq hxA hnw hsF
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine ⟨x, hxA, consFinSeq x s, hcMem, hcons, (pair_mem_satRel hcMem).mpr ?_⟩
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF]
        · rintro ⟨x, hxA, s', hs'F, hcons, hmem⟩
          have hs'eq : s' = consFinSeq x s := isConsFinSeq_unique hcons
          rw [hs'eq] at hmem hs'F
          refine ⟨x, hxA, ?_⟩
          have hreal := (pair_mem_satRel hs'F).mp hmem
          rwa [envOfFinSeq_consFinSeq hxA hnw hsF] at hreal
    · obtain ⟨φ, rfl⟩ := mem_codedFormulas.mp hc₁
      obtain ⟨ψ, rfl⟩ := mem_codedFormulas.mp hc₂
      change ZFSet.pair (codeFormula (.and φ ψ)) s ∈ satRel A ↔ _
      rw [pair_mem_satRel hs, pair_mem_satRel hs, pair_mem_satRel hs, realize_and]

end TopologyByExample.Forcing
