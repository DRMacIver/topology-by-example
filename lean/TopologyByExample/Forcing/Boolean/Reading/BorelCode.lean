/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.Proper.Laver
public import TopologyByExample.Forcing.RandomGuess.PowerName
public import TopologyByExample.Forcing.Layer008
public import TopologyByExample.Forcing.Internal.HTheta
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Deterministic Borel codes and evaluation

Compact, native-`FormulaMeta` API for countable deterministic Borel codes over
any ground sequence space `U ⊆ funsIn V l X` (with finite arity `l ∈ ω`):

1. **Sequence combinators**: `snocSeq` and `consSeq`.
2. **Code alphabet**: `codeLabel`, `codeBase`, and `codeBaseCk`.
3. **Evaluation**: `IsDetCode`, `cylSetOn`, `IsCodeEval`, `HasEval`,
   `evalCodeOn`, uniqueness, `evalCodeOn_of_hasEval`, and `hasEval_lift`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-! ### 1. Finite-sequence combinators -/

/-- Append `k` to a finite sequence `s : n → ω`. -/
def snocSeq (s k : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom s) k) s

/-- Domain of `snocSeq s k` is `insert (dom s) (dom s)`. -/
theorem dom_snocSeq (s k : ZFSet.{u}) :
    dom (snocSeq s k) = insert (dom s) (dom s) := by
  ext x; rw [mem_dom, ZFSet.mem_insert_iff]
  exact ⟨fun ⟨y, hy⟩ ↦ (ZFSet.mem_insert_iff.mp hy).elim
      (fun h ↦ .inl (ZFSet.pair_inj.mp h).1) (fun h ↦ .inr (mem_dom.mpr ⟨y, h⟩)),
    fun h ↦ h.elim (fun he ↦ ⟨k, he ▸ ZFSet.mem_insert _ _⟩)
      (fun hx ↦ let ⟨y, hy⟩ := mem_dom.mp hx; ⟨y, ZFSet.mem_insert_of_mem _ hy⟩)⟩

/-- `snocSeq s k ∈ V` when `s, k ∈ V`. -/
theorem snocSeq_mem {s k : ZFSet.{u}} (hs : s ∈ V) (hk : k ∈ V) : snocSeq s k ∈ V :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

/-- `snocSeq s k` remains in `finSeqs ZFSet.omega`. -/
theorem snocSeq_mem_finSeqs {s k : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    snocSeq s k ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hdom : dom s = n := dom_eq_of_isFunc hsf
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), ?_, ?_⟩
  · intro _ hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
    · rw [hdom]; exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hk⟩
    · obtain ⟨_, hi, _, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
  · intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hin
    · refine ⟨k, by rw [snocSeq, hdom]; exact ZFSet.mem_insert _ _, fun y hy ↦
        (ZFSet.mem_insert_iff.mp hy).elim (fun h ↦ (ZFSet.pair_inj.mp h).2)
          (fun h ↦ (ZFSet.mem_irrefl _ (hdom ▸ mem_dom.mpr ⟨y, h⟩)).elim)⟩
    · obtain ⟨y, hy, hu⟩ := hsf.2 i hin
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦
        (ZFSet.mem_insert_iff.mp hy').elim
          (fun h ↦ by have he := (ZFSet.pair_inj.mp h).1; rw [hdom] at he; subst he
                      exact (ZFSet.mem_irrefl _ hin).elim)
          (hu y')⟩

/-- `snocSeq s k ≠ ∅`. -/
theorem snocSeq_ne_empty (s k : ZFSet.{u}) : snocSeq s k ≠ ∅ := fun h ↦ by
  have hm : ZFSet.pair (dom s) k ∈ snocSeq s k := ZFSet.mem_insert _ _
  rw [h] at hm; exact ZFSet.notMem_empty _ hm

/-- `snocSeq` is injective on `finSeqs ZFSet.omega × ω`. -/
theorem snocSeq_inj {s₁ s₂ k₁ k₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : snocSeq s₁ k₁ = snocSeq s₂ k₂) : s₁ = s₂ ∧ k₁ = k₂ := by
  obtain ⟨_, hn₁, hf₁⟩ := mem_finSeqs.mp hs₁; obtain ⟨_, hn₂, hf₂⟩ := mem_finSeqs.mp hs₂
  have hd₁ := dom_eq_of_isFunc hf₁; have hd₂ := dom_eq_of_isFunc hf₂
  obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁; obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
  have hdom : zfNat.{u} (m₁ + 1) = zfNat (m₂ + 1) := by
    have := congrArg dom heq; rwa [dom_snocSeq, dom_snocSeq, hd₁, hd₂] at this
  have hdd : dom s₁ = dom s₂ :=
    hd₁.trans ((congrArg zfNat (Nat.succ.inj (zfNat_injective hdom))).trans hd₂.symm)
  have hk_eq : k₁ = k₂ :=
    (ZFSet.mem_insert_iff.mp (heq ▸ ZFSet.mem_insert _ _ :
      ZFSet.pair (dom s₁) k₁ ∈ snocSeq s₂ k₂)).elim
      (fun h ↦ (ZFSet.pair_inj.mp h).2)
      (fun h ↦ (ZFSet.mem_irrefl _ (hdd ▸ mem_dom.mpr ⟨k₁, h⟩)).elim)
  refine ⟨ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩, hk_eq⟩
  · have hm : z ∈ snocSeq s₂ k₂ := heq ▸ ZFSet.mem_insert_of_mem _ hz
    exact (ZFSet.mem_insert_iff.mp hm).elim
      (fun h ↦ (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k₁, by rwa [hdd, hk_eq, ← h]⟩)).elim) id
  · have hm : z ∈ snocSeq s₁ k₁ := heq.symm ▸ ZFSet.mem_insert_of_mem _ hz
    exact (ZFSet.mem_insert_iff.mp hm).elim
      (fun h ↦ (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k₂, by rwa [← hdd, ← hk_eq, ← h]⟩)).elim) id

/-- Prepend `k` to a finite sequence `s : n → ω`. -/
def consSeq (k s : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat 0) k)
    (ZFSet.pairSep (fun i y ↦ ∃ j ∈ dom s, i = insert j j ∧ y = apply s j)
      ZFSet.omega.{u} ZFSet.omega.{u})

/-- `consSeq k s ≠ ∅`. -/
theorem consSeq_ne_empty (k s : ZFSet.{u}) : consSeq k s ≠ ∅ := fun h ↦ by
  have hm : ZFSet.pair (zfNat 0) k ∈ consSeq k s := ZFSet.mem_insert _ _
  rw [h] at hm; exact ZFSet.notMem_empty _ hm

/-- `consSeq k s` is a function on `insert n n` into `ω` when `s : n → ω`. -/
theorem consSeq_isFunc {k s : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ n ∈ ZFSet.omega.{u}, dom s = n ∧
      ZFSet.IsFunc (insert n n) ZFSet.omega.{u} (consSeq k s) := by
  obtain ⟨_, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds := dom_eq_of_isFunc hsf
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨zfNat m, zfNat_mem_omega m, hds, ?_, ?_⟩
  · intro _ hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hps
    · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.zero_lt_succ m), hk⟩
    · obtain ⟨_, _, _, hy, rfl, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
      obtain ⟨_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
      exact ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp (hds ▸ hj))), hy⟩
  · intro _ hi
    obtain ⟨a, rfl⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hi)
    cases a with
    | zero =>
      refine ⟨k, ZFSet.mem_insert _ _, fun _ hy ↦ (ZFSet.mem_insert_iff.mp hy).elim
        (fun h ↦ (ZFSet.pair_inj.mp h).2) fun hps ↦ by
          obtain ⟨_, -, _, -, hp, j, -, hw, -⟩ := ZFSet.mem_pairSep.mp hps
          have hmem : j ∈ zfNat.{u} 0 := ((ZFSet.pair_inj.mp hp).1.trans hw) ▸ ZFSet.mem_insert j j
          simp [zfNat] at hmem⟩
    | succ a =>
      have halt : a < m := Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hi)
      refine ⟨apply s (zfNat a), ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr
          ⟨zfNat (a + 1), zfNat_mem_omega (a + 1), apply s (zfNat a),
            apply_mem_codomain hsf (zfNat_mem_iff.mpr halt), rfl,
            zfNat a, hds ▸ zfNat_mem_iff.mpr halt, rfl, rfl⟩), fun _ hy ↦
        (ZFSet.mem_insert_iff.mp hy).elim
          (fun h ↦ by have := zfNat_injective (ZFSet.pair_inj.mp h).1; omega) fun hps ↦ by
            obtain ⟨_, -, _, -, hpair, j, hj, hw, hyeq⟩ := ZFSet.mem_pairSep.mp hps
            obtain ⟨hwi, hy'⟩ := ZFSet.pair_inj.mp hpair
            obtain ⟨_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
            rw [hy', hyeq, Nat.succ.inj (zfNat_injective (hw.symm.trans hwi.symm))]⟩

/-- `consSeq k s` stays in `finSeqs ZFSet.omega`. -/
theorem consSeq_mem_finSeqs {k s : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    consSeq k s ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨_, hn, -, hf⟩ := consSeq_isFunc hs hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), hf⟩

/-- `consSeq` is injective on `ω × finSeqs ZFSet.omega`. -/
theorem consSeq_inj {k₁ k₂ s₁ s₂ : ZFSet.{u}}
    (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : consSeq k₁ s₁ = consSeq k₂ s₂) : k₁ = k₂ ∧ s₁ = s₂ := by
  obtain ⟨_, hn₁, hd₁, hf₁⟩ := consSeq_isFunc hs₁ hk₁
  obtain ⟨_, hn₂, hd₂, hf₂⟩ := consSeq_isFunc hs₂ hk₂
  obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁; obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
  have hdom_eq : zfNat (m₁ + 1) = zfNat (m₂ + 1) := by
    have := congrArg dom heq; rw [dom_eq_of_isFunc hf₁, dom_eq_of_isFunc hf₂] at this; exact this
  have hmn : m₁ = m₂ := Nat.succ.inj (zfNat_injective hdom_eq)
  subst hmn
  have hfn₁ := isFunction_of_isFunc hf₁
  have hk_eq : k₁ = k₂ := (apply_eq_of_mem hfn₁ (ZFSet.mem_insert _ _)).symm.trans
    (apply_eq_of_mem hfn₁ (heq ▸ ZFSet.mem_insert _ _))
  obtain ⟨_, -, hs₁f⟩ := mem_finSeqs.mp hs₁; obtain ⟨_, -, hs₂f⟩ := mem_finSeqs.mp hs₂
  have hs₁f' : ZFSet.IsFunc (zfNat m₁) ZFSet.omega.{u} s₁ := by
    rwa [← dom_eq_of_isFunc hs₁f, hd₁] at hs₁f
  have hs₂f' : ZFSet.IsFunc (zfNat m₁) ZFSet.omega.{u} s₂ := by
    rwa [← dom_eq_of_isFunc hs₂f, hd₂] at hs₂f
  have hstep {sa sb ka kb : ZFSet.{u}} (hsa : ZFSet.IsFunc (zfNat m₁) ZFSet.omega.{u} sa)
      (hsb : ZFSet.IsFunc (zfNat m₁) ZFSet.omega.{u} sb) (hsa_d : dom sa = zfNat m₁)
      (hsb_d : dom sb = zfNat m₁) (he : consSeq ka sa = consSeq kb sb) {z : ZFSet.{u}}
      (hz : z ∈ sa) : z ∈ sb := by
    obtain ⟨_, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsa.1 hz)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn₁ hi)
    have hp : ZFSet.pair (zfNat (a + 1)) y ∈ consSeq kb sb := he ▸ ZFSet.mem_insert_of_mem _
      (ZFSet.mem_pairSep.mpr ⟨zfNat (a + 1), zfNat_mem_omega (a + 1), y, hy, rfl,
        zfNat a, hsa_d ▸ hi, rfl, (apply_eq_of_mem (isFunction_of_isFunc hsa) hz).symm⟩)
    rcases ZFSet.mem_insert_iff.mp hp with h | hps
    · have := zfNat_injective (ZFSet.pair_inj.mp h).1; omega
    · obtain ⟨_, -, _, -, hpair, j, hj, hw, hyeq⟩ := ZFSet.mem_pairSep.mp hps
      obtain ⟨hwi, hy'⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn₁ (hsb_d ▸ hj))
      rw [hy', hyeq, Nat.succ.inj (zfNat_injective (hw.symm.trans hwi.symm))]
      exact pair_apply_mem (isFunction_of_isFunc hsb) (hsb_d ▸ hi)
  exact ⟨hk_eq, ZFSet.ext fun _ ↦ ⟨hstep hs₁f' hs₂f' hd₁ hd₂ heq,
    hstep hs₂f' hs₁f' hd₂ hd₁ heq.symm⟩⟩

/-- `consSeq k` commutes with `snocSeq`. -/
theorem consSeq_snocSeq {k s c : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) (hc : c ∈ ZFSet.omega.{u}) :
    consSeq k (snocSeq s c) = snocSeq (consSeq k s) c := by
  obtain ⟨_, hn, hds, hcf⟩ := consSeq_isFunc hs hk
  obtain ⟨_, -, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hsf' : ZFSet.IsFunc (zfNat m) ZFSet.omega.{u} s := by
    rwa [← dom_eq_of_isFunc hsf, hds] at hsf
  have hsn_fn : IsFunction (snocSeq s c) := by
    obtain ⟨_, _, hf⟩ := mem_finSeqs.mp (snocSeq_mem_finSeqs hs hc); exact isFunction_of_isFunc hf
  have happ_c : apply (insert (ZFSet.pair (zfNat m) c) s) (zfNat m) = c :=
    apply_eq_of_mem (by rwa [snocSeq, hds] at hsn_fn) (ZFSet.mem_insert _ _)
  have happ_j {j : ZFSet.{u}} (hj : j ∈ zfNat m) :
      apply (insert (ZFSet.pair (zfNat m) c) s) j = apply s j :=
    apply_eq_of_mem (by rwa [snocSeq, hds] at hsn_fn)
      (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc hsf') (hds.symm ▸ hj)))
  have hdom_sn : dom (insert (ZFSet.pair (zfNat m) c) s) = insert (zfNat m) (zfNat m) := by
    simpa [snocSeq, hds] using dom_snocSeq s c
  have hdom_cs : dom (insert (ZFSet.pair (zfNat 0) k)
      (ZFSet.pairSep (fun i y ↦ ∃ j ∈ zfNat m, i = insert j j ∧ y = apply s j)
        ZFSet.omega ZFSet.omega)) = insert (zfNat m) (zfNat m) := by
    simpa [consSeq, hds] using dom_eq_of_isFunc hcf
  ext z; simp only [consSeq, snocSeq, ZFSet.mem_insert_iff, hds, hdom_sn]
  constructor
  · rintro (rfl | hps)
    · exact .inr (.inl rfl)
    · obtain ⟨_, hi, _, hy, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hps
      rcases hj with rfl | hjs
      · left; rw [happ_c, hdom_cs]
      · right; right; exact ZFSet.mem_pairSep.mpr ⟨insert j j, hi, apply s j,
          happ_j hjs ▸ hy, by rw [happ_j hjs], j, hjs, rfl, rfl⟩
  · rintro (rfl | rfl | hps)
    · exact .inr (ZFSet.mem_pairSep.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), c, hc,
        by rw [hdom_cs]; rfl, zfNat m, .inl rfl, rfl, happ_c.symm⟩)
    · exact .inl rfl
    · obtain ⟨_, hi, _, hy, rfl, j, hjs, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hps
      exact .inr (ZFSet.mem_pairSep.mpr ⟨insert j j, hi, apply s j, hy, rfl,
        j, .inr hjs, rfl, (happ_j hjs).symm⟩)

/-- `consSeq k ∅ = snocSeq ∅ k`. -/
theorem consSeq_empty_eq_snocSeq (k : ZFSet.{u}) : consSeq k ∅ = snocSeq ∅ k := by
  have hd0 : dom (∅ : ZFSet.{u}) = ∅ :=
    ZFSet.ext fun _ ↦ by rw [mem_dom]; simp [ZFSet.notMem_empty]
  ext z; rw [consSeq, snocSeq, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, hd0]
  exact or_congr_right ⟨fun h ↦ by
    obtain ⟨_, -, _, -, -, _, hj, -⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.notMem_empty _ hj).elim,
    fun h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- `consSeq k s ∈ V` when `k, s ∈ V`. -/
theorem consSeq_mem {k s : ZFSet.{u}} (hk : k ∈ V) (hs : s ∈ V) : consSeq k s ∈ V := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∃ j ∈ dom (ρ 2), ρ 0 = insert j j ∧ ρ 1 = apply (ρ 2) j := by uform_auto
  exact insert_mem (pair_mem (empty_mem V) hk)
    (pairSep_mem (((uniform_toDefinablePred hu V).reindex
      (fun | 0 => 1 | 1 => 2 | _ => 0) |>.spec hs).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) omega_mem omega_mem)

/-- `consSeq` is definable in `V`. -/
theorem def_consSeq : Definable3 V fun y k s ↦ y = consSeq k s := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ z ∈ ρ 0, z = ZFSet.pair (zfNat 0) (ρ 1) ∨
        ∃ i ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair i w ∧
          ∃ j ∈ dom (ρ 2), i = insert j j ∧ w = apply (ρ 2) j := by uform_auto
  have hu2 : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ZFSet.pair (zfNat 0) (ρ 1) ∈ ρ 0 ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ w ∈ ZFSet.omega.{u},
        (∃ j ∈ dom (ρ 2), i = insert j j ∧ w = apply (ρ 2) j) → ZFSet.pair i w ∈ ρ 0 := by
    uform_auto
  refine ((uniform_toDefinablePred hu V).and (uniform_toDefinablePred hu2 V)).of_iff fun ρ _ ↦ by
    constructor
    · rintro ⟨h1, h0, h2⟩; ext z; rw [consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
      exact ⟨h1 z, fun hz ↦ hz.elim (fun he ↦ he ▸ h0)
        fun ⟨i, hi, w, hw, he, hj⟩ ↦ he ▸ h2 i hi w hw hj⟩
    · intro he; rw [he]; refine ⟨fun z hz ↦ ?_, ZFSet.mem_insert _ _, fun i hi w hw hj ↦ ?_⟩
      · rwa [consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep] at hz
      · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr ⟨i, hi, w, hw, rfl, hj⟩)

/-! ### 2. Countable Borel code alphabet -/

/-- Countable label set for arity-`l` Borel codes. -/
def codeLabel (l : ZFSet.{u}) : ZFSet.{u} :=
  {zfNat 0, zfNat 1} ∪
    ZFSet.sep (fun z ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))

/-- `codeLabel l ∈ V` when `l ∈ V`. -/
theorem codeLabel_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeLabel l ∈ V := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ∃ i ∈ ρ 1, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, ρ 0 = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    uform_auto
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hl (prod_mem omega_mem omega_mem))
  exact union_mem (upair_mem (empty_mem V) (trans omega_mem (zfNat_mem_omega 1)))
    (sep_mem_of_definable ((((uniform_toDefinablePred hu V).reindex
      fun | 0 => 1 | _ => 0).spec hl).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) hP)

/-- `codeLabel l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeLabel_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeLabel l) := by
  have hlv : l ∈ V := trans omega_mem hl
  have h0 : zfNat.{u} 0 ∈ V := empty_mem V
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hlv (prod_mem omega_mem omega_mem))
  have hw := hasInjectionIn_of_subset (M := V) omega_mem fun _ hx ↦ hx
  exact isCountableIn_of_subset (codeLabel_mem hlv) (union_mem (upair_mem h0 h1) hP)
    (fun _ hx ↦ ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hx).imp id fun h ↦ ZFSet.sep_subset h))
    (isCountableIn_union (upair_mem h0 h1) hP (isCountableIn_upair h0 h1)
      (isCountableIn_prod omega_mem (prod_mem hlv (prod_mem omega_mem omega_mem)) hw
        (isCountableIn_prod hlv (prod_mem omega_mem omega_mem)
          (hasInjectionIn_of_subset hlv (isOrdinal_omega.isTransitive l hl))
          (isCountableIn_prod omega_mem omega_mem hw hw))))

/-- Countable ambient set `finSeqs ω × codeLabel l` for Borel codes. -/
def codeBase (l : ZFSet.{u}) : ZFSet.{u} := ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel l)

/-- `codeBase l ∈ V` when `l ∈ V`. -/
theorem codeBase_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeBase l ∈ V :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem hl)

/-- `codeBase l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeBase_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeBase l) :=
  isCountableIn_prod (finSeqs_mem_of_mem omega_mem) (codeLabel_mem (trans omega_mem hl))
    isCountableIn_finSeqs_omega (codeLabel_countable hl)

/-- Canonical check names of elements of `codeBase l`. -/
def codeBaseCk (l : ZFSet.{u}) : ZFSet.{u} := checks ∅ (codeBase l)

/-- `codeBaseCk l ∈ V` when `l ∈ V`. -/
theorem codeBaseCk_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeBaseCk l ∈ V :=
  checks_mem (empty_mem V) (codeBase_mem hl)

/-- `codeBaseCk l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeBaseCk_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeBaseCk l) := by
  have hB := codeBase_mem (V := V) (trans omega_mem hl)
  obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable
    (codeBaseCk_mem (trans omega_mem hl)) hB
    (((definable2_check (M := V) (empty_mem V)).reindex fun | 0 => 1 | _ => 0).of_iff
      fun _ _ ↦ Iff.rfl)
    fun _ hc ↦ mem_checks.mp hc
  exact hasInjectionIn_trans (codeBaseCk_mem (trans omega_mem hl)) hB omega_mem
    ⟨f, hfm, isInjection_of_apply_inj hff fun c₁ hc₁ c₂ hc₂ heq ↦
      (hfR c₁ hc₁).trans (heq ▸ (hfR c₂ hc₂).symm)⟩ (codeBase_countable hl)

/-! ### 3. Deterministic codes and first-order evaluation -/

/-- A code `C` is deterministic if every sequence node `s` has at most one label. -/
def IsDetCode (C : ZFSet.{u}) : Prop :=
  ∀ s l₁ l₂, ZFSet.pair s l₁ ∈ C → ZFSet.pair s l₂ ∈ C → l₁ = l₂

/-- Elementary cylinder set `{ t ∈ U | t(i)(j) = k }` on ambient space `U`. -/
def cylSetOn (U i j k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ apply (apply t i) j = k) U

/-- `cylSetOn U i j k ∈ V` when `U, i, j, k ∈ V`. -/
theorem cylSetOn_mem {U i j k : ZFSet.{u}} (hU : U ∈ V) (hi : i ∈ V) (hj : j ∈ V) (hk : k ∈ V) :
    cylSetOn U i j k ∈ V := by
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ apply (apply (ρ 0) (ρ 1)) (ρ 2) = ρ 3 := by uform_auto
  exact sep_mem_of_definable
    ((((uniform_toDefinablePred hu V).reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0).spec
      hk).spec hj |>.spec hi |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) hU

/-- First-order well-founded valuation `E` of a Borel code `C` over `U` and arity `l`. -/
structure IsCodeEval (U l C E α r : ZFSet.{u}) : Prop where
  /-- Rank bound `α` is an ordinal. -/
  ord : α.IsOrdinal
  /-- `E` is a function graph. -/
  eFun : IsFunction E
  /-- `r` is a function graph. -/
  rFun : IsFunction r
  /-- `dom r = dom E`. -/
  dom_eq : dom r = dom E
  /-- Every node rank lies in `α`. -/
  rank_mem : ∀ s ∈ dom E, apply r s ∈ α
  /-- Local semantic clause at every evaluated node `s ∈ dom E`. -/
  node : ∀ s ∈ dom E,
    (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
      apply E s = cylSetOn U i j k) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ dom E ∧
      apply r (snocSeq s (zfNat 0)) ∈ apply r s ∧
      apply E s = U \ apply E (snocSeq s (zfNat 0))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ k ∈ ZFSet.omega.{u}, snocSeq s k ∈ dom E ∧ apply r (snocSeq s k) ∈ apply r s) ∧
      apply E s = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k)) U)

/-- Evaluation predicate: `C ⊆ codeBase l` is deterministic and evaluates to `A` at `∅`. -/
def HasEval (V : Set ZFSet.{u}) (U l C A : ZFSet.{u}) : Prop :=
  C ⊆ codeBase l ∧ IsDetCode C ∧
  ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V, IsCodeEval U l C E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = A

/-- Uniqueness of node values across two valid valuations of a deterministic code. -/
theorem IsCodeEval.eq_on {U l C E₁ α₁ r₁ E₂ α₂ r₂ s : ZFSet.{u}}
    (hdet : IsDetCode C) (h1 : IsCodeEval U l C E₁ α₁ r₁) (h2 : IsCodeEval U l C E₂ α₂ r₂)
    (hs1 : s ∈ dom E₁) (hs2 : s ∈ dom E₂) : apply E₁ s = apply E₂ s := by
  suffices h : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ → apply E₁ s = apply E₂ s from
    h (apply r₁ s) s hs1 rfl hs2
  intro β; induction β using ZFSet.inductionOn with
  | h β ih =>
    intro s hs1 hrb hs2
    have hne02 {i j k : ZFSet.{u}} :
        zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun he ↦ by
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
          (ZFSet.pair i (ZFSet.pair j k)) := ZFSet.mem_pair.mpr (.inl rfl)
      rw [← he] at hm; exact ZFSet.notMem_empty _ hm
    have hne12 {i j k : ZFSet.{u}} :
        zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun he ↦ by
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
          (ZFSet.pair i (ZFSet.pair j k)) := ZFSet.mem_pair.mpr (.inl rfl)
      rw [← he] at hm
      have : zfNat.{u} 2 ∈ zfNat 0 := (by simpa [zfNat] using hm : ({zfNat.{u} 2} : ZFSet.{u}) =
        zfNat 0) ▸ ZFSet.mem_singleton.mpr rfl
      simp [zfNat] at this
    rcases h1.node s hs1 with ⟨i, -, j, -, k, -, hc1, he1⟩ | ⟨hc1, hd1, hr1, he1⟩ | ⟨hc1, hd1, he1⟩
    · rcases h2.node s hs2 with ⟨i', -, j', -, k', -, hc2, he2⟩ | ⟨hc2, -, -, -⟩ | ⟨hc2, -, -⟩
      · obtain ⟨-, hp⟩ := ZFSet.pair_inj.mp (hdet _ _ _ hc1 hc2)
        obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rw [he1, he2]
      · exact (hne02 (hdet _ _ _ hc2 hc1)).elim
      · exact (hne12 (hdet _ _ _ hc2 hc1)).elim
    · rcases h2.node s hs2 with ⟨_, -, _, -, _, -, hc2, -⟩ | ⟨_, hd2, -, he2⟩ | ⟨hc2, -, -⟩
      · exact (hne02 (hdet _ _ _ hc1 hc2)).elim
      · rw [he1, he2, ih _ (hrb ▸ hr1) _ hd1 rfl hd2]
      · exact (zfNat_ne_of_ne (by decide : 0 ≠ 1) (hdet _ _ _ hc1 hc2)).elim
    · rcases h2.node s hs2 with ⟨_, -, _, -, _, -, hc2, -⟩ | ⟨hc2, -, -, -⟩ | ⟨_, hd2, he2⟩
      · exact (hne12 (hdet _ _ _ hc1 hc2)).elim
      · exact (zfNat_ne_of_ne (by decide : 1 ≠ 0) (hdet _ _ _ hc1 hc2)).elim
      · rw [he1, he2]; exact ZFSet.ext fun _ ↦ by
          simp only [ZFSet.mem_sep]
          exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
            rw [ih _ (hrb ▸ (hd1 k hk).2) _ (hd1 k hk).1 rfl (hd2 k hk).1]

omit [TransitiveModel V] [TransitiveModel W] in
/-- At most one set satisfies `HasEval V U l C A`. -/
theorem HasEval.unique {U l C A₁ A₂ : ZFSet.{u}}
    (h1 : HasEval V U l C A₁) (h2 : HasEval W U l C A₂) : A₁ = A₂ := by
  obtain ⟨-, hdet, _, -, _, -, _, -, he1, h01, ha1⟩ := h1
  obtain ⟨-, -, _, -, _, -, _, -, he2, h02, ha2⟩ := h2
  rw [← ha1, ← ha2]; exact he1.eq_on hdet he2 h01 h02

/-- Canonical set denoted by a deterministic Borel code `C` on ambient space `U`. -/
def evalCodeOn (U l C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ E α r, IsCodeEval U l C E α r ∧ ∅ ∈ dom E ∧ t ∈ apply E ∅) U

omit [TransitiveModel V] in
/-- `evalCodeOn` agrees with any witnessing `HasEval`. -/
theorem evalCodeOn_of_hasEval {U l C A : ZFSet.{u}} (h : HasEval V U l C A) :
    evalCodeOn U l C = A := by
  obtain ⟨-, hdet, E, -, α, -, r, -, he, h0, ha⟩ := h
  have hAU : A ⊆ U := by
    rw [← ha]; rcases he.node ∅ h0 with ⟨_, -, _, -, _, -, -, e⟩ | ⟨-, -, -, e⟩ | ⟨-, -, e⟩
    · rw [e]; exact ZFSet.sep_subset
    · rw [e]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
    · rw [e]; exact ZFSet.sep_subset
  ext t; rw [evalCodeOn, ZFSet.mem_sep]
  exact ⟨fun ⟨_, _, _, _, he', h0', ht'⟩ ↦ by rwa [he'.eq_on hdet he h0' h0, ha] at ht',
    fun ht ↦ ⟨hAU ht, E, α, r, he, h0, ha.symm ▸ ht⟩⟩

omit [TransitiveModel V] [TransitiveModel W] in
/-- Upward absoluteness of `HasEval` across transitive models `V ⊆ W`. -/
theorem hasEval_lift {U l C A : ZFSet.{u}} (hVW : V ⊆ W) (h : HasEval V U l C A) :
    HasEval W U l C A :=
  let ⟨hs, hd, E, hE, α, hα, r, hr, he, h0, ha⟩ := h
  ⟨hs, hd, E, hVW hE, α, hVW hα, r, hVW hr, he, h0, ha⟩

end TopologyByExample.Forcing.Boolean.Reading
