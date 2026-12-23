/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.CodeExists

/-!
# Completeness of deterministic Borel codes

We prove `exists_code_of_borel`: every set `A ∈ borel V X l` is evaluated by
a deterministic countable code `C ⊆ codeBase l` in `V` (`HasEval V X l C A`).
The proof runs by `borel_le` on the definable subfamily of coded Borel sets:

1. **Cylinders**: singleton code `{(∅, (2, (i, (j, k))))}` with rank bound `1`.
2. **Complements**: root `(∅, 0)` with child `0` holding the `consSeq 0`-shifted
   code, evaluation, and rank function (rank bound `insert α α`).
3. **Countable unions**: empty union uses the empty cylinder (or `¬ cyl` / union
   of empty cylinders); nonempty countable union uses an internal surjection
   `ω → D`, `exists_selector_of_definable`, `consSeq k`-shifted disjoint subcodes,
   and ordinal rank bound `insert (⋃_k α_k) (⋃_k α_k)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X l k k₁ k₂ s s₁ s₂ C E α r R A : ZFSet.{u}}

/-- Helper: extensionality bounded to `V`. -/
private theorem ext_in_V' {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
    a = b ↔ ∀ t ∈ V, t ∈ a ↔ t ∈ b :=
  ⟨fun h _ _ ↦ by rw [h], fun h ↦ ZFSet.ext fun t ↦
    ⟨fun ht ↦ (h t (TransitiveModel.trans ha ht)).mp ht,
     fun ht ↦ (h t (TransitiveModel.trans hb ht)).mpr ht⟩⟩

/-- Helper: domain of the empty set is empty. -/
private theorem dom_empty : dom (∅ : ZFSet.{u}) = ∅ :=
  ZFSet.ext fun x ↦ by
    rw [mem_dom]
    constructor
    · rintro ⟨_, h⟩; exact (ZFSet.notMem_empty _ h).elim
    · intro h; exact (ZFSet.notMem_empty x h).elim

/-- `consSeq k s` is a function in `finSeqs ZFSet.omega` of length `insert (dom s) (dom s)`. -/
theorem consSeq_isFunc (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    ∃ n ∈ ZFSet.omega.{u}, dom s = n ∧
      ZFSet.IsFunc (insert n n) ZFSet.omega.{u} (consSeq k s) := by
  obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hs
  have hds : dom s = n := dom_eq_of_isFunc hsf
  have hsucc : ∀ {a}, a ∈ ZFSet.omega.{u} → insert a a ∈ ZFSet.omega.{u} := by
    intro a ha; obtain ⟨m, rfl⟩ := mem_omega_iff.mp ha; exact zfNat_mem_omega (m + 1)
  have hmem_cons_pair {j : ZFSet.{u}} (hj : j ∈ dom s) :
      ZFSet.pair (insert j j) (apply s j) ∈ consSeq k s := by
    refine ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr ?_)
    have hjn : j ∈ n := hds ▸ hj
    have hjw : j ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive n hn hjn
    exact ⟨insert j j, hsucc hjw, apply s j,
      apply_mem_codomain hsf hjn, rfl, j, hj, rfl, rfl⟩
  refine ⟨n, hn, hds, ?_, ?_⟩
  · intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hps
    · refine ZFSet.pair_mem_prod.mpr ⟨?_, hk⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      exact zfNat_mem_iff.mpr (Nat.zero_lt_succ m)
    · obtain ⟨i, hi, y, hy, rfl, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
      have hjn : j ∈ n := hds ▸ hj
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hjn)
      have hlt : a < m := zfNat_mem_iff.mp hjn
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.succ_lt_succ hlt), hy⟩
  · intro i hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (hsucc hn) hi)
    have hlt : a < m + 1 := zfNat_mem_iff.mp hi
    cases a with
    | zero =>
      refine ⟨k, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · exact (ZFSet.pair_inj.mp heq).2
      · obtain ⟨w, -, y', -, hpair, j, hj, hweq, -⟩ := ZFSet.mem_pairSep.mp hps
        have h0 : zfNat.{u} 0 = insert j j := (ZFSet.pair_inj.mp hpair).1.trans hweq
        have hjmem : j ∈ zfNat.{u} 0 := h0 ▸ ZFSet.mem_insert j j
        simp [zfNat] at hjmem
    | succ a =>
      have halt : a < m := Nat.lt_of_succ_lt_succ hlt
      have had : zfNat a ∈ dom s := hds ▸ zfNat_mem_iff.mpr halt
      refine ⟨apply s (zfNat a), hmem_cons_pair had, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hy with heq | hps
      · have h0 : zfNat.{u} (a + 1) = zfNat 0 := (ZFSet.pair_inj.mp heq).1
        have := zfNat_injective h0
        omega
      · obtain ⟨w, -, y', -, hpair, j, hj, hweq, hyeq⟩ := ZFSet.mem_pairSep.mp hps
        obtain ⟨hw, hy'⟩ := ZFSet.pair_inj.mp hpair
        have hja : j = zfNat a := by
          have hjw : j ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hn (hds ▸ hj)
          obtain ⟨b, rfl⟩ := mem_omega_iff.mp hjw
          have hb : zfNat.{u} (b + 1) = zfNat (a + 1) := hweq.symm.trans hw.symm
          have := zfNat_injective hb
          exact congrArg zfNat (by omega)
        rw [hy', hyeq, hja]

/-- `consSeq k s` stays in `finSeqs ZFSet.omega`. -/
theorem consSeq_mem_finSeqs (hs : s ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    consSeq k s ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨n, hn, -, hf⟩ := consSeq_isFunc hs hk
  refine mem_finSeqs.mpr ⟨insert n n, ?_, hf⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact zfNat_mem_omega (m + 1)

/-- `consSeq k s` is never the empty sequence. -/
theorem consSeq_ne_empty (k s : ZFSet.{u}) : consSeq k s ≠ ∅ := by
  intro h
  have : ZFSet.pair (zfNat 0) k ∈ (∅ : ZFSet.{u}) := h ▸ ZFSet.mem_insert _ _
  exact ZFSet.notMem_empty _ this

/-- `consSeq` is injective on `ω × finSeqs ω`. -/
theorem consSeq_inj (hk₁ : k₁ ∈ ZFSet.omega.{u}) (hk₂ : k₂ ∈ ZFSet.omega.{u})
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (heq : consSeq k₁ s₁ = consSeq k₂ s₂) : k₁ = k₂ ∧ s₁ = s₂ := by
  obtain ⟨n₁, hn₁, hd₁, hf₁⟩ := consSeq_isFunc hs₁ hk₁
  obtain ⟨n₂, hn₂, hd₂, hf₂⟩ := consSeq_isFunc hs₂ hk₂
  have hk : k₁ = k₂ := by
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hf₁) (ZFSet.mem_insert _ _)
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hf₂) (ZFSet.mem_insert _ _)
    exact h1.symm.trans ((congrArg (fun x ↦ apply x (zfNat 0)) heq).trans h2)
  have hdom : insert n₁ n₁ = insert n₂ n₂ := by
    rw [← dom_eq_of_isFunc hf₁, ← dom_eq_of_isFunc hf₂, heq]
  have hn : n₁ = n₂ := by
    obtain ⟨m₁, hm₁⟩ := mem_omega_iff.mp hn₁
    obtain ⟨m₂, hm₂⟩ := mem_omega_iff.mp hn₂
    have h1 : zfNat.{u} (m₁ + 1) = zfNat (m₂ + 1) := by
      simpa [hm₁, hm₂, zfNat] using hdom
    have hm := zfNat_injective h1
    rw [hm₁, hm₂]; exact congrArg zfNat (by omega)
  subst hn
  have hg₁ : ZFSet.IsFunc n₁ ZFSet.omega.{u} s₁ := by
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs₁
    have hmeq : m = n₁ := (dom_eq_of_isFunc hm).symm.trans hd₁
    rwa [← hmeq]
  have hg₂ : ZFSet.IsFunc n₁ ZFSet.omega.{u} s₂ := by
    obtain ⟨m, -, hm⟩ := mem_finSeqs.mp hs₂
    have hmeq : m = n₁ := (dom_eq_of_isFunc hm).symm.trans hd₂
    rwa [← hmeq]
  refine ⟨hk, func_ext hg₁ hg₂ fun j hj ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn₁
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn₁ hj)
  have hlt : a < m := zfNat_mem_iff.mp hj
  have h1 : apply (consSeq k₁ s₁) (zfNat (a + 1)) = apply s₁ (zfNat a) :=
    apply_eq_of_mem (isFunction_of_isFunc hf₁) (ZFSet.mem_insert_of_mem _
      (Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hg₁ hj,
        zfNat a, hd₁ ▸ hj, rfl, rfl⟩))
  have h2 : apply (consSeq k₂ s₂) (zfNat (a + 1)) = apply s₂ (zfNat a) :=
    apply_eq_of_mem (isFunction_of_isFunc hf₂) (ZFSet.mem_insert_of_mem _
      (Filling.pair_mem_pairSep.mpr ⟨zfNat_mem_omega (a + 1), apply_mem_codomain hg₂ hj,
        zfNat a, hd₂ ▸ hj, rfl, rfl⟩))
  exact h1.symm.trans ((congrArg (fun x ↦ apply x (zfNat (a + 1))) heq).trans h2)

/-- `consSeq` is internal to `V`. -/
theorem consSeq_mem (hk : k ∈ V) (hs : s ∈ V) : consSeq k s ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  exact insert_mem (pair_mem h0 hk) (pairSep_mem (by zfdef [def_app, app_mem]) omega_mem omega_mem)

/-- `consSeq` is first-order definable in `V`. -/
theorem def_consSeq : Definable3 V fun y k s ↦ y = consSeq k s := by
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h : Definable3 V fun y k s ↦ ∀ z ∈ V, z ∈ y ↔
      z = ZFSet.pair (zfNat 0) k ∨
        ∃ i ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair i w ∧
          ∃ j ∈ dom s, i = insert j j ∧ w = apply s j := by
    zfdef [def_app, app_mem]
  refine h.of_iff fun ρ hρ ↦ ?_
  change (∀ z ∈ V, z ∈ ρ 0 ↔ _) ↔ ρ 0 = consSeq (ρ 1) (ρ 2)
  rw [ext_in_V' (hρ 0) (consSeq_mem (hρ 1) (hρ 2))]
  refine forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ?_
  rw [consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]

/-- Shift a relation `R ⊆ finSeqs ω × U` by prepending `k` to every sequence key. -/
def shiftTable (k R U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep
    (fun t y ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ ZFSet.pair s y ∈ R)
    (finSeqs ZFSet.omega.{u}) U

/-- `shiftTable` is internal to `V`. -/
theorem shiftTable_mem (_hk : k ∈ V) (_hR : R ∈ V) {U : ZFSet.{u}} (hU : U ∈ V) :
    shiftTable k R U ∈ V :=
  pairSep_mem (by
    have hFS := finSeqs_mem_of_mem (M := V) omega_mem
    zfdef [def_consSeq]) (finSeqs_mem_of_mem omega_mem) hU

/-- Membership in `shiftTable`. -/
theorem mem_shiftTable {U t y : ZFSet.{u}} (_hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.pair t y ∈ shiftTable k R U ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ y ∈ U ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ ZFSet.pair s y ∈ R := by
  rw [shiftTable, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨t', ht', y', hy', hp, hrest⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨ht', hy', hrest⟩
  · rintro ⟨ht, hy, hrest⟩
    exact ⟨t, ht, y, hy, rfl, hrest⟩

/-- Applying `shiftTable` to `consSeq k s` recovers `apply R s`. -/
theorem apply_shiftTable {U : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hR : IsFunction R) (hsub : R ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) U)
    (hs : s ∈ dom R) :
    apply (shiftTable k R U) (consSeq k s) = apply R s := by
  have hsf : s ∈ finSeqs ZFSet.omega.{u} :=
    (ZFSet.pair_mem_prod.mp (hsub (pair_apply_mem hR hs))).1
  have hyU : apply R s ∈ U :=
    (ZFSet.pair_mem_prod.mp (hsub (pair_apply_mem hR hs))).2
  have hfun : IsFunction (shiftTable k R U) := by
    refine ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
      fun t y₁ y₂ h₁ h₂ ↦ ?_⟩
    obtain ⟨-, -, s₁, hs₁, he₁, hr₁⟩ := (mem_shiftTable hk).mp h₁
    obtain ⟨-, -, s₂, hs₂, he₂, hr₂⟩ := (mem_shiftTable hk).mp h₂
    have hs12 : s₁ = s₂ := (consSeq_inj hk hk hs₁ hs₂ (he₁.symm.trans he₂)).2
    subst hs12
    exact hR.2 s₁ y₁ y₂ hr₁ hr₂
  exact apply_eq_of_mem hfun ((mem_shiftTable hk).mpr
    ⟨consSeq_mem_finSeqs hsf hk, hyU, s, hsf, rfl, pair_apply_mem hR hs⟩)

/-- Every `s ∈ dom (shiftTable k R U)` equals `consSeq k s'` for a unique `s' ∈ dom R`. -/
theorem dom_shiftTable {U : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hsub : R ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) U) :
    s ∈ dom (shiftTable k R U) ↔ ∃ s' ∈ dom R, s = consSeq k s' := by
  constructor
  · intro hs
    obtain ⟨y, hy⟩ := mem_dom.mp hs
    obtain ⟨-, -, s', -, rfl, hr⟩ := (mem_shiftTable hk).mp hy
    exact ⟨s', mem_dom.mpr ⟨y, hr⟩, rfl⟩
  · rintro ⟨s', hs', rfl⟩
    obtain ⟨y, hy⟩ := mem_dom.mp hs'
    obtain ⟨hs'f, hyU⟩ := ZFSet.pair_mem_prod.mp (hsub hy)
    exact mem_dom.mpr ⟨y, (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs hs'f hk, hyU, s', hs'f, rfl, hy⟩⟩

/-- Empty sequence belongs to `finSeqs ZFSet.omega`. -/
private theorem empty_mem_finSeqs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ by simp [zfNat] at h⟩⟩

/-- Helper: any 2-step tree graph `{(∅, v0), (s0, v1)} ∪ {(s0k k, g k) | k ∈ ω}`
is single-valued on its domain. -/
private theorem two_step_isDet {s0 v0 v1 U : ZFSet.{u}} {g : ZFSet.{u} → ZFSet.{u}}
    (hs0 : s0 = snocSeq (∅ : ZFSet.{u}) (zfNat 0))
    (s l₁ l₂ : ZFSet.{u})
    (h1 : ZFSet.pair s l₁ ∈ insert (ZFSet.pair ∅ v0) (insert (ZFSet.pair s0 v1)
      (ZFSet.pairSep (fun s' y ↦ ∃ k ∈ ZFSet.omega.{u}, s' = snocSeq s0 k ∧ y = g k)
        (finSeqs ZFSet.omega.{u}) U)))
    (h2 : ZFSet.pair s l₂ ∈ insert (ZFSet.pair ∅ v0) (insert (ZFSet.pair s0 v1)
      (ZFSet.pairSep (fun s' y ↦ ∃ k ∈ ZFSet.omega.{u}, s' = snocSeq s0 k ∧ y = g k)
        (finSeqs ZFSet.omega.{u}) U))) : l₁ = l₂ := by
  have hs0f : s0 ∈ finSeqs ZFSet.omega.{u} :=
    hs0 ▸ snocSeq_mem_finSeqs empty_mem_finSeqs (zfNat_mem_omega 0)
  have hne0 : s0 ≠ ∅ := hs0 ▸ snocSeq_ne_empty _ _
  have hnek0 (k : ZFSet.{u}) : snocSeq s0 k ≠ ∅ := snocSeq_ne_empty _ _
  have hneks0 (k : ZFSet.{u}) : snocSeq s0 k ≠ s0 := by
    intro he
    have hd : dom (snocSeq s0 k) = dom s0 := congrArg dom he
    rw [dom_snocSeq, hs0, dom_snocSeq, dom_empty] at hd
    have := zfNat_injective (by simpa [zfNat] using hd : zfNat.{u} 2 = zfNat 1)
    omega
  rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1 <;>
  rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2
  · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
  · rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2
    · exact (hne0 ((ZFSet.pair_inj.mp e2).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨_, -, _, -, hp, k, -, he, -⟩ := ZFSet.mem_pairSep.mp h2
      exact (hnek0 k (he.symm.trans ((ZFSet.pair_inj.mp hp).1.symm.trans
        (ZFSet.pair_inj.mp e1).1))).elim
  · rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1
    · exact (hne0 ((ZFSet.pair_inj.mp e1).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨_, -, _, -, hp, k, -, he, -⟩ := ZFSet.mem_pairSep.mp h1
      exact (hnek0 k (he.symm.trans ((ZFSet.pair_inj.mp hp).1.symm.trans
        (ZFSet.pair_inj.mp e2).1))).elim
  · rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨_, -, _, -, hp, k, -, he, -⟩ := ZFSet.mem_pairSep.mp h2
      exact (hneks0 k (he.symm.trans ((ZFSet.pair_inj.mp hp).1.symm.trans
        (ZFSet.pair_inj.mp e1).1))).elim
    · obtain ⟨_, -, _, -, hp, k, -, he, -⟩ := ZFSet.mem_pairSep.mp h1
      exact (hneks0 k (he.symm.trans ((ZFSet.pair_inj.mp hp).1.symm.trans
        (ZFSet.pair_inj.mp e2).1))).elim
    · obtain ⟨_, -, _, -, hp1, k₁, hk₁, he1, hl1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨_, -, _, -, hp2, k₂, hk₂, he2, hl2⟩ := ZFSet.mem_pairSep.mp h2
      have hke := (snocSeq_inj hs0f hs0f (he1.symm.trans ((ZFSet.pair_inj.mp hp1).1.symm.trans
        ((ZFSet.pair_inj.mp hp2).1.trans he2)))).2
      rw [(ZFSet.pair_inj.mp hp1).2, (ZFSet.pair_inj.mp hp2).2, hl1, hl2, hke]

/-- Helper: code for the empty set `∅` when `∅ ∈ l` and every `t ∈ tuples V X l`
has `apply (apply t ∅) ∅ ∈ ω`. -/
private theorem empty_coded (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreal : ∀ t ∈ tuples V X l, apply (apply t ∅) ∅ ∈ ZFSet.omega.{u}) :
    ∃ C ∈ V, HasEval V X l C ∅ := by
  have hlv : l ∈ V := trans omega_mem hl
  have hT := tuples_mem _ hx _ hlv
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  -- Nodes: ∅ (neg), [0] (union), [0, k] (cyl (0, 0, k)).
  let s0 := snocSeq (∅ : ZFSet.{u}) (zfNat 0)
  let s0k (k : ZFSet.{u}) := snocSeq s0 k
  let lbl (k : ZFSet.{u}) := ZFSet.pair (zfNat 2) (ZFSet.pair (∅ : ZFSet.{u}) (ZFSet.pair ∅ k))
  let C := insert (ZFSet.pair ∅ (zfNat 0))
    (insert (ZFSet.pair s0 (zfNat 1))
      (ZFSet.pairSep (fun s y ↦ ∃ k ∈ ZFSet.omega.{u}, s = s0k k ∧ y = lbl k)
        (finSeqs ZFSet.omega.{u}) (codeLabel l)))
  let E := insert (ZFSet.pair ∅ ∅)
    (insert (ZFSet.pair s0 (tuples V X l))
      (ZFSet.pairSep
        (fun s y ↦ ∃ k ∈ ZFSet.omega.{u}, s = s0k k ∧ y = cylSet V X l ∅ ∅ k)
        (finSeqs ZFSet.omega.{u}) (powersetIn V (tuples V X l))))
  let r := insert (ZFSet.pair ∅ (zfNat 2))
    (insert (ZFSet.pair s0 (zfNat 1))
      (ZFSet.pairSep (fun s y ↦ ∃ k ∈ ZFSet.omega.{u}, s = s0k k ∧ y = zfNat 0)
        (finSeqs ZFSet.omega.{u}) (zfNat 3)))
  have hs0f : s0 ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs empty_mem_finSeqs h0w
  have hs0m : s0 ∈ V := insert_mem (pair_mem (dom_mem (empty_mem V)) h0) (empty_mem V)
  have hsnoc_def : ∀ k ∈ V, s0k k ∈ V :=
    fun _ hk ↦ insert_mem (pair_mem (dom_mem hs0m) hk) hs0m
  have hlbl_mem {k} (hk : k ∈ ZFSet.omega.{u}) : lbl k ∈ codeLabel l :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨h0l,
        ZFSet.pair_mem_prod.mpr ⟨h0w, hk⟩⟩⟩, ∅, h0l, ∅, h0w, k, hk, rfl⟩))
  have hcyl_pow {k} (hk : k ∈ ZFSet.omega.{u}) :
      cylSet V X l ∅ ∅ k ∈ powersetIn V (tuples V X l) :=
    (mem_powersetIn hT).mpr
      ⟨cylSet_mem_V hx hlv (empty_mem V) (empty_mem V) (trans omega_mem hk), ZFSet.sep_subset⟩
  have hCmem : C ∈ V :=
    insert_mem (pair_mem (empty_mem V) h0) (insert_mem (pair_mem hs0m h1)
      (pairSep_mem (by zfdef [def_snocSeq, hsnoc_def])
        (finSeqs_mem_of_mem omega_mem) (codeLabel_mem hlv)))
  have hEmem : E ∈ V :=
    insert_mem (pair_mem (empty_mem V) (empty_mem V)) (insert_mem (pair_mem hs0m hT)
      (pairSep_mem (by
        have hcyl_def : Definable2 V fun y k ↦ y = cylSet V X l ∅ ∅ k := by
          refine CaptureTraces.definable_op₁ (cylSet V X l ∅ ∅)
            (fun _ hk ↦ cylSet_mem_V hx hlv (empty_mem V) (empty_mem V) hk) ?_
          have h : Definable2 V fun t k ↦ t ∈ tuples V X l ∧ apply (apply t ∅) ∅ = k := by
            have h0v := empty_mem V
            zfdef [def_app, app_mem]
          exact h.of_iff fun _ _ ↦ by
            change (_ ∈ tuples V X l ∧ _) ↔ _ ∈ cylSet V X l ∅ ∅ _
            rw [cylSet, ZFSet.mem_sep]
        zfdef [def_snocSeq, hsnoc_def, hcyl_def])
        (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hT)))
  have hrmem : r ∈ V :=
    insert_mem (pair_mem (empty_mem V) (trans omega_mem (zfNat_mem_omega 2)))
      (insert_mem (pair_mem hs0m h1)
        (pairSep_mem (by zfdef [def_snocSeq, hsnoc_def])
          (finSeqs_mem_of_mem omega_mem) (trans omega_mem (zfNat_mem_omega 3))))
  have hCsub : C ⊆ codeBase l := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_insert _ _))⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact ZFSet.pair_mem_prod.mpr ⟨hs0f, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
    obtain ⟨s, hs, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, hy⟩
  have hCdet : IsDetCode C := fun s l₁ l₂ h1 h2 ↦ two_step_isDet rfl s l₁ l₂ h1 h2
  have hEf : IsFunction E :=
    ⟨fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz; · exact ⟨_, _, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz; · exact ⟨_, _, rfl⟩
      obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun s y₁ y₂ h1 h2 ↦ two_step_isDet rfl s y₁ y₂ h1 h2⟩
  have hrf : IsFunction r :=
    ⟨fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz; · exact ⟨_, _, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz; · exact ⟨_, _, rfl⟩
      obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun s y₁ y₂ h1 h2 ↦ two_step_isDet rfl s y₁ y₂ h1 h2⟩
  have hdomE {s} : s ∈ dom E ↔ s = ∅ ∨ s = s0 ∨ ∃ k ∈ ZFSet.omega.{u}, s = s0k k := by
    rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hy
      · exact .inl (ZFSet.pair_inj.mp e).1
      rcases ZFSet.mem_insert_iff.mp hy with e | hy
      · exact .inr (.inl (ZFSet.pair_inj.mp e).1)
      obtain ⟨_, -, _, -, hp, k, hk, he, -⟩ := ZFSet.mem_pairSep.mp hy
      exact .inr (.inr ⟨k, hk, (ZFSet.pair_inj.mp hp).1.trans he⟩)
    · rintro (rfl | rfl | ⟨k, hk, rfl⟩)
      · exact ⟨∅, ZFSet.mem_insert _ _⟩
      · exact ⟨_, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
      · exact ⟨_, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (Filling.pair_mem_pairSep.mpr ⟨snocSeq_mem_finSeqs hs0f hk, hcyl_pow hk,
            k, hk, rfl, rfl⟩))⟩
  have hdomr : dom r = dom E := ZFSet.ext fun s ↦ by
    rw [hdomE, mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hy
      · exact .inl (ZFSet.pair_inj.mp e).1
      rcases ZFSet.mem_insert_iff.mp hy with e | hy
      · exact .inr (.inl (ZFSet.pair_inj.mp e).1)
      obtain ⟨_, -, _, -, hp, k, hk, he, -⟩ := ZFSet.mem_pairSep.mp hy
      exact .inr (.inr ⟨k, hk, (ZFSet.pair_inj.mp hp).1.trans he⟩)
    · rintro (rfl | rfl | ⟨k, hk, rfl⟩)
      · exact ⟨zfNat 2, ZFSet.mem_insert _ _⟩
      · exact ⟨zfNat 1, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩
      · exact ⟨zfNat 0, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
          (Filling.pair_mem_pairSep.mpr ⟨snocSeq_mem_finSeqs hs0f hk,
            zfNat_mem_iff.mpr (show 0 < 3 by omega), k, hk, rfl, rfl⟩))⟩
  have hE0 : apply E ∅ = ∅ := apply_eq_of_mem hEf (ZFSet.mem_insert _ _)
  have hEs0 : apply E s0 = tuples V X l :=
    apply_eq_of_mem hEf (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hEs0k {k} (hk : k ∈ ZFSet.omega.{u}) : apply E (s0k k) = cylSet V X l ∅ ∅ k :=
    apply_eq_of_mem hEf (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (Filling.pair_mem_pairSep.mpr
        ⟨snocSeq_mem_finSeqs hs0f hk, hcyl_pow hk, k, hk, rfl, rfl⟩)))
  have hr0 : apply r ∅ = zfNat 2 := apply_eq_of_mem hrf (ZFSet.mem_insert _ _)
  have hrs0 : apply r s0 = zfNat 1 :=
    apply_eq_of_mem hrf (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hrs0k {k} (hk : k ∈ ZFSet.omega.{u}) : apply r (s0k k) = zfNat 0 :=
    apply_eq_of_mem hrf (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (Filling.pair_mem_pairSep.mpr ⟨snocSeq_mem_finSeqs hs0f hk,
        zfNat_mem_iff.mpr (show 0 < 3 by omega), k, hk, rfl, rfl⟩)))
  refine ⟨C, hCmem, hCsub, hCdet, E, hEmem, zfNat 3, trans omega_mem (zfNat_mem_omega 3),
    r, hrmem, ⟨isOrdinal_omega.mem (zfNat_mem_omega 3), hEf, hrf, hdomr, ?_, ?_⟩,
    hdomE.mpr (.inl rfl), hE0⟩
  · intro s hs
    rcases hdomE.mp hs with rfl | rfl | ⟨k, hk, rfl⟩
    · rw [hr0]; exact zfNat_mem_iff.mpr (show 2 < 3 by omega)
    · rw [hrs0]; exact zfNat_mem_iff.mpr (show 1 < 3 by omega)
    · rw [hrs0k hk]; exact zfNat_mem_iff.mpr (show 0 < 3 by omega)
  · intro s hs
    rcases hdomE.mp hs with rfl | rfl | ⟨k, hk, rfl⟩
    · right; left
      refine ⟨ZFSet.mem_insert _ _, hdomE.mpr (.inr (.inl rfl)),
        by rw [hrs0, hr0]; exact zfNat_mem_iff.mpr (show 1 < 2 by omega), ?_⟩
      rw [hE0, hEs0]; ext t; simp [CaptureTraces.mem_neg]
    · right; right
      refine ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _),
        fun k hk ↦ ⟨hdomE.mpr (.inr (.inr ⟨k, hk, rfl⟩)),
          by rw [hrs0k hk, hrs0]; exact zfNat_mem_iff.mpr (show 0 < 1 by omega)⟩, ?_⟩
      rw [hEs0]; ext t
      simp only [ZFSet.mem_sep]
      refine ⟨fun ht ↦ ⟨ht, apply (apply t ∅) ∅, hreal t ht,
        by rw [hEs0k (hreal t ht), cylSet, ZFSet.mem_sep]; exact ⟨ht, rfl⟩⟩, And.left⟩
    · left
      exact ⟨∅, h0l, ∅, h0w, k, hk, ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (Filling.pair_mem_pairSep.mpr ⟨snocSeq_mem_finSeqs hs0f hk, hlbl_mem hk,
          k, hk, rfl, rfl⟩)), hEs0k hk⟩

/-- Helper: `ZFSet.pair x y` is unique; projection lemma for `((C, E), (α, r))`. -/
private theorem pair_pair_inj {a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ : ZFSet.{u}}
    (h : ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair c₁ d₁) =
      ZFSet.pair (ZFSet.pair a₂ b₂) (ZFSet.pair c₂ d₂)) :
    a₁ = a₂ ∧ b₁ = b₂ ∧ c₁ = c₂ ∧ d₁ = d₂ := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  obtain ⟨ha, hb⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨hc, hd⟩ := ZFSet.pair_inj.mp h2
  exact ⟨ha, hb, hc, hd⟩

/-- Helper: every `s ∈ dom E` in a valid code evaluation over `C ⊆ codeBase l`
lies in `finSeqs ZFSet.omega`. -/
private theorem dom_sub_finSeqs {C E α r : ZFSet.{u}}
    (hCsub : C ⊆ codeBase l) (hev : IsCodeEval V X l C E α r)
    {s : ZFSet.{u}} (hs : s ∈ dom E) : s ∈ finSeqs ZFSet.omega.{u} := by
  rcases hev.node s hs with ⟨_, _, _, _, _, _, hc, -⟩ | ⟨hc, -⟩ | ⟨hc, -⟩ <;>
    exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1

/-- Helper: `consSeq k ∅ = snocSeq ∅ k`. -/
private theorem consSeq_empty_eq_snoc (k : ZFSet.{u}) :
    consSeq k ∅ = snocSeq ∅ k := by
  ext z
  rw [consSeq, snocSeq, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff, dom_empty]
  constructor
  · rintro (rfl | h)
    · exact .inl rfl
    · obtain ⟨_, -, _, -, -, _, hj, -⟩ := ZFSet.mem_pairSep.mp h
      exact (ZFSet.notMem_empty _ hj).elim
  · rintro (rfl | h)
    · exact .inl rfl
    · exact (ZFSet.notMem_empty _ h).elim

/-- Helper: `shiftTable` is definable as a binary relation `z ∈ shiftTable k R U`. -/
private theorem def_mem_shiftTable {U : ZFSet.{u}} (hU : U ∈ V) :
    Definable3 V fun z k R ↦ z ∈ shiftTable k R U := by
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have h : Definable3 V fun z k R ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ U, z = ZFSet.pair t y ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ ZFSet.pair s y ∈ R := by
    zfdef [def_consSeq]
  exact h.of_iff fun _ _ ↦ ZFSet.mem_pairSep.symm

/-- Helper: `sUnion` of a set of ordinals is an ordinal. -/
private theorem isOrdinal_sUnion_of_ordinals {O : ZFSet.{u}}
    (hO : ∀ α ∈ O, α.IsOrdinal) : (ZFSet.sUnion O).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩
  · obtain ⟨α, hα, hxα⟩ := ZFSet.mem_sUnion.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨α, hα, (hO α hα).isTransitive x hxα hy⟩
  · obtain ⟨α, hα, hxα⟩ := ZFSet.mem_sUnion.mp hx
    have hxt : x.IsOrdinal := (hO α hα).mem hxα
    exact (ZFSet.isOrdinal_iff_forall_mem_isTransitive.mp hxt).1 y hy hz

omit [TransitiveModel V] in
/-- Helper: single-valuedness of a root plus `consSeq k`-shifted disjoint tables. -/
private theorem join_isDet {wf v0 U : ZFSet.{u}} {A : ZFSet.{u}}
    {pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hsingle : ∀ k ∈ ZFSet.omega.{u},
      ∀ C₁ E₁ α₁ r₁ C₂ E₂ α₂ r₂,
        apply wf k = ZFSet.pair (ZFSet.pair C₁ E₁) (ZFSet.pair α₁ r₁) →
        apply wf k = ZFSet.pair (ZFSet.pair C₂ E₂) (ZFSet.pair α₂ r₂) →
        ∀ s l₁ l₂,
          ZFSet.pair s l₁ ∈ pick C₁ E₁ α₁ r₁ →
          ZFSet.pair s l₂ ∈ pick C₂ E₂ α₂ r₂ → l₁ = l₂)
    {s l₁ l₂ : ZFSet.{u}}
    (h1 : ZFSet.pair s l₁ ∈ insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A))
    (h2 : ZFSet.pair s l₂ ∈ insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A)) : l₁ = l₂ := by
  rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1s <;>
  rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2s
  · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
  · rcases ZFSet.mem_sep.mp h2s with ⟨_, k, hk, _, _, _, _, _, _, _, _, _, hsh⟩
    obtain ⟨-, -, s₂, -, he, -⟩ := (mem_shiftTable hk).mp hsh
    exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
  · rcases ZFSet.mem_sep.mp h1s with ⟨_, k, hk, _, _, _, _, _, _, _, _, _, hsh⟩
    obtain ⟨-, -, s₁, -, he, -⟩ := (mem_shiftTable hk).mp hsh
    exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
  · rcases ZFSet.mem_sep.mp h1s with
      ⟨_, k₁, hk₁, C₁, _, E₁, _, α₁, _, r₁, _, he₁, hs₁⟩
    rcases ZFSet.mem_sep.mp h2s with
      ⟨_, k₂, hk₂, C₂, _, E₂, _, α₂, _, r₂, _, he₂, hs₂⟩
    obtain ⟨-, -, s₁, hsf₁, hes₁, hc₁⟩ := (mem_shiftTable hk₁).mp hs₁
    obtain ⟨-, -, s₂, hsf₂, hes₂, hc₂⟩ := (mem_shiftTable hk₂).mp hs₂
    obtain ⟨hk12, hs12⟩ := consSeq_inj hk₁ hk₂ hsf₁ hsf₂ (hes₁.symm.trans hes₂)
    subst hk12; subst hs12
    exact hsingle k₁ hk₁ C₁ E₁ α₁ r₁ C₂ E₂ α₂ r₂
      he₁ he₂ s₁ l₁ l₂ hc₁ hc₂

/-- Helper: choose a surjection `q : ω → D`, code-evaluation witnesses `wf`,
and a common ordinal rank bound `β` for a nonempty countable subset `D ⊆ Coded`. -/
private theorem join_witnesses (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDc : IsCountableIn V D)
    {d₀ : ZFSet.{u}} (hd₀ : d₀ ∈ D)
    (hcoded : ∀ B ∈ D, ∃ C ∈ powersetIn V (codeBase l), HasEval V X l C B) :
    ∃ q ∈ V, ZFSet.IsFunc ZFSet.omega.{u} D q ∧
      (∀ d ∈ D, ∃ k ∈ ZFSet.omega.{u}, apply q k = d) ∧
      ∃ wf ∈ V,
        (∀ k ∈ ZFSet.omega.{u},
          ∃ C ∈ powersetIn V (codeBase l), ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
            apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
            IsDetCode C ∧ IsCodeEval V X l C E α r ∧
              ∅ ∈ dom E ∧ apply E ∅ = apply q k) ∧
        ∃ β ∈ V, β.IsOrdinal ∧
          ∀ {k C E α r}, k ∈ ZFSet.omega.{u} →
            apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) →
            α.IsOrdinal → α ⊆ β := by
  have hlv : l ∈ V := trans omega_mem hl
  have hCB := codeBase_mem (V := V) hlv
  have hPB := powersetIn_mem hCB
  obtain ⟨g, hgm, hgfunc, hginj⟩ := hDc
  have hRel : Definable2 V fun k d ↦
      (∃ x ∈ D, ZFSet.pair x k ∈ g ∧ d = x) ∨
      ((∀ x ∈ D, ZFSet.pair x k ∉ g) ∧ d = d₀) := by
    have hd0m : d₀ ∈ V := TransitiveModel.trans hDm hd₀
    zfdef
  obtain ⟨q, hqm, hqfunc, hqreal⟩ := exists_selector_of_definable omega_mem hDm hRel
    fun k _ ↦ by
      by_cases h : ∃ x ∈ D, ZFSet.pair x k ∈ g
      · obtain ⟨x, hxD, hxg⟩ := h; exact ⟨x, hxD, .inl ⟨x, hxD, hxg, rfl⟩⟩
      · push Not at h; exact ⟨d₀, hd₀, .inr ⟨h, rfl⟩⟩
  have hq_onto : ∀ d ∈ D, ∃ k ∈ ZFSet.omega.{u}, apply q k = d := by
    intro d hd
    let k := apply g d
    have hkw := apply_mem_codomain hgfunc hd
    have hdg := graph hgfunc hd
    refine ⟨k, hkw, ?_⟩
    rcases hqreal k hkw with ⟨x, hxD, hxg, he⟩ | ⟨hnone, -⟩
    · exact he.trans (hginj x hxD d hd k hkw hxg hdg)
    · exact (hnone d hd hdg).elim
  have hord := definable1_isOrdinal (V := V)
  have hce := def_isCodeEval_pair hx hlv
  let Wit (k w : ZFSet.{u}) : Prop :=
    ∃ C ∈ powersetIn V (codeBase l), ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      w = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      IsDetCode C ∧ IsCodeEval V X l C E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = apply q k
  have hW_def : Definable2 V Wit := by
    have h : Definable2 V fun k w ↦
        ∃ C ∈ powersetIn V (codeBase l), ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          w = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
          (∀ s ∈ V, ∀ l₁ ∈ V, ∀ l₂ ∈ V,
            ZFSet.pair s l₁ ∈ C → ZFSet.pair s l₂ ∈ C → l₁ = l₂) ∧
          (∃ C' ∈ V, ∃ E' ∈ V, ∃ α' ∈ V, ∃ r' ∈ V,
            ZFSet.pair C E = ZFSet.pair C' E' ∧ ZFSet.pair α r = ZFSet.pair α' r' ∧
            IsCodeEval V X l C' E' α' r') ∧
          ∅ ∈ dom E ∧ apply E ∅ = apply q k := by
      zfdef [hce, def_app, app_mem]
    refine h.of_iff fun _ _ ↦
      exists_congr fun C ↦ and_congr_right fun hCP ↦
      exists_congr fun E ↦ and_congr_right fun hEm ↦
      exists_congr fun α ↦ and_congr_right fun hαm ↦
      exists_congr fun r ↦ and_congr_right fun hrm ↦
      and_congr_right fun _ ↦ and_congr ?_ (and_congr_left fun _ ↦ ?_)
    · constructor
      · intro hd s l₁ l₂ h1 h2
        have hCm : C ∈ V := TransitiveModel.trans hPB hCP
        have hp1 : ZFSet.pair s l₁ ∈ V := TransitiveModel.trans hCm h1
        have hp2 : ZFSet.pair s l₂ ∈ V := TransitiveModel.trans hCm h2
        have hpair_l {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V :=
          TransitiveModel.trans (TransitiveModel.trans hp (by
            unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)
        have hpair_r {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : b ∈ V :=
          TransitiveModel.trans (TransitiveModel.trans hp (by
            unfold ZFSet.pair
            exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact hd s (hpair_l hp1) l₁ (hpair_r hp1) l₂ (hpair_r hp2) h1 h2
      · exact fun hd s _ l₁ _ l₂ _ h1 h2 ↦ hd s l₁ l₂ h1 h2
    · constructor
      · rintro ⟨C', -, E', -, α', -, r', -, e1, e2, hc⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        exact hc
      · intro hc; exact ⟨C, trans hPB hCP, E, hEm, α, hαm, r, hrm, rfl, rfl, hc⟩
  have hW_tot : ∀ k ∈ ZFSet.omega.{u}, ∃ w ∈ V, Wit k w := by
    intro k hk
    obtain ⟨C, hCP, -, hdet, E, hEm, α, hαm, r, hrm, hev, hrt, hvl⟩ :=
      hcoded (apply q k) (apply_mem_codomain hqfunc hk)
    exact ⟨ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r),
      pair_mem (pair_mem (trans hPB hCP) hEm) (pair_mem hαm hrm),
      C, hCP, E, hEm, α, hαm, r, hrm, rfl, hdet, hev, hrt, hvl⟩
  obtain ⟨W, hWm, hW⟩ := collection_of_definable hW_def omega_mem hW_tot
  obtain ⟨wf, hwfm, _, hwf⟩ := exists_selector_of_definable omega_mem hWm hW_def hW
  have hα_def : Definable2 V fun k α ↦
      ∃ C ∈ powersetIn V (codeBase l), ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) := by
    zfdef [def_app, app_mem]
  obtain ⟨Uα, hUαm, hUα⟩ := collection_of_definable hα_def omega_mem fun k hk ↦ by
    obtain ⟨C, hCP, E, hEm, α, hαm, r, hrm, he, -⟩ := hwf k hk
    exact ⟨α, hαm, C, hCP, E, hEm, r, hrm, he⟩
  let Ords := ZFSet.sep ZFSet.IsOrdinal Uα
  have hOrds_m : Ords ∈ V := sep_mem_of_definable hord hUαm
  let β := ZFSet.sUnion Ords
  refine ⟨q, hqm, hqfunc, hq_onto, wf, hwfm, hwf, β, sUnion_mem hOrds_m,
    isOrdinal_sUnion_of_ordinals fun _ h ↦ (ZFSet.mem_sep.mp h).2, ?_⟩
  intro k C E α r hk he haord
  obtain ⟨α', hα'U, C', -, E', -, r', -, he'⟩ := hUα k hk
  obtain ⟨-, -, hαeq, -⟩ := pair_pair_inj (he.symm.trans he')
  subst hαeq
  exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_sep.mpr ⟨hα'U, haord⟩, hx⟩

omit [TransitiveModel V] in
/-- Helper: evaluating a shifted entry inside a joined root-plus-disjoint-shifts table. -/
private theorem join_shift_app {wf v0 U A k C E α r s : ZFSet.{u}}
    {pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hk : k ∈ ZFSet.omega.{u}) (hCm : C ∈ V) (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
    (he : apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r))
    (hsub : pick C E α r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) U)
    (hpf : IsFunction (pick C E α r))
    (hAf : IsFunction (insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A)))
    (hAsub : ZFSet.prod (finSeqs ZFSet.omega.{u}) U ⊆ A)
    (hs : s ∈ dom (pick C E α r)) :
    consSeq k s ∈ dom (insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A)) ∧
    apply (insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A)) (consSeq k s) =
      apply (pick C E α r) s := by
  have hsf := (ZFSet.pair_mem_prod.mp (hsub (pair_apply_mem hpf hs))).1
  have hyU := (ZFSet.pair_mem_prod.mp (hsub (pair_apply_mem hpf hs))).2
  have hprod := ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf hk, hyU⟩
  have hpair : ZFSet.pair (consSeq k s) (apply (pick C E α r) s) ∈
      insert (ZFSet.pair ∅ v0)
        (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
          ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
          z ∈ shiftTable k (pick C E α r) U) A) :=
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hAsub hprod,
      k, hk, C, hCm, E, hEm, α, hαm, r, hrm, he,
      (mem_shiftTable hk).mpr ⟨consSeq_mem_finSeqs hsf hk, hyU, s, hsf, rfl,
        pair_apply_mem hpf hs⟩⟩)
  exact ⟨mem_dom.mpr ⟨_, hpair⟩, apply_eq_of_mem hAf hpair⟩

omit [TransitiveModel V] in
/-- Helper: `hdom` membership for a joined root-plus-disjoint-shifts table. -/
private theorem mem_dom_join_iff {wf v0 U A s : ZFSet.{u}}
    {pick : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hpick_sub : ∀ k ∈ ZFSet.omega.{u}, ∀ C E α r,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) →
      pick C E α r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) U)
    (hAsub : ZFSet.prod (finSeqs ZFSet.omega.{u}) U ⊆ A) :
    s ∈ dom (insert (ZFSet.pair ∅ v0)
      (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
        z ∈ shiftTable k (pick C E α r) U) A)) ↔
    s = ∅ ∨ ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      ∃ s' ∈ dom (pick C E α r), s = consSeq k s' := by
  rw [mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    rcases ZFSet.mem_insert_iff.mp hy with e | hys
    · exact .inl (ZFSet.pair_inj.mp e).1
    · rcases ZFSet.mem_sep.mp hys with ⟨_, k, hk, C, hCm, E, hEm, α, hαm, r, hrm, he, hsh⟩
      obtain ⟨-, -, s', -, rfl, hs'⟩ := (mem_shiftTable hk).mp hsh
      exact .inr ⟨k, hk, C, hCm, E, hEm, α, hαm, r, hrm, he, s', mem_dom.mpr ⟨y, hs'⟩, rfl⟩
  · rintro (rfl | ⟨k, hk, C, hCm, E, hEm, α, hαm, r, hrm, he, s', hs', rfl⟩)
    · exact ⟨v0, ZFSet.mem_insert _ _⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hs'
      obtain ⟨hs'f, hyU⟩ := ZFSet.pair_mem_prod.mp (hpick_sub k hk C E α r he hy)
      exact ⟨y, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
        ⟨hAsub (ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs'f hk, hyU⟩),
          k, hk, C, hCm, E, hEm, α, hαm, r, hrm, he,
          (mem_shiftTable hk).mpr ⟨consSeq_mem_finSeqs hs'f hk, hyU, s', hs'f, rfl, hy⟩⟩)⟩

/-- Helper: evaluation graph `E` of a code over `C ⊆ codeBase l` lies inside
`finSeqs ω × powersetIn V (tuples V X l)`. -/
private theorem eval_sub_prod (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {C E α r : ZFSet.{u}} (hCP : C ∈ powersetIn V (codeBase l)) (hEm : E ∈ V)
    (hev : IsCodeEval V X l C E α r) :
    E ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn V (tuples V X l)) := by
  have hlv : l ∈ V := trans omega_mem hl
  have hT := tuples_mem _ hx _ hlv
  have hCB := codeBase_mem (V := V) hlv
  intro z hz
  obtain ⟨s, y, rfl⟩ := hev.eFun.1 z hz
  have hsd : s ∈ dom E := mem_dom.mpr ⟨y, hz⟩
  have hyB := hev.borel hx hlv hEm s hsd
  exact ZFSet.pair_mem_prod.mpr ⟨dom_sub_finSeqs ((mem_powersetIn hCB).mp hCP).2 hev hsd,
    (apply_eq_of_mem hev.eFun hz) ▸ (mem_powersetIn hT).mpr
      ⟨trans (borel_mem _ hx _ hlv) hyB, borel_sub hx hlv hyB⟩⟩

/-- Helper: rank graph `r` of a code over `C ⊆ codeBase l` lies inside
`finSeqs ω × β` whenever `α ⊆ β`. -/
private theorem rank_sub_prod (hl : l ∈ ZFSet.omega.{u})
    {C E α r β : ZFSet.{u}} (hCP : C ∈ powersetIn V (codeBase l))
    (hev : IsCodeEval V X l C E α r) (hαβ : α ⊆ β) :
    r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) β := by
  have hCB := codeBase_mem (V := V) (trans omega_mem hl)
  intro z hz
  obtain ⟨s, γ, rfl⟩ := hev.rFun.1 z hz
  have hsd : s ∈ dom E := hev.dom_eq ▸ mem_dom.mpr ⟨γ, hz⟩
  exact ZFSet.pair_mem_prod.mpr ⟨dom_sub_finSeqs ((mem_powersetIn hCB).mp hCP).2 hev hsd,
    hαβ ((apply_eq_of_mem hev.rFun hz) ▸ hev.rank_mem s hsd)⟩

/-- Helper: assemble a deterministic code for a nonempty countable union of coded
Borel sets from `join_witnesses`. -/
private theorem join_nonempty_coded (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDsub : D ⊆ CaptureTraces.borel V X l)
    (hDc : IsCountableIn V D) {d₀ : ZFSet.{u}} (hd₀ : d₀ ∈ D)
    (hcoded : ∀ B ∈ D, ∃ C ∈ powersetIn V (codeBase l), HasEval V X l C B) :
    ∃ C ∈ V, HasEval V X l C (ZFSet.sUnion D) := by
  have hlv : l ∈ V := trans omega_mem hl
  have hT := tuples_mem _ hx _ hlv
  have hCB := codeBase_mem (V := V) hlv
  have hPB := powersetIn_mem hCB
  have hPU := powersetIn_mem hT
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  obtain ⟨q, -, hqfunc, hq_onto, wf, hwfm, hwf, β, hβm, hβ_ord, hα_sub_β⟩ :=
    join_witnesses hx hl hDm hDc hd₀ hcoded
  -- Assemble C', E', α', r'.
  have hCshift_def := def_mem_shiftTable (V := V) (codeLabel_mem hlv)
  have hEshift_def := def_mem_shiftTable (V := V) hPU
  have hrshift_def := def_mem_shiftTable (V := V) hβm
  let C' := insert (ZFSet.pair ∅ (zfNat 1))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
      ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      z ∈ shiftTable k C (codeLabel l)) (codeBase l))
  let E' := insert (ZFSet.pair ∅ (ZFSet.sUnion D))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
      ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      z ∈ shiftTable k E (powersetIn V (tuples V X l)))
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn V (tuples V X l))))
  let r' := insert (ZFSet.pair ∅ β)
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u},
      ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      z ∈ shiftTable k r β)
      (ZFSet.prod (finSeqs ZFSet.omega.{u}) β))
  have hC'm : C' ∈ V := insert_mem (pair_mem (empty_mem V) h1)
    (sep_mem_of_definable (by zfdef [hCshift_def, def_app, app_mem]) hCB)
  have hE'm : E' ∈ V := insert_mem (pair_mem (empty_mem V) (sUnion_mem hDm))
    (sep_mem_of_definable (by zfdef [hEshift_def, def_app, app_mem]) (prod_mem hFS hPU))
  have hr'm : r' ∈ V := insert_mem (pair_mem (empty_mem V) hβm)
    (sep_mem_of_definable (by zfdef [hrshift_def, def_app, app_mem]) (prod_mem hFS hβm))
  have hC'sub : C' ⊆ codeBase l := fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
    (fun e ↦ e ▸ ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs, ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩)
    (fun h ↦ ZFSet.sep_subset h)
  have hEsub_k {C E α r} (hCP : C ∈ powersetIn V (codeBase l)) (hEm : E ∈ V)
      (hev : IsCodeEval V X l C E α r) := eval_sub_prod hx hl hCP hEm hev
  have hrsub_k {k C E α r} (hk : k ∈ ZFSet.omega.{u}) (hCP : C ∈ powersetIn V (codeBase l))
      (hev : IsCodeEval V X l C E α r)
      (he : apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r)) :=
    rank_sub_prod hl hCP hev (hα_sub_β hk he hev.ord)
  have hC'det : IsDetCode C' := fun _ _ _ h1 h2 ↦
    join_isDet (pick := fun C _ _ _ ↦ C)
      (fun k hk C₁ E₁ α₁ r₁ C₂ E₂ α₂ r₂ e1 e2 s l₁ l₂ c1 c2 ↦ by
      obtain ⟨hCeq, -, -, -⟩ := pair_pair_inj (e1.symm.trans e2)
      subst hCeq
      obtain ⟨C₀, -, E₀, -, α₀, -, r₀, -, e0, hd0, -⟩ := hwf k hk
      obtain ⟨hC0, -, -, -⟩ := pair_pair_inj (e1.symm.trans e0)
      exact hd0 s l₁ l₂ (hC0 ▸ c1) (hC0 ▸ c2)) h1 h2
  have hE'f : IsFunction E' := ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun e ↦ e ▸ ⟨_, _, rfl⟩)
      (fun h ↦ let ⟨a, _, b, _, e⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset h); ⟨a, b, e⟩),
    fun _ _ _ h1 h2 ↦ join_isDet (pick := fun _ E _ _ ↦ E)
      (fun k hk _ _ _ _ _ _ _ _ e1 e2 s y₁ y₂ c1 c2 ↦ by
        obtain ⟨-, hEeq, -, -⟩ := pair_pair_inj (e1.symm.trans e2); subst hEeq
        obtain ⟨_, -, _, -, _, -, _, -, e0, -, hv0, -⟩ := hwf k hk
        obtain ⟨-, hE0, -, -⟩ := pair_pair_inj (e1.symm.trans e0)
        exact hv0.eFun.2 s y₁ y₂ (hE0 ▸ c1) (hE0 ▸ c2)) h1 h2⟩
  have hr'f : IsFunction r' := ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
      (fun e ↦ e ▸ ⟨_, _, rfl⟩)
      (fun h ↦ let ⟨a, _, b, _, e⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset h); ⟨a, b, e⟩),
    fun _ _ _ h1 h2 ↦ join_isDet (pick := fun _ _ _ r ↦ r)
      (fun k hk _ _ _ _ _ _ _ _ e1 e2 s y₁ y₂ c1 c2 ↦ by
        obtain ⟨-, -, -, hreq⟩ := pair_pair_inj (e1.symm.trans e2); subst hreq
        obtain ⟨_, -, _, -, _, -, _, -, e0, -, hv0, -⟩ := hwf k hk
        obtain ⟨-, -, -, hr0⟩ := pair_pair_inj (e1.symm.trans e0)
        exact hv0.rFun.2 s y₁ y₂ (hr0 ▸ c1) (hr0 ▸ c2)) h1 h2⟩
  have hE'mem {k C E α r s} (hk : k ∈ ZFSet.omega.{u})
      (hCP : C ∈ powersetIn V (codeBase l)) (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
      (he : apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r))
      (hev : IsCodeEval V X l C E α r) (hs : s ∈ dom E) :
      consSeq k s ∈ dom E' ∧ apply E' (consSeq k s) = apply E s :=
    join_shift_app (V := V) (pick := fun _ E _ _ ↦ E) hk (trans hPB hCP) hEm hαm hrm he
      (hEsub_k hCP hEm hev) hev.eFun hE'f (fun _ h ↦ h) hs
  have hr'mem {k C E α r s} (hk : k ∈ ZFSet.omega.{u})
      (hCP : C ∈ powersetIn V (codeBase l)) (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
      (he : apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r))
      (hev : IsCodeEval V X l C E α r) (hs : s ∈ dom E) :
      consSeq k s ∈ dom r' ∧ apply r' (consSeq k s) = apply r s :=
    join_shift_app (V := V) (pick := fun _ _ _ r ↦ r) hk (trans hPB hCP) hEm hαm hrm he
      (hrsub_k hk hCP hev he) hev.rFun hr'f (fun _ h ↦ h) (hev.dom_eq.symm ▸ hs)
  have hdomE' {s} : s ∈ dom E' ↔ s = ∅ ∨ ∃ k ∈ ZFSet.omega.{u},
      ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair (ZFSet.pair C E) (ZFSet.pair α r) ∧
      ∃ s' ∈ dom E, s = consSeq k s' :=
    mem_dom_join_iff (V := V) (pick := fun _ E _ _ ↦ E)
      (fun k hk C E α r he ↦ by
        obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, -, r₀, -, he₀, -, hev₀, -⟩ := hwf k hk
        obtain ⟨-, hE0, -, -⟩ := pair_pair_inj (he.symm.trans he₀)
        exact hE0 ▸ hEsub_k hCP₀ hEm₀ hev₀) (fun _ h ↦ h)
  have hdomr' : dom r' = dom E' := ZFSet.ext fun s ↦ by
    rw [hdomE', mem_dom_join_iff (V := V) (pick := fun _ _ _ r ↦ r)
      (fun k hk C E α r he ↦ by
        obtain ⟨C₀, hCP₀, E₀, -, α₀, -, r₀, -, he₀, -, hev₀, -⟩ := hwf k hk
        obtain ⟨-, -, -, hr0⟩ := pair_pair_inj (he.symm.trans he₀)
        exact hr0 ▸ hrsub_k hk hCP₀ hev₀ he₀) (fun _ h ↦ h)]
    refine or_congr Iff.rfl (exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun C ↦ and_congr_right fun _ ↦ exists_congr fun E ↦ and_congr_right fun _ ↦
      exists_congr fun α ↦ and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
      and_congr_right fun he ↦ ?_)
    obtain ⟨C₀, -, E₀, -, α₀, -, r₀, -, he₀, -, hev₀, -⟩ := hwf k hk
    obtain ⟨-, hE0, -, hr0⟩ := pair_pair_inj (he.symm.trans he₀)
    rw [hE0, hr0, hev₀.dom_eq]
  refine ⟨C', hC'm, hC'sub, hC'det, E', hE'm, insert β β, insert_mem hβm hβm, r', hr'm,
    ⟨ZFSet.isOrdinal_succ hβ_ord, hE'f, hr'f, hdomr', ?_, ?_⟩,
    hdomE'.mpr (.inl rfl), apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)⟩
  · intro s hs
    rcases hdomE'.mp hs with rfl | ⟨k, hk, C, -, E, -, α, -, r, -, he, s', hs', rfl⟩
    · rw [apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]; exact ZFSet.mem_insert β β
    · obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, -, hev₀, -⟩ := hwf k hk
      obtain ⟨-, hE0, -, hr0⟩ := pair_pair_inj (he.symm.trans he₀)
      subst hE0; subst hr0
      rw [(hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2]
      exact ZFSet.mem_insert_of_mem _ (hα_sub_β hk he₀ hev₀.ord (hev₀.rank_mem s' hs'))
  · intro s hs
    rcases hdomE'.mp hs with rfl | ⟨k, hk, C, -, E, -, α, -, r, -, he, s', hs', rfl⟩
    · right; right
      refine ⟨ZFSet.mem_insert _ _, fun k hk ↦ ?_, ?_⟩
      · obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, -, hev₀, hrt₀, -⟩ := hwf k hk
        rw [← consSeq_empty_eq_snoc]
        refine ⟨(hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hrt₀).1, ?_⟩
        rw [(hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hrt₀).2,
          apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]
        exact hα_sub_β hk he₀ hev₀.ord (hev₀.rank_mem ∅ hrt₀)
      · rw [apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)]
        ext t
        simp only [ZFSet.mem_sUnion, ZFSet.mem_sep]
        constructor
        · rintro ⟨d, hdD, htd⟩
          obtain ⟨k, hk, hqk⟩ := hq_onto d hdD
          obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀,
            he₀, -, hev₀, hrt₀, hvl₀⟩ := hwf k hk
          refine ⟨borel_sub hx hlv (hDsub hdD) htd, k, hk, ?_⟩
          rw [← consSeq_empty_eq_snoc,
            (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hrt₀).2, hvl₀, hqk]
          exact htd
        · rintro ⟨-, k, hk, htk⟩
          obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀,
            he₀, -, hev₀, hrt₀, hvl₀⟩ := hwf k hk
          rw [← consSeq_empty_eq_snoc,
            (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hrt₀).2, hvl₀] at htk
          exact ⟨apply q k, apply_mem_codomain hqfunc hk, htk⟩
    · obtain ⟨C₀, hCP₀, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, -, hev₀, -⟩ := hwf k hk
      obtain ⟨-, hE0, -, hr0⟩ := pair_pair_inj (he.symm.trans he₀)
      subst hE0; subst hr0
      have hs'f := dom_sub_finSeqs ((mem_powersetIn hCB).mp hCP₀).2 hev₀ hs'
      have hliftC {lbl : ZFSet.{u}} (hlbl : lbl ∈ codeLabel l)
          (hm : ZFSet.pair s' lbl ∈ C₀) : ZFSet.pair (consSeq k s') lbl ∈ C' :=
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs'f hk, hlbl⟩,
            k, hk, C₀, trans hPB hCP₀, E, hEm₀, α₀, hαm₀, r, hrm₀, he₀,
            (mem_shiftTable hk).mpr ⟨consSeq_mem_finSeqs hs'f hk, hlbl, s', hs'f, rfl, hm⟩⟩)
      rcases hev₀.node s' hs' with
        ⟨i, hi, j, hj, m, hm, hc, heq⟩ | ⟨hc, hch, hr, heq⟩ | ⟨hc, hch, heq⟩
      · left
        refine ⟨i, hi, j, hj, m, hm, hliftC (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi,
            ZFSet.pair_mem_prod.mpr ⟨hj, hm⟩⟩⟩, i, hi, j, hj, m, hm, rfl⟩))) hc, ?_⟩
        rw [(hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2, heq]
      · right; left
        refine ⟨hliftC (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) hc,
          by rw [← consSeq_snoc hs'f hk (zfNat_mem_omega 0)]
             exact (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hch).1,
          by rw [← consSeq_snoc hs'f hk (zfNat_mem_omega 0),
               (hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hch).2,
               (hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2]; exact hr,
          by rw [← consSeq_snoc hs'f hk (zfNat_mem_omega 0),
               (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hch).2,
               (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2]; exact heq⟩
      · right; right
        refine ⟨hliftC (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl)))) hc, fun m hm ↦ ?_, ?_⟩
        · rw [← consSeq_snoc hs'f hk hm]
          exact ⟨(hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ (hch m hm).1).1,
            by rw [(hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ (hch m hm).1).2,
                 (hr'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2]; exact (hch m hm).2⟩
        · rw [(hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ hs').2, heq]
          congr 1; ext t
          exact exists_congr fun m ↦ and_congr_right fun hm ↦ by
            rw [← consSeq_snoc hs'f hk hm,
              (hE'mem hk hCP₀ hEm₀ hαm₀ hrm₀ he₀ hev₀ (hch m hm).1).2]

/-- Helper: complement of a coded Borel set is coded. -/
private theorem compl_coded (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {B : ZFSet.{u}} (hBb : B ∈ CaptureTraces.borel V X l)
    {C : ZFSet.{u}} (hCP : C ∈ powersetIn V (codeBase l)) (hEv : HasEval V X l C B) :
    ∃ C' ∈ V, HasEval V X l C' (CaptureTraces.neg (tuples V X l) B) := by
  have hlv : l ∈ V := trans omega_mem hl
  have hT := tuples_mem _ hx _ hlv
  have hCB := codeBase_mem (V := V) hlv
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  obtain ⟨-, hdet, E, hEm, α, hαm, r, hrm, hev, hroot, hval⟩ := hEv
  have hCm : C ∈ V := ((mem_powersetIn hCB).mp hCP).1
  have hCsub : C ⊆ codeBase l := ((mem_powersetIn hCB).mp hCP).2
  have hNBb := (borel_closed hx hlv).compl B hBb
  have hNBm : CaptureTraces.neg (tuples V X l) B ∈ V := trans (borel_mem _ hx _ hlv) hNBb
  let E' := insert (ZFSet.pair ∅ (CaptureTraces.neg (tuples V X l) B))
    (shiftTable (zfNat 0) E (powersetIn V (tuples V X l)))
  let C' := insert (ZFSet.pair ∅ (zfNat 0)) (shiftTable (zfNat 0) C (codeLabel l))
  let r' := insert (ZFSet.pair ∅ α) (shiftTable (zfNat 0) r α)
  have hEsub : E ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn V (tuples V X l)) := by
    intro z hz
    obtain ⟨s, y, rfl⟩ := hev.eFun.1 z hz
    have hsdom : s ∈ dom E := mem_dom.mpr ⟨y, hz⟩
    have hys : y = apply E s := (apply_eq_of_mem hev.eFun hz).symm
    have hyB : apply E s ∈ CaptureTraces.borel V X l := hev.borel hx hlv hEm s hsdom
    exact ZFSet.pair_mem_prod.mpr ⟨dom_sub_finSeqs hCsub hev hsdom,
      hys ▸ (mem_powersetIn hT).mpr
      ⟨trans (borel_mem _ hx _ hlv) hyB, borel_sub hx hlv hyB⟩⟩
  have hrsub : r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) α := by
    intro z hz
    obtain ⟨s, β, rfl⟩ := hev.rFun.1 z hz
    have hsdom : s ∈ dom E := hev.dom_eq ▸ mem_dom.mpr ⟨β, hz⟩
    exact ZFSet.pair_mem_prod.mpr ⟨dom_sub_finSeqs hCsub hev hsdom,
      (apply_eq_of_mem hev.rFun hz) ▸ hev.rank_mem s hsdom⟩
  have hC'm : C' ∈ V := insert_mem (pair_mem (empty_mem V) h0)
    (shiftTable_mem h0 hCm (codeLabel_mem hlv))
  have hE'm : E' ∈ V := insert_mem (pair_mem (empty_mem V) hNBm)
    (shiftTable_mem h0 hEm (powersetIn_mem hT))
  have hr'm : r' ∈ V := insert_mem (pair_mem (empty_mem V) hαm)
    (shiftTable_mem h0 hrm hαm)
  have hC'sub : C' ⊆ codeBase l := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨t, ht, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hzs
      exact ZFSet.pair_mem_prod.mpr ⟨ht, hy⟩
  have hC'det : IsDetCode C' := by
    intro s l₁ l₂ h1 h2
    rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1s <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2s
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨-, -, s₂, -, he, -⟩ := (mem_shiftTable h0w).mp h2s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨-, -, s₁, -, he, -⟩ := (mem_shiftTable h0w).mp h1s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨-, -, s₁, hs₁, he₁, hc₁⟩ := (mem_shiftTable h0w).mp h1s
      obtain ⟨-, -, s₂, hs₂, he₂, hc₂⟩ := (mem_shiftTable h0w).mp h2s
      have hseq := (consSeq_inj h0w h0w hs₁ hs₂ (he₁.symm.trans he₂)).2
      subst hseq; exact hdet s₁ l₁ l₂ hc₁ hc₂
  have hE'f : IsFunction E' := by
    refine ⟨fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
      · exact ⟨_, _, rfl⟩
      · obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hzs; exact ⟨_, _, rfl⟩,
      fun s y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1s <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2s
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨-, -, s₂, -, he, -⟩ := (mem_shiftTable h0w).mp h2s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨-, -, s₁, -, he, -⟩ := (mem_shiftTable h0w).mp h1s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨-, -, s₁, hs₁, he₁, hc₁⟩ := (mem_shiftTable h0w).mp h1s
      obtain ⟨-, -, s₂, hs₂, he₂, hc₂⟩ := (mem_shiftTable h0w).mp h2s
      have hseq := (consSeq_inj h0w h0w hs₁ hs₂ (he₁.symm.trans he₂)).2
      subst hseq; exact hev.eFun.2 s₁ y₁ y₂ hc₁ hc₂
  have hr'f : IsFunction r' := by
    refine ⟨fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
      · exact ⟨_, _, rfl⟩
      · obtain ⟨_, _, _, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hzs; exact ⟨_, _, rfl⟩,
      fun s y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1s <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2s
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · obtain ⟨-, -, s₂, -, he, -⟩ := (mem_shiftTable h0w).mp h2s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · obtain ⟨-, -, s₁, -, he, -⟩ := (mem_shiftTable h0w).mp h1s
      exact (consSeq_ne_empty _ _ (he.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨-, -, s₁, hs₁, he₁, hc₁⟩ := (mem_shiftTable h0w).mp h1s
      obtain ⟨-, -, s₂, hs₂, he₂, hc₂⟩ := (mem_shiftTable h0w).mp h2s
      have hseq := (consSeq_inj h0w h0w hs₁ hs₂ (he₁.symm.trans he₂)).2
      subst hseq; exact hev.rFun.2 s₁ y₁ y₂ hc₁ hc₂
  have hE'app_old {s} (hs : s ∈ dom E) : apply E' (consSeq (zfNat 0) s) = apply E s := by
    have hsf := (ZFSet.pair_mem_prod.mp (hEsub (pair_apply_mem hev.eFun hs))).1
    have hyU := (ZFSet.pair_mem_prod.mp (hEsub (pair_apply_mem hev.eFun hs))).2
    exact apply_eq_of_mem hE'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftTable h0w).mpr ⟨consSeq_mem_finSeqs hsf h0w, hyU, s, hsf, rfl,
        pair_apply_mem hev.eFun hs⟩))
  have hr'app_old {s} (hs : s ∈ dom E) : apply r' (consSeq (zfNat 0) s) = apply r s := by
    have hsd : s ∈ dom r := hev.dom_eq.symm ▸ hs
    have hsf := (ZFSet.pair_mem_prod.mp (hrsub (pair_apply_mem hev.rFun hsd))).1
    have hyU := (ZFSet.pair_mem_prod.mp (hrsub (pair_apply_mem hev.rFun hsd))).2
    exact apply_eq_of_mem hr'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftTable h0w).mpr ⟨consSeq_mem_finSeqs hsf h0w, hyU, s, hsf, rfl,
        pair_apply_mem hev.rFun hsd⟩))
  have hdomE' {s} : s ∈ dom E' ↔ s = ∅ ∨ ∃ s' ∈ dom E, s = consSeq (zfNat 0) s' := by
    rw [mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hys
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨-, -, s', -, rfl, hs'⟩ := (mem_shiftTable h0w).mp hys
        exact .inr ⟨s', mem_dom.mpr ⟨y, hs'⟩, rfl⟩
    · rintro (rfl | ⟨s', hs', rfl⟩)
      · exact ⟨_, ZFSet.mem_insert _ _⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hs'
        obtain ⟨hs'f, hyU⟩ := ZFSet.pair_mem_prod.mp (hEsub hy)
        exact ⟨y, ZFSet.mem_insert_of_mem _
          ((mem_shiftTable h0w).mpr ⟨consSeq_mem_finSeqs hs'f h0w, hyU, s', hs'f, rfl, hy⟩)⟩
  have hdomr' : dom r' = dom E' := ZFSet.ext fun s ↦ by
    rw [hdomE', mem_dom]
    constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hys
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨-, -, s', -, rfl, hs'⟩ := (mem_shiftTable h0w).mp hys
        exact .inr ⟨s', hev.dom_eq ▸ mem_dom.mpr ⟨y, hs'⟩, rfl⟩
    · rintro (rfl | ⟨s', hs', rfl⟩)
      · exact ⟨α, ZFSet.mem_insert _ _⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp (hev.dom_eq.symm ▸ hs')
        obtain ⟨hs'f, hyU⟩ := ZFSet.pair_mem_prod.mp (hrsub hy)
        exact ⟨y, ZFSet.mem_insert_of_mem _
          ((mem_shiftTable h0w).mpr ⟨consSeq_mem_finSeqs hs'f h0w, hyU, s', hs'f, rfl, hy⟩)⟩
  have hcons_empty := consSeq_empty_eq_snoc (zfNat 0)
  refine ⟨C', hC'm, hC'sub, hC'det, E', hE'm, insert α α, insert_mem hαm hαm, r', hr'm,
    ⟨ZFSet.isOrdinal_succ hev.ord, hE'f, hr'f, hdomr', ?_, ?_⟩,
    hdomE'.mpr (.inl rfl), apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)⟩
  · intro s hs
    rcases hdomE'.mp hs with rfl | ⟨s', hs', rfl⟩
    · rw [apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]; exact ZFSet.mem_insert α α
    · rw [hr'app_old hs']; exact ZFSet.mem_insert_of_mem _ (hev.rank_mem s' hs')
  · intro s hs
    rcases hdomE'.mp hs with rfl | ⟨s', hs', rfl⟩
    · right; left
      refine ⟨ZFSet.mem_insert _ _,
        hcons_empty ▸ hdomE'.mpr (.inr ⟨∅, hroot, rfl⟩), ?_, ?_⟩
      · rw [← hcons_empty, hr'app_old hroot, apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]
        exact hev.rank_mem ∅ hroot
      · rw [← hcons_empty, hE'app_old hroot, hval, apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)]
    · have hs'f := dom_sub_finSeqs hCsub hev hs'
      have hliftC {lbl : ZFSet.{u}} (hlbl : lbl ∈ codeLabel l) (hm : ZFSet.pair s' lbl ∈ C) :
          ZFSet.pair (consSeq (zfNat 0) s') lbl ∈ C' :=
        ZFSet.mem_insert_of_mem _ ((mem_shiftTable h0w).mpr
          ⟨consSeq_mem_finSeqs hs'f h0w, hlbl, s', hs'f, rfl, hm⟩)
      rcases hev.node s' hs' with
        ⟨i, hi, j, hj, k, hk, hc, he⟩ | ⟨hc, hch, hr, he⟩ | ⟨hc, hch, he⟩
      · left
        refine ⟨i, hi, j, hj, k, hk, hliftC (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi,
            ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩, i, hi, j, hj, k, hk, rfl⟩))) hc, ?_⟩
        rw [hE'app_old hs', he]
      · right; left
        refine ⟨hliftC (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) hc,
          by rw [← consSeq_snoc hs'f h0w h0w]; exact hdomE'.mpr (.inr ⟨_, hch, rfl⟩),
          by rw [← consSeq_snoc hs'f h0w h0w, hr'app_old hch, hr'app_old hs']; exact hr,
          by rw [← consSeq_snoc hs'f h0w h0w, hE'app_old hch, hE'app_old hs']; exact he⟩
      · right; right
        refine ⟨hliftC (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl)))) hc, fun k hk ↦ ?_, ?_⟩
        · rw [← consSeq_snoc hs'f h0w hk]
          exact ⟨hdomE'.mpr (.inr ⟨_, (hch k hk).1, rfl⟩),
            by rw [hr'app_old (hch k hk).1, hr'app_old hs']; exact (hch k hk).2⟩
        · rw [hE'app_old hs', he]
          congr 1; ext t
          exact exists_congr fun k ↦ and_congr_right fun hk ↦ by
            rw [← consSeq_snoc hs'f h0w hk, hE'app_old (hch k hk).1]

/-- Every set in `borel V X l` is evaluated by a deterministic code `C ⊆ codeBase l` in `V`. -/
theorem exists_code_of_borel (hx : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreal : ∀ t ∈ tuples V X l, apply (apply t ∅) ∅ ∈ ZFSet.omega.{u})
    (hA : A ∈ CaptureTraces.borel V X l) :
    ∃ C ∈ V, HasEval V X l C A := by
  have hlv : l ∈ V := trans omega_mem hl
  have hT := tuples_mem _ hx _ hlv
  have hCB := codeBase_mem (V := V) hlv
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have h0 : zfNat.{u} 0 ∈ V := trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have heval_def : Definable1 V fun B ↦
      ∃ C ∈ powersetIn V (codeBase l), HasEval V X l C B := by
    have hP := powersetIn_mem hCB
    zfdef [def_hasEval hx hlv]
  let Coded := ZFSet.sep (fun B ↦ ∃ C ∈ powersetIn V (codeBase l), HasEval V X l C B)
    (CaptureTraces.borel V X l)
  have hCoded_mem : Coded ∈ V := sep_mem_of_definable heval_def (borel_mem _ hx _ hlv)
  have hCoded_sub : Coded ⊆ CaptureTraces.borel V X l := ZFSet.sep_subset
  have hpack {B C E α r} (hB : B ∈ CaptureTraces.borel V X l)
      (hCm : C ∈ V) (hCsub : C ⊆ codeBase l) (hdet : IsDetCode C)
      (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
      (hev : IsCodeEval V X l C E α r) (hroot : ∅ ∈ dom E) (hval : apply E ∅ = B) :
      B ∈ Coded :=
    ZFSet.mem_sep.mpr ⟨hB, C, (mem_powersetIn hCB).mpr ⟨hCm, hCsub⟩,
      hCsub, hdet, E, hEm, α, hαm, r, hrm, hev, hroot, hval⟩
  -- 1. Cylinders are coded.
  have hcyl : cylinders V X l ⊆ Coded := by
    intro B hB
    obtain ⟨hBm, hBsub, i, hi, j, hj, k, hk, hcyl⟩ := (mem_cylinders hx hlv).mp hB
    have hBeq : B = cylSet V X l i j k := ZFSet.ext fun t ↦ by
      rw [cylSet, ZFSet.mem_sep]
      exact ⟨fun ht ↦ ⟨hBsub ht, (hcyl t (hBsub ht)).mp ht⟩,
        fun ⟨ht, he⟩ ↦ (hcyl t ht).mpr he⟩
    let lbl := ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))
    have hlbm : lbl ∈ codeLabel l := ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi,
        ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩, i, hi, j, hj, k, hk, rfl⟩))
    have hlblV : lbl ∈ V := trans (codeLabel_mem hlv) hlbm
    let C : ZFSet.{u} := {ZFSet.pair ∅ lbl}
    let E : ZFSet.{u} := {ZFSet.pair ∅ B}
    let r : ZFSet.{u} := {ZFSet.pair ∅ (zfNat 0)}
    have hCm : C ∈ V := singleton_mem (pair_mem (empty_mem V) hlblV)
    have hEm : E ∈ V := singleton_mem (pair_mem (empty_mem V) hBm)
    have hrm : r ∈ V := singleton_mem (pair_mem (empty_mem V) h0)
    have hEf : IsFunction E :=
      ⟨fun z hz ↦ by rcases ZFSet.mem_singleton.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
    have hrf : IsFunction r :=
      ⟨fun z hz ↦ by rcases ZFSet.mem_singleton.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
    have hdomE : ∀ s, s ∈ dom E ↔ s = ∅ := fun s ↦ by
      rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
        fun h ↦ h ▸ ⟨B, ZFSet.mem_singleton.mpr rfl⟩⟩
    have hdomr : dom r = dom E := ZFSet.ext fun s ↦ by
      rw [hdomE, mem_dom]
      exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
        fun h ↦ h ▸ ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl⟩⟩
    refine hpack (cylinder_borel hx hlv hB) hCm
      (fun z hz ↦ by
        rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs, hlbm⟩)
      (fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm)
      hEm h1 hrm ⟨ZFSet.isOrdinal_succ (isOrdinal_omega.mem h0w), hEf, hrf, hdomr,
        fun s hs ↦ by
          rw [(hdomE s).mp hs, apply_eq_of_mem hrf (ZFSet.mem_singleton.mpr rfl)]
          exact ZFSet.mem_insert _ _,
        fun s hs ↦ .inl ⟨i, hi, j, hj, k, hk,
          by rw [(hdomE s).mp hs]; exact ZFSet.mem_singleton.mpr rfl,
          by rw [(hdomE s).mp hs, apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl), hBeq]⟩⟩
      ((hdomE ∅).mpr rfl) (apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl))
  -- 2. Complements are coded.
  have hcompl : ∀ B ∈ Coded, CaptureTraces.neg (tuples V X l) B ∈ Coded := by
    intro B hB
    obtain ⟨hBb, C, hCP, hEv⟩ := ZFSet.mem_sep.mp hB
    obtain ⟨C', hC'm, hCs, hCd, E', hE'm, α', hα'm, r', hr'm, hev', hrt', hvl'⟩ :=
      compl_coded hx hl hBb hCP hEv
    exact hpack ((borel_closed hx hlv).compl B hBb)
      hC'm hCs hCd hE'm hα'm hr'm hev' hrt' hvl'
  -- 3. Countable unions are coded.
  have hjoin : ∀ D ∈ V, D ⊆ Coded → IsCountableIn V D → ZFSet.sUnion D ∈ Coded := by
    intro D hDm hDsub hDc
    have hUb : ZFSet.sUnion D ∈ CaptureTraces.borel V X l :=
      (borel_closed hx hlv).join D hDm (fun _ h ↦ hCoded_sub (hDsub h)) hDc
    by_cases hne : ∃ d₀ ∈ D, True
    · obtain ⟨d₀, hd₀, -⟩ := hne
      obtain ⟨C, hCm, hCs, hCd, E, hEm, α, hαm, r, hrm, hev, hrt, hvl⟩ :=
        join_nonempty_coded hx hl hDm (fun _ h ↦ hCoded_sub (hDsub h)) hDc hd₀
          (fun _ h ↦ (ZFSet.mem_sep.mp (hDsub h)).2)
      exact hpack hUb hCm hCs hCd hEm hαm hrm hev hrt hvl
    · have hDempty : D = ∅ := ZFSet.ext fun x ↦
        ⟨fun hx ↦ (hne ⟨x, hx, trivial⟩).elim, fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩
      rw [hDempty, ZFSet.sUnion_empty]
      obtain ⟨C, hCm, hEv⟩ := empty_coded hx hl h0l hreal
      obtain ⟨hCs, hCd, E, hEm, α, hαm, r, hrm, hev, hrt, hvl⟩ := hEv
      exact hpack (by rw [hDempty, ZFSet.sUnion_empty] at hUb; exact hUb)
        hCm hCs hCd hEm hαm hrm hev hrt hvl
  exact (ZFSet.mem_sep.mp (borel_le hx hlv hCoded_mem
    ⟨fun _ h ↦ borel_sub hx hlv (hCoded_sub h), hcompl, hjoin⟩ hcyl hA)).2.elim
    fun C hC ↦ ⟨C, TransitiveModel.trans (powersetIn_mem hCB) hC.1, hC.2⟩

end TopologyByExample.Forcing.CaptureBorelStep
