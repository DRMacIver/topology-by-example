/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.WideBookkeeping
public import TopologyByExample.Forcing.Tools.HThetaFormula
public import TopologyByExample.Forcing.RandomGuess.PowerName
public import TopologyByExample.Forcing.Proper.Laver
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Deterministic Borel code algebra and `ℵ₁`-sized nice-name pools

Provides a self-contained, zero-`Capture*`-dependency API for countable
deterministic Borel codes over any ground sequence space `U = funsIn V l X`
(with finite arity `l ∈ ω` and alphabet `X ∈ V`):

1. **Sequence combinators**: `snocSeq`, `dom_snocSeq`, `snocSeq_mem`,
   `snocSeq_mem_finSeqs`, `snocSeq_inj`, `snocSeq_ne_empty`, `consSeq`,
   `consSeq_mem_finSeqs`, `consSeq_ne_empty`.
2. **Code alphabet**: `codeLabel`, `codeBase`, `codeBaseCk`, with membership
   and countability in every transitive model for finite `l ∈ ω`.
3. **Evaluation**: `IsDetCode`, `cylSetOn`, `IsCodeEval`, `HasEval`,
   `evalCodeOn`, uniqueness (`IsCodeEval.unique`, `HasEval.unique`), and
   `evalCodeOn_of_hasEval`.
4. **Boolean & substitution ops**: `cylCode`, `negCode`, `unionCode`,
   `interCode`, `pairUnionCode`, `pairInterCode`, `emptyCode`, `topCode`,
   with `hasEval_*` correctness theorems and upward absoluteness
   `hasEval_lift` across transitive models `V ⊆ W`.
5. **Nice-name pool**: `niceCodeNames`, `mem_niceCodeNames`,
   `niceCodeNames_mem`, `niceCodeName_isName`, `niceCodeName_countable`,
   `niceCodeNames_size` (under `CHIn`, `HasCCC`, `|P| ≤ ℵ₁`), and
   `niceCodeNames_represents`.
6. **Borel hierarchy cardinality**: `cylindersOn`, `generatedOn`, `borelOn`,
   and `borel_size_aleph1` (under `CHIn V`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-! ### 1. Finite-sequence combinators (`snocSeq`, `consSeq`) -/

/-- Append an element `k` to a finite sequence `s : n → ω`. -/
def snocSeq (s k : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (dom s) k) s

/-- Domain of `snocSeq s k` is `insert (dom s) (dom s)`. -/
theorem dom_snocSeq (s k : ZFSet.{u}) :
    dom (snocSeq s k) = insert (dom s) (dom s) := by
  ext x
  rw [mem_dom, ZFSet.mem_insert_iff]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with heq | hs
    · exact .inl (ZFSet.pair_inj.mp heq).1
    · exact .inr (mem_dom.mpr ⟨y, hs⟩)
  · rintro (rfl | hx)
    · exact ⟨k, ZFSet.mem_insert _ _⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact ⟨y, ZFSet.mem_insert_of_mem _ hy⟩

/-- `snocSeq` belongs to any transitive model containing `s` and `k`. -/
theorem snocSeq_mem {s k : ZFSet.{u}} (hs : s ∈ V) (hk : k ∈ V) : snocSeq s k ∈ V :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

/-- `snocSeq s k` stays inside `finSeqs ZFSet.omega`. -/
theorem snocSeq_mem_finSeqs {s k : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    snocSeq s k ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hdom : dom s = n := dom_eq_of_isFunc hsf
  refine mem_finSeqs.mpr ⟨insert n n, by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_omega (m + 1), ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
    · rw [hdom]; exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert n n, hk⟩
    · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
  · intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hin
    · refine ⟨k, ?_, fun y hy ↦ ?_⟩
      · change ZFSet.pair i k ∈ insert (ZFSet.pair (dom s) k) s
        rw [hdom]; exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hy with heq | hys
        · exact (ZFSet.pair_inj.mp heq).2
        · have hne : i ∈ dom s := mem_dom.mpr ⟨y, hys⟩
          rw [hdom] at hne
          exact (ZFSet.mem_irrefl i hne).elim
    · obtain ⟨y, hy, hu⟩ := hsf.2 i hin
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy' with heq | hys
      · have heqi : i = n := by rw [← hdom]; exact (ZFSet.pair_inj.mp heq).1
        subst heqi; exact (ZFSet.mem_irrefl i hin).elim
      · exact hu y' hys

/-- `snocSeq s k ≠ ∅`. -/
theorem snocSeq_ne_empty (s k : ZFSet.{u}) : snocSeq s k ≠ ∅ := fun h ↦ by
  have hm : ZFSet.pair (dom s) k ∈ snocSeq s k := ZFSet.mem_insert _ _
  rw [h] at hm
  exact ZFSet.notMem_empty _ hm

/-- `snocSeq` is injective on `finSeqs ZFSet.omega × ω`. -/
theorem snocSeq_inj {s₁ s₂ k₁ k₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : snocSeq s₁ k₁ = snocSeq s₂ k₂) : s₁ = s₂ ∧ k₁ = k₂ := by
  obtain ⟨n₁, hn₁, hf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hf₂⟩ := mem_finSeqs.mp hs₂
  have hd₁ : dom s₁ = n₁ := dom_eq_of_isFunc hf₁
  have hd₂ : dom s₂ = n₂ := dom_eq_of_isFunc hf₂
  have hdom : insert n₁ n₁ = insert n₂ n₂ := by
    have := congrArg dom heq
    rwa [dom_snocSeq, dom_snocSeq, hd₁, hd₂] at this
  have hn_eq : n₁ = n₂ := by
    obtain ⟨m₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨m₂, rfl⟩ := mem_omega_iff.mp hn₂
    have hm : m₁ + 1 = m₂ + 1 := zfNat_injective hdom
    exact congrArg zfNat (by omega)
  have hdd : dom s₁ = dom s₂ := hd₁.trans (hn_eq.trans hd₂.symm)
  have hk_eq : k₁ = k₂ := by
    have hm : ZFSet.pair (dom s₁) k₁ ∈ snocSeq s₂ k₂ := heq ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp hm with hp | hs
    · exact (ZFSet.pair_inj.mp hp).2
    · have : dom s₁ ∈ dom s₂ := mem_dom.mpr ⟨k₁, hs⟩
      rw [hdd] at this
      exact (ZFSet.mem_irrefl _ this).elim
  refine ⟨ZFSet.ext fun z ↦ ?_, hk_eq⟩
  have hmem₁ : z ∈ snocSeq s₁ k₁ ↔ z = ZFSet.pair (dom s₁) k₁ ∨ z ∈ s₁ :=
    ZFSet.mem_insert_iff
  have hmem₂ : z ∈ snocSeq s₂ k₂ ↔ z = ZFSet.pair (dom s₂) k₂ ∨ z ∈ s₂ :=
    ZFSet.mem_insert_iff
  have hnot₁ : ZFSet.pair (dom s₁) k₁ ∉ s₁ := fun h ↦ ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k₁, h⟩)
  have hnot₂ : ZFSet.pair (dom s₂) k₂ ∉ s₂ := fun h ↦ ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k₂, h⟩)
  constructor
  · intro hz
    rcases hmem₂.mp (heq ▸ hmem₁.mpr (.inr hz)) with he | h2
    · exfalso
      have : ZFSet.pair (dom s₁) k₁ ∈ s₁ := by rw [hdd, hk_eq, ← he]; exact hz
      exact hnot₁ this
    · exact h2
  · intro hz
    rcases hmem₁.mp (heq.symm ▸ hmem₂.mpr (.inr hz)) with he | h1
    · exfalso
      have : ZFSet.pair (dom s₂) k₂ ∈ s₂ := by rw [← hdd, ← hk_eq, ← he]; exact hz
      exact hnot₂ this
    · exact h1

/-- Prepend an element `k` to a finite sequence `s : n → ω`. -/
def consSeq (k s : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (zfNat 0) k)
    (ZFSet.pairSep (fun i y ↦ ∃ j ∈ dom s, i = insert j j ∧ y = apply s j)
      ZFSet.omega.{u} ZFSet.omega.{u})

/-- `consSeq k s ≠ ∅`. -/
theorem consSeq_ne_empty (k s : ZFSet.{u}) : consSeq k s ≠ ∅ := fun h ↦ by
  have hm : ZFSet.pair (zfNat 0) k ∈ consSeq k s := ZFSet.mem_insert _ _
  rw [h] at hm
  exact ZFSet.notMem_empty _ hm

/-- `consSeq k s` is a function in `finSeqs ZFSet.omega`. -/
theorem consSeq_mem_finSeqs {k s : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    consSeq k s ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hps
    · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.zero_lt_succ m), hk⟩
    · obtain ⟨i, _, y, hy, rfl, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
      have hlt : a < m := zfNat_mem_iff.mp (hds ▸ hj)
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.succ_lt_succ hlt), hy⟩
  · intro i hi
    obtain ⟨a, rfl⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hi)
    have hlt : a < m + 1 := zfNat_mem_iff.mp hi
    cases a with
    | zero =>
      refine ⟨k, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · exact (ZFSet.pair_inj.mp heq).2
      · obtain ⟨_, -, _, -, hpair, j, -, hweq, -⟩ := ZFSet.mem_pairSep.mp hps
        have h0 : zfNat.{u} 0 = insert j j := (ZFSet.pair_inj.mp hpair).1.trans hweq
        have hjmem : j ∈ zfNat.{u} 0 := h0 ▸ ZFSet.mem_insert j j
        simp [zfNat] at hjmem
    | succ a =>
      have halt : a < m := Nat.lt_of_succ_lt_succ hlt
      have had : zfNat a ∈ dom s := hds ▸ zfNat_mem_iff.mpr halt
      have hpair_mem : ZFSet.pair (zfNat (a + 1)) (apply s (zfNat a)) ∈ consSeq k s :=
        ZFSet.mem_insert_of_mem _ (pair_mem_pairSep_iff.mpr
          ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hsf (zfNat_mem_iff.mpr halt),
            zfNat a, had, rfl, rfl⟩)
      refine ⟨apply s (zfNat a), hpair_mem, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · have := zfNat_injective (ZFSet.pair_inj.mp heq).1; omega
      · obtain ⟨_, -, _, -, hpair, j, hj, hweq, hyeq⟩ := ZFSet.mem_pairSep.mp hps
        obtain ⟨hw, hy'⟩ := ZFSet.pair_inj.mp hpair
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
        have hb : zfNat.{u} (b + 1) = zfNat (a + 1) := hweq.symm.trans hw.symm
        have hba : b = a := by have := zfNat_injective hb; omega
        rw [hy', hyeq, hba]

/-- `consSeq k` commutes with `snocSeq`. -/
theorem consSeq_snocSeq {k s c : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) (hc : c ∈ ZFSet.omega.{u}) :
    consSeq k (snocSeq s c) = snocSeq (consSeq k s) c := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  have hc_mem : consSeq k s ∈ finSeqs ZFSet.omega.{u} := consSeq_mem_finSeqs hs hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hdom_cs : dom (consSeq k s) = zfNat (m + 1) := by
    have ⟨n', hn', hcf⟩ := mem_finSeqs.mp hc_mem
    have h1 := dom_eq_of_isFunc hcf
    rw [h1]
    ext x
    rw [← h1]
    constructor
    · intro hx
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · rw [(ZFSet.pair_inj.mp heq).1]; exact zfNat_mem_iff.mpr (Nat.zero_lt_succ m)
      · obtain ⟨i, _, _, _, hp, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
        rw [(ZFSet.pair_inj.mp hp).1]
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
        exact zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp (hds ▸ hj)))
    · intro hx
      obtain ⟨a, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hx)
      cases a with
      | zero => exact mem_dom.mpr ⟨k, ZFSet.mem_insert _ _⟩
      | succ a =>
        have halt : a < m := Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hx)
        exact mem_dom.mpr ⟨apply s (zfNat a), ZFSet.mem_insert_of_mem _ (pair_mem_pairSep_iff.mpr
          ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hsf (zfNat_mem_iff.mpr halt),
            zfNat a, hds ▸ zfNat_mem_iff.mpr halt, rfl, rfl⟩)⟩
  ext z
  simp only [consSeq, snocSeq, ZFSet.mem_insert_iff, hds]
  have hfn_snoc : IsFunction (insert (ZFSet.pair (zfNat m) c) s) := by
    obtain ⟨_, _, hf⟩ := mem_finSeqs.mp (snocSeq_mem_finSeqs hs hc)
    simpa [snocSeq, hds] using isFunction_of_isFunc hf
  constructor
  · rintro (rfl | hps)
    · exact .inr (.inl rfl)
    · obtain ⟨i, hi, y, hy, rfl, j, hj, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hps
      have hj' : j ∈ insert (zfNat m) (zfNat m) := by
        have hdom_ins : dom (insert (ZFSet.pair (zfNat m) c) s) = insert (zfNat m) (zfNat m) := by
          rw [← hds]; exact dom_snocSeq s c
        exact hdom_ins ▸ hj
      rcases ZFSet.mem_insert_iff.mp hj' with rfl | hjs
      · left
        have happ : apply (insert (ZFSet.pair (zfNat m) c) s) (zfNat m) = c :=
          apply_eq_of_mem hfn_snoc (ZFSet.mem_insert _ _)
        have hdm : dom (insert (ZFSet.pair (zfNat 0) k)
            (ZFSet.pairSep (fun i y ↦ ∃ j ∈ zfNat m, i = insert j j ∧ y = apply s j)
              ZFSet.omega ZFSet.omega)) = insert (zfNat m) (zfNat m) := by
          simpa only [consSeq, zfNat, hds] using hdom_cs
        change ZFSet.pair (insert (zfNat m) (zfNat m))
            (apply (insert (ZFSet.pair (zfNat m) c) s) (zfNat m)) =
          ZFSet.pair (dom (insert (ZFSet.pair (zfNat 0) k)
            (ZFSet.pairSep (fun i y ↦ ∃ j ∈ zfNat m, i = insert j j ∧ y = apply s j)
              ZFSet.omega ZFSet.omega))) c
        rw [happ, hdm]
      · right; right
        have hjs' : j ∈ dom s := hds.symm ▸ hjs
        have happ : apply (insert (ZFSet.pair (zfNat m) c) s) j = apply s j :=
          apply_eq_of_mem hfn_snoc (ZFSet.mem_insert_of_mem _
            (pair_apply_mem (isFunction_of_isFunc hsf) hjs'))
        exact ZFSet.mem_pairSep.mpr ⟨insert j j, hi, apply s j, happ ▸ hy,
          by rw [happ], j, hjs, rfl, rfl⟩
  · rintro (rfl | rfl | hps)
    · right
      have hm_dom : zfNat m ∈ dom (insert (ZFSet.pair (zfNat m) c) s) :=
        mem_dom.mpr ⟨c, ZFSet.mem_insert _ _⟩
      exact ZFSet.mem_pairSep.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1), c, hc,
        by simpa only [consSeq, hds] using congrArg (fun d ↦ ZFSet.pair d c) hdom_cs,
        zfNat m, hm_dom, rfl,
        (apply_eq_of_mem hfn_snoc (ZFSet.mem_insert _ _)).symm⟩
    · exact .inl rfl
    · right
      obtain ⟨i, hi, y, hy, rfl, j, hjs, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hps
      have hjs' : j ∈ dom s := hds.symm ▸ hjs
      have hjp : ZFSet.pair j (apply s j) ∈ insert (ZFSet.pair (zfNat m) c) s :=
        ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc hsf) hjs')
      exact ZFSet.mem_pairSep.mpr ⟨insert j j, hi, apply s j, hy, rfl,
        j, mem_dom.mpr ⟨apply s j, hjp⟩, rfl, (apply_eq_of_mem hfn_snoc hjp).symm⟩

/-! ### 2. Countable Borel code alphabet -/

/-- Countable label set for arity-`l` Borel codes: `0` (complement),
`1` (countable union), and `(2, (i, (j, k)))` (cylinder `t(i)(j) = k`). -/
def codeLabel (l : ZFSet.{u}) : ZFSet.{u} :=
  {zfNat 0, zfNat 1} ∪
    ZFSet.sep (fun z ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))

/-- `codeLabel l` belongs to every transitive model containing `l`. -/
theorem codeLabel_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeLabel l ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hl (prod_mem omega_mem omega_mem))
  exact union_mem (upair_mem h0 h1) (sep_mem_of_definable (by zfdef_auto) hP)

/-- `codeLabel l` is countable in `V` for every finite arity `l ∈ ω`. -/
theorem codeLabel_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeLabel l) := by
  have hlv : l ∈ V := trans omega_mem hl
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hP := prod_mem (omega_mem (M := V)) (prod_mem hlv (prod_mem omega_mem omega_mem))
  have hPc : IsCountableIn V (ZFSet.prod ZFSet.omega.{u}
      (ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) :=
    isCountableIn_prod omega_mem (prod_mem hlv (prod_mem omega_mem omega_mem))
      (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)
      (isCountableIn_prod hlv (prod_mem omega_mem omega_mem)
        (hasInjectionIn_of_subset hlv (isOrdinal_omega.isTransitive l hl))
        (isCountableIn_prod omega_mem omega_mem
          (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)
          (hasInjectionIn_of_subset omega_mem fun _ hx ↦ hx)))
  have hS := sep_mem_of_definable (M := V)
    (P := fun z ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
    (by zfdef_auto) hP
  exact isCountableIn_union (upair_mem h0 h1) hS (isCountableIn_upair h0 h1)
    (isCountableIn_of_subset hS hP ZFSet.sep_subset hPc)

/-- Countable ambient set `finSeqs ω × codeLabel l` for Borel codes. -/
def codeBase (l : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (finSeqs ZFSet.omega.{u}) (codeLabel l)

/-- `codeBase l` belongs to every transitive model containing `l`. -/
theorem codeBase_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeBase l ∈ V :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem hl)

/-- `codeBase l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeBase_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeBase l) :=
  isCountableIn_prod (finSeqs_mem_of_mem omega_mem) (codeLabel_mem (trans omega_mem hl))
    isCountableIn_finSeqs_omega (codeLabel_countable hl)

/-- Canonical check names of elements of `codeBase l`. -/
def codeBaseCk (l : ZFSet.{u}) : ZFSet.{u} :=
  checks ∅ (codeBase l)

/-- `codeBaseCk l` belongs to `V`. -/
theorem codeBaseCk_mem {l : ZFSet.{u}} (hl : l ∈ V) : codeBaseCk l ∈ V :=
  checks_mem (empty_mem V) (codeBase_mem hl)

/-- `codeBaseCk l` is countable in `V` for finite `l ∈ ω`. -/
theorem codeBaseCk_countable {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (codeBaseCk l) := by
  have hB := codeBase_mem (V := V) (trans omega_mem hl)
  have hck : Definable2 V (fun c x ↦ c = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable
    (codeBaseCk_mem (trans omega_mem hl)) hB hck fun _ hc ↦ mem_checks.mp hc
  have hfinj : IsInjection (codeBaseCk l) (codeBase l) f :=
    isInjection_of_apply_inj hff fun c₁ hc₁ c₂ hc₂ heq ↦
      (hfR c₁ hc₁).trans (heq ▸ (hfR c₂ hc₂).symm)
  exact hasInjectionIn_trans (codeBaseCk_mem (trans omega_mem hl)) hB omega_mem
    ⟨f, hfm, hfinj⟩ (codeBase_countable hl)

/-! ### 3. Deterministic codes and first-order evaluation -/

/-- A code `C` is deterministic if every sequence node `s` has at most one label. -/
def IsDetCode (C : ZFSet.{u}) : Prop :=
  ∀ s l₁ l₂, ZFSet.pair s l₁ ∈ C → ZFSet.pair s l₂ ∈ C → l₁ = l₂

/-- Elementary cylinder set `{ t ∈ U | t(i)(j) = k }` on an ambient space `U`. -/
def cylSetOn (U i j k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ apply (apply t i) j = k) U

/-- `cylSetOn U i j k ∈ V` when `U, i, j, k ∈ V`. -/
theorem cylSetOn_mem {U i j k : ZFSet.{u}} (hU : U ∈ V) (hi : i ∈ V) (hj : j ∈ V) (hk : k ∈ V) :
    cylSetOn U i j k ∈ V :=
  sep_mem_of_definable (by zfdef_auto) hU

/-- First-order well-founded valuation `E` of a Borel code `C` over ambient space `U`
and arity `l`, witnessed by an ordinal rank function `r : dom E → α`. -/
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
    (ZFSet.pair s (zfNat 0) ∈ C ∧
      snocSeq s (zfNat 0) ∈ dom E ∧
      apply r (snocSeq s (zfNat 0)) ∈ apply r s ∧
      apply E s = U \ apply E (snocSeq s (zfNat 0))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ k ∈ ZFSet.omega.{u},
        snocSeq s k ∈ dom E ∧ apply r (snocSeq s k) ∈ apply r s) ∧
      apply E s = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k)) U)

/-- Evaluation predicate: `C ⊆ codeBase l` is deterministic and evaluates to `A` at `∅`. -/
def HasEval (V : Set ZFSet.{u}) (U l C A : ZFSet.{u}) : Prop :=
  C ⊆ codeBase l ∧ IsDetCode C ∧
  ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V, IsCodeEval U l C E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = A

/-- Uniqueness of node values across two valid valuations of a deterministic code. -/
theorem IsCodeEval.eq_on {U l C E₁ α₁ r₁ E₂ α₂ r₂ s : ZFSet.{u}}
    (hdet : IsDetCode C) (h1 : IsCodeEval U l C E₁ α₁ r₁) (h2 : IsCodeEval U l C E₂ α₂ r₂)
    (hs1 : s ∈ dom E₁) (hs2 : s ∈ dom E₂) :
    apply E₁ s = apply E₂ s := by
  suffices h : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ → apply E₁ s = apply E₂ s from
    h (apply r₁ s) s hs1 rfl hs2
  intro β
  induction β using ZFSet.inductionOn with
  | h β ih =>
    intro s hs1 hrb hs2
    have htag_ne02 {i j k : ZFSet.{u}} :
        zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun heq ↦ by
      have h0 : zfNat.{u} 0 = ∅ := rfl
      have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
          (ZFSet.pair i (ZFSet.pair j k)) := ZFSet.mem_pair.mpr (.inl rfl)
      rw [← heq, h0] at hmem; exact ZFSet.notMem_empty _ hmem
    have htag_ne12 {i j k : ZFSet.{u}} :
        zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := fun heq ↦ by
      have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2)
          (ZFSet.pair i (ZFSet.pair j k)) := ZFSet.mem_pair.mpr (.inl rfl)
      rw [← heq] at hmem
      have h10 : ({zfNat.{u} 2} : ZFSet.{u}) = zfNat 0 := by
        simpa [zfNat] using hmem
      have : zfNat.{u} 2 ∈ zfNat 0 := h10 ▸ ZFSet.mem_singleton.mpr rfl
      simp [zfNat] at this
    rcases h1.node s hs1 with ⟨i, -, j, -, k, -, hc1, he1⟩ |
      ⟨hc1, hd1, hr1, he1⟩ | ⟨hc1, hd1, he1⟩
    · rcases h2.node s hs2 with ⟨i', -, j', -, k', -, hc2, he2⟩ |
        ⟨hc2, -, -, -⟩ | ⟨hc2, -, -⟩
      · have heq := ZFSet.pair_inj.mp (hdet _ _ _ hc1 hc2)
        obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp heq.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [he1, he2]
      · exact (htag_ne02 (hdet _ _ _ hc2 hc1)).elim
      · exact (htag_ne12 (hdet _ _ _ hc2 hc1)).elim
    · rcases h2.node s hs2 with ⟨_, -, _, -, _, -, hc2, -⟩ |
        ⟨_, hd2, -, he2⟩ | ⟨hc2, -, -⟩
      · exact (htag_ne02 (hdet _ _ _ hc1 hc2)).elim
      · rw [he1, he2, ih _ (hrb ▸ hr1) _ hd1 rfl hd2]
      · exact (zfNat_ne_of_ne (by decide : 0 ≠ 1) (hdet _ _ _ hc1 hc2)).elim
    · rcases h2.node s hs2 with ⟨_, -, _, -, _, -, hc2, -⟩ |
        ⟨hc2, -, -, -⟩ | ⟨_, hd2, he2⟩
      · exact (htag_ne12 (hdet _ _ _ hc1 hc2)).elim
      · exact (zfNat_ne_of_ne (by decide : 1 ≠ 0) (hdet _ _ _ hc1 hc2)).elim
      · rw [he1, he2]
        refine ZFSet.ext fun t ↦ by
          simp only [ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
          rw [ih _ (hrb ▸ (hd1 k hk).2) _ (hd1 k hk).1 rfl (hd2 k hk).1]

omit [TransitiveModel V] [TransitiveModel W] in
/-- At most one set satisfies `HasEval V U l C A`. -/
theorem HasEval.unique {U l C A₁ A₂ : ZFSet.{u}}
    (h1 : HasEval V U l C A₁) (h2 : HasEval W U l C A₂) : A₁ = A₂ := by
  obtain ⟨-, hdet, E₁, -, α₁, -, r₁, -, he1, h01, ha1⟩ := h1
  obtain ⟨-, -, E₂, -, α₂, -, r₂, -, he2, h02, ha2⟩ := h2
  rw [← ha1, ← ha2]
  exact he1.eq_on hdet he2 h01 h02

/-- Canonical set denoted by a deterministic Borel code `C` on ambient space `U`. -/
def evalCodeOn (U l C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ E α r, IsCodeEval U l C E α r ∧ ∅ ∈ dom E ∧ t ∈ apply E ∅) U

omit [TransitiveModel V] in
/-- `evalCodeOn` agrees with any witnessing `HasEval`. -/
theorem evalCodeOn_of_hasEval {U l C A : ZFSet.{u}} (h : HasEval V U l C A) :
    evalCodeOn U l C = A := by
  obtain ⟨hsub, hdet, E, hEV, α, hαV, r, hrV, he, h0, ha⟩ := h
  have hAU : A ⊆ U := by
    rw [← ha]
    rcases he.node ∅ h0 with ⟨_, -, _, -, _, -, -, heq⟩ |
      ⟨-, -, -, heq⟩ | ⟨-, -, heq⟩
    · rw [heq]; exact ZFSet.sep_subset
    · rw [heq]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
    · rw [heq]; exact ZFSet.sep_subset
  ext t
  rw [evalCodeOn, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, E', α', r', he', h0', ht'⟩
    have heq := he'.eq_on hdet he h0' h0
    rwa [heq, ha] at ht'
  · intro ht
    exact ⟨hAU ht, E, α, r, he, h0, ha.symm ▸ ht⟩

omit [TransitiveModel V] [TransitiveModel W] in
/-- Upward absoluteness of `HasEval` across transitive models `V ⊆ W` with
unchanged ambient space `U`. -/
theorem hasEval_lift {U l C A : ZFSet.{u}} (hVW : V ⊆ W) (h : HasEval V U l C A) :
    HasEval W U l C A := by
  obtain ⟨hsub, hdet, E, hEV, α, hαV, r, hrV, he, h0, ha⟩ := h
  exact ⟨hsub, hdet, E, hVW hEV, α, hVW hαV, r, hVW hrV, he, h0, ha⟩

/-! ### 4. Boolean operations on deterministic Borel codes -/

/-- Singleton code for the elementary cylinder `t(i)(j) = k`. -/
def cylCode (i j k : ℕ) : ZFSet.{u} :=
  {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat k))))}

/-- `cylCode` belongs to every transitive model. -/
theorem cylCode_mem (i j k : ℕ) : cylCode.{u} i j k ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := empty_mem V
  have hn (m : ℕ) : zfNat.{u} m ∈ V := trans omega_mem (zfNat_mem_omega m)
  exact singleton_mem (pair_mem h0 (pair_mem (hn 2) (pair_mem (hn i) (pair_mem (hn j) (hn k)))))

/-- `cylCode i j k` evaluates to `cylSetOn U (zfNat i) (zfNat j) (zfNat k)`. -/
theorem hasEval_cylCode {U : ZFSet.{u}} {n i : ℕ} (hU : U ∈ V) (hi : i < n) (j k : ℕ) :
    HasEval V U (zfNat n) (cylCode i j k) (cylSetOn U (zfNat i) (zfNat j) (zfNat k)) := by
  let lbl : ZFSet.{u} :=
    ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat k)))
  have _ := lbl
  have hsub : cylCode.{u} i j k ⊆ codeBase (zfNat n) := fun z hz ↦ by
    obtain rfl := ZFSet.mem_singleton.mp hz
    refine ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega k⟩⟩⟩,
          zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
          zfNat k, zfNat_mem_omega k, rfl⟩))⟩
  have hdet : IsDetCode (cylCode.{u} i j k) := fun _ _ _ h1 h2 ↦
    (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).2
  let A := cylSetOn U (zfNat i) (zfNat j) (zfNat k)
  have hAm : A ∈ V := cylSetOn_mem hU
    (trans omega_mem (zfNat_mem_omega i))
    (trans omega_mem (zfNat_mem_omega j))
    (trans omega_mem (zfNat_mem_omega k))
  let E := ({ZFSet.pair (∅ : ZFSet.{u}) A} : ZFSet.{u})
  let r := ({ZFSet.pair (∅ : ZFSet.{u}) (zfNat 0)} : ZFSet.{u})
  have hEm : E ∈ V := singleton_mem (pair_mem (empty_mem V) hAm)
  have hrm : r ∈ V := singleton_mem (pair_mem (empty_mem V) (empty_mem V))
  have hEf : IsFunction E :=
    ⟨fun _ h ↦ ⟨∅, A, ZFSet.mem_singleton.mp h⟩,
      fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
        ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).2⟩
  have hrf : IsFunction r :=
    ⟨fun _ h ↦ ⟨∅, zfNat 0, ZFSet.mem_singleton.mp h⟩,
      fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp
        ((ZFSet.mem_singleton.mp h1).trans (ZFSet.mem_singleton.mp h2).symm)).2⟩
  have h0E : (∅ : ZFSet.{u}) ∈ dom E := mem_dom.mpr ⟨A, ZFSet.mem_singleton.mpr rfl⟩
  have hdom : dom r = dom E := ZFSet.ext fun x ↦ by
    simp only [mem_dom, E, r, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, h⟩ ↦ ⟨A, congrArg (fun p ↦ ZFSet.pair p A) (ZFSet.pair_inj.mp h).1⟩,
      fun ⟨_, h⟩ ↦ ⟨zfNat 0, congrArg (fun p ↦ ZFSet.pair p (zfNat 0)) (ZFSet.pair_inj.mp h).1⟩⟩
  refine ⟨hsub, hdet, E, hEm, zfNat 1, trans omega_mem (zfNat_mem_omega 1), r, hrm,
    ⟨ZFSet.isOrdinal_iff_forall_mem_isTransitive.mpr
        ⟨fun x hx y hy ↦ by
          have : x = ∅ := by simpa [zfNat] using hx
          subst this; exact (ZFSet.notMem_empty _ hy).elim,
         fun x hx _ _ ↦ by
          have : x = ∅ := by simpa [zfNat] using hx
          subst this; exact (ZFSet.notMem_empty _ (by assumption)).elim⟩,
      hEf, hrf, hdom,
      fun s hs ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hs
        have hse : s = ∅ := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
        subst hse
        rw [apply_eq_of_mem hrf (ZFSet.mem_singleton.mpr rfl)]
        exact zfNat_mem_iff.mpr (by decide : 0 < 1),
      fun s hs ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hs
        have hse : s = ∅ := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1
        subst hse
        exact .inl ⟨zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
          zfNat k, zfNat_mem_omega k, ZFSet.mem_singleton.mpr rfl,
          apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl)⟩⟩,
    h0E, apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl)⟩

/-- `consSeq k s` belongs to `V` when `k, s ∈ V`. -/
theorem consSeq_mem {k s : ZFSet.{u}} (hk : k ∈ V) (hs : s ∈ V) : consSeq k s ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hpair_def : Definable2 V fun i w ↦ ∃ j ∈ dom s, i = insert j j ∧ w = apply s j :=
    (DefinablePred.bex_const hT' (dom_mem hs)
      ((def_insert_eq.reindex fun | 0 => 1 | 1 => 0 | _ => 0).and
        ((def_apply_fn_eq_any hs).reindex fun | 0 => 2 | _ => 0))).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  exact insert_mem (pair_mem h0 hk) (pairSep_mem hpair_def omega_mem omega_mem)
where
  def_insert_eq : Definable2 V fun i j ↦ i = insert j j := by zfdef_auto
  def_apply_fn_eq_any {s : ZFSet.{u}} (hs : s ∈ V) : Definable2 V fun w j ↦ w = apply s j := by
    have hT' := TransitiveModel.trans (M := V)
    have hN' := TransitiveModel.nonempty (M := V)
    have h1 : Definable2 V fun w j ↦ ∀ z ∈ V, z ∈ w ↔ ∃ b ∈ V, ZFSet.pair j b ∈ s ∧ z ∈ b := by
      zfdef_auto
    exact h1.of_iff fun ρ hρ ↦ by
      dsimp only
      have ham := apply_mem hs (hρ 1)
      have heq : ρ 0 = apply s (ρ 1) ↔ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ apply s (ρ 1) :=
        ⟨fun e _ _ ↦ by rw [e], fun e ↦ ZFSet.ext fun z ↦
          ⟨fun hz ↦ (e z (hT' (hρ 0) hz)).mp hz, fun hz ↦ (e z (hT' ham hz)).mpr hz⟩⟩
      rw [heq]
      refine forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ?_
      rw [apply, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨b, _, hjb, hzb⟩
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hjb⟩, hjb⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        have hjb := (ZFSet.mem_sep.mp hb).2
        have hbm : b ∈ V := hT' (ran_mem hs) (mem_ran.mpr ⟨ρ 1, hjb⟩)
        exact ⟨b, hbm, hjb, hzb⟩

/-- `consSeq` is first-order definable in `V`. -/
theorem def_consSeq : Definable3 V fun y k s ↦ y = consSeq k s := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have h0 : zfNat.{u} 0 ∈ V := hT' omega_mem (zfNat_mem_omega 0)
  have hmem_s : DefinablePred V fun ρ ↦
      ∃ j ∈ dom (ρ 4), ρ 2 = insert j j ∧ ρ 1 = apply (ρ 4) j := by
    have h1 : DefinablePred V fun ρ ↦
        ∃ j ∈ V, (∃ w' ∈ V, ZFSet.pair j w' ∈ ρ 4) ∧
          (∀ x ∈ V, x ∈ ρ 2 ↔ x = j ∨ x ∈ j) ∧
          (∀ z ∈ V, z ∈ ρ 1 ↔ ∃ b ∈ V, ZFSet.pair j b ∈ ρ 4 ∧ z ∈ b) :=
      (DefinablePred.ex
        ((DefinablePred.ex (Delta0Pred.pair_mem hT' hN' 1 0 6).toDefinable).and
          ((DefinablePred.all
            ((Delta0Pred.mem hN' 0 4).toDefinable.iff
              ((Delta0Pred.eq hN' 0 1).or (Delta0Pred.mem hN' 0 1)).toDefinable)).and
            (DefinablePred.all
              ((Delta0Pred.mem hN' 0 3).toDefinable.iff
                (DefinablePred.ex
                  ((Delta0Pred.pair_mem hT' hN' 2 0 7).and
                    (Delta0Pred.mem hN' 1 0)).toDefinable)))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    exact h1.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨j, hjm, ⟨w', _, hjw'⟩, hi, hw⟩
        refine ⟨j, mem_dom.mpr ⟨w', hjw'⟩, ?_, ?_⟩
        · have him := insert_mem hjm hjm
          exact ZFSet.ext fun x ↦
            ⟨fun hx ↦ ZFSet.mem_insert_iff.mpr ((hi x (hT' (hρ 2) hx)).mp hx),
             fun hx ↦ (hi x (hT' him hx)).mpr (ZFSet.mem_insert_iff.mp hx)⟩
        · have ham := apply_mem (hρ 4) hjm
          refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
          · obtain ⟨b, _, hjb, hzb⟩ := (hw z (hT' (hρ 1) hz)).mp hz
            exact ZFSet.mem_sUnion.mpr ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨j, hjb⟩, hjb⟩, hzb⟩
          · obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
            have hjb := (ZFSet.mem_sep.mp hb).2
            exact (hw z (hT' ham hz)).mpr
              ⟨b, hT' (ran_mem (hρ 4)) (mem_ran.mpr ⟨j, hjb⟩), hjb, hzb⟩
      · rintro ⟨j, hj, hi, hw⟩
        obtain ⟨w', hw'⟩ := mem_dom.mp hj
        have hjm : j ∈ V := by
          have hp := hT' (hρ 4) hw'
          exact hT' (hT' hp (by unfold ZFSet.pair; exact ZFSet.mem_insert _ _))
            (ZFSet.mem_singleton.mpr rfl)
        have hw'm : w' ∈ V := hT' (ran_mem (hρ 4)) (mem_ran.mpr ⟨j, hw'⟩)
        refine ⟨j, hjm, ⟨w', hw'm, hw'⟩,
          fun x _ ↦ by rw [hi, ZFSet.mem_insert_iff],
          fun z _ ↦ by
            rw [hw, apply, ZFSet.mem_sUnion]
            constructor
            · rintro ⟨b, hb, hzb⟩
              have hjb := (ZFSet.mem_sep.mp hb).2
              exact ⟨b, hT' (ran_mem (hρ 4)) (mem_ran.mpr ⟨j, hjb⟩), hjb, hzb⟩
            · rintro ⟨b, _, hjb, hzb⟩
              exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨j, hjb⟩, hjb⟩, hzb⟩⟩
  have h : Definable3 V fun y k s ↦ ∀ z ∈ V, z ∈ y ↔
      z = ZFSet.pair (zfNat 0) k ∨
        ∃ i ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair i w ∧
          ∃ j ∈ dom s, i = insert j j ∧ w = apply s j := by
    have hpair0 : DefinablePred V fun ρ ↦ ρ 0 = ZFSet.pair (zfNat 0) (ρ 2) :=
      (DefinablePred.ex ((Delta0Pred.eq_const h0 0).and
        (Delta0Pred.isPair hT' hN' 0 3 1)).toDefinable).of_iff fun ρ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun hp ↦ ⟨zfNat 0, h0, rfl, hp⟩⟩
    exact (DefinablePred.all
      ((Delta0Pred.mem hN' 0 1).toDefinable.iff
        ((hpair0.reindex fun | 0 => 0 | 1 => 1 | _ => 2).or
          (DefinablePred.bex_const hT' omega_mem
            (DefinablePred.bex_const hT' omega_mem
              ((Delta0Pred.isPair hT' hN' 1 0 2).toDefinable.and
                (hmem_s.reindex fun | 0 => 0 | 1 => 0 | 2 => 1 | _ => 5))))))).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  refine h.of_iff fun ρ hρ ↦ ?_
  dsimp only
  have hcm := consSeq_mem (hρ 1) (hρ 2)
  have extV : ρ 0 = consSeq (ρ 1) (ρ 2) ↔ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ consSeq (ρ 1) (ρ 2) :=
    ⟨fun he _ _ ↦ by rw [he], fun he ↦ ZFSet.ext fun z ↦
      ⟨fun hz ↦ (he z (hT' (hρ 0) hz)).mp hz, fun hz ↦ (he z (hT' hcm hz)).mpr hz⟩⟩
  rw [extV]
  refine forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ?_
  rw [consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]

/-- Shift every node of a code `C` by prepending `k` to its sequence address. -/
def shiftCode (k : ZFSet.{u}) (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s' lbl ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
    s' = consSeq k s ∧ ZFSet.pair s lbl ∈ C)
    (finSeqs ZFSet.omega.{u}) (ran C)

/-- `shiftCode k C` belongs to `V` when `k, C ∈ V`. -/
theorem shiftCode_mem {k C : ZFSet.{u}} (hk : k ∈ V) (hC : C ∈ V) :
    shiftCode k C ∈ V := by
  have hfs := finSeqs_mem_of_mem (M := V) omega_mem
  have hlbl := ran_mem hC
  exact pairSep_mem (by zfdef_auto [def_consSeq]) hfs hlbl

/-- The empty sequence `∅` lies in `finSeqs ZFSet.omega`. -/
private theorem empty_mem_finSeqs_tools : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩

/-- Helper: `dom ∅ = ∅`. -/
private theorem dom_empty_tools : dom (∅ : ZFSet.{u}) = ∅ :=
  ZFSet.ext fun x ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.notMem_empty _ h).elim,
      fun h ↦ (ZFSet.notMem_empty x h).elim⟩

/-- `consSeq k ∅ = snocSeq ∅ k`. -/
theorem consSeq_empty_eq_snocSeq (k : ZFSet.{u}) : consSeq k ∅ = snocSeq ∅ k := by
  ext z
  rw [consSeq, snocSeq, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, dom_empty_tools]
  constructor
  · rintro (rfl | h)
    · exact .inl rfl
    · obtain ⟨_, -, _, -, -, _, hj, -⟩ := ZFSet.mem_pairSep.mp h
      exact (ZFSet.notMem_empty _ hj).elim
  · rintro (rfl | h)
    · exact .inl rfl
    · exact (ZFSet.notMem_empty _ h).elim

/-- `consSeq k s` is a function on `insert (dom s) (dom s)` into `ZFSet.omega`. -/
private theorem consSeq_isFunc_tools {k s : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ n ∈ ZFSet.omega.{u}, dom s = n ∧
      ZFSet.IsFunc (insert n n) ZFSet.omega.{u} (consSeq k s) := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  refine ⟨zfNat m, zfNat_mem_omega m, hds, ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hps
    · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.zero_lt_succ m), hk⟩
    · obtain ⟨i, _, y, hy, rfl, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
      exact ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp (hds ▸ hj))), hy⟩
  · intro i hi
    obtain ⟨a, rfl⟩ :=
      mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hi)
    have hlt : a < m + 1 := zfNat_mem_iff.mp hi
    cases a with
    | zero =>
      refine ⟨k, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · exact (ZFSet.pair_inj.mp heq).2
      · obtain ⟨_, -, _, -, hp, j, -, hw, -⟩ := ZFSet.mem_pairSep.mp hps
        have h0 : zfNat.{u} 0 = insert j j := (ZFSet.pair_inj.mp hp).1.trans hw
        have hjmem : j ∈ zfNat.{u} 0 := h0 ▸ ZFSet.mem_insert j j
        simp [zfNat] at hjmem
    | succ a =>
      have halt : a < m := Nat.lt_of_succ_lt_succ hlt
      have had : zfNat a ∈ dom s := hds ▸ zfNat_mem_iff.mpr halt
      have hp : ZFSet.pair (zfNat (a + 1)) (apply s (zfNat a)) ∈ consSeq k s :=
        ZFSet.mem_insert_of_mem _ (pair_mem_pairSep_iff.mpr
          ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hsf (zfNat_mem_iff.mpr halt),
            zfNat a, had, rfl, rfl⟩)
      refine ⟨apply s (zfNat a), hp, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · have := zfNat_injective (ZFSet.pair_inj.mp heq).1; omega
      · obtain ⟨_, -, _, -, hpair, j, hj, hw, hyeq⟩ := ZFSet.mem_pairSep.mp hps
        obtain ⟨hwi, hy'⟩ := ZFSet.pair_inj.mp hpair
        obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn (hds ▸ hj))
        have hb : zfNat.{u} (b + 1) = zfNat (a + 1) := hw.symm.trans hwi.symm
        have hba : b = a := by have := zfNat_injective hb; omega
        rw [hy', hyeq, hba]

/-- `consSeq` is injective on `ω × finSeqs ω`. -/
theorem consSeq_inj {k₁ k₂ s₁ s₂ : ZFSet.{u}}
    (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : consSeq k₁ s₁ = consSeq k₂ s₂) : k₁ = k₂ ∧ s₁ = s₂ := by
  obtain ⟨n₁, hn₁, hd₁, hf₁⟩ := consSeq_isFunc_tools hs₁ hk₁
  obtain ⟨n₂, hn₂, hd₂, hf₂⟩ := consSeq_isFunc_tools hs₂ hk₂
  have hk : k₁ = k₂ := by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hf₁) (ZFSet.mem_insert _ _)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hf₂) (ZFSet.mem_insert _ _)
    exact h1.symm.trans ((congrArg (fun x ↦ apply x (zfNat 0)) heq).trans h2)
  have hdom : insert n₁ n₁ = insert n₂ n₂ := by
    rw [← dom_eq_of_isFunc hf₁, ← dom_eq_of_isFunc hf₂, heq]
  have hn : n₁ = n₂ := by
    obtain ⟨m₁, hm₁⟩ := mem_omega_iff.mp hn₁
    obtain ⟨m₂, hm₂⟩ := mem_omega_iff.mp hn₂
    have hm := zfNat_injective (by simpa [hm₁, hm₂, zfNat] using hdom :
      zfNat.{u} (m₁ + 1) = zfNat (m₂ + 1))
    rw [hm₁, hm₂]; exact congrArg zfNat (by omega)
  subst hn
  have hg₁ : ZFSet.IsFunc n₁ ZFSet.omega.{u} s₁ := by
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs₁
    rwa [← (dom_eq_of_isFunc hm).symm.trans hd₁]
  have hg₂ : ZFSet.IsFunc n₁ ZFSet.omega.{u} s₂ := by
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs₂
    rwa [← (dom_eq_of_isFunc hm).symm.trans hd₂]
  have hval_eq : ∀ j ∈ n₁, apply s₁ j = apply s₂ j := fun j hj ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn₁ hj)
    have h1 : apply (consSeq k₁ s₁) (zfNat (a + 1)) = apply s₁ (zfNat a) :=
      apply_eq_of_mem (isFunction_of_isFunc hf₁) (ZFSet.mem_insert_of_mem _
        (pair_mem_pairSep_iff.mpr ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hg₁ hj,
          zfNat a, hd₁ ▸ hj, rfl, rfl⟩))
    have h2 : apply (consSeq k₂ s₂) (zfNat (a + 1)) = apply s₂ (zfNat a) :=
      apply_eq_of_mem (isFunction_of_isFunc hf₂) (ZFSet.mem_insert_of_mem _
        (pair_mem_pairSep_iff.mpr ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hg₂ hj,
          zfNat a, hd₂ ▸ hj, rfl, rfl⟩))
    exact h1.symm.trans ((congrArg (fun x ↦ apply x (zfNat (a + 1))) heq).trans h2)
  refine ⟨hk, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
  · obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (hg₁.1 hz)
    have he := apply_eq_of_mem (isFunction_of_isFunc hg₁) hz
    rw [← he, hval_eq j hj]
    exact pair_apply_mem (isFunction_of_isFunc hg₂) ((dom_eq_of_isFunc hg₂).symm ▸ hj)
  · obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (hg₂.1 hz)
    have he := apply_eq_of_mem (isFunction_of_isFunc hg₂) hz
    rw [← he, ← hval_eq j hj]
    exact pair_apply_mem (isFunction_of_isFunc hg₁) ((dom_eq_of_isFunc hg₁).symm ▸ hj)

/-- Membership in `shiftCode k C` when all domain keys of `C` lie in `finSeqs ω`. -/
theorem mem_shiftCode {k C s' lbl : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair s' lbl ∈ shiftCode k C ↔
      ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq k s ∧ ZFSet.pair s lbl ∈ C := by
  rw [shiftCode, pair_mem_pairSep_iff]
  constructor
  · exact And.right ∘ And.right
  · rintro ⟨s, hs, rfl, hm⟩
    exact ⟨consSeq_mem_finSeqs hs hk, mem_ran.mpr ⟨s, hm⟩, s, hs, rfl, hm⟩

/-- Every node of `shiftCode k C` stays inside `codeBase l` if `C ⊆ codeBase l`. -/
theorem shiftCode_sub_codeBase {k C l : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hC : C ⊆ codeBase l) : shiftCode k C ⊆ codeBase l := by
  intro z hz
  obtain ⟨s', _, lbl, _, rfl, s, hs, rfl, hm⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr
    ⟨consSeq_mem_finSeqs hs hk, (ZFSet.pair_mem_prod.mp (hC hm)).2⟩

/-- Complement code: root `(∅, 0)` over the `consSeq 0`-shifted child code. -/
def negCode (C : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 0)) (shiftCode (zfNat 0) C)

/-- `negCode C` belongs to `V` when `C ∈ V`. -/
theorem negCode_mem {C : ZFSet.{u}} (hC : C ∈ V) : negCode C ∈ V :=
  insert_mem (pair_mem (empty_mem V) (empty_mem V)) (shiftCode_mem (empty_mem V) hC)

/-- `negCode C ⊆ codeBase l` whenever `C ⊆ codeBase l`. -/
theorem negCode_sub_codeBase {C l : ZFSet.{u}} (hC : C ⊆ codeBase l) :
    negCode C ⊆ codeBase l := fun _ hz ↦ by
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr
      ⟨empty_mem_finSeqs_tools, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · exact shiftCode_sub_codeBase (zfNat_mem_omega 0) hC hsh

/-- Helper: every `s ∈ dom E` in a valid code evaluation over `C ⊆ codeBase l`
lies in `finSeqs ZFSet.omega`. -/
private theorem dom_sub_finSeqs_tools {U l C E α r s : ZFSet.{u}}
    (hCsub : C ⊆ codeBase l) (hev : IsCodeEval U l C E α r) (hs : s ∈ dom E) :
    s ∈ finSeqs ZFSet.omega.{u} := by
  rcases hev.node s hs with ⟨_, -, _, -, _, -, hc, -⟩ | ⟨hc, -⟩ | ⟨hc, -⟩ <;>
    exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1

/-- Helper: left/right projections of pair membership in `V`. -/
private theorem pair_lr_mem_tools {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) :
    a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans h (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans h (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- `negCode` evaluates to `U \ A` when `C` evaluates to `A`. -/
theorem hasEval_negCode {U C A : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (h : HasEval V U (zfNat n) C A) :
    HasEval V U (zfNat n) (negCode C) (U \ A) := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := h
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  have hBm : U \ A ∈ V := sdiff_mem hU (hA ▸ apply_mem hEm h0m)
  have hEdom : ∀ s y, ZFSet.pair s y ∈ E → s ∈ finSeqs ZFSet.omega.{u} :=
    fun s y hp ↦ dom_sub_finSeqs_tools hCsub hce (mem_dom.mpr ⟨y, hp⟩)
  have hrdom : ∀ s y, ZFSet.pair s y ∈ r → s ∈ finSeqs ZFSet.omega.{u} :=
    fun s y hp ↦ dom_sub_finSeqs_tools hCsub hce (hce.dom_eq ▸ mem_dom.mpr ⟨y, hp⟩)
  let E' := insert (ZFSet.pair ∅ (U \ A)) (shiftCode (zfNat 0) E)
  let r' := insert (ZFSet.pair ∅ α) (shiftCode (zfNat 0) r)
  have hmk_fn : ∀ {S v : ZFSet.{u}}, IsFunction S →
      IsFunction (insert (ZFSet.pair ∅ v) (shiftCode (zfNat 0) S)) := by
    intro S v hSf
    refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hsh
      · exact ⟨_, _, rfl⟩
      · obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hsh; exact ⟨_, _, rfl⟩
    · rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · obtain ⟨t, -, he, -⟩ := (mem_shiftCode h0w).mp s2
        exact (consSeq_ne_empty _ t (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
      · obtain ⟨t, -, he, -⟩ := (mem_shiftCode h0w).mp s1
        exact (consSeq_ne_empty _ t (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
      · obtain ⟨t₁, ht₁, he₁, hp₁⟩ := (mem_shiftCode h0w).mp s1
        obtain ⟨t₂, ht₂, he₂, hp₂⟩ := (mem_shiftCode h0w).mp s2
        have ht : t₁ = t₂ := (consSeq_inj h0w h0w ht₁ ht₂ (he₁.symm.trans he₂)).2
        exact hSf.2 t₁ b₁ b₂ hp₁ (ht ▸ hp₂)
  have hE'f := hmk_fn (v := U \ A) hce.eFun
  have hr'f := hmk_fn (v := α) hce.rFun
  have hC'det : IsDetCode (negCode C) := by
    intro s l₁ l₂ h1 h2
    rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨t, -, he, -⟩ := (mem_shiftCode h0w).mp s2
      exact (consSeq_ne_empty _ t (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨t, -, he, -⟩ := (mem_shiftCode h0w).mp s1
      exact (consSeq_ne_empty _ t (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨t₁, ht₁, he₁, hp₁⟩ := (mem_shiftCode h0w).mp s1
      obtain ⟨t₂, ht₂, he₂, hp₂⟩ := (mem_shiftCode h0w).mp s2
      have ht : t₁ = t₂ := (consSeq_inj h0w h0w ht₁ ht₂ (he₁.symm.trans he₂)).2
      exact hdet t₁ l₁ l₂ hp₁ (ht ▸ hp₂)
  have hdom_iff : ∀ {S v s : ZFSet.{u}},
      (∀ t y, ZFSet.pair t y ∈ S → t ∈ finSeqs ZFSet.omega.{u}) →
      (s ∈ dom (insert (ZFSet.pair ∅ v) (shiftCode (zfNat 0) S)) ↔
        s = ∅ ∨ ∃ t ∈ dom S, s = consSeq (zfNat 0) t) := by
    intro S v s hSd; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with he | hsh
      · exact .inl (ZFSet.pair_inj.mp he).1
      · obtain ⟨t, -, rfl, ht⟩ := (mem_shiftCode h0w).mp hsh
        exact .inr ⟨t, mem_dom.mpr ⟨y, ht⟩, rfl⟩
    · rintro (rfl | ⟨t, ht, rfl⟩)
      · exact ⟨v, ZFSet.mem_insert _ _⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp ht
        exact ⟨y, ZFSet.mem_insert_of_mem _ ((mem_shiftCode h0w).mpr ⟨t, hSd t y hy, rfl, hy⟩)⟩
  have hE'0 : apply E' ∅ = U \ A := apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)
  have hr'0 : apply r' ∅ = α := apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)
  have hE's : ∀ {t : ZFSet.{u}}, t ∈ dom E →
      apply E' (consSeq (zfNat 0) t) = apply E t := fun {t} ht ↦
    apply_eq_of_mem hE'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftCode h0w).mpr ⟨t, hEdom t _ (pair_apply_mem hce.eFun ht), rfl,
        pair_apply_mem hce.eFun ht⟩))
  have hr's : ∀ {t : ZFSet.{u}}, t ∈ dom r →
      apply r' (consSeq (zfNat 0) t) = apply r t := fun {t} ht ↦
    apply_eq_of_mem hr'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftCode h0w).mpr ⟨t, hrdom t _ (pair_apply_mem hce.rFun ht), rfl,
        pair_apply_mem hce.rFun ht⟩))
  have hdomr' : dom r' = dom E' := ZFSet.ext fun s ↦ by
    rw [hdom_iff hrdom, hdom_iff hEdom, hce.dom_eq]
  refine ⟨negCode_sub_codeBase hCsub, hC'det,
    E', insert_mem (pair_mem h0m hBm) (shiftCode_mem h0m hEm),
    insert α α, insert_mem hαm hαm,
    r', insert_mem (pair_mem h0m hαm) (shiftCode_mem h0m hrm),
    ⟨ZFSet.isOrdinal_succ hce.ord, hE'f, hr'f, hdomr', ?_, ?_⟩,
    (hdom_iff hEdom).mpr (.inl rfl), hE'0⟩
  · intro s hs
    rcases (hdom_iff hEdom).mp hs with rfl | ⟨t, ht, rfl⟩
    · rw [hr'0]; exact ZFSet.mem_insert α α
    · rw [hr's (hce.dom_eq.symm ▸ ht)]
      exact ZFSet.mem_insert_of_mem α (hce.rank_mem t ht)
  · intro s hs
    rcases (hdom_iff hEdom).mp hs with rfl | ⟨t, ht, rfl⟩
    · right; left
      refine ⟨ZFSet.mem_insert _ _,
        by rw [← consSeq_empty_eq_snocSeq]; exact (hdom_iff hEdom).mpr (.inr ⟨∅, hd0, rfl⟩),
        by rw [← consSeq_empty_eq_snocSeq, hr's (hce.dom_eq.symm ▸ hd0), hr'0]
           exact hce.rank_mem ∅ hd0,
        by rw [← consSeq_empty_eq_snocSeq, hE's hd0, hE'0, hA]⟩
    · have htf : t ∈ finSeqs ZFSet.omega.{u} := dom_sub_finSeqs_tools hCsub hce ht
      rcases hce.node t ht with
        ⟨i, hi, j, hj, k, hk, hc, hEt⟩ | ⟨hc, hsn, hlt, hEt⟩ | ⟨hc, hsn, hEt⟩
      · left
        exact ⟨i, hi, j, hj, k, hk,
          ZFSet.mem_insert_of_mem _ ((mem_shiftCode h0w).mpr ⟨t, htf, rfl, hc⟩),
          by rw [hE's ht, hEt]⟩
      · right; left
        refine ⟨ZFSet.mem_insert_of_mem _ ((mem_shiftCode h0w).mpr ⟨t, htf, rfl, hc⟩),
          by rw [← consSeq_snocSeq htf h0w h0w]
             exact (hdom_iff hEdom).mpr (.inr ⟨_, hsn, rfl⟩),
          by rw [← consSeq_snocSeq htf h0w h0w,
               hr's (t := snocSeq t (zfNat 0)) (hce.dom_eq.symm ▸ hsn),
               hr's (t := t) (hce.dom_eq.symm ▸ ht)]; exact hlt,
          by rw [← consSeq_snocSeq htf h0w h0w,
               hE's (t := snocSeq t (zfNat 0)) hsn, hE's (t := t) ht]; exact hEt⟩
      · right; right
        refine ⟨ZFSet.mem_insert_of_mem _ ((mem_shiftCode h0w).mpr ⟨t, htf, rfl, hc⟩),
          fun k hk ↦ by
            rw [← consSeq_snocSeq htf h0w hk]
            exact ⟨(hdom_iff hEdom).mpr (.inr ⟨_, (hsn k hk).1, rfl⟩),
              by rw [hr's (t := snocSeq t k) (hce.dom_eq.symm ▸ (hsn k hk).1),
                   hr's (t := t) (hce.dom_eq.symm ▸ ht)]
                 exact (hsn k hk).2⟩,
          by rw [hE's (t := t) ht, hEt]; congr 1; ext x
             exact exists_congr fun k ↦ and_congr_right fun hk ↦ by
               rw [← consSeq_snocSeq htf h0w hk, hE's (t := snocSeq t k) (hsn k hk).1]⟩

/-- `evalCodeOn` on `negCode C`. -/
theorem evalCodeOn_negCode {U C A : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (h : HasEval V U (zfNat n) C A) :
    evalCodeOn U (zfNat n) (negCode C) = U \ evalCodeOn U (zfNat n) C := by
  rw [evalCodeOn_of_hasEval (hasEval_negCode hU h), evalCodeOn_of_hasEval h]

/-- `evalCodeOn` on `cylCode i j k`. -/
theorem evalCodeOn_cylCode {U : ZFSet.{u}} {n i : ℕ} (hU : U ∈ V) (hi : i < n) (j k : ℕ) :
    evalCodeOn U (zfNat n) (cylCode i j k) = cylSetOn U (zfNat i) (zfNat j) (zfNat k) :=
  evalCodeOn_of_hasEval (hasEval_cylCode hU hi j k)

/-- Countable-union code over an internal sequence `F : ω → Codes`. -/
def unionCode (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 1))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n),
        z = ZFSet.pair (consSeq k s) lbl ∧ ZFSet.pair s lbl ∈ apply F k)
      (codeBase (zfNat n)))

/-- `unionCode n F` belongs to `V` when `F ∈ V`. -/
theorem unionCode_mem (n : ℕ) {F : ZFSet.{u}} (hF : F ∈ V) : unionCode n F ∈ V := by
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hcb := codeBase_mem (V := V) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hfs := finSeqs_mem_of_mem (M := V) omega_mem
  have hcl := codeLabel_mem (V := V) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hcm : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V := fun _ ha _ hb ↦ consSeq_mem ha hb
  have hcons : Definable3 V fun s' a s ↦ s' = consSeq a s := def_consSeq
  have happ : Definable2 V fun p k ↦ p ∈ apply F k := by
    have hT' := TransitiveModel.trans (M := V)
    have hN' := TransitiveModel.nonempty (M := V)
    have hmem : Definable2 V fun p k ↦ ∃ b ∈ V, ZFSet.pair k b ∈ F ∧ p ∈ b :=
      (DefinablePred.ex ((Delta0Pred.pair_mem_const hT' hN' hF 2 0).and
        (Delta0Pred.mem hN' 1 0)).toDefinable).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
    refine hmem.of_iff fun ρ _ ↦ ?_
    dsimp only
    rw [apply, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨b, _, hkb, hpb⟩
      exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hkb⟩, hkb⟩, hpb⟩
    · rintro ⟨b, hb, hpb⟩
      have hkb := (ZFSet.mem_sep.mp hb).2
      have hbm : b ∈ V := hT' (ran_mem hF) (mem_ran.mpr ⟨ρ 1, hkb⟩)
      exact ⟨b, hbm, hkb, hpb⟩
  exact insert_mem (pair_mem (empty_mem V) h1) (sep_mem_of_definable (by
    have hdef : Definable1 V fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
        ∃ lbl ∈ codeLabel (zfNat n), ∃ s' ∈ V, s' = consSeq k s ∧
          z = ZFSet.pair s' lbl ∧ ZFSet.pair s lbl ∈ apply F k := by
      have hT' := TransitiveModel.trans (M := V)
      have hN' := TransitiveModel.nonempty (M := V)
      exact (DefinablePred.bex_const hT' omega_mem
        (DefinablePred.bex_const hT' hfs
          (DefinablePred.bex_const hT' hcl
            (DefinablePred.ex
              ((hcons.reindex fun | 0 => 0 | 1 => 3 | _ => 2).and
                ((Delta0Pred.isPair hT' hN' 0 1 4).toDefinable.and
                  (DefinablePred.ex
                    ((Delta0Pred.isPair hT' hN' 3 2 0).toDefinable.and
                      (happ.reindex fun | 0 => 0 | _ => 4))))))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
        constructor
        · rintro ⟨k, hk, s, hs, lbl, hlbl, s', hs', hcs, hz, _, _, rfl, hmem⟩
          exact ⟨k, hk, s, hs, lbl, hlbl, s', hs', hcs, hz, hmem⟩
        · rintro ⟨k, hk, s, hs, lbl, hlbl, s', hs', hcs, hz, hmem⟩
          exact ⟨k, hk, s, hs, lbl, hlbl, s', hs', hcs, hz, ZFSet.pair s lbl,
            pair_mem (TransitiveModel.trans hfs hs) (TransitiveModel.trans hcl hlbl), rfl, hmem⟩
    exact hdef.of_iff fun ρ _ ↦ by
      constructor
      · rintro ⟨k, hk, s, hs, lbl, hlbl, _, _, rfl, hz, hmem⟩
        exact ⟨k, hk, s, hs, lbl, hlbl, hz, hmem⟩
      · rintro ⟨k, hk, s, hs, lbl, hlbl, hz, hmem⟩
        have hkm : k ∈ V := TransitiveModel.trans omega_mem hk
        have hsm : s ∈ V := TransitiveModel.trans hfs hs
        have hlm : lbl ∈ V := TransitiveModel.trans hcl hlbl
        exact ⟨k, hk, s, hs, lbl, hlbl, consSeq k s, consSeq_mem hkm hsm, rfl, hz, hmem⟩) hcb)

/-- `unionCode n F ⊆ codeBase (zfNat n)`. -/
theorem unionCode_sub_codeBase (n : ℕ) (F : ZFSet.{u}) :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hz ↦ by
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hs
  · exact ZFSet.pair_mem_prod.mpr
      ⟨empty_mem_finSeqs_tools,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact ZFSet.sep_subset hs

/-- Membership in `unionCode n F` when every `apply F k ⊆ codeBase (zfNat n)`. -/
theorem mem_unionCode {F w : ZFSet.{u}} {n : ℕ}
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) :
    w ∈ unionCode n F ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ t y, ZFSet.pair t y ∈ apply F k ∧
        w = ZFSet.pair (consSeq k t) y := by
  rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right ⟨fun ⟨_, k, hk, t, _, y, _, hw, hty⟩ ↦ ⟨k, hk, t, y, hty, hw⟩, ?_⟩
  rintro ⟨k, hk, t, y, hty, rfl⟩
  obtain ⟨t', ht', y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk hty)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' hk, hy'⟩, k, hk, t, ht', y, hy', rfl, hty⟩

/-- Helper: `ZFSet.IsOrdinal` is definable in `V`. -/
private theorem def_isOrdinal_tools : Definable1 V ZFSet.IsOrdinal := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  exact (DefinablePred.ball hT 0 (DefinablePred.ball hT 0
    (Delta0Pred.mem hN 0 2).toDefinable) |>.and
    (DefinablePred.ball hT 0 (DefinablePred.ball hT 0 (DefinablePred.ball hT 0
      (Delta0Pred.mem hN 0 2).toDefinable)))).of_iff fun _ _ ↦ by
    rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]; rfl

/-- Helper: `IsFunction` is definable in `V`. -/
private theorem def_isFunction_tools : Definable1 V IsFunction := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  exact ((DefinablePred.ball hT 0
      (DefinablePred.ex (DefinablePred.ex
        (Delta0Pred.isPair hT hN 1 0 2).toDefinable))).and
    (DefinablePred.all (DefinablePred.all (DefinablePred.all
      ((Delta0Pred.pair_mem hT hN 2 1 3).toDefinable.imp
        ((Delta0Pred.pair_mem hT hN 2 0 3).toDefinable.imp
          (Delta0Pred.eq hN 1 0).toDefinable)))))).of_iff fun ρ hρ ↦ by
    unfold IsFunction
    refine and_congr (forall₂_congr fun z hz ↦ ?_) ?_
    · exact ⟨fun ⟨a, _, b, _, he⟩ ↦ ⟨a, b, he⟩, fun ⟨a, b, he⟩ ↦ by
        obtain ⟨ha, hb⟩ := pair_lr_mem_tools (he ▸ hT (hρ 0) hz)
        exact ⟨a, ha, b, hb, he⟩⟩
    · exact ⟨fun h a b₁ b₂ h1 h2 ↦
        let ⟨ha, hb₁⟩ := pair_lr_mem_tools (hT (hρ 0) h1)
        let ⟨_, hb₂⟩ := pair_lr_mem_tools (hT (hρ 0) h2)
        h a ha b₁ hb₁ b₂ hb₂ h1 h2,
        fun h a _ b₁ _ b₂ _ h1 h2 ↦ h a b₁ b₂ h1 h2⟩

/-- Helper: `snocSeq` is definable in `V`. -/
private theorem def_snocSeq_tools : Definable3 V fun y s k ↦ y = snocSeq s k := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have h : Definable3 V fun y s k ↦
      ∃ d ∈ V, (∀ i ∈ V, i ∈ d ↔ ∃ w ∈ V, ZFSet.pair i w ∈ s) ∧
      ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair d k ∨ z ∈ s :=
    DefinablePred.ex
      ((DefinablePred.all ((Delta0Pred.mem hN 0 1).toDefinable.iff
          (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 4).toDefinable))).and
        (DefinablePred.all ((Delta0Pred.mem hN 0 2).toDefinable.iff
          ((Delta0Pred.isPair hT hN 1 4 0).toDefinable.or
            (Delta0Pred.mem hN 0 3).toDefinable))))
  exact h.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨d, hdm, hdd, hmem⟩
      have hd : d = dom (ρ 1) := ZFSet.ext fun x ↦ by
        constructor
        · intro hx
          obtain ⟨w, _, hw⟩ := (hdd x (hT hdm hx)).mp hx
          exact mem_dom.mpr ⟨w, hw⟩
        · intro hx
          obtain ⟨w, hw⟩ := mem_dom.mp hx
          obtain ⟨hxm, hwm⟩ := pair_lr_mem_tools (hT (hρ 1) hw)
          exact (hdd x hxm).mpr ⟨w, hwm, hw⟩
      subst hd
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
      · exact ((hmem z (hT (hρ 0) hz)).mp hz).elim
          (fun e ↦ e ▸ ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _)
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
        · exact (hmem _ (pair_mem (dom_mem (hρ 1)) (hρ 2))).mpr (.inl rfl)
        · exact (hmem z (hT (hρ 1) hzs)).mpr (.inr hzs)
    · intro heq
      change ρ 0 = snocSeq (ρ 1) (ρ 2) at heq
      rw [heq]
      refine ⟨dom (ρ 1), dom_mem (hρ 1), fun x _ ↦ ?_, fun z _ ↦ ZFSet.mem_insert_iff⟩
      exact mem_dom.trans
        ⟨fun ⟨w, hw⟩ ↦ ⟨w, (pair_lr_mem_tools (hT (hρ 1) hw)).2, hw⟩,
         fun ⟨w, _, hw⟩ ↦ ⟨w, hw⟩⟩

/-- Helper: `DefinablePred V` for `ρ 0 = cylSetOn U (ρ 1) (ρ 2) (ρ 3)`. -/
private theorem def_cylSetOn {U : ZFSet.{u}} (hU : U ∈ V) :
    DefinablePred V fun ρ ↦ ρ 0 = cylSetOn U (ρ 1) (ρ 2) (ρ 3) := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hmem_app : DefinablePred V fun ρ ↦
      ∀ z ∈ V, z ∈ ρ 0 ↔ ∃ b ∈ V, ZFSet.pair (ρ 2) b ∈ ρ 1 ∧ z ∈ b :=
    (DefinablePred.all
      ((Delta0Pred.mem hN' 0 1).toDefinable.iff
        (DefinablePred.ex
          ((Delta0Pred.pair_mem hT' hN' 4 0 3).and (Delta0Pred.mem hN' 1 0)).toDefinable))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have happ_eq : DefinablePred V fun ρ ↦ apply (apply (ρ 0) (ρ 1)) (ρ 2) = ρ 3 := by
    refine (DefinablePred.ex
      ((hmem_app.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | k => k + 1).and
        (hmem_app.reindex fun | 0 => 4 | 1 => 0 | 2 => 3 | k => k + 1))).of_iff fun ρ hρ ↦ ?_
    simp only [Function.comp_def, envCons_zero, envCons_succ]
    have hiff_app (w f x : ZFSet.{u}) (hw : w ∈ V) (hf : f ∈ V) (hx : x ∈ V) :
        (∀ z ∈ V, z ∈ w ↔ ∃ b ∈ V, ZFSet.pair x b ∈ f ∧ z ∈ b) ↔ w = apply f x := by
      have ham := apply_mem hf hx
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨b, _, hxb, hzb⟩ := (h z (hT' hw hz)).mp hz
          exact ZFSet.mem_sUnion.mpr ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxb⟩, hxb⟩, hzb⟩
        · obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
          have hxb := (ZFSet.mem_sep.mp hb).2
          exact (h z (hT' ham hz)).mpr
            ⟨b, hT' (ran_mem hf) (mem_ran.mpr ⟨x, hxb⟩), hxb, hzb⟩
      · intro he; rw [he]; intro z _
        rw [apply, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨b, hb, hzb⟩
          have hxb := (ZFSet.mem_sep.mp hb).2
          exact ⟨b, hT' (ran_mem hf) (mem_ran.mpr ⟨x, hxb⟩), hxb, hzb⟩
        · rintro ⟨b, _, hxb, hzb⟩
          exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨x, hxb⟩, hxb⟩, hzb⟩
    constructor
    · rintro ⟨u, hu, h1, h2⟩
      have hu_eq : u = apply (ρ 0) (ρ 1) := (hiff_app u (ρ 0) (ρ 1) hu (hρ 0) (hρ 1)).mp h1
      rw [hu_eq] at h2
      exact ((hiff_app (ρ 3) (apply (ρ 0) (ρ 1)) (ρ 2) (hρ 3) (hu_eq ▸ hu) (hρ 2)).mp h2).symm
    · intro he
      have hu : apply (ρ 0) (ρ 1) ∈ V := apply_mem (hρ 0) (hρ 1)
      exact ⟨apply (ρ 0) (ρ 1), hu,
        (hiff_app _ _ _ hu (hρ 0) (hρ 1)).mpr rfl,
        (hiff_app _ _ _ (hρ 3) hu (hρ 2)).mpr he.symm⟩
  have h : DefinablePred V fun ρ ↦ ∀ t ∈ V,
      t ∈ ρ 0 ↔ t ∈ U ∧ apply (apply t (ρ 1)) (ρ 2) = ρ 3 :=
    DefinablePred.all
      ((Delta0Pred.mem hN' 0 1).toDefinable.iff
        ((Delta0Pred.mem_const hU 0).toDefinable.and
          (happ_eq.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4)))
  exact h.of_iff fun ρ hρ ↦ by
    have hcm := cylSetOn_mem hU (hρ 1) (hρ 2) (hρ 3)
    have heq : ρ 0 = cylSetOn U (ρ 1) (ρ 2) (ρ 3) ↔
        ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ cylSetOn U (ρ 1) (ρ 2) (ρ 3) :=
      ⟨fun e _ _ ↦ by rw [e], fun e ↦ ZFSet.ext fun t ↦
        ⟨fun ht ↦ (e t (hT' (hρ 0) ht)).mp ht, fun ht ↦ (e t (hT' hcm ht)).mpr ht⟩⟩
    rw [heq]
    exact forall₂_congr fun t _ ↦ by
      rw [cylSetOn]
      exact iff_congr Iff.rfl (ZFSet.mem_sep (p := fun t ↦ apply (apply t (ρ 1)) (ρ 2) = ρ 3)).symm

/-- Helper: `IsCodeEval U l C E α r` is definable in `V` as a 4-ary relation in `(C, E, α, r)`. -/
private theorem def_isCodeEval_tools {U l : ZFSet.{u}} (hU : U ∈ V) (hl : l ∈ V) :
    DefinablePred V fun ρ ↦ IsCodeEval U l (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0 : zfNat.{u} 0 ∈ V := empty_mem V
  have h1 : zfNat.{u} 1 ∈ V := hT hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := hT hω (zfNat_mem_omega 2)
  have hord : DefinablePred V fun ρ ↦ (ρ 2).IsOrdinal :=
    (def_isOrdinal_tools (V := V)).reindex fun _ ↦ 2
  have heFun : DefinablePred V fun ρ ↦ IsFunction (ρ 1) :=
    (def_isFunction_tools (V := V)).reindex fun _ ↦ 1
  have hrFun : DefinablePred V fun ρ ↦ IsFunction (ρ 3) :=
    (def_isFunction_tools (V := V)).reindex fun _ ↦ 3
  have hdomEq : DefinablePred V fun ρ ↦ dom (ρ 3) = dom (ρ 1) :=
    (DefinablePred.all
      ((DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 5).toDefinable).iff
        (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 3).toDefinable))).of_iff fun ρ hρ ↦ by
      have hiff {f x : ZFSet.{u}} (hf : f ∈ V) :
          (∃ w ∈ V, ZFSet.pair x w ∈ f) ↔ x ∈ dom f :=
        ⟨fun ⟨w, _, hw⟩ ↦ mem_dom.mpr ⟨w, hw⟩,
          fun hx ↦ let ⟨w, hw⟩ := mem_dom.mp hx
            ⟨w, (pair_lr_mem_tools (hT hf hw)).2, hw⟩⟩
      constructor
      · intro h; refine ZFSet.ext fun x ↦ ?_
        by_cases hx : x ∈ V
        · exact (hiff (hρ 3)).symm.trans ((h x hx).trans (hiff (hρ 1)))
        · exact ⟨fun hm ↦ (hx (hT (dom_mem (hρ 3)) hm)).elim,
            fun hm ↦ (hx (hT (dom_mem (hρ 1)) hm)).elim⟩
      · intro he x _
        exact (hiff (hρ 3)).trans (by rw [he]; exact (hiff (hρ 1)).symm)
  -- Helper terms inside `node` (env: `0=s, 1=C, 2=E, 3=α, 4=r`).
  have tU : DefTerm V (fun _ ↦ U) := DefTerm.const hU
  have tl : DefTerm V (fun _ ↦ l) := DefTerm.const hl
  have tω : DefTerm V (fun _ ↦ ZFSet.omega.{u}) := DefTerm.const hω
  have t0 : DefTerm V (fun _ ↦ zfNat.{u} 0) := DefTerm.const h0
  have t1 : DefTerm V (fun _ ↦ zfNat.{u} 1) := DefTerm.const h1
  have t2 : DefTerm V (fun _ ↦ zfNat.{u} 2) := DefTerm.const h2
  have tsnoc {ts tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (hts : DefTerm V ts) (htk : DefTerm V tk) :
      DefTerm V (fun ρ ↦ snocSeq (ts ρ) (tk ρ)) :=
    DefTerm.app2 (def_snocSeq_tools (V := V)) (fun _ hs _ hk ↦ snocSeq_mem hs hk) hts htk
  have tdom {tf : (ℕ → ZFSet.{u}) → ZFSet.{u}} (htf : DefTerm V tf) :
      DefTerm V (fun ρ ↦ dom (tf ρ)) :=
    DefTerm.app1 (by
      have hd : Definable2 V fun d f ↦ ∀ i ∈ V, i ∈ d ↔ ∃ w ∈ V, ZFSet.pair i w ∈ f :=
        (DefinablePred.all ((Delta0Pred.mem hN 0 1).toDefinable.iff
          (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 3).toDefinable))).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
      exact hd.of_iff fun ρ hρ ↦ by
        have hdm := dom_mem (hρ 1)
        constructor
        · intro h; refine ZFSet.ext fun i ↦ ?_
          by_cases hi : i ∈ V
          · rw [h i hi, mem_dom]
            exact ⟨fun ⟨w, _, hw⟩ ↦ ⟨w, hw⟩,
              fun ⟨w, hw⟩ ↦ ⟨w, (pair_lr_mem_tools (hT (hρ 1) hw)).2, hw⟩⟩
          · exact ⟨fun hm ↦ (hi (hT (hρ 0) hm)).elim, fun hm ↦ (hi (hT hdm hm)).elim⟩
        · intro he i _; rw [he, mem_dom]
          exact ⟨fun ⟨w, hw⟩ ↦ ⟨w, (pair_lr_mem_tools (hT (hρ 1) hw)).2, hw⟩,
            fun ⟨w, _, hw⟩ ↦ ⟨w, hw⟩⟩)
      (fun _ hf ↦ dom_mem hf) htf
  have tmem {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (ha : DefTerm V ta) (hb : DefTerm V tb) :
      DefinablePred V (fun ρ ↦ ta ρ ∈ tb ρ) :=
    (DefinablePred.ex (ha.graph.and
      (DefinablePred.ex (hb.shift.graph.and (Delta0Pred.mem hN 1 0).toDefinable)))).of_iff
      fun ρ hρ ↦ ⟨fun ⟨_, _, e1, _, _, e2, h⟩ ↦ e1 ▸ e2 ▸ h,
        fun h ↦ ⟨_, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl, h⟩⟩
  have teq {ta tb : (ℕ → ZFSet.{u}) → ZFSet.{u}}
      (ha : DefTerm V ta) (hb : DefTerm V tb) :
      DefinablePred V (fun ρ ↦ ta ρ = tb ρ) :=
    (DefinablePred.ex (ha.graph.and
      (DefinablePred.ex (hb.shift.graph.and (Delta0Pred.eq hN 1 0).toDefinable)))).of_iff
      fun ρ hρ ↦ ⟨fun ⟨_, _, e1, _, _, e2, h⟩ ↦ e1 ▸ e2 ▸ h,
        fun h ↦ ⟨_, ha.mem ρ hρ, rfl, _, hb.mem ρ hρ, rfl, h⟩⟩
  have hrank : DefinablePred V fun ρ ↦ ∀ s ∈ dom (ρ 1), apply (ρ 3) s ∈ ρ 2 :=
    (DefinablePred.all
      ((tmem (DefTerm.var 0) (tdom (DefTerm.var 2))).imp
        (tmem (defTerm_apply (DefTerm.var 4) (DefTerm.var 0)) (DefTerm.var 3)))).of_iff
      fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h s hs ↦ h s (hT (dom_mem (hρ 1)) hs) hs, fun h s _ hs ↦ h s hs⟩
  have hcase1 : DefinablePred V fun ρ ↦
      ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ρ 0) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ ρ 1 ∧
        apply (ρ 2) (ρ 0) = cylSetOn U i j k := by
    have hcyl : DefinablePred V fun ρ ↦
        apply (ρ 5) (ρ 3) = cylSetOn U (ρ 2) (ρ 1) (ρ 0) :=
      (DefinablePred.ex
        ((defTerm_apply (DefTerm.var 5) (DefTerm.var 3)).graph.and
          ((def_cylSetOn hU).reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1))).of_iff
        fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨_, _, he, hc⟩ ↦ he ▸ hc,
            fun hc ↦ ⟨apply (ρ 5) (ρ 3), apply_mem (hρ 5) (hρ 3), rfl, hc⟩⟩
    exact (DefinablePred.bex_const hT hl
      (DefinablePred.bex_const hT hω
        (DefinablePred.bex_const hT hω
          ((tmem (DefTerm.pair (DefTerm.var 3)
              (DefTerm.pair t2 (DefTerm.pair (DefTerm.var 2)
                (DefTerm.pair (DefTerm.var 1) (DefTerm.var 0)))))
            (DefTerm.var 4)).and hcyl)))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
  have hcase2 : DefinablePred V fun ρ ↦
      ZFSet.pair (ρ 0) (zfNat 0) ∈ ρ 1 ∧
      snocSeq (ρ 0) (zfNat 0) ∈ dom (ρ 2) ∧
      apply (ρ 4) (snocSeq (ρ 0) (zfNat 0)) ∈ apply (ρ 4) (ρ 0) ∧
      apply (ρ 2) (ρ 0) = U \ apply (ρ 2) (snocSeq (ρ 0) (zfNat 0)) :=
    (tmem (DefTerm.pair (DefTerm.var 0) t0) (DefTerm.var 1)).and
      ((tmem (tsnoc (DefTerm.var 0) t0) (tdom (DefTerm.var 2))).and
        ((tmem (defTerm_apply (DefTerm.var 4) (tsnoc (DefTerm.var 0) t0))
            (defTerm_apply (DefTerm.var 4) (DefTerm.var 0))).and
          (teq (defTerm_apply (DefTerm.var 2) (DefTerm.var 0))
            (defTerm_sdiff tU (defTerm_apply (DefTerm.var 2) (tsnoc (DefTerm.var 0) t0))))))
  have hcase3 : DefinablePred V fun ρ ↦
      ZFSet.pair (ρ 0) (zfNat 1) ∈ ρ 1 ∧
      (∀ k ∈ ZFSet.omega.{u},
        snocSeq (ρ 0) k ∈ dom (ρ 2) ∧ apply (ρ 4) (snocSeq (ρ 0) k) ∈ apply (ρ 4) (ρ 0)) ∧
      apply (ρ 2) (ρ 0) =
        ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 2) (snocSeq (ρ 0) k)) U := by
    have hch : DefinablePred V fun ρ ↦
        ∀ k ∈ ZFSet.omega.{u},
          snocSeq (ρ 0) k ∈ dom (ρ 2) ∧ apply (ρ 4) (snocSeq (ρ 0) k) ∈ apply (ρ 4) (ρ 0) :=
      DefinablePred.ball_const hT hω
        ((tmem (tsnoc (DefTerm.var 1) (DefTerm.var 0)) (tdom (DefTerm.var 3))).and
          (tmem (defTerm_apply (DefTerm.var 5) (tsnoc (DefTerm.var 1) (DefTerm.var 0)))
            (defTerm_apply (DefTerm.var 5) (DefTerm.var 1))))
    have hsep : DefinablePred V fun ρ ↦
        apply (ρ 2) (ρ 0) =
          ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 2) (snocSeq (ρ 0) k)) U :=
      (DefinablePred.all
        ((tmem (DefTerm.var 0) (defTerm_apply (DefTerm.var 3) (DefTerm.var 1))).iff
          ((Delta0Pred.mem_const hU 0).toDefinable.and
            (DefinablePred.bex_const hT hω
              (tmem (DefTerm.var 1)
                (defTerm_apply (DefTerm.var 4) (tsnoc (DefTerm.var 2) (DefTerm.var 0)))))))).of_iff
        fun ρ hρ ↦ by
          have hm1 : apply (ρ 2) (ρ 0) ∈ V := apply_mem (hρ 2) (hρ 0)
          have hSsub : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u},
              t ∈ apply (ρ 2) (snocSeq (ρ 0) k)) U ⊆ U := ZFSet.sep_subset
          constructor
          · intro hall; refine ZFSet.ext fun t ↦ ?_
            by_cases ht : t ∈ V
            · rw [ZFSet.mem_sep]; exact hall t ht
            · exact ⟨fun h ↦ (ht (hT hm1 h)).elim, fun h ↦ (ht (hT hU (hSsub h))).elim⟩
          · intro he t _; simp only [envCons_zero, envCons_succ]; rw [he, ZFSet.mem_sep]
    exact (tmem (DefTerm.pair (DefTerm.var 0) t1) (DefTerm.var 1)).and (hch.and hsep)
  have hnode : DefinablePred V fun ρ ↦
      ∀ s ∈ dom (ρ 1),
        (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ ρ 0 ∧
          apply (ρ 1) s = cylSetOn U i j k) ∨
        (ZFSet.pair s (zfNat 0) ∈ ρ 0 ∧ snocSeq s (zfNat 0) ∈ dom (ρ 1) ∧
          apply (ρ 3) (snocSeq s (zfNat 0)) ∈ apply (ρ 3) s ∧
          apply (ρ 1) s = U \ apply (ρ 1) (snocSeq s (zfNat 0))) ∨
        (ZFSet.pair s (zfNat 1) ∈ ρ 0 ∧
          (∀ k ∈ ZFSet.omega.{u},
            snocSeq s k ∈ dom (ρ 1) ∧ apply (ρ 3) (snocSeq s k) ∈ apply (ρ 3) s) ∧
          apply (ρ 1) s =
            ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 1) (snocSeq s k)) U) :=
    (DefinablePred.all
      ((tmem (DefTerm.var 0) (tdom (DefTerm.var 2))).imp
        (hcase1.or (hcase2.or hcase3)))).of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun h s hs ↦ h s (hT (dom_mem (hρ 1)) hs) hs, fun h s _ hs ↦ h s hs⟩
  exact (hord.and (heFun.and (hrFun.and (hdomEq.and (hrank.and hnode))))).of_iff fun ρ _ ↦
    ⟨fun ⟨ho, he, hr, hd, hrm, hn⟩ ↦ ⟨ho, he, hr, hd, hrm, hn⟩,
     fun ⟨ho, he, hr, hd, hrm, hn⟩ ↦ ⟨ho, he, hr, hd, hrm, hn⟩⟩

/-- Helper: `sUnion` of a set of ordinals is an ordinal. -/
private theorem isOrdinal_sUnion_tools {O : ZFSet.{u}} (hO : ∀ α ∈ O, α.IsOrdinal) :
    (ZFSet.sUnion O).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩
  · obtain ⟨α, hα, hxα⟩ := ZFSet.mem_sUnion.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨α, hα, (hO α hα).isTransitive x hxα hy⟩
  · obtain ⟨α, hα, hxα⟩ := ZFSet.mem_sUnion.mp hx
    exact (ZFSet.isOrdinal_iff_forall_mem_isTransitive.mp ((hO α hα).mem hxα)).1 y hy hz

/-- Helper: `((a₁, b₁), (c₁, d₁))` injectivity. -/
private theorem pp_inj_tools {a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair c₁ d₁) =
      ZFSet.pair (ZFSet.pair a₂ b₂) (ZFSet.pair c₂ d₂)) :
    a₁ = a₂ ∧ b₁ = b₂ ∧ c₁ = c₂ ∧ d₁ = d₂ := by
  obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
  exact ⟨rfl, rfl, rfl, rfl⟩

set_option linter.longDeclaration false in
/-- `unionCode n F` evaluates to the `ω`-indexed union of the sets evaluated by `apply F k`. -/
theorem hasEval_unionCode {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    HasEval V U (zfNat n) (unionCode n F)
      (ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U) := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have hnm : zfNat.{u} n ∈ V := hT omega_mem (zfNat_mem_omega n)
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h1m : zfNat.{u} 1 ∈ V := hT omega_mem h1w
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have hPU := powersetIn_mem hU
  have hce_def := def_isCodeEval_tools (V := V) hU hnm
  let Wit (k w : ZFSet.{u}) : Prop :=
    ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      w = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
      IsCodeEval U (zfNat n) (apply F k) E α r ∧ ∅ ∈ dom E
  have hW_def : Definable2 V Wit := by
    have hce_app : DefinablePred V fun ρ ↦
        IsCodeEval U (zfNat n) (apply F (ρ 3)) (ρ 2) (ρ 1) (ρ 0) :=
      (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 3)).graph.and
        (hce_def.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1))).of_iff fun ρ hρ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, he, hc⟩ ↦ he ▸ hc,
          fun hc ↦ ⟨apply F (ρ 3), apply_mem hF (hρ 3), rfl, hc⟩⟩
    have hw_eq : DefinablePred V fun ρ ↦
        ρ 4 = ZFSet.pair (ZFSet.pair (apply F (ρ 3)) (ρ 2)) (ZFSet.pair (ρ 1) (ρ 0)) :=
      (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 3)).graph.and
        (DefinablePred.ex ((DefTerm.pair (DefTerm.pair (DefTerm.var 0) (DefTerm.var 3))
          (DefTerm.pair (DefTerm.var 2) (DefTerm.var 1))).graph.and
          (Delta0Pred.eq hN 6 0).toDefinable)))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, e1, _, _, e2, e3⟩ ↦ e3.trans (e2.trans (by rw [e1])),
          fun he ↦ ⟨apply F (ρ 3), apply_mem hF (hρ 3), rfl, ρ 4, hρ 4, he, rfl⟩⟩
    have h0d : DefinablePred V fun ρ ↦ ∅ ∈ dom (ρ 2) :=
      (DefinablePred.ex ((Delta0Pred.eq_const h0m 0).toDefinable.and
        (DefinablePred.ex (Delta0Pred.pair_mem hT hN 1 0 4).toDefinable))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, rfl, w, _, hw⟩ ↦ mem_dom.mpr ⟨w, hw⟩,
          fun hd ↦ let ⟨w, hw⟩ := mem_dom.mp hd
            ⟨∅, h0m, rfl, w, (pair_lr_mem_tools (hT (hρ 2) hw)).2, hw⟩⟩
    exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
      (hw_eq.and (hce_app.and h0d))))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, Wit]
  obtain ⟨Wset, hWm, hW⟩ := collection_of_definable hW_def omega_mem fun k hk ↦ by
    obtain ⟨_, _, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩ := hev k hk
    exact ⟨ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r),
      pair_mem (pair_mem (apply_mem hF (hT omega_mem hk)) hEm) (pair_mem hαm hrm),
      E, hEm, α, hαm, r, hrm, rfl, hce, hd0⟩
  obtain ⟨wf, hwfm, _, hwf⟩ := exists_selector_of_definable omega_mem hWm hW_def hW
  have hα_def : Definable2 V fun k α ↦
      ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) :=
    (DefinablePred.ex (DefinablePred.ex
      (DefinablePred.ex ((defTerm_apply (DefTerm.const hwfm) (DefTerm.var 2)).graph.and
        (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 3)).graph.and
          (DefinablePred.ex ((DefTerm.pair (DefTerm.pair (DefTerm.var 0) (DefTerm.var 3))
            (DefTerm.pair (DefTerm.var 5) (DefTerm.var 2))).graph.and
            (Delta0Pred.eq hN 2 0).toDefinable)))))))).of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun E ↦ and_congr_right fun hEm ↦
        exists_congr fun r ↦ and_congr_right fun hrm ↦
        ⟨fun ⟨_, _, e1, _, _, e2, _, _, e3, e4⟩ ↦ e1.symm.trans (e4.trans (e3.trans (by rw [e2]))),
         fun he ↦ ⟨apply wf (ρ 0), apply_mem hwfm (hρ 0), rfl,
           apply F (ρ 0), apply_mem hF (hρ 0), rfl,
           apply wf (ρ 0), apply_mem hwfm (hρ 0), he, rfl⟩⟩
  obtain ⟨Uα, hUαm, hUα⟩ := collection_of_definable hα_def omega_mem fun k hk ↦ by
    obtain ⟨E, hEm, α, hαm, r, hrm, he, -⟩ := hwf k hk
    exact ⟨α, hαm, E, hEm, r, hrm, he⟩
  let Ords := ZFSet.sep ZFSet.IsOrdinal Uα
  have hOrds_m : Ords ∈ V := sep_mem_of_definable def_isOrdinal_tools hUαm
  let β := ZFSet.sUnion Ords
  have hβm : β ∈ V := sUnion_mem hOrds_m
  have hβord : β.IsOrdinal := isOrdinal_sUnion_tools fun _ h ↦ (ZFSet.mem_sep.mp h).2
  have hα_sub : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      α.IsOrdinal → α ⊆ β := fun hk he haord ↦ by
    obtain ⟨α', hα'U, E', -, r', -, he'⟩ := hUα _ hk
    obtain ⟨-, -, hαeq, -⟩ := pp_inj_tools (he.symm.trans he')
    subst hαeq
    exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr ⟨hα'U, haord⟩, hx⟩
  have hval_eq : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      IsCodeEval U (zfNat n) (apply F k) E α r → ∅ ∈ dom E → apply E ∅ = A k := by
    intro k E α r hk _ hce hd0
    obtain ⟨_, hdetk, E', -, α', -, r', -, hce', hd0', hAk⟩ := hev k hk
    rw [← hAk]; exact hce.eq_on hdetk hce' hd0 hd0'
  have hE_sub : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      IsCodeEval U (zfNat n) (apply F k) E α r → E ∈ V →
      E ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn V U) := by
    intro k E α r hk hce hEm z hz
    obtain ⟨s, y, rfl⟩ := hce.eFun.1 z hz
    have hsd := mem_dom.mpr ⟨y, hz⟩
    have hys : y = apply E s := (apply_eq_of_mem hce.eFun hz).symm
    have hyU : apply E s ⊆ U := by
      rcases hce.node s hsd with ⟨_, -, _, -, _, -, -, he⟩ | ⟨-, -, -, he⟩ | ⟨-, -, he⟩
      · rw [he]; exact ZFSet.sep_subset
      · rw [he]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
      · rw [he]; exact ZFSet.sep_subset
    exact ZFSet.pair_mem_prod.mpr
      ⟨dom_sub_finSeqs_tools (hsub k hk) hce hsd,
        hys ▸ (mem_powersetIn hU).mpr ⟨apply_mem hEm (hT (dom_mem hEm) hsd), hyU⟩⟩
  have hr_sub : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      IsCodeEval U (zfNat n) (apply F k) E α r → α ⊆ β →
      r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) β := by
    intro k E α r hk hce hαβ z hz
    obtain ⟨s, γ, rfl⟩ := hce.rFun.1 z hz
    have hsd := hce.dom_eq ▸ mem_dom.mpr ⟨γ, hz⟩
    exact ZFSet.pair_mem_prod.mpr
      ⟨dom_sub_finSeqs_tools (hsub k hk) hce hsd,
        hαβ ((apply_eq_of_mem hce.rFun hz) ▸ hce.rank_mem s hsd)⟩
  let Aset := ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U
  have hAm : Aset ∈ V := by
    have hdef : Definable1 V fun t ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
        t ∈ apply E ∅ := by
      have hterm : DefinablePred V fun ρ ↦
          apply wf (ρ 3) = ZFSet.pair (ZFSet.pair (apply F (ρ 3)) (ρ 2)) (ZFSet.pair (ρ 1) (ρ 0)) :=
        (DefinablePred.ex ((defTerm_apply (DefTerm.const hwfm) (DefTerm.var 3)).graph.and
          (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 4)).graph.and
            (DefinablePred.ex ((DefTerm.pair (DefTerm.pair (DefTerm.var 0) (DefTerm.var 4))
              (DefTerm.pair (DefTerm.var 3) (DefTerm.var 2))).graph.and
              (Delta0Pred.eq hN 2 0).toDefinable)))))).of_iff fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨_, _, e1, _, _, e2, _, _, e3, e4⟩ ↦
              e1.symm.trans (e4.trans (e3.trans (by rw [e2]))),
            fun he ↦ ⟨apply wf (ρ 3), apply_mem hwfm (hρ 3), rfl,
              apply F (ρ 3), apply_mem hF (hρ 3), rfl,
              apply wf (ρ 3), apply_mem hwfm (hρ 3), he, rfl⟩⟩
      have hmem0 : DefinablePred V fun ρ ↦ ρ 4 ∈ apply (ρ 2) ∅ :=
        (DefinablePred.ex ((defTerm_apply (DefTerm.var 2) (DefTerm.const h0m)).graph.and
          (Delta0Pred.mem hN 5 0).toDefinable)).of_iff fun ρ hρ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
            fun hm ↦ ⟨apply (ρ 2) ∅, apply_mem (hρ 2) h0m, rfl, hm⟩⟩
      exact (DefinablePred.bex_const hT omega_mem
        (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (hterm.and hmem0))))).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    have heq : Aset = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
        t ∈ apply E ∅) U := by
      ext t; simp only [Aset, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
      constructor
      · intro ht
        obtain ⟨E, hEm, α, hαm, r, hrm, he, hce, hd0⟩ := hwf k hk
        exact ⟨E, hEm, α, hαm, r, hrm, he, (hval_eq hk he hce hd0).symm ▸ ht⟩
      · rintro ⟨E, -, α, -, r, -, he, ht⟩
        obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, hd0₀⟩ := hwf k hk
        obtain ⟨-, hE0, hα0, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
        subst hE0; subst hα0; subst hr0
        exact (hval_eq hk he₀ hce₀ hd0₀) ▸ ht
    rw [heq]; exact sep_mem_of_definable hdef hU
  let shiftJoin (slot : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (Cod : ZFSet.{u}) :=
    ZFSet.sep (fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ Cod,
        ZFSet.pair t y ∈ slot E α r ∧ w = ZFSet.pair (consSeq k t) y)
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) Cod)
  let E' := insert (ZFSet.pair ∅ Aset) (shiftJoin (fun E _ _ ↦ E) (powersetIn V U))
  let r' := insert (ZFSet.pair ∅ β) (shiftJoin (fun _ _ r ↦ r) β)
  have hshift_mem : ∀ (pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) {Cod : ZFSet.{u}},
      Cod ∈ V → (DefinablePred V fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ pick (ρ 4) (ρ 3) (ρ 2)) →
      shiftJoin pick Cod ∈ V := by
    intro pick Cod hCod hpm
    have hwf_eq : DefinablePred V fun ρ ↦
        apply wf (ρ 5) = ZFSet.pair (ZFSet.pair (apply F (ρ 5)) (ρ 4)) (ZFSet.pair (ρ 3) (ρ 2)) :=
      (DefinablePred.ex ((defTerm_apply (DefTerm.const hwfm) (DefTerm.var 5)).graph.and
        (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 6)).graph.and
          (DefinablePred.ex ((DefTerm.pair (DefTerm.pair (DefTerm.var 0) (DefTerm.var 6))
            (DefTerm.pair (DefTerm.var 5) (DefTerm.var 4))).graph.and
            (Delta0Pred.eq hN 2 0).toDefinable)))))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, e1, _, _, e2, _, _, e3, e4⟩ ↦
            e1.symm.trans (e4.trans (e3.trans (by rw [e2]))),
          fun he ↦ ⟨apply wf (ρ 5), apply_mem hwfm (hρ 5), rfl,
            apply F (ρ 5), apply_mem hF (hρ 5), rfl,
            apply wf (ρ 5), apply_mem hwfm (hρ 5), he, rfl⟩⟩
    have hweq : DefinablePred V fun ρ ↦ ρ 6 = ZFSet.pair (consSeq (ρ 5) (ρ 1)) (ρ 0) :=
      (DefinablePred.ex ((def_consSeq.reindex fun | 0 => 0 | 1 => 6 | _ => 2).and
        (Delta0Pred.isPair hT hN 0 1 7).toDefinable)).of_iff fun ρ hρ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, hc, hp⟩ ↦ hc ▸ hp,
          fun hp ↦ ⟨consSeq (ρ 5) (ρ 1), consSeq_mem (hρ 5) (hρ 1), rfl, hp⟩⟩
    have hdef : Definable1 V fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ Cod,
          ZFSet.pair t y ∈ pick E α r ∧ w = ZFSet.pair (consSeq k t) y :=
      (DefinablePred.bex_const hT omega_mem
        (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
          (DefinablePred.bex_const hT hFS
            (DefinablePred.bex_const hT hCod
              (hwf_eq.and (hpm.and hweq)))))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact exists_congr fun k ↦ and_congr_right fun _ ↦
          exists_congr fun E ↦ and_congr_right fun _ ↦
          exists_congr fun α ↦ and_congr_right fun _ ↦
          exists_congr fun r ↦ and_congr_right fun _ ↦
          ⟨fun ⟨t, ht, y, hy, hw, hp, he⟩ ↦ ⟨hw, t, ht, y, hy, hp, he⟩,
           fun ⟨hw, t, ht, y, hy, hp, he⟩ ↦ ⟨t, ht, y, hy, hw, hp, he⟩⟩
    exact sep_mem_of_definable hdef (prod_mem hFS hCod)
  have hE'm : E' ∈ V := insert_mem (pair_mem h0m hAm)
    (hshift_mem (fun E _ _ ↦ E) hPU (Delta0Pred.pair_mem hT hN 1 0 4).toDefinable)
  have hr'm : r' ∈ V := insert_mem (pair_mem h0m hβm)
    (hshift_mem (fun _ _ r ↦ r) hβm (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable)
  have hC'det : IsDetCode (unionCode n F) := by
    intro s l₁ l₂ h1 h2
    rcases (mem_unionCode hsub).mp h1 with e1 | ⟨k₁, hk₁, t₁, y₁, ht₁, he₁⟩ <;>
    rcases (mem_unionCode hsub).mp h2 with e2 | ⟨k₂, hk₂, t₂, y₂, ht₂, he₂⟩
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · exact (consSeq_ne_empty k₂ t₂
        ((ZFSet.pair_inj.mp he₂).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · exact (consSeq_ne_empty k₁ t₁
        ((ZFSet.pair_inj.mp he₁).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨hsk₁, hl₁⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hsk₂, hl₂⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨rfl, rfl⟩ := consSeq_inj hk₁ hk₂
        (ZFSet.pair_mem_prod.mp (hsub k₁ hk₁ ht₁)).1
        (ZFSet.pair_mem_prod.mp (hsub k₂ hk₂ ht₂)).1 (hsk₁.symm.trans hsk₂)
      rw [hl₁, hl₂]; exact (hev k₁ hk₁).2.1 t₁ y₁ y₂ ht₁ ht₂
  have hjoin_fn : ∀ (pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (Cod v : ZFSet.{u}),
      (∀ k ∈ ZFSet.omega.{u}, ∀ E α r,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
        IsFunction (pick E α r)) →
      IsFunction (insert (ZFSet.pair ∅ v) (shiftJoin pick Cod)) := by
    intro pick Cod v hpf
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e ▸ ⟨_, _, rfl⟩)
      (fun h ↦ let ⟨a, _, b, _, e⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset h); ⟨a, b, e⟩),
      fun a b₁ b₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨_, k, -, _, -, _, -, _, -, -, t, -, _, -, -, hw⟩ := ZFSet.mem_sep.mp s2
      exact (consSeq_ne_empty k t
        ((ZFSet.pair_inj.mp hw).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨_, k, -, _, -, _, -, _, -, -, t, -, _, -, -, hw⟩ := ZFSet.mem_sep.mp s1
      exact (consSeq_ne_empty k t
        ((ZFSet.pair_inj.mp hw).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨_, k₁, hk₁, E₁, -, α₁, -, r₁, -, he₁, t₁, ht₁, y₁, -, hp₁, hw₁⟩ :=
        ZFSet.mem_sep.mp s1
      obtain ⟨_, k₂, hk₂, E₂, -, α₂, -, r₂, -, he₂, t₂, ht₂, y₂, -, hp₂, hw₂⟩ :=
        ZFSet.mem_sep.mp s2
      obtain ⟨rfl, rfl⟩ := consSeq_inj hk₁ hk₂ ht₁ ht₂
        ((ZFSet.pair_inj.mp hw₁).1.symm.trans (ZFSet.pair_inj.mp hw₂).1)
      obtain ⟨-, hE, hα, hr⟩ := pp_inj_tools (he₁.symm.trans he₂)
      subst hE; subst hα; subst hr
      rw [(ZFSet.pair_inj.mp hw₁).2, (ZFSet.pair_inj.mp hw₂).2]
      exact (hpf k₁ hk₁ E₁ α₁ r₁ he₁).2 t₁ y₁ y₂ hp₁ hp₂
  have hE'f : IsFunction E' := hjoin_fn (fun E _ _ ↦ E) (powersetIn V U) Aset
    fun k hk E α r he ↦ by
      obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, hE, -, -⟩ := pp_inj_tools (he.symm.trans he₀)
      exact hE ▸ hce₀.eFun
  have hr'f : IsFunction r' := hjoin_fn (fun _ _ r ↦ r) β β
    fun k hk E α r he ↦ by
      obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, -, -, hr⟩ := pp_inj_tools (he.symm.trans he₀)
      exact hr ▸ hce₀.rFun
  have hE's : ∀ {k E α r t}, k ∈ ZFSet.omega.{u} → E ∈ V → α ∈ V → r ∈ V →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      IsCodeEval U (zfNat n) (apply F k) E α r → t ∈ dom E →
      consSeq k t ∈ dom E' ∧ apply E' (consSeq k t) = apply E t := by
    intro k E α r t hk hEm hαm hrm he hce ht
    obtain ⟨htf, hyU⟩ := ZFSet.pair_mem_prod.mp (hE_sub hk hce hEm (pair_apply_mem hce.eFun ht))
    have hmem : ZFSet.pair (consSeq k t) (apply E t) ∈ E' :=
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf hk, hyU⟩,
          k, hk, E, hEm, α, hαm, r, hrm, he, t, htf, apply E t, hyU,
          pair_apply_mem hce.eFun ht, rfl⟩)
    exact ⟨mem_dom.mpr ⟨_, hmem⟩, apply_eq_of_mem hE'f hmem⟩
  have hr's : ∀ {k E α r t}, k ∈ ZFSet.omega.{u} → E ∈ V → α ∈ V → r ∈ V →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      IsCodeEval U (zfNat n) (apply F k) E α r → t ∈ dom E →
      consSeq k t ∈ dom r' ∧ apply r' (consSeq k t) = apply r t := by
    intro k E α r t hk hEm hαm hrm he hce ht
    have htr : t ∈ dom r := hce.dom_eq.symm ▸ ht
    obtain ⟨htf, hyβ⟩ := ZFSet.pair_mem_prod.mp
      (hr_sub hk hce (hα_sub hk he hce.ord) (pair_apply_mem hce.rFun htr))
    have hmem : ZFSet.pair (consSeq k t) (apply r t) ∈ r' :=
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf hk, hyβ⟩,
          k, hk, E, hEm, α, hαm, r, hrm, he, t, htf, apply r t, hyβ,
          pair_apply_mem hce.rFun htr, rfl⟩)
    exact ⟨mem_dom.mpr ⟨_, hmem⟩, apply_eq_of_mem hr'f hmem⟩
  have hdomE' : ∀ s, s ∈ dom E' ↔ s = ∅ ∨ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
      ∃ t ∈ dom E, s = consSeq k t := by
    intro s; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hs
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨_, k, hk, E, hEm, α, hαm, r, hrm, he, t, -, _, -, hp, hw⟩ := ZFSet.mem_sep.mp hs
        exact .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t,
          mem_dom.mpr ⟨y, (ZFSet.pair_inj.mp hw).2 ▸ hp⟩, (ZFSet.pair_inj.mp hw).1⟩
    · rintro (rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩)
      · exact ⟨Aset, ZFSet.mem_insert _ _⟩
      · obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, -⟩ := hwf k hk
        obtain ⟨-, hE0, hα0, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
        subst hE0; subst hα0; subst hr0
        exact mem_dom.mp (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).1
  have hdomr' : dom r' = dom E' := ZFSet.ext fun s ↦ by
    rw [hdomE', mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hs
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨_, k, hk, E, hEm, α, hαm, r, hrm, he, t, -, _, -, hp, hw⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
        obtain ⟨-, hE0, -, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
        exact .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t,
          by rw [hE0, ← hce₀.dom_eq, ← hr0]; exact mem_dom.mpr ⟨y, (ZFSet.pair_inj.mp hw).2 ▸ hp⟩,
          (ZFSet.pair_inj.mp hw).1⟩
    · rintro (rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩)
      · exact ⟨β, ZFSet.mem_insert _ _⟩
      · obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, -⟩ := hwf k hk
        obtain ⟨-, hE0, hα0, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
        subst hE0; subst hα0; subst hr0
        exact mem_dom.mp (hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).1
  refine ⟨unionCode_sub_codeBase n F, hC'det, E', hE'm, insert β β, insert_mem hβm hβm, r', hr'm,
    ⟨ZFSet.isOrdinal_succ hβord, hE'f, hr'f, hdomr', ?_, ?_⟩,
    (hdomE' ∅).mpr (.inl rfl), apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)⟩
  · intro s hs
    rcases (hdomE' s).mp hs with rfl | ⟨k, hk, E, -, α, -, r, -, he, t, ht, rfl⟩
    · rw [apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]; exact ZFSet.mem_insert β β
    · obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, hE0, hα0, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
      subst hE0; subst hα0; subst hr0
      rw [(hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2]
      exact ZFSet.mem_insert_of_mem β (hα_sub hk he₀ hce₀.ord (hce₀.rank_mem t ht))
  · intro s hs
    rcases (hdomE' s).mp hs with rfl | ⟨k, hk, E, -, α, -, r, -, he, t, ht, rfl⟩
    · right; right
      refine ⟨ZFSet.mem_insert _ _, fun k hk ↦ ?_, ?_⟩
      · obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, hd0₀⟩ := hwf k hk
        rw [← consSeq_empty_eq_snocSeq]
        exact ⟨(hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hd0₀).1,
          by rw [(hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hd0₀).2,
               apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]
             exact hα_sub hk he₀ hce₀.ord (hce₀.rank_mem ∅ hd0₀)⟩
      · rw [apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)]
        refine ZFSet.ext fun x ↦ ?_
        simp only [Aset, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, hd0₀⟩ := hwf k hk
        rw [← consSeq_empty_eq_snocSeq, (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hd0₀).2,
          hval_eq hk he₀ hce₀ hd0₀]
    · obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, hE0, hα0, hr0⟩ := pp_inj_tools (he.symm.trans he₀)
      subst hE0; subst hα0; subst hr0
      have htf := dom_sub_finSeqs_tools (hsub k hk) hce₀ ht
      rcases hce₀.node t ht with
        ⟨i, hi, j, hj, m, hm, hc, hEt⟩ | ⟨hc, hsn, hlt, hEt⟩ | ⟨hc, hsn, hEt⟩
      · left
        exact ⟨i, hi, j, hj, m, hm,
          (mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          by rw [(hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2, hEt]⟩
      · right; left
        refine ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0)]
             exact (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hsn).1,
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0),
               (hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hsn).2,
               (hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2]; exact hlt,
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0),
               (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ hsn).2,
               (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2]; exact hEt⟩
      · right; right
        refine ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          fun m hm ↦ by
            rw [← consSeq_snocSeq htf hk hm]
            exact ⟨(hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ (hsn m hm).1).1,
              by rw [(hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ (hsn m hm).1).2,
                   (hr's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2]; exact (hsn m hm).2⟩,
          by rw [(hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ ht).2, hEt]; congr 1; ext x
             exact exists_congr fun m ↦ and_congr_right fun hm ↦ by
               rw [← consSeq_snocSeq htf hk hm,
                 (hE's hk hEm₀ hαm₀ hrm₀ he₀ hce₀ (hsn m hm).1).2]⟩

/-- `evalCodeOn` on `unionCode n F`. -/
theorem evalCodeOn_unionCode {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    evalCodeOn U (zfNat n) (unionCode n F) =
      ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ evalCodeOn U (zfNat n) (apply F k)) U := by
  rw [evalCodeOn_of_hasEval (hasEval_unionCode hU hF hsub hev)]
  ext t; simp only [ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
    rw [evalCodeOn_of_hasEval (hev k hk)]

/-- Countable-intersection code via De Morgan's law. -/
def interCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  negCode (unionCode n (ZFSet.pairSep (fun k C ↦ C = negCode (apply F k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))))

/-- Helper: definability of `C = negCode (apply F k)`. -/
private theorem def_eq_negCode_apply_tools {F : ZFSet.{u}} (hF : F ∈ V) :
    Definable2 V fun k C ↦ C = negCode (apply F k) := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have hmemFk : DefinablePred V fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ apply F (ρ 3) :=
    (DefinablePred.ex ((defTerm_apply (DefTerm.const hF) (DefTerm.var 3)).graph.and
      (Delta0Pred.pair_mem hT hN 2 1 0).toDefinable)).of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
        fun hm ↦ ⟨apply F (ρ 3), apply_mem hF (hρ 3), rfl, hm⟩⟩
  have hdef : Definable2 V fun k C ↦ ∀ w ∈ V, w ∈ C ↔
      w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ V, w = ZFSet.pair s' lbl ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
          ZFSet.pair s lbl ∈ apply F k := by
    have h0eq : DefinablePred V fun ρ ↦ ρ 0 = ZFSet.pair ∅ (zfNat 0) :=
      (DefinablePred.ex ((Delta0Pred.eq_const h0m 0).toDefinable.and
        (Delta0Pred.isPair hT hN 0 0 1).toDefinable)).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, rfl, hp⟩ ↦ hp, fun hp ↦ ⟨∅, h0m, rfl, hp⟩⟩
    have hcons : DefinablePred V fun ρ ↦ ρ 2 = consSeq (zfNat 0) (ρ 0) :=
      (DefinablePred.ex ((Delta0Pred.eq_const h0m 0).toDefinable.and
        (def_consSeq.reindex fun | 0 => 3 | 1 => 0 | _ => 1))).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨zfNat 0, h0m, rfl, h⟩⟩
    have hsh : DefinablePred V fun ρ ↦
        ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ V, ρ 0 = ZFSet.pair s' lbl ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
            ZFSet.pair s lbl ∈ apply F (ρ 1) :=
      (DefinablePred.bex_const hT hFS
        (DefinablePred.ex
          ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hFS
              (hcons.and (hmemFk.reindex fun | 0 => 1 | 1 => 0 | _ => 4)))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    exact DefinablePred.all ((Delta0Pred.mem hN 0 2).toDefinable.iff (h0eq.or hsh))
  exact hdef.of_iff fun ρ hρ ↦ by
    have hnm : negCode (apply F (ρ 0)) ∈ V := negCode_mem (apply_mem hF (hρ 0))
    have hiff : ∀ w, w ∈ negCode (apply F (ρ 0)) ↔
        w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ V, w = ZFSet.pair s' lbl ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
            ZFSet.pair s lbl ∈ apply F (ρ 0) := fun w ↦ by
      rw [negCode, ZFSet.mem_insert_iff, shiftCode, ZFSet.mem_pairSep]
      refine or_congr_right
        ⟨fun ⟨s', hs', lbl, hlbl, hw, hrest⟩ ↦
          ⟨s', hs', lbl, hT (ran_mem (apply_mem hF (hρ 0))) hlbl, hw, hrest⟩,
         fun ⟨s', hs', lbl, _, hw, s, hs, hcs, hm⟩ ↦
          ⟨s', hs', lbl, mem_ran.mpr ⟨s, hm⟩, hw, s, hs, hcs, hm⟩⟩
    constructor
    · intro hall; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hiff w).symm
      · exact ⟨fun h ↦ (hw (hT (hρ 1) h)).elim, fun h ↦ (hw (hT hnm h)).elim⟩
    · intro he w _; rw [he]; exact hiff w

/-- `interCode V n F` belongs to `V` when `F ∈ V`. -/
theorem interCode_mem (n : ℕ) {F : ZFSet.{u}} (hF : F ∈ V) : interCode V n F ∈ V :=
  negCode_mem (unionCode_mem n
    (pairSep_mem (def_eq_negCode_apply_tools hF) omega_mem
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))))

/-- `interCode V n F ⊆ codeBase (zfNat n)`. -/
theorem interCode_sub_codeBase (n : ℕ) (F : ZFSet.{u}) :
    interCode V n F ⊆ codeBase (zfNat n) :=
  negCode_sub_codeBase (unionCode_sub_codeBase n _)

/-- `interCode V n F` evaluates to the `ω`-indexed intersection of `apply F k`. -/
theorem hasEval_interCode {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    HasEval V U (zfNat n) (interCode V n F)
      (ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k) U) := by
  have hcb := codeBase_mem (V := V) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  let G := ZFSet.pairSep (fun k C ↦ C = negCode (apply F k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hGm : G ∈ V := pairSep_mem (def_eq_negCode_apply_tools hF) omega_mem (powersetIn_mem hcb)
  have hGf : IsFunction G :=
    ⟨fun z hz ↦ by obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦
      (pair_mem_pairSep_iff.mp h1).2.2.trans (pair_mem_pairSep_iff.mp h2).2.2.symm⟩
  have hGapp : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → apply G k = negCode (apply F k) :=
    fun {k} hk ↦ apply_eq_of_mem hGf (pair_mem_pairSep_iff.mpr
      ⟨hk, (mem_powersetIn hcb).mpr
        ⟨negCode_mem (apply_mem hF (TransitiveModel.trans omega_mem hk)),
          negCode_sub_codeBase (hsub k hk)⟩, rfl⟩)
  have hu := hasEval_unionCode hU hGm
    (fun k hk ↦ by rw [hGapp hk]; exact negCode_sub_codeBase (hsub k hk))
    (fun k hk ↦ by rw [hGapp hk]; exact hasEval_negCode hU (hev k hk))
  have hn := hasEval_negCode hU hu
  have heq : U \ ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ U \ A k) U =
      ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k) U := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
    exact ⟨fun ⟨ht, hno⟩ ↦ ⟨ht, fun k hk ↦ by by_contra h; exact hno ⟨ht, k, hk, ht, h⟩⟩,
      fun ⟨ht, hall⟩ ↦ ⟨ht, fun ⟨_, k, hk, _, h⟩ ↦ h (hall k hk)⟩⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `interCode V n F`. -/
theorem evalCodeOn_interCode {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    evalCodeOn U (zfNat n) (interCode V n F) =
      ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ evalCodeOn U (zfNat n) (apply F k)) U := by
  rw [evalCodeOn_of_hasEval (hasEval_interCode hU hF hsub hev)]
  ext t; simp only [ZFSet.mem_sep]
  exact and_congr_right fun _ ↦ forall₂_congr fun k hk ↦ by
    rw [evalCodeOn_of_hasEval (hev k hk)]

/-- Binary union code `C₁ ∪ C₂` (model-independent). -/
def pairUnionCode (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 1))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n),
        z = ZFSet.pair (consSeq k s) lbl ∧
        ((k = zfNat 0 ∧ ZFSet.pair s lbl ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s lbl ∈ C₂)))
      (codeBase (zfNat n)))

/-- `pairUnionCode n C₁ C₂` belongs to `V` when `C₁, C₂ ∈ V`. -/
theorem pairUnionCode_mem (n : ℕ) {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V) :
    pairUnionCode n C₁ C₂ ∈ V := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have h1 : zfNat.{u} 1 ∈ V := hT omega_mem (zfNat_mem_omega 1)
  have h0 : zfNat.{u} 0 ∈ V := empty_mem V
  have hcb := codeBase_mem (V := V) (hT omega_mem (zfNat_mem_omega n))
  have hfs := finSeqs_mem_of_mem (M := V) omega_mem
  have hcl := codeLabel_mem (V := V) (hT omega_mem (zfNat_mem_omega n))
  have hdef : Definable1 V fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n), ∃ s' ∈ V, s' = consSeq k s ∧
        z = ZFSet.pair s' lbl ∧
        ((k = zfNat 0 ∧ ZFSet.pair s lbl ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s lbl ∈ C₂)) :=
    (DefinablePred.bex_const hT omega_mem
      (DefinablePred.bex_const hT hfs
        (DefinablePred.bex_const hT hcl
          (DefinablePred.ex
            ((def_consSeq.reindex fun | 0 => 0 | 1 => 3 | _ => 2).and
              ((Delta0Pred.isPair hT hN 0 1 4).toDefinable.and
                (((Delta0Pred.eq_const h0 3).and
                    (Delta0Pred.pair_mem_const hT hN hC₁ 2 1)).toDefinable.or
                  ((Delta0Pred.eq_const h0 3).not.and
                    (Delta0Pred.pair_mem_const hT hN hC₂ 2 1)).toDefinable))))))).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  exact insert_mem (pair_mem h0 h1) (sep_mem_of_definable (hdef.of_iff fun _ _ ↦
    exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun lbl ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, hcs, hz, hd⟩ ↦ ⟨hcs ▸ hz, hd⟩,
       fun ⟨hz, hd⟩ ↦ ⟨consSeq k s, consSeq_mem (hT omega_mem hk) (hT hfs hs), rfl, hz, hd⟩⟩) hcb)

open Classical in
/-- `pairUnionCode` equals `unionCode` of the two-branch family inside `V`. -/
private theorem pairUnionCode_eq_unionCode {n : ℕ} {C₁ C₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (hS₁ : C₁ ⊆ codeBase (zfNat n)) (hS₂ : C₂ ⊆ codeBase (zfNat n)) :
    let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    pairUnionCode n C₁ C₂ = unionCode n F ∧
      F ∈ V ∧
      (∀ k ∈ ZFSet.omega.{u}, apply F k = if k = zfNat 0 then C₁ else C₂) := by
  have hcb := codeBase_mem (V := V) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem (by zfdef_auto) omega_mem (powersetIn_mem hcb)
  have hFf : IsFunction F :=
    ⟨fun z hz ↦ by obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦ by
      rcases (pair_mem_pairSep_iff.mp h1).2.2 with ⟨rfl, rfl⟩ | ⟨h1n, rfl⟩ <;>
      rcases (pair_mem_pairSep_iff.mp h2).2.2 with ⟨h2e, rfl⟩ | ⟨h2n, rfl⟩
      · rfl
      · exact (h2n rfl).elim
      · exact (h1n h2e).elim
      · rfl⟩
  have hFapp : ∀ k ∈ ZFSet.omega.{u}, apply F k = if k = zfNat 0 then C₁ else C₂ := fun k hk ↦ by
    by_cases h0 : k = zfNat 0
    · rw [ite_eq_left h0]
      exact apply_eq_of_mem hFf (pair_mem_pairSep_iff.mpr
        ⟨hk, (mem_powersetIn hcb).mpr ⟨hC₁, hS₁⟩, .inl ⟨h0, rfl⟩⟩)
    · rw [ite_eq_right h0]
      exact apply_eq_of_mem hFf (pair_mem_pairSep_iff.mpr
        ⟨hk, (mem_powersetIn hcb).mpr ⟨hC₂, hS₂⟩, .inr ⟨h0, rfl⟩⟩)
  refine ⟨?_, hFm, hFapp⟩
  ext z; rw [pairUnionCode, unionCode, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff]
  refine or_congr_right ?_
  simp only [ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
    exists_congr fun s ↦ and_congr_right fun _ ↦
    exists_congr fun lbl ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ ?_
  rw [hFapp k hk]
  by_cases h0 : k = zfNat 0 <;> simp [h0]

/-- `pairUnionCode` evaluates to `A₁ ∪ A₂`. -/
theorem hasEval_pairUnionCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    HasEval V U (zfNat n) (pairUnionCode n C₁ C₂) (A₁ ∪ A₂) := by
  classical
  obtain ⟨heq_code, hFm, hFapp⟩ := pairUnionCode_eq_unionCode hC₁ hC₂ he₁.1 he₂.1
  rw [heq_code]
  have hu := hasEval_unionCode hU hFm
    (fun k hk ↦ by
      rw [hFapp k hk]
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0]; exact he₁.1
      · rw [ite_eq_right h0]; exact he₂.1)
    (A := fun k ↦ if k = zfNat 0 then A₁ else A₂)
    (fun k hk ↦ by
      rw [hFapp k hk]
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0, ite_eq_left h0]; exact he₁
      · rw [ite_eq_right h0, ite_eq_right h0]; exact he₂)
  have hsub_t : ∀ {C' A' : ZFSet.{u}}, HasEval V U (zfNat n) C' A' → A' ⊆ U := by
    intro C' A' he x hx
    obtain ⟨_, _, E, -, _, -, _, -, hce, hd0, hA⟩ := he
    rw [← hA] at hx
    rcases hce.node ∅ hd0 with ⟨_, -, _, -, _, -, -, hE⟩ | ⟨-, -, -, hE⟩ | ⟨-, -, hE⟩
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
  have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ if k = zfNat 0 then A₁ else A₂) U =
      A₁ ∪ A₂ := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_sep, ZFSet.mem_union]; constructor
    · rintro ⟨_, k, _, ht⟩
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0] at ht; exact .inl ht
      · rw [ite_eq_right h0] at ht; exact .inr ht
    · rintro (h1 | h2)
      · exact ⟨hsub_t he₁ h1, zfNat 0, zfNat_mem_omega 0, by rw [ite_eq_left rfl]; exact h1⟩
      · exact ⟨hsub_t he₂ h2, zfNat 1, zfNat_mem_omega 1,
          by rw [ite_eq_right (zfNat_ne_of_ne (by decide : 1 ≠ 0))]; exact h2⟩
  rwa [heq] at hu

/-- `evalCodeOn` on `pairUnionCode`. -/
theorem evalCodeOn_pairUnionCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    evalCodeOn U (zfNat n) (pairUnionCode n C₁ C₂) =
      evalCodeOn U (zfNat n) C₁ ∪ evalCodeOn U (zfNat n) C₂ := by
  rw [evalCodeOn_of_hasEval (hasEval_pairUnionCode hU hC₁ hC₂ he₁ he₂),
    evalCodeOn_of_hasEval he₁, evalCodeOn_of_hasEval he₂]

/-- Binary intersection code `C₁ ∩ C₂` (model-independent). -/
def pairInterCode (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  negCode (pairUnionCode n (negCode C₁) (negCode C₂))

/-- `pairInterCode n C₁ C₂` belongs to `V` when `C₁, C₂ ∈ V`. -/
theorem pairInterCode_mem (n : ℕ) {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V) :
    pairInterCode n C₁ C₂ ∈ V :=
  negCode_mem (pairUnionCode_mem n (negCode_mem hC₁) (negCode_mem hC₂))

/-- `pairInterCode` evaluates to `A₁ ∩ A₂`. -/
theorem hasEval_pairInterCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    HasEval V U (zfNat n) (pairInterCode n C₁ C₂) (A₁ ∩ A₂) := by
  have hu := hasEval_pairUnionCode hU (negCode_mem hC₁) (negCode_mem hC₂)
    (hasEval_negCode hU he₁) (hasEval_negCode hU he₂)
  have hn := hasEval_negCode hU hu
  have hA₁s : A₁ ⊆ U := by
    obtain ⟨_, _, E, -, _, -, _, -, hce, hd0, hA⟩ := he₁
    rw [← hA]; intro x hx
    rcases hce.node ∅ hd0 with ⟨_, -, _, -, _, -, -, hE⟩ | ⟨-, -, -, hE⟩ | ⟨-, -, hE⟩
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
  have heq : U \ ((U \ A₁) ∪ (U \ A₂)) = A₁ ∩ A₂ := ZFSet.ext fun t ↦ by
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_inter]
    exact ⟨fun ⟨ht, hno⟩ ↦
        ⟨by by_contra h; exact hno (.inl ⟨ht, h⟩), by by_contra h; exact hno (.inr ⟨ht, h⟩)⟩,
      fun ⟨h1, h2⟩ ↦ ⟨hA₁s h1, fun h ↦ h.elim (fun h' ↦ h'.2 h1) (fun h' ↦ h'.2 h2)⟩⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `pairInterCode`. -/
theorem evalCodeOn_pairInterCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    evalCodeOn U (zfNat n) (pairInterCode n C₁ C₂) =
      evalCodeOn U (zfNat n) C₁ ∩ evalCodeOn U (zfNat n) C₂ := by
  rw [evalCodeOn_of_hasEval (hasEval_pairInterCode hU hC₁ hC₂ he₁ he₂),
    evalCodeOn_of_hasEval he₁, evalCodeOn_of_hasEval he₂]

/-- Deterministic code for the empty subset `∅ ⊆ U` (valid for `0 < n`),
formed as the contradictory intersection `t(0)(0) = 0 ∧ t(0)(0) = 1`. -/
def emptyCode (n : ℕ) : ZFSet.{u} :=
  pairInterCode n (cylCode 0 0 0) (cylCode 0 0 1)

/-- Deterministic code for the full ambient space `U` (valid for `0 < n`). -/
def topCode (n : ℕ) : ZFSet.{u} :=
  negCode (emptyCode n)

/-- `emptyCode n` belongs to every transitive model `V`. -/
theorem emptyCode_mem (n : ℕ) : emptyCode.{u} n ∈ V :=
  pairInterCode_mem n (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)

/-- `topCode n` belongs to every transitive model `V`. -/
theorem topCode_mem (n : ℕ) : topCode.{u} n ∈ V :=
  negCode_mem (emptyCode_mem n)

/-- `emptyCode n` evaluates to `∅` on any `U ∈ V` when `0 < n`. -/
theorem hasEval_emptyCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    HasEval V U (zfNat n) (emptyCode n) ∅ := by
  have h := hasEval_pairInterCode hU (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)
    (hasEval_cylCode hU hn 0 0) (hasEval_cylCode hU hn 0 1)
  have heq : cylSetOn U (zfNat 0) (zfNat 0) (zfNat 0) ∩
      cylSetOn U (zfNat 0) (zfNat 0) (zfNat 1) = ∅ := ZFSet.ext fun t ↦ by
    simp only [cylSetOn, ZFSet.mem_inter, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
    rintro ⟨⟨_, h0⟩, ⟨_, h1⟩⟩
    exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (h0.symm.trans h1))
  rwa [heq] at h

/-- `topCode n` evaluates to `U` on any `U ∈ V` when `0 < n`. -/
theorem hasEval_topCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    HasEval V U (zfNat n) (topCode n) U := by
  have h := hasEval_negCode hU (hasEval_emptyCode hU hn)
  have heq : U \ ∅ = U := ZFSet.ext fun x ↦ by simp
  rwa [heq] at h

/-- `evalCodeOn` on `emptyCode n` equals `∅` for `0 < n`. -/
theorem evalCodeOn_emptyCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    evalCodeOn U (zfNat n) (emptyCode n) = ∅ :=
  evalCodeOn_of_hasEval (hasEval_emptyCode hU hn)

/-- `evalCodeOn` on `topCode n` equals `U` for `0 < n`. -/
theorem evalCodeOn_topCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    evalCodeOn U (zfNat n) (topCode n) = U :=
  evalCodeOn_of_hasEval (hasEval_topCode hU hn)

/-- Pool of nice `P`-names for subsets of `codeBase l`. -/
def niceCodeNames (V : Set ZFSet.{u}) [TransitiveModel V]
    (P Q l : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∀ c ∈ codeBaseCk l, ∀ p ∈ P, ∀ q ∈ P,
    ZFSet.pair c p ∈ a → ZFSet.pair c q ∈ a → p ≠ q →
      ¬ ∃ r ∈ P, ZFSet.pair r p ∈ Q ∧ ZFSet.pair r q ∈ Q)
    (powersetIn V (ZFSet.prod (codeBaseCk l) P))

/-- Membership in `niceCodeNames`. -/
theorem mem_niceCodeNames {P : ForcingPoset V} {Q l a : ZFSet.{u}}
    (hP : P.P ∈ V) (hl : l ∈ V) :
    a ∈ niceCodeNames V P.P Q l ↔
      a ∈ V ∧ a ⊆ ZFSet.prod (codeBaseCk l) P.P ∧
      ∀ c ∈ codeBaseCk l, ∀ p ∈ P.P, ∀ q ∈ P.P,
        ZFSet.pair c p ∈ a → ZFSet.pair c q ∈ a → p ≠ q →
          ¬ ∃ r ∈ P.P, ZFSet.pair r p ∈ Q ∧ ZFSet.pair r q ∈ Q := by
  rw [niceCodeNames, ZFSet.mem_sep,
    mem_powersetIn (prod_mem (codeBaseCk_mem hl) hP), and_assoc]

/-- `niceCodeNames` belongs to `V`. -/
theorem niceCodeNames_mem {P : ForcingPoset V} {l : ZFSet.{u}}
    (hP : P.P ∈ V) (hQ : P.le ∈ V) (hl : l ∈ V) :
    niceCodeNames V P.P P.le l ∈ V := by
  have hC := codeBaseCk_mem (V := V) hl
  exact sep_mem_of_definable (by zfdef_auto) (powersetIn_mem (prod_mem hC hP))

/-- Every member of `niceCodeNames` is a valid `P`-name. -/
theorem niceCodeName_isName {l a : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    (ha : a ∈ niceCodeNames M.carrier P.P P.le l) : IsName P.P a := by
  obtain ⟨-, has, -⟩ := (mem_niceCodeNames P.P_mem hl).mp ha
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  obtain ⟨x, -, rfl⟩ := mem_checks.mp hc
  exact ⟨check ∅ x, p, rfl, hp, isName_check (ho ▸ P.one_mem_P) x⟩

/-- Every member of `niceCodeNames` is countable over a ccc forcing. -/
theorem niceCodeName_countable {l a : ZFSet.{u}} (hc : HasCCC M.carrier P)
    (hl : l ∈ ZFSet.omega.{u}) (ha : a ∈ niceCodeNames M.carrier P.P P.le l) :
    IsCountableIn M.carrier a := by
  have hlv : l ∈ M.carrier := trans (M := M.carrier) omega_mem hl
  obtain ⟨ham, has, hanti⟩ := (mem_niceCodeNames P.P_mem hlv).mp ha
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have hPm := P.P_mem
  let R (c A : ZFSet.{u}) := ∀ p ∈ P.P, p ∈ A ↔ ZFSet.pair c p ∈ a
  have hR : Definable2 M.carrier R := by unfold R; zfdef_auto
  have he : ∀ c ∈ codeBaseCk l, ∃ A ∈ antichainsIn M.carrier P, R c A := by
    intro c h
    have hcm : c ∈ M.carrier := trans hC h
    let A := ZFSet.sep (fun p ↦ ZFSet.pair c p ∈ a) P.P
    have hm : A ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) hPm
    refine ⟨A, (mem_antichainsIn P).mpr ⟨hm, ZFSet.sep_subset, ?_⟩, fun p hp ↦
      ⟨fun h' ↦ (ZFSet.mem_sep.mp h').2, fun h' ↦ ZFSet.mem_sep.mpr ⟨hp, h'⟩⟩⟩
    exact fun p hp q hq hne hcomp ↦
      hanti c h p (ZFSet.sep_subset hp) q (ZFSet.sep_subset hq)
        (ZFSet.mem_sep.mp hp).2 (ZFSet.mem_sep.mp hq).2 hne hcomp
  obtain ⟨f, hfm, hf, hf'⟩ := exists_selector_of_definable hC (antichainsIn_mem P) hR he
  have hr := ran_mem hfm
  have hrc := hasInjectionIn_trans hr hC omega_mem
    (hasInjectionIn_ran_of_func hC hfm hf) (codeBaseCk_countable hl)
  have hu : IsCountableIn M.carrier (ZFSet.sUnion (ran f)) := by
    refine isCountableIn_sUnion_of_isCountableIn hr hrc fun A hA ↦ ?_
    have h := (mem_antichainsIn P).mp
      (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hA).choose_spec)).2
    exact hc A h.1 h.2
  have hum := sUnion_mem hr
  refine isCountableIn_of_subset ham (prod_mem hC hum) ?_
    (isCountableIn_prod hC hum (codeBaseCk_countable hl) hu)
  intro z hz
  obtain ⟨c, h, p, hp, rfl⟩ := ZFSet.mem_prod.mp (has hz)
  have hfc := graph_of_isFunc hf h
  exact ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, hfc⟩, (hf' c h p hp).mpr hz⟩⟩

/-- Under `CHIn`, `HasCCC`, and `|P| ≤ ℵ₁`, `niceCodeNames` has size at most `ℵ₁`. -/
theorem niceCodeNames_size {l : ZFSet.{u}} (hCH : CHIn M.carrier) (hc : HasCCC M.carrier P)
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) (hl : l ∈ ZFSet.omega.{u}) :
    HasInjectionIn M.carrier (niceCodeNames M.carrier P.P P.le l) (aleph1In M.carrier) := by
  have hlv : l ∈ M.carrier := trans (M := M.carrier) omega_mem hl
  have hC := codeBaseCk_mem (V := M.carrier) hlv
  have h₁ := hasInjectionIn_trans hC omega_mem aleph1In_mem
    (codeBaseCk_countable hl) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have h₂ := hasInjectionIn_trans (prod_mem hC P.P_mem)
    (prod_mem aleph1In_mem aleph1In_mem) aleph1In_mem
    (hasInjectionIn_prod_map hC P.P_mem aleph1In_mem aleph1In_mem h₁ hs)
    (hasInjectionIn_card_prod_self aleph1In_mem (isCardinalIn_alephNatIn 1)
      (omega_subset_alephNatIn 1))
  have hA := prod_mem hC P.P_mem
  have hN := niceCodeNames_mem P.P_mem P.le_mem hlv
  refine hasInjectionIn_trans hN (ctbl_mem hA) aleph1In_mem
    (hasInjectionIn_of_subset hN ?_) (size_countable_subsets_tools 0 hCH hA h₂)
  intro a ha
  obtain ⟨hm, hsub, -⟩ := (mem_niceCodeNames P.P_mem hlv).mp ha
  exact (mem_ctbl hA).mpr ⟨hm, hsub, niceCodeName_countable hc hl ha⟩

/-- Every `P`-name always evaluating to a subset of `codeBase l` equals some
member of `niceCodeNames M.carrier P.P P.le l` in every `P`-generic extension. -/
theorem niceCodeNames_represents {l a : ZFSet.{u}} (ho : P.one = ∅) (hl : l ∈ M.carrier)
    (ha : a ∈ M.carrier) (haN : IsName P.P a)
    (hsub : ∀ G, IsGeneric P G → val G a ⊆ codeBase l) :
    ∃ a' ∈ niceCodeNames M.carrier P.P P.le l,
      ∀ G, IsGeneric P G → val G a' = val G a := by
  have hB := codeBase_mem (V := M.carrier) hl
  have hC := codeBaseCk_mem (V := M.carrier) hl
  have hPm := P.P_mem
  have hlem := P.le_mem
  let a₀ := ZFSet.pairSep
    (fun c p ↦ ∃ x ∈ codeBase l, c = check ∅ x ∧ ForcesMem P p (check ∅ x) a)
    (codeBaseCk l) P.P
  have hck := definable2_check (M := M.carrier) (empty_mem M.carrier)
  have hfm := definable3_forcesMem P
  have ha₀m : a₀ ∈ M.carrier := pairSep_mem (by zfdef_auto [hck, hfm]) hC hPm
  have ha₀s : a₀ ⊆ ZFSet.prod (codeBaseCk l) P.P := pairSep_subset_prod
  let R (c A : ZFSet.{u}) :=
    A ∈ antichainsIn M.carrier P ∧
    (∀ p ∈ A, ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) ∧
    ∀ p ∈ P.P, (∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) →
      ∃ r ∈ A, ∃ w ∈ P.P, P.Le w p ∧ P.Le w r
  have hR : Definable2 M.carrier R := by
    have hA : antichainsIn M.carrier P ∈ M.carrier := antichainsIn_mem P
    unfold R ForcingPoset.Le
    zfdef_auto
  have htot : ∀ c ∈ codeBaseCk l, ∃ A ∈ antichainsIn M.carrier P, R c A := by
    intro c _
    have hcm : c ∈ M.carrier := TransitiveModel.trans hC (by assumption)
    let D := ZFSet.sep (fun p ↦ ∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair c q ∈ a₀) P.P
    have hDm : D ∈ M.carrier := sep_mem_of_definable (by unfold ForcingPoset.Le; zfdef_auto) hPm
    obtain ⟨A, hAin, hAD, hAmax⟩ := exists_max_antichain_in_subset P hDm ZFSet.sep_subset
    exact ⟨A, hAin, hAin,
      fun p hp ↦ (ZFSet.mem_sep.mp (hAD hp)).2,
      fun p hp hex ↦ hAmax p (ZFSet.mem_sep.mpr ⟨hp, hex⟩)⟩
  obtain ⟨f, hfm, hf, hfR⟩ := exists_selector_of_definable hC (antichainsIn_mem P) hR htot
  let a' := ZFSet.sep (fun z ↦ ∃ c ∈ codeBaseCk l, ∃ p ∈ P.P,
    z = ZFSet.pair c p ∧ p ∈ apply f c) (ZFSet.prod (codeBaseCk l) P.P)
  have ha'm : a' ∈ M.carrier := sep_mem_of_definable (by zfdef_auto) (prod_mem hC hPm)
  have ha'anti : ∀ c ∈ codeBaseCk l, ∀ p ∈ P.P, ∀ q ∈ P.P,
      ZFSet.pair c p ∈ a' → ZFSet.pair c q ∈ a' → p ≠ q →
        ¬ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧ ZFSet.pair r q ∈ P.le := by
    intro c hc p _ q _ hp hq hne
    obtain ⟨-, _, _, _, _, he₁, hpA⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, _, _, _, _, he₂, hqA⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ((mem_antichainsIn P).mp (apply_mem_codomain hf hc)).2.2 p hpA q hqA hne
  refine ⟨a', (mem_niceCodeNames P.P_mem hl).mpr ⟨ha'm, ZFSet.sep_subset, ha'anti⟩,
    fun G hG ↦ ?_⟩
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have hval₀ : ∀ G, IsGeneric P G → val G a₀ = val G a := fun G hG ↦ by
    have h0G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    ext x
    constructor
    · intro hx
      rw [mem_val] at hx
      obtain ⟨c, p, hcp, hpG, heq⟩ := hx
      obtain ⟨-, -, x₀, hx₀, rfl, hfmem⟩ := pair_mem_pairSep_iff.mp hcp
      have hxx : x = x₀ := heq.symm.trans (val_check h0G x₀)
      subst hxx
      have hmem := (forcesMem_iff_forall_generic M P (hG.subset hpG)
        (check_mem (empty_mem M.carrier) (TransitiveModel.trans hB hx₀)) ha
        (isName_check (ho ▸ P.one_mem_P) x) haN).mp hfmem G hG hpG
      rwa [val_check h0G x] at hmem
    · intro hx
      have hxB : x ∈ codeBase l := hsub G hG hx
      have hxm : x ∈ M.carrier := TransitiveModel.trans hB hxB
      have hx' : val G (check ∅ x) ∈ val G a := by rwa [val_check h0G x]
      obtain ⟨p, hpG, hfmem⟩ : ∃ p ∈ G, ForcesMem P p (check ∅ x) a := by
        let ρ₀ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check ∅ x else if i = 1 then a else ∅
        have hρ₀m : ∀ i, ρ₀ i ∈ M.carrier :=
          fun | 0 => check_mem (empty_mem M.carrier) hxm | 1 => ha | _ + 2 => empty_mem _
        have hρ₀N : ∀ i, IsName P.P (ρ₀ i) :=
          fun | 0 => isName_check (ho ▸ P.one_mem_P) x | 1 => haN | _ + 2 => isName_empty _
        obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG (.mem 0 1) hρ₀m hρ₀N).mp
          (by simpa [ρ₀, realize_mem, Function.comp_apply] using hx')
        refine ⟨p, hpG, (forcesMem_iff_forall_generic M P (hG.subset hpG)
          (check_mem (empty_mem M.carrier) hxm) ha
          (isName_check (ho ▸ P.one_mem_P) x) haN).mpr fun H hH hpH ↦ ?_⟩
        have ht := (truth_lemma hH (.mem 0 1) hρ₀m hρ₀N).mpr ⟨p, hpH, hpF⟩
        simpa [ρ₀, realize_mem, Function.comp_apply] using ht
      exact Forcing.mem_val.mpr ⟨check ∅ x, p,
        pair_mem_pairSep_iff.mpr
          ⟨mem_checks.mpr ⟨x, hxB, rfl⟩, hG.subset hpG, x, hxB, rfl, hfmem⟩,
        hpG, val_check h0G x⟩
  rw [← hval₀ G hG]
  ext t
  constructor
  · intro ht
    obtain ⟨c, p, hcp, hpG, heq⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, c₀, hc₀, p₀, _, hpair, hpA⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨t₀, _, rfl⟩ := mem_checks.mp hc₀
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    obtain ⟨q, hqP, hpq, hqa⟩ := (hfR (check ∅ t) hc₀).2.1 p hpA
    exact Forcing.mem_val.mpr ⟨check ∅ t, q, hqa, hG.upward hpG hqP hpq, val_check h0 t⟩
  · intro ht
    obtain ⟨c, q, hqa, hqG, heq⟩ := Forcing.mem_val.mp ht
    have hc : c ∈ codeBaseCk l := (ZFSet.pair_mem_prod.mp (ha₀s hqa)).1
    obtain ⟨t₀, _, rfl⟩ := mem_checks.mp hc
    have htt : t = t₀ := heq.symm.trans (val_check h0 t₀)
    subst htt
    have hAm : apply f (check ∅ t) ∈ M.carrier := apply_mem hfm (trans hC hc)
    obtain ⟨w, hwG, ⟨r, hrA, hwr⟩, -⟩ := hG.meets_definable_denseBelow hqG
      (Q := fun w ↦ ∃ r ∈ apply f (check ∅ t), P.Le w r)
      (by unfold ForcingPoset.Le; zfdef_auto)
      (fun u _ hle ↦ by
        obtain ⟨r, hrA, w, hw, hwu, hwr⟩ :=
          (hfR (check ∅ t) hc).2.2 u hle.mem_left ⟨q, hG.subset hqG, hle, hqa⟩
        exact ⟨w, hw, hwu, r, hrA, hwr⟩)
    have hrP : r ∈ P.P := ((mem_antichainsIn P).mp (apply_mem_codomain hf hc)).2.1 hrA
    exact Forcing.mem_val.mpr ⟨check ∅ t, r,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hrP⟩,
        check ∅ t, hc, r, hrP, rfl, hrA⟩,
      hG.upward hwG hrP hwr, val_check h0 t⟩

/-! ### 5. Borel σ-algebra cardinality under CH -/

/-- Helper: `restrict L α` is a function `α → B` whenever `L` is a function `κ → B`
and `α ⊆ κ`. -/
private theorem isFunc_restrict_aux {L α κ B : ZFSet.{u}}
    (hL : ZFSet.IsFunc κ B L) (hα : α ⊆ κ) : ZFSet.IsFunc α B (restrict L α) := by
  refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨hzL, x, hx, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hL.1 hzL)).2⟩
  · obtain ⟨y, hy, hu⟩ := hL.2 x (hα hx)
    exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩,
      fun y' hy' ↦ hu y' (mem_restrict.mp hy').1⟩

/-- Helper: `Definable2 V` for `D ∈ ctbl V S`. -/
private theorem def_in_ctbl : Definable2 V fun D S ↦ D ∈ ctbl V S := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hsub : Definable2 V fun D S ↦ D ⊆ S :=
    (Delta0Pred.subset hT' hN' 0 1).toDefinable
  have hcnt : Definable1 V (IsCountableIn V) := by
    have h1 : Definable1 V fun D ↦ ∃ f ∈ V, IsInjection D ZFSet.omega.{u} f := by
      have hω : ZFSet.omega.{u} ∈ V := omega_mem
      have hinj : DefinablePred V fun ρ ↦ IsInjection (ρ 1) ZFSet.omega.{u} (ρ 0) :=
        (DefinablePred.ex
          ((Delta0Pred.eq_const hω 0).toDefinable.and
            (FormulaMeta.pureDelta0_toDefinablePred (FormulaMeta.d0_isInjection 2 0 1) V))).of_iff
          fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]
            exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨ZFSet.omega.{u}, hω, rfl, h⟩⟩
      exact DefinablePred.ex hinj
    exact h1.of_iff fun _ _ ↦ Iff.rfl
  exact (hsub.and (hcnt.reindex fun _ ↦ 0)).of_iff fun ρ hρ ↦ by
    simp only [Function.comp_def, ctbl, ZFSet.mem_sep, mem_powersetIn (hρ 1)]
    exact ⟨fun ⟨hs, hc⟩ ↦ ⟨⟨hρ 0, hs⟩, hc⟩, fun ⟨⟨_, hs⟩, hc⟩ ↦ ⟨hs, hc⟩⟩

/-- Helper: `Definable3 V` for `A = U' \ x`. -/
private theorem def_sdiff_eq : Definable3 V fun A x U' ↦ A = U' \ x := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  exact (DefinablePred.all
    ((Delta0Pred.mem hN' 0 1).toDefinable.iff
      ((Delta0Pred.mem hN' 0 3).and (Delta0Pred.mem hN' 0 2).not).toDefinable)).of_iff
    fun ρ hρ ↦ by
      dsimp only
      have hdm := sdiff_mem (hρ 2) (hρ 1)
      constructor
      · intro h; refine ZFSet.ext fun z ↦
          ⟨fun hz ↦ ZFSet.mem_sdiff.mpr ((h z (hT' (hρ 0) hz)).mp hz),
           fun hz ↦ (h z (hT' hdm hz)).mpr (ZFSet.mem_sdiff.mp hz)⟩
      · intro he z _; simp only [envCons_zero, envCons_succ]; rw [he]
        exact ZFSet.mem_sdiff

/-- Helper: `Definable2 V` for `A = ZFSet.sUnion D`. -/
private theorem def_sUnion_eq : Definable2 V fun A D ↦ A = ZFSet.sUnion D := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  exact (DefinablePred.all
    ((Delta0Pred.mem hN' 0 1).toDefinable.iff
      (Delta0Pred.bex hT' 2 (Delta0Pred.mem hN' 1 0)).toDefinable)).of_iff fun ρ hρ ↦ by
    dsimp only
    have hsm := sUnion_mem (hρ 1)
    constructor
    · intro h; refine ZFSet.ext fun z ↦
        ⟨fun hz ↦ ZFSet.mem_sUnion.mpr ((h z (hT' (hρ 0) hz)).mp hz),
         fun hz ↦ (h z (hT' hsm hz)).mpr (ZFSet.mem_sUnion.mp hz)⟩
    · intro he z _; simp only [envCons_zero, envCons_succ]; rw [he]
      change z ∈ ZFSet.sUnion (ρ 1) ↔ ∃ y ∈ ρ 1, z ∈ y
      exact ZFSet.mem_sUnion

/-- Helper: `Definable2 V` for `A = U \ x` with fixed parameter `U ∈ V`. -/
private theorem def_sdiff_eq_const {U : ZFSet.{u}} (hU : U ∈ V) :
    Definable2 V fun A x ↦ A = U \ x :=
  (((def_sdiff_eq (V := V)).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hU).of_iff fun _ _ ↦ by
    simp only [Function.comp_def, envCons_zero, envCons_succ]

/-- One-coordinate cylinders over `U = funsIn V l X`. -/
def cylindersOn (V : Set ZFSet.{u}) [TransitiveModel V] (X l : ZFSet.{u}) : ZFSet.{u} :=
  let U := funsIn V l X
  ZFSet.sep (fun A ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    A = cylSetOn U i j k) (powersetIn V U)

/-- `cylindersOn V X l` belongs to `V`. -/
theorem cylindersOn_mem {X l : ZFSet.{u}} (hX : X ∈ V) (hl : l ∈ V) :
    cylindersOn V X l ∈ V := by
  have hT' := TransitiveModel.trans (M := V)
  have hU : funsIn V l X ∈ V := funsIn_mem hl hX
  have h1 : Definable1 V fun A ↦ ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      A = cylSetOn (funsIn V l X) i j k :=
    (DefinablePred.bex_const hT' hl
      (DefinablePred.bex_const hT' omega_mem
        (DefinablePred.bex_const hT' omega_mem
          ((def_cylSetOn hU).reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)))).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  unfold cylindersOn
  exact sep_mem_of_definable h1 (powersetIn_mem hU)

/-- `cylindersOn` is countable in `V` for finite `l ∈ ω`. -/
theorem cylindersOn_countable {X l : ZFSet.{u}} (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u}) :
    IsCountableIn V (cylindersOn V X l) := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hlv : l ∈ V := hT' omega_mem hl
  have hU : funsIn V l X ∈ V := funsIn_mem hlv hX
  let I := ZFSet.prod l (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hIm : I ∈ V := prod_mem hlv (prod_mem omega_mem omega_mem)
  have hIc : IsCountableIn V I :=
    isCountableIn_prod hlv (prod_mem omega_mem omega_mem)
      (hasInjectionIn_of_subset hlv (isOrdinal_omega.isTransitive l hl))
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
  let R (A p : ZFSet.{u}) := ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    p = ZFSet.pair i (ZFSet.pair j k) ∧ A = cylSetOn (funsIn V l X) i j k
  have hRm : Definable2 V R :=
    (DefinablePred.bex_const hT' hlv
      (DefinablePred.bex_const hT' omega_mem
        (DefinablePred.bex_const hT' omega_mem
          ((DefinablePred.ex
            ((Delta0Pred.isPair hT' hN' 2 1 0).toDefinable.and
              (Delta0Pred.isPair hT' hN' 3 0 5).toDefinable)).and
            ((def_cylSetOn hU).reindex fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0))))).of_iff
      fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ, R]
        exact exists_congr fun i ↦ and_congr_right fun _ ↦
          exists_congr fun j ↦ and_congr_right fun hj ↦
          exists_congr fun k ↦ and_congr_right fun hk ↦
            and_congr
              ⟨fun ⟨q, _, hq, hp⟩ ↦ by rw [hq] at hp; exact hp,
               fun hp ↦ ⟨ZFSet.pair j k,
                 pair_mem (hT' omega_mem hj) (hT' omega_mem hk), rfl, hp⟩⟩
              Iff.rfl
  have hCm : cylindersOn V X l ∈ V := cylindersOn_mem hX hlv
  obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hCm hIm hRm fun A hA ↦ by
    unfold cylindersOn at hA
    obtain ⟨-, i, hi, j, hj, k, hk, he⟩ := ZFSet.mem_sep.mp hA
    exact ⟨ZFSet.pair i (ZFSet.pair j k),
      ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩,
      i, hi, j, hj, k, hk, rfl, he⟩
  have hfinj : IsInjection (cylindersOn V X l) I f :=
    isInjection_of_apply_inj hff fun A₁ hA₁ A₂ hA₂ heq ↦ by
      obtain ⟨i₁, -, j₁, -, k₁, -, hp₁, h1⟩ := hfR A₁ hA₁
      obtain ⟨i₂, -, j₂, -, k₂, -, hp₂, h2⟩ := hfR A₂ hA₂
      have hp := ZFSet.pair_inj.mp (hp₁.symm.trans (heq.trans hp₂))
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp.2
      rw [h1, h2, hp.1]
  exact hasInjectionIn_trans hCm hIm omega_mem ⟨f, hfm, hfinj⟩ hIc

/-- One closure step in generating a σ-algebra on `U ∈ V`. -/
private def genStep (V : Set ZFSet.{u}) [TransitiveModel V] (U S : ZFSet.{u}) : ZFSet.{u} :=
  S ∪ ZFSet.sep (fun A ↦ ∃ x ∈ S, A = U \ x) (powersetIn V U) ∪
    ZFSet.sep (fun A ↦ ∃ D ∈ ctbl V S, A = ZFSet.sUnion D) (powersetIn V U)

private theorem genStep_props {U : ZFSet.{u}} (hCH : CHIn V) (hU : U ∈ V) :
    (∀ S ∈ V, genStep V U S ∈ V) ∧
    (∀ {S}, S ⊆ powersetIn V U → genStep V U S ⊆ powersetIn V U) ∧
    Definable2 V (fun y S ↦ y = genStep V U S) ∧
    (∀ {S}, S ∈ V → HasInjectionIn V S (aleph1In V) →
      HasInjectionIn V (genStep V U S) (aleph1In V)) := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hPU := powersetIn_mem hU
  have hκ := aleph1In_mem (M := V)
  have hNegDef : Definable2 V fun A S ↦ ∃ x ∈ S, A = U \ x :=
    (DefinablePred.bex hT' 1
      ((def_sdiff_eq_const hU).reindex fun | 0 => 1 | _ => 0)).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  have hUnDef : Definable2 V fun A S ↦ ∃ D ∈ ctbl V S, A = ZFSet.sUnion D :=
    (DefinablePred.ex
      (((def_in_ctbl (V := V)).reindex fun | 0 => 0 | _ => 2).and
        ((def_sUnion_eq (V := V)).reindex fun | 0 => 1 | _ => 0))).of_iff fun _ hρ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
      exact ⟨fun ⟨D, _, hD, he⟩ ↦ ⟨D, hD, he⟩,
        fun ⟨D, hD, he⟩ ↦ ⟨D, hT' (ctbl_mem (hρ 1)) hD, hD, he⟩⟩
  have hNegM_fn : ∀ S ∈ V, ZFSet.sep (fun A ↦ ∃ x ∈ S, A = U \ x) (powersetIn V U) ∈ V :=
    fun S hS ↦ sep_mem_of_definable
      ((hNegDef.reindex fun | 0 => 1 | _ => 0).spec hS |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) hPU
  have hUnM_fn : ∀ S ∈ V, ZFSet.sep (fun A ↦ ∃ D ∈ ctbl V S, A = ZFSet.sUnion D)
      (powersetIn V U) ∈ V :=
    fun S hS ↦ sep_mem_of_definable
      ((hUnDef.reindex fun | 0 => 1 | _ => 0).spec hS |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) hPU
  have hmem : ∀ S ∈ V, genStep V U S ∈ V := fun S hS ↦
    union_mem (union_mem hS (hNegM_fn S hS)) (hUnM_fn S hS)
  refine ⟨hmem, fun hS _ hA ↦ ?_, ?_, fun {S} hS hSz ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hA with hA | hA
    · rcases ZFSet.mem_union.mp hA with h | h
      · exact hS h
      · exact ZFSet.sep_subset h
    · exact ZFSet.sep_subset hA
  · have h : Definable2 V fun y S ↦ ∀ A ∈ V, A ∈ y ↔
        A ∈ S ∨ (A ∈ powersetIn V U ∧ ∃ x ∈ S, A = U \ x) ∨
        (A ∈ powersetIn V U ∧ ∃ D ∈ ctbl V S, A = ZFSet.sUnion D) :=
      DefinablePred.all
        ((Delta0Pred.mem hN' 0 1).toDefinable.iff
          ((Delta0Pred.mem hN' 0 2).toDefinable.or
            (((Delta0Pred.mem_const hPU 0).toDefinable.and
                (hNegDef.reindex fun | 0 => 0 | _ => 2)).or
              ((Delta0Pred.mem_const hPU 0).toDefinable.and
                (hUnDef.reindex fun | 0 => 0 | _ => 2)))))
    exact h.of_iff fun ρ hρ ↦ by
      dsimp only
      have hsm := hmem (ρ 1) (hρ 1)
      have heq : ρ 0 = genStep V U (ρ 1) ↔ ∀ A ∈ V, A ∈ ρ 0 ↔ A ∈ genStep V U (ρ 1) :=
        ⟨fun e _ _ ↦ by rw [e], fun e ↦ ZFSet.ext fun A ↦
          ⟨fun hA ↦ (e A (hT' (hρ 0) hA)).mp hA, fun hA ↦ (e A (hT' hsm hA)).mpr hA⟩⟩
      rw [heq]
      refine forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ?_
      simp only [genStep, ZFSet.mem_union, ZFSet.mem_sep, or_assoc]
  · have hNegM := hNegM_fn S hS
    have hUnM := hUnM_fn S hS
    have hNegSz : HasInjectionIn V
        (ZFSet.sep (fun A ↦ ∃ x ∈ S, A = U \ x) (powersetIn V U)) (aleph1In V) := by
      obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hNegM hS (def_sdiff_eq_const hU)
        (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
      refine hasInjectionIn_trans hNegM hS hκ
        ⟨f, hfm, isInjection_of_apply_inj hff fun A₁ h₁ A₂ h₂ he ↦
          (hfR A₁ h₁).trans (he ▸ (hfR A₂ h₂).symm)⟩ hSz
    have hUnSz : HasInjectionIn V
        (ZFSet.sep (fun A ↦ ∃ D ∈ ctbl V S, A = ZFSet.sUnion D) (powersetIn V U))
        (aleph1In V) := by
      obtain ⟨f, hfm, hff, hfR⟩ := exists_selector_of_definable hUnM (ctbl_mem hS)
        (def_sUnion_eq (V := V)) (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
      exact hasInjectionIn_trans hUnM (ctbl_mem hS) hκ
        ⟨f, hfm, isInjection_of_apply_inj hff fun A₁ h₁ A₂ h₂ he ↦
          (hfR A₁ h₁).trans (he ▸ (hfR A₂ h₂).symm)⟩
        (size_countable_subsets_tools 0 hCH hS hSz)
    exact hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn 1) (omega_subset_alephNatIn 1)
      (union_mem hS hNegM) hUnM
      (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn 1) (omega_subset_alephNatIn 1)
        hS hNegM hSz hNegSz) hUnSz

private theorem def_sigma_gen {U G : ZFSet.{u}} (hU : U ∈ V) (hG : G ∈ V) :
    Definable1 V fun A ↦ ∀ B ∈ powersetIn V (powersetIn V U),
      G ⊆ B → (∀ x ∈ B, U \ x ∈ B) → (∀ D ∈ ctbl V B, ZFSet.sUnion D ∈ B) → A ∈ B := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hPPU := powersetIn_mem (powersetIn_mem hU)
  have hcl_sub : Definable1 V fun B ↦ G ⊆ B :=
    DefinablePred.ball_const hT' hG (Delta0Pred.mem hN' 0 1).toDefinable
  have hcl_neg : Definable1 V fun B ↦ ∀ x ∈ B, U \ x ∈ B :=
    DefinablePred.ball hT' 0
      (DefinablePred.ex
        (((def_sdiff_eq_const hU).reindex fun | 0 => 0 | _ => 1).and
          (Delta0Pred.mem hN' 0 2).toDefinable)) |>.of_iff fun _ hρ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
      refine forall₂_congr fun x hx ↦ ⟨fun ⟨_, _, he, hm⟩ ↦ ?_,
        fun hm ↦ ⟨U \ x, sdiff_mem hU (hT' (hρ 0) hx), rfl, hm⟩⟩
      rw [he] at hm; exact hm
  have hcl_un : Definable1 V fun B ↦ ∀ D ∈ ctbl V B, ZFSet.sUnion D ∈ B :=
    DefinablePred.all
      (((def_in_ctbl (V := V)).reindex fun | 0 => 0 | _ => 1).imp
        (DefinablePred.ex
          (((def_sUnion_eq (V := V)).reindex fun | 0 => 0 | _ => 1).and
            (Delta0Pred.mem hN' 0 2).toDefinable))) |>.of_iff fun _ hρ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
      refine ⟨fun h D hD ↦ ?_, fun h D hDm hD ↦ ?_⟩
      · have hDm : D ∈ V := hT' (ctbl_mem (hρ 0)) hD
        obtain ⟨_, _, he, hm⟩ := h D hDm hD
        rwa [he] at hm
      · exact ⟨ZFSet.sUnion D, sUnion_mem hDm, rfl, h D hD⟩
  exact DefinablePred.ball_const hT' hPPU
    ((hcl_sub.reindex fun _ ↦ 0).imp
      ((hcl_neg.reindex fun _ ↦ 0).imp
        ((hcl_un.reindex fun _ ↦ 0).imp (Delta0Pred.mem hN' 1 0).toDefinable)))

/-- Under `CHIn V`, the σ-algebra generated by any `ℵ₁`-sized family of subsets
of `U ∈ V` has size at most `ℵ₁`. -/
theorem generated_size_aleph1 {U G : ZFSet.{u}} (hCH : CHIn V) (hU : U ∈ V) (hG : G ∈ V)
    (hGU : G ⊆ powersetIn V U) (hGsize : HasInjectionIn V G (aleph1In V)) :
    HasInjectionIn V
      (ZFSet.sep (fun A ↦ ∀ B ∈ powersetIn V (powersetIn V U),
        G ⊆ B → (∀ x ∈ B, U \ x ∈ B) →
        (∀ D ∈ ctbl V B, ZFSet.sUnion D ∈ B) → A ∈ B) (powersetIn V U))
      (aleph1In V) := by
  have hT' := TransitiveModel.trans (M := V)
  have hN' := TransitiveModel.nonempty (M := V)
  have hPU := powersetIn_mem hU
  have hκ := aleph1In_mem (M := V)
  let step := genStep V U
  obtain ⟨hstep_mem, hstep_sub, hstep_def, hstep_size⟩ := genStep_props hCH hU
  let R (_ f y : ZFSet.{u}) := y = step (G ∪ ZFSet.sUnion (ran f))
  have hPPU : powersetIn V (powersetIn V U) ∈ V := powersetIn_mem hPU
  have h0B : (∅ : ZFSet.{u}) ∈ powersetIn V (powersetIn V U) :=
    (mem_powersetIn hPU).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  have hRdef : Definable3 V R := by
    have hgun : Definable2 V fun S f ↦ S = G ∪ ZFSet.sUnion (ran f) :=
      (DefinablePred.all
        ((Delta0Pred.mem hN' 0 1).toDefinable.iff
          ((Delta0Pred.mem_const hG 0).toDefinable.or
            (DefinablePred.ex
              ((DefinablePred.ex (Delta0Pred.pair_mem hT' hN' 0 1 4).toDefinable).and
                (Delta0Pred.mem hN' 1 0).toDefinable))))).of_iff fun ρ hρ ↦ by
        dsimp only
        have hgm := union_mem hG (sUnion_mem (ran_mem (hρ 1)))
        have heq : ρ 0 = G ∪ ZFSet.sUnion (ran (ρ 1)) ↔
            ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ G ∪ ZFSet.sUnion (ran (ρ 1)) :=
          ⟨fun e _ _ ↦ by rw [e], fun e ↦ ZFSet.ext fun z ↦
            ⟨fun hz ↦ (e z (hT' (hρ 0) hz)).mp hz, fun hz ↦ (e z (hT' hgm hz)).mpr hz⟩⟩
        rw [heq]
        refine forall₂_congr fun z _ ↦ iff_congr Iff.rfl ?_
        rw [ZFSet.mem_union, ZFSet.mem_sUnion]
        refine or_congr_right ⟨?_, ?_⟩
        · rintro ⟨w, _, ⟨x, _, hxw⟩, hzw⟩
          exact ⟨w, mem_ran.mpr ⟨x, hxw⟩, hzw⟩
        · rintro ⟨w, hw, hzw⟩
          obtain ⟨x, hxw⟩ := mem_ran.mp hw
          have hwm : w ∈ V := hT' (ran_mem (hρ 1)) hw
          have hxm : x ∈ V := by
            have hp := hT' (hρ 1) hxw
            exact hT' (hT' hp (by unfold ZFSet.pair; exact ZFSet.mem_insert _ _))
              (ZFSet.mem_singleton.mpr rfl)
          exact ⟨w, hwm, ⟨x, hxm, hxw⟩, hzw⟩
    exact (DefinablePred.ex
      ((hgun.reindex fun | 0 => 0 | _ => 2).and
        (hstep_def.reindex fun | 0 => 3 | _ => 0))).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ, R]
      exact ⟨fun ⟨S, _, hS, hy⟩ ↦ hS ▸ hy,
        fun hy ↦ ⟨G ∪ ZFSet.sUnion (ran (ρ 1)),
          union_mem hG (sUnion_mem (ran_mem (hρ 1))), rfl, hy⟩⟩
  obtain ⟨L, hLm, hLf, hLstep⟩ := exists_recursion_of_definable
    (M := V) hκ isOrdinal_aleph1In hPPU h0B hRdef
  have hLval : ∀ α ∈ aleph1In V, apply L α = step (G ∪ ZFSet.sUnion (ran (restrict L α))) := by
    intro α hα
    refine hLstep α hα ⟨step (G ∪ ZFSet.sUnion (ran (restrict L α))), ?_, rfl⟩
    have hprev_sub : G ∪ ZFSet.sUnion (ran (restrict L α)) ⊆ powersetIn V U := fun x hx ↦ by
      rcases ZFSet.mem_union.mp hx with h | h
      · exact hGU h
      · obtain ⟨S, hS, hxS⟩ := ZFSet.mem_sUnion.mp h
        obtain ⟨β, hβ⟩ := mem_ran.mp hS
        have hβL : ZFSet.pair β S ∈ L := (mem_restrict.mp hβ).1
        have hSmem : S ∈ powersetIn V (powersetIn V U) :=
          (ZFSet.pair_mem_prod.mp (hLf.1 hβL)).2
        exact ((mem_powersetIn hPU).mp hSmem).2 hxS
    have hprev_m := union_mem hG (sUnion_mem (ran_mem (restrict_mem hLm (hT' hκ hα))))
    exact (mem_powersetIn hPU).mpr ⟨hstep_mem _ hprev_m, hstep_sub hprev_sub⟩
  let Bset := ZFSet.sUnion (ran L)
  have hBm : Bset ∈ V := sUnion_mem (ran_mem hLm)
  have hLsub : ∀ α ∈ aleph1In V, apply L α ⊆ powersetIn V U := fun α hα ↦
    ((mem_powersetIn hPU).mp (apply_mem_codomain hLf hα)).2
  have hBsub : Bset ⊆ powersetIn V U := fun x hx ↦ by
    obtain ⟨S, hS, hxS⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨α, hα⟩ := mem_ran.mp hS
    have hα1 : α ∈ aleph1In V := (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hLf) hα] at hxS
    exact hLsub α hα1 hxS
  have hGB : G ⊆ Bset := fun x hx ↦ by
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
    refine ZFSet.mem_sUnion.mpr ⟨apply L ∅, mem_ran.mpr ⟨∅, graph_of_isFunc hLf h0⟩, ?_⟩
    rw [hLval ∅ h0]
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hx)))))
  have hBclosed_neg : ∀ x ∈ Bset, U \ x ∈ Bset := fun x hx ↦ by
    obtain ⟨S, hS, hxS⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨α, hα⟩ := mem_ran.mp hS
    have hα1 : α ∈ aleph1In V := (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
    have hα' : insert α α ∈ aleph1In V := (isLimitOrdinal_aleph1In (M := V)).2.2 α hα1
    refine ZFSet.mem_sUnion.mpr ⟨apply L (insert α α),
      mem_ran.mpr ⟨insert α α, graph_of_isFunc hLf hα'⟩, ?_⟩
    rw [hLval (insert α α) hα']
    have hxU : x ∈ powersetIn V U := hBsub hx
    have hcxU : U \ x ∈ powersetIn V U :=
      (mem_powersetIn hU).mpr ⟨sdiff_mem hU (hT' hPU hxU), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
    have hxin : x ∈ G ∪ ZFSet.sUnion (ran (restrict L (insert α α))) :=
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨apply L α,
        mem_ran.mpr ⟨α, mem_restrict.mpr ⟨graph_of_isFunc hLf hα1, α, ZFSet.mem_insert α α,
          apply L α, rfl⟩⟩,
        by rwa [← apply_eq_of_mem (isFunction_of_isFunc hLf) hα] at hxS⟩))
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
      (ZFSet.mem_sep.mpr ⟨hcxU, x, hxin, rfl⟩))))
  have hBclosed_un : ∀ D ∈ ctbl V Bset, ZFSet.sUnion D ∈ Bset := fun D hD ↦ by
    obtain ⟨hDm, hDB, hDc⟩ := (mem_ctbl hBm).mp hD
    let R' (x α : ZFSet.{u}) := α ∈ aleph1In V ∧ x ∈ apply L α
    have hR' : Definable2 V R' := by
      have hmemL : Definable2 V fun x α ↦ ∃ S ∈ V, ZFSet.pair α S ∈ L ∧ x ∈ S :=
        (DefinablePred.ex ((Delta0Pred.pair_mem_const hT' hN' hLm 2 0).and
          (Delta0Pred.mem hN' 1 0)).toDefinable).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]
      exact ((Delta0Pred.mem_const hκ 1).toDefinable.and hmemL).of_iff fun ρ hρ ↦ by
        simp only [R']
        refine and_congr_right fun hα ↦ ?_
        constructor
        · rintro ⟨S, _, hαS, hxS⟩
          rwa [apply_eq_of_mem (isFunction_of_isFunc hLf) hαS]
        · intro hx
          have hpair := graph_of_isFunc hLf hα
          exact ⟨apply L (ρ 1), apply_mem hLm (hT' hκ hα), hpair, hx⟩
    obtain ⟨g, hgm, hgf, hgR⟩ := exists_selector_of_definable hDm hκ hR' fun x hx ↦ by
      obtain ⟨S, hS, hxS⟩ := ZFSet.mem_sUnion.mp (hDB hx)
      obtain ⟨α, hα⟩ := mem_ran.mp hS
      exact ⟨α, (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1,
        (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1,
        by rwa [apply_eq_of_mem (isFunction_of_isFunc hLf) hα]⟩
    have hgr_sub : ran g ⊆ aleph1In V := fun α hα ↦ by
      obtain ⟨x, hx⟩ := mem_ran.mp hα
      exact (ZFSet.pair_mem_prod.mp (hgf.1 hx)).2
    have hgr_cnt : HasInjectionIn V (ran g) ZFSet.omega.{u} :=
      hasInjectionIn_trans (ran_mem hgm) hDm omega_mem
        (hasInjectionIn_ran_of_func hDm hgm hgf) hDc
    obtain ⟨β, hβ, hbound⟩ := exists_bound_lt_of_regular hκ (isRegularCardinalIn_aleph1In (M := V))
      omega_mem_aleph1In (ran_mem hgm) hgr_sub
      ⟨ZFSet.omega.{u}, omega_mem_aleph1In, hgr_cnt⟩
    refine ZFSet.mem_sUnion.mpr ⟨apply L β, mem_ran.mpr ⟨β, graph_of_isFunc hLf hβ⟩, ?_⟩
    rw [hLval β hβ]
    have hDU : ZFSet.sUnion D ∈ powersetIn V U :=
      (mem_powersetIn hU).mpr ⟨sUnion_mem hDm, fun z hz ↦ by
        obtain ⟨x, hxD, hzx⟩ := ZFSet.mem_sUnion.mp hz
        exact ((mem_powersetIn hU).mp (hBsub (hDB hxD))).2 hzx⟩
    have hDsub : D ⊆ G ∪ ZFSet.sUnion (ran (restrict L β)) := fun x hx ↦ by
      have hgx : apply g x ∈ β := hbound _ (mem_ran.mpr ⟨x, graph_of_isFunc hgf hx⟩)
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨apply L (apply g x),
        mem_ran.mpr ⟨apply g x, mem_restrict.mpr
          ⟨graph_of_isFunc hLf (isOrdinal_aleph1In.isTransitive β hβ hgx),
            apply g x, hgx, apply L (apply g x), rfl⟩⟩,
        (hgR x hx).2⟩))
    have hDct : D ∈ ctbl V (G ∪ ZFSet.sUnion (ran (restrict L β))) :=
      (mem_ctbl (union_mem hG (sUnion_mem (ran_mem (restrict_mem hLm (hT' hκ hβ)))))).mpr
        ⟨hDm, hDsub, hDc⟩
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hDU, D, hDct, rfl⟩))
  have hLsize : ∀ α ∈ aleph1In V, HasInjectionIn V (apply L α) (aleph1In V) := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hαV := hT' hκ hα
      have hprev_m := sUnion_mem (ran_mem (restrict_mem hLm hαV))
      have hprev_sz : HasInjectionIn V (ZFSet.sUnion (ran (restrict L α))) (aleph1In V) := by
        have hres_m := restrict_mem hLm hαV
        have hdom_sz : HasInjectionIn V α (aleph1In V) :=
          hasInjectionIn_of_subset hαV (isOrdinal_aleph1In.isTransitive α hα)
        have hran_sz : HasInjectionIn V (ran (restrict L α)) (aleph1In V) :=
          hasInjectionIn_trans (ran_mem hres_m) hαV hκ
            (hasInjectionIn_ran_of_func hαV hres_m
              (isFunc_restrict_aux hLf (isOrdinal_aleph1In.isTransitive α hα))) hdom_sz
        refine hasInjectionIn_sUnion_of_aleph1 (ran_mem hres_m) hran_sz fun S hS ↦ ?_
        obtain ⟨β, hβ⟩ := mem_ran.mp hS
        obtain ⟨hβL, β', hβ', _, hp⟩ := mem_restrict.mp hβ
        have hβeq : β = β' := (ZFSet.pair_inj.mp hp).1
        subst hβeq
        rw [← apply_eq_of_mem (isFunction_of_isFunc hLf) hβL]
        exact ih β hβ' (isOrdinal_aleph1In.isTransitive α hα hβ')
      rw [hLval α hα]
      exact hstep_size (union_mem hG hprev_m)
        (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn 1)
          (omega_subset_alephNatIn 1) hG hprev_m hGsize hprev_sz)
  have hBsize : HasInjectionIn V Bset (aleph1In V) :=
    hasInjectionIn_sUnion_of_aleph1 (ran_mem hLm)
      (hasInjectionIn_trans (ran_mem hLm) hκ hκ
        (hasInjectionIn_ran_of_func hκ hLm hLf) (hasInjectionIn_of_subset hκ fun _ h ↦ h))
      fun S hS ↦ by
        obtain ⟨α, hα⟩ := mem_ran.mp hS
        have hα1 : α ∈ aleph1In V := (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
        rw [← apply_eq_of_mem (isFunction_of_isFunc hLf) hα]
        exact hLsize α hα1
  have hGenM := sep_mem_of_definable (def_sigma_gen hU hG) hPU
  exact hasInjectionIn_trans hGenM hBm hκ
    (hasInjectionIn_of_subset hGenM fun A hA ↦
      (ZFSet.mem_sep.mp hA).2 Bset ((mem_powersetIn hPU).mpr ⟨hBm, hBsub⟩)
        hGB hBclosed_neg hBclosed_un)
    hBsize

/-- Under `CHIn V`, the Borel σ-algebra generated by `cylindersOn V X l` has
size at most `ℵ₁` for every `X ∈ V` and finite arity `l ∈ ω`. -/
theorem borel_size_aleph1 {X l : ZFSet.{u}} (hCH : CHIn V) (hX : X ∈ V)
    (hl : l ∈ ZFSet.omega.{u}) :
    HasInjectionIn V
      (ZFSet.sep (fun A ↦ ∀ B ∈ powersetIn V (powersetIn V (funsIn V l X)),
        cylindersOn V X l ⊆ B → (∀ x ∈ B, funsIn V l X \ x ∈ B) →
        (∀ D ∈ ctbl V B, ZFSet.sUnion D ∈ B) → A ∈ B)
        (powersetIn V (funsIn V l X)))
      (aleph1In V) := by
  have hlv : l ∈ V := TransitiveModel.trans omega_mem hl
  have hU : funsIn V l X ∈ V := funsIn_mem hlv hX
  have hG : cylindersOn V X l ∈ V := cylindersOn_mem hX hlv
  exact generated_size_aleph1 hCH hU hG (by unfold cylindersOn; exact ZFSet.sep_subset)
    (hasInjectionIn_trans hG omega_mem aleph1In_mem
      (cylindersOn_countable hX hl) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))

end TopologyByExample.Forcing.Tools
