/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TupleTower
public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete

/-!
# Explicit combinators on deterministic Borel codes

We provide elementary, exact semantic combinators on deterministic Borel
codes `C ⊆ codeBase (zfNat n)` evaluated on Cantor tuples via
`CaptureTheta.evalCodeOn` (reusing `CaptureBorelStep.consSeq` and
`shiftTable`):

1. `cylCode`, `hasEval_cylCode`, `evalCodeOn_cylCode`: single cylinder.
2. `negCode`, `hasEval_negCode`, `evalCodeOn_negCode`: Boolean complement.
3. `unionCode`, `hasEval_unionCode`, `evalCodeOn_unionCode`: countable
   `ω`-indexed union.
4. `interCode`, `hasEval_interCode`, `evalCodeOn_interCode`: countable
   `ω`-indexed intersection.
5. `pairUnionCode`, `pairInterCode`: binary union and intersection.
6. `emptyCode`, `topCode`: constant `∅` and `tuples` (for `0 < n`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X C C₁ C₂ F z : ZFSet.{u}} {n i j b : ℕ}

/-! ### Basic helpers -/

private theorem empty_mem_finSeqs' : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩

private theorem dom_empty' : dom (∅ : ZFSet.{u}) = ∅ :=
  ZFSet.ext fun x ↦ by
    rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.notMem_empty _ h).elim,
      fun h ↦ (ZFSet.notMem_empty x h).elim⟩

private theorem pair_lr_mem {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem isOrdinal_sUnion_ord {O : ZFSet.{u}} (hO : ∀ a ∈ O, a.IsOrdinal) :
    (ZFSet.sUnion O).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩
  · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨a, ha, (hO a ha).isTransitive x hxa hy⟩
  · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
    exact ((hO a ha).mem hxa).isTransitive y hy hz

private theorem consSeq_empty_eq {k : ZFSet.{u}} :
    consSeq k ∅ = snocSeq ∅ k := by
  ext z
  simp only [consSeq, snocSeq, dom_empty', ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
  constructor
  · rintro (rfl | ⟨_, _, _, _, _, _, h, _, _⟩)
    · exact .inl rfl
    · exact (ZFSet.notMem_empty _ h).elim
  · rintro (rfl | h)
    · exact .inl rfl
    · exact (ZFSet.notMem_empty _ h).elim

/-- Shift every pair `(s, y) ∈ R` with `s ∈ finSeqs ω` to `(consSeq k s, y)`. -/
def shiftRel (k R : ZFSet.{u}) : ZFSet.{u} :=
  shiftTable k R (ran R)

private theorem consSeq_mem_all : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
  fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem ha hb

private theorem shiftRel_mem {k R : ZFSet.{u}} (hk : k ∈ V) (hR : R ∈ V) :
    shiftRel k R ∈ V :=
  CaptureBorelStep.shiftTable_mem hk hR (ran_mem hR)

private theorem mem_shiftRel {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    w ∈ shiftRel k R ↔ ∃ s y, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq k s) y := by
  constructor
  · intro hw
    obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨s, _, hsy, rfl⟩
  · rintro ⟨s, y, hsy, rfl⟩
    have hs := hdom s y hsy
    exact (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs hs hk, mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩

private theorem shiftRel_isFunction {k R : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hR : IsFunction R)
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    IsFunction (shiftRel k R) := by
  refine ⟨fun w hw ↦ by
    obtain ⟨_, _, _, rfl⟩ := (mem_shiftRel hk hdom).mp hw; exact ⟨_, _, rfl⟩,
    fun a b₁ b₂ h1 h2 ↦ ?_⟩
  obtain ⟨s₁, y₁, hs₁, he₁⟩ := (mem_shiftRel hk hdom).mp h1
  obtain ⟨s₂, y₂, hs₂, he₂⟩ := (mem_shiftRel hk hdom).mp h2
  obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp he₂
  have hseq := (consSeq_inj hk hk (hdom s₁ y₁ hs₁) (hdom s₂ y₂ hs₂) (ha1.symm.trans ha2)).2
  exact hb1.trans ((hR.2 s₁ y₁ y₂ hs₁ (hseq ▸ hs₂)).trans hb2.symm)

private theorem snocSeq_isFunction {t m k : ZFSet.{u}}
    (htf : ZFSet.IsFunc m ZFSet.omega.{u} t) :
    IsFunction (insert (ZFSet.pair m k) t) := by
  have hdt : dom t = m := dom_eq_of_isFunc htf
  refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | ht'
    · exact ⟨_, _, rfl⟩
    · obtain ⟨_, _, _, _, rfl⟩ := ZFSet.mem_prod.mp (htf.1 ht'); exact ⟨_, _, rfl⟩
  · rcases ZFSet.mem_insert_iff.mp h1 with e1 | t1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | t2
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp e1).1 ▸ hdt ▸ mem_dom.mpr ⟨b₂, t2⟩)).elim
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp e2).1 ▸ hdt ▸ mem_dom.mpr ⟨b₁, t1⟩)).elim
    · exact (isFunction_of_isFunc htf).2 a b₁ b₂ t1 t2

private theorem consSeq_snocSeq {c t k : ZFSet.{u}}
    (_hc : c ∈ ZFSet.omega.{u}) (ht : t ∈ finSeqs ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    consSeq c (snocSeq t k) = snocSeq (consSeq c t) k := by
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  have hdt : dom t = m := dom_eq_of_isFunc htf
  have hsucc : ∀ {a : ZFSet.{u}}, a ∈ ZFSet.omega.{u} → insert a a ∈ ZFSet.omega.{u} := by
    intro a ha; obtain ⟨n, rfl⟩ := mem_omega_iff.mp ha; exact zfNat_mem_omega (n + 1)
  have hsn_fn : IsFunction (insert (ZFSet.pair m k) t) := snocSeq_isFunction htf
  have hds : dom (consSeq c t) = insert m m := by
    ext x; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with he | hps
      · have hx : x = zfNat 0 := (ZFSet.pair_inj.mp he).1
        rw [hx]; obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
        exact zfNat_mem_iff.mpr (Nat.zero_lt_succ n)
      · obtain ⟨_, _, _, -, hp, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hps
        rw [(ZFSet.pair_inj.mp hp).1]
        have hjm : j ∈ m := hdt ▸ hj
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨a, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hjm)
        exact zfNat_mem_iff.mpr (Nat.succ_lt_succ (zfNat_mem_iff.mp hjm))
    · intro hx
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hx)
      cases a with
      | zero => exact ⟨c, ZFSet.mem_insert _ _⟩
      | succ a =>
        have halt : a < n := Nat.lt_of_succ_lt_succ (zfNat_mem_iff.mp hx)
        have ha_d : zfNat a ∈ dom t := hdt ▸ zfNat_mem_iff.mpr halt
        exact ⟨apply t (zfNat a), ZFSet.mem_insert_of_mem _ (ZFSet.mem_pairSep.mpr
          ⟨zfNat (a + 1), zfNat_mem_omega (a + 1),
           apply t (zfNat a), apply_mem_codomain htf (zfNat_mem_iff.mpr halt),
           rfl, zfNat a, ha_d, rfl, rfl⟩)⟩
  ext z
  have hmem_L : z ∈ consSeq c (snocSeq t k) ↔
      z = ZFSet.pair (zfNat 0) c ∨
      z = ZFSet.pair (insert m m) k ∨
      ∃ j ∈ m, z = ZFSet.pair (insert j j) (apply t j) := by
    rw [consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
    refine or_congr_right ⟨?_, ?_⟩
    · rintro ⟨i, hi, y, hy, rfl, j, hjd, rfl, rfl⟩
      obtain ⟨w, hw⟩ := mem_dom.mp hjd
      have hw' : ZFSet.pair j w = ZFSet.pair m k ∨ ZFSet.pair j w ∈ t := by
        simpa [snocSeq, hdt] using hw
      rcases hw' with he | hwt
      · obtain ⟨hjm, hwk⟩ := ZFSet.pair_inj.mp he
        subst hjm; subst hwk
        left
        have happ : apply (snocSeq t w) j = w := by
          change apply (insert (ZFSet.pair (dom t) w) t) j = w
          rw [hdt]; exact apply_eq_of_mem hsn_fn (ZFSet.mem_insert _ _)
        rw [happ]
      · have hjm : j ∈ m := hdt ▸ mem_dom.mpr ⟨w, hwt⟩
        right
        have happ : apply (snocSeq t k) j = apply t j := by
          change apply (insert (ZFSet.pair (dom t) k) t) j = apply t j
          rw [hdt]; exact apply_eq_of_mem hsn_fn (ZFSet.mem_insert_of_mem _
            (pair_apply_mem (isFunction_of_isFunc htf) (mem_dom.mpr ⟨w, hwt⟩)))
        exact ⟨j, hjm, by rw [happ]⟩
    · rintro (rfl | ⟨j, hjm, rfl⟩)
      · have happ : apply (snocSeq t k) m = k := by
          change apply (insert (ZFSet.pair (dom t) k) t) m = k
          rw [hdt]; exact apply_eq_of_mem hsn_fn (ZFSet.mem_insert _ _)
        have hmd : m ∈ dom (snocSeq t k) := mem_dom.mpr ⟨k, by
          change ZFSet.pair m k ∈ insert (ZFSet.pair (dom t) k) t
          rw [hdt]; exact ZFSet.mem_insert _ _⟩
        exact ⟨insert m m, hsucc hm, k, hk, rfl, m, hmd, rfl, happ.symm⟩
      · have hjt : j ∈ dom t := hdt.symm ▸ hjm
        have happ : apply (snocSeq t k) j = apply t j := by
          change apply (insert (ZFSet.pair (dom t) k) t) j = apply t j
          rw [hdt]; exact apply_eq_of_mem hsn_fn (ZFSet.mem_insert_of_mem _
            (pair_apply_mem (isFunction_of_isFunc htf) hjt))
        have hjd : j ∈ dom (snocSeq t k) := mem_dom.mpr ⟨apply t j, by
          change ZFSet.pair j (apply t j) ∈ insert (ZFSet.pair (dom t) k) t
          rw [hdt]; exact ZFSet.mem_insert_of_mem _
            (pair_apply_mem (isFunction_of_isFunc htf) hjt)⟩
        have hjw := isOrdinal_omega.isTransitive m hm hjm
        exact ⟨insert j j, hsucc hjw, apply t j, apply_mem_codomain htf hjm, rfl,
          j, hjd, rfl, happ.symm⟩
  have hmem_R : z ∈ snocSeq (consSeq c t) k ↔
      z = ZFSet.pair (zfNat 0) c ∨
      z = ZFSet.pair (insert m m) k ∨
      ∃ j ∈ m, z = ZFSet.pair (insert j j) (apply t j) := by
    rw [snocSeq, hds, ZFSet.mem_insert_iff, consSeq, ZFSet.mem_insert_iff, ZFSet.mem_pairSep]
    constructor
    · rintro (rfl | rfl | ⟨_, _, _, _, rfl, j, hjd, rfl, rfl⟩)
      · exact .inr (.inl rfl)
      · exact .inl rfl
      · exact .inr (.inr ⟨j, hdt ▸ hjd, rfl⟩)
    · rintro (rfl | rfl | ⟨j, hjm, rfl⟩)
      · exact .inr (.inl rfl)
      · exact .inl rfl
      · have hjw := isOrdinal_omega.isTransitive m hm hjm
        exact .inr (.inr ⟨insert j j, hsucc hjw, apply t j, apply_mem_codomain htf hjm, rfl,
          j, hdt.symm ▸ hjm, rfl, rfl⟩)
  exact hmem_L.trans hmem_R.symm

private theorem dom_sub_finSeqs' {C E α r : ZFSet.{u}} {n : ℕ}
    (hCsub : C ⊆ codeBase (zfNat n)) (hev : IsCodeEval V X (zfNat n) C E α r)
    {s : ZFSet.{u}} (hs : s ∈ dom E) : s ∈ finSeqs ZFSet.omega.{u} := by
  rcases hev.node s hs with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
    exact (ZFSet.pair_mem_prod.mp (hCsub h)).1

private theorem codeLabel_mem_V (l : ℕ) : codeLabel (zfNat.{u} l) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
  have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
  have hdef : Definable1 V fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm)

private theorem codeBase_mem_V (l : ℕ) : codeBase (zfNat.{u} l) ∈ V :=
  prod_mem (finSeqs_mem_of_mem omega_mem) (codeLabel_mem_V l)

/-! ### 1. Single cylinder code `cylCode i j b` -/

/-- Single cylinder deterministic code `x(i)(j) = b`. -/
def cylCode (i j b : ℕ) : ZFSet.{u} :=
  {ZFSet.pair (∅ : ZFSet.{u})
    (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b))))}

/-- `cylCode i j b` belongs to `V`. -/
theorem cylCode_mem (i j b : ℕ) : cylCode.{u} i j b ∈ V :=
  singleton_mem (pair_mem (empty_mem V)
    (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
      (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega i))
        (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega j))
          (TransitiveModel.trans omega_mem (zfNat_mem_omega b))))))

/-- `cylCode i j b` evaluates to `cylSet V X (zfNat n) (zfNat i) (zfNat j) (zfNat b)`. -/
theorem hasEval_cylCode (hX : X ∈ V) (hi : i < n) (j b : ℕ) :
    HasEval V X (zfNat n) (cylCode i j b)
      (cylSet V X (zfNat n) (zfNat i) (zfNat j) (zfNat b)) := by
  have hi_m := zfNat_mem_iff.mpr hi
  have hj_w := zfNat_mem_omega.{u} j
  have hb_w := zfNat_mem_omega.{u} b
  have hl_m : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  let B := cylSet V X (zfNat n) (zfNat i) (zfNat j) (zfNat b)
  let E : ZFSet.{u} := {ZFSet.pair ∅ B}
  let r : ZFSet.{u} := {ZFSet.pair ∅ (zfNat 0)}
  have hBm : B ∈ V := cylSet_mem_V hX hl_m
    (TransitiveModel.trans omega_mem (zfNat_mem_omega i))
    (TransitiveModel.trans omega_mem hj_w) (TransitiveModel.trans omega_mem hb_w)
  have hEf : IsFunction E :=
    ⟨fun z hz ↦ by rw [ZFSet.mem_singleton.mp hz]; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
       (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hrf : IsFunction r :=
    ⟨fun z hz ↦ by rw [ZFSet.mem_singleton.mp hz]; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
       (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
  have hdomE : ∀ s, s ∈ dom E ↔ s = ∅ := fun s ↦ by
    rw [mem_dom]; exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
      fun h ↦ h ▸ ⟨B, ZFSet.mem_singleton.mpr rfl⟩⟩
  refine ⟨fun z hz ↦ ?_, fun _ _ _ h1 h2 ↦
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm,
    E, singleton_mem (pair_mem (empty_mem V) hBm),
    zfNat 1, TransitiveModel.trans omega_mem (zfNat_mem_omega 1),
    r, singleton_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))),
    ⟨isOrdinal_omega.mem (zfNat_mem_omega 1), hEf, hrf,
      ZFSet.ext fun s ↦ by
        rw [hdomE, mem_dom]
        exact ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
          fun h ↦ h ▸ ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl⟩⟩,
      fun s hs ↦ by
        rw [(hdomE s).mp hs, apply_eq_of_mem hrf (ZFSet.mem_singleton.mpr rfl)]
        exact zfNat_mem_iff.mpr (by omega),
      fun s hs ↦ .inl ⟨zfNat i, hi_m, zfNat j, hj_w, zfNat b, hb_w,
        by rw [(hdomE s).mp hs]; exact ZFSet.mem_singleton.mpr rfl,
        by rw [(hdomE s).mp hs, apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl)]⟩⟩,
    (hdomE ∅).mpr rfl, apply_eq_of_mem hEf (ZFSet.mem_singleton.mpr rfl)⟩
  rw [ZFSet.mem_singleton.mp hz]
  refine ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs', ?_⟩
  rw [codeLabel, ZFSet.mem_union]; right
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
      ZFSet.pair_mem_prod.mpr ⟨hi_m, ZFSet.pair_mem_prod.mpr ⟨hj_w, hb_w⟩⟩⟩,
    zfNat i, hi_m, zfNat j, hj_w, zfNat b, hb_w, rfl⟩

/-- `evalCodeOn` on `cylCode i j b`. -/
theorem evalCodeOn_cylCode (hi : i < n) (j b : ℕ)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (cylCode i j b) z ↔ apply (apply z (zfNat i)) (zfNat j) = zfNat b := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_cylCode cantorRealsIn_mem hi j b)]
  exact ZFSet.mem_sep.trans (and_iff_right hz)

/-! ### 2. Complement code `negCode C` -/

/-- Complement of a deterministic Borel code. -/
def negCode (C : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (∅ : ZFSet.{u}) (zfNat 0)) (shiftRel (zfNat 0) C)

/-- `negCode C` belongs to `V` when `C ∈ V`. -/
theorem negCode_mem (hC : C ∈ V) : negCode C ∈ V :=
  insert_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))
    (shiftRel_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)) hC)

/-- Definability of `C = negCode (apply F k)` in `V`. -/
private theorem def_eq_negCode_apply (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply F k → s ∈ finSeqs ZFSet.omega.{u}) :
    Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply F k) := by
  have h0w := zfNat_mem_omega.{u} 0
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem h0w
  have h : Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧ ∀ w ∈ V, w ∈ C ↔
      w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ t ∈ V, ∃ y ∈ V, ZFSet.pair t y ∈ apply F k ∧
        w = ZFSet.pair (consSeq (zfNat 0) t) y := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hk ↦
    ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
  · by_cases hw : w ∈ V
    · refine (hall w hw).trans ?_
      rw [negCode, ZFSet.mem_insert_iff, mem_shiftRel h0w (hsub (ρ 0) hk)]
      exact or_congr_right ⟨fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩,
        fun ⟨t, y, ht, hw⟩ ↦
          let ⟨hl, hr⟩ := pair_lr_mem (TransitiveModel.trans (apply_mem hF (hρ 0)) ht)
          ⟨t, hl, y, hr, ht, hw⟩⟩
    · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
        fun h1 ↦ (hw (TransitiveModel.trans (negCode_mem (apply_mem hF (hρ 0))) h1)).elim⟩
  · rw [show ρ 1 = negCode (apply F (ρ 0)) from he, negCode,
      ZFSet.mem_insert_iff, mem_shiftRel h0w (hsub (ρ 0) hk)]
    exact or_congr_right ⟨fun ⟨t, y, ht, hw⟩ ↦
        let ⟨hl, hr⟩ := pair_lr_mem (TransitiveModel.trans (apply_mem hF (hρ 0)) ht)
        ⟨t, hl, y, hr, ht, hw⟩,
      fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩⟩

/-- `negCode` evaluates to the complement of `C`'s evaluation. -/
theorem hasEval_negCode {A : ZFSet.{u}} (hX : X ∈ V) (hev : HasEval V X (zfNat n) C A) :
    HasEval V X (zfNat n) (negCode C) (tuples V X (zfNat n) \ A) := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := hev
  have h0w := zfNat_mem_omega.{u} 0
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem h0w
  have htm := tuples_mem _ hX _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hBm : tuples V X (zfNat n) \ A ∈ V :=
    sdiff_mem htm (hA ▸ apply_mem hEm (empty_mem V))
  have hCdom : ∀ s y, ZFSet.pair s y ∈ C → s ∈ finSeqs ZFSet.omega.{u} := fun _ _ h ↦
    (ZFSet.pair_mem_prod.mp (hCsub h)).1
  have hEdom : ∀ s y, ZFSet.pair s y ∈ E → s ∈ finSeqs ZFSet.omega.{u} := fun s y h ↦
    dom_sub_finSeqs' hCsub hce (mem_dom.mpr ⟨y, h⟩)
  have hrdom : ∀ s y, ZFSet.pair s y ∈ r → s ∈ finSeqs ZFSet.omega.{u} := fun s y h ↦
    dom_sub_finSeqs' hCsub hce (hce.dom_eq ▸ mem_dom.mpr ⟨y, h⟩)
  let E' := insert (ZFSet.pair ∅ (tuples V X (zfNat n) \ A)) (shiftRel (zfNat 0) E)
  let r' := insert (ZFSet.pair ∅ α) (shiftRel (zfNat 0) r)
  have hmk_fn : ∀ {U v : ZFSet.{u}}, IsFunction U →
      (∀ s y, ZFSet.pair s y ∈ U → s ∈ finSeqs ZFSet.omega.{u}) →
      IsFunction (insert (ZFSet.pair ∅ v) (shiftRel (zfNat 0) U)) := by
    intro U v hUf hUd
    refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hsh
      · exact ⟨_, _, rfl⟩
      · obtain ⟨_, _, _, rfl⟩ := (mem_shiftRel h0w hUd).mp hsh; exact ⟨_, _, rfl⟩
    · rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · rcases (mem_shiftRel h0w hUd).mp s2 with ⟨t, _, _, he⟩
        exact (consSeq_ne_empty (zfNat 0) t
          ((ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
      · rcases (mem_shiftRel h0w hUd).mp s1 with ⟨t, _, _, he⟩
        exact (consSeq_ne_empty (zfNat 0) t
          ((ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
      · exact (shiftRel_isFunction h0w hUf hUd).2 a b₁ b₂ s1 s2
  have hE'f := hmk_fn (v := tuples V X (zfNat n) \ A) hce.eFun hEdom
  have hr'f := hmk_fn (v := α) hce.rFun hrdom
  have happE0 : apply E' ∅ = tuples V X (zfNat n) \ A := apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)
  have happr0 : apply r' ∅ = α := apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)
  have happEs : ∀ {t : ZFSet.{u}}, t ∈ dom E →
      apply E' (consSeq (zfNat 0) t) = apply E t := fun {t} ht ↦
    apply_eq_of_mem hE'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftRel h0w hEdom).mpr ⟨t, apply E t, pair_apply_mem hce.eFun ht, rfl⟩))
  have happrs : ∀ {t : ZFSet.{u}}, t ∈ dom r →
      apply r' (consSeq (zfNat 0) t) = apply r t := fun {t} ht ↦
    apply_eq_of_mem hr'f (ZFSet.mem_insert_of_mem _
      ((mem_shiftRel h0w hrdom).mpr ⟨t, apply r t, pair_apply_mem hce.rFun ht, rfl⟩))
  have hdom_iff : ∀ {U v s : ZFSet.{u}}
      (_hUd : ∀ t y, ZFSet.pair t y ∈ U → t ∈ finSeqs ZFSet.omega.{u}),
      s ∈ dom (insert (ZFSet.pair ∅ v) (shiftRel (zfNat 0) U)) ↔
        s = ∅ ∨ ∃ t ∈ dom U, s = consSeq (zfNat 0) t := by
    intro U v s hUd; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with he | hsh
      · exact .inl (ZFSet.pair_inj.mp he).1
      · obtain ⟨t, y', ht, he⟩ := (mem_shiftRel h0w hUd).mp hsh
        exact .inr ⟨t, mem_dom.mpr ⟨y', ht⟩, (ZFSet.pair_inj.mp he).1⟩
    · rintro (rfl | ⟨t, ht, rfl⟩)
      · exact ⟨v, ZFSet.mem_insert _ _⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp ht
        exact ⟨y, ZFSet.mem_insert_of_mem _ ((mem_shiftRel h0w hUd).mpr ⟨t, y, hy, rfl⟩)⟩
  refine ⟨fun z hz ↦ ?_, fun s y₁ y₂ h1 h2 ↦ ?_,
    E', insert_mem (pair_mem (empty_mem V) hBm) (shiftRel_mem h0m hEm),
    insert α α, insert_mem hαm hαm,
    r', insert_mem (pair_mem (empty_mem V) hαm) (shiftRel_mem h0m hrm),
    ⟨ZFSet.isOrdinal_succ hce.ord, hE'f, hr'f,
      ZFSet.ext fun s ↦ by rw [hdom_iff hrdom, hdom_iff hEdom, hce.dom_eq],
      fun s hs ↦ by
        rcases (hdom_iff hEdom).mp hs with rfl | ⟨t, ht, rfl⟩
        · rw [happr0]; exact ZFSet.mem_insert _ _
        · rw [happrs (hce.dom_eq.symm ▸ ht)]
          exact ZFSet.mem_insert_of_mem _ (hce.rank_mem t ht),
      fun s hs ↦ ?_⟩,
    (hdom_iff hEdom).mpr (.inl rfl), happE0⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs',
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨t, y, ht, rfl⟩ := (mem_shiftRel h0w hCdom).mp hsh
      obtain ⟨t', ht', y', hy', hp⟩ := ZFSet.mem_prod.mp (hCsub ht)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' h0w, hy'⟩
  · rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · rcases (mem_shiftRel h0w hCdom).mp s2 with ⟨t, _, _, he⟩
      exact (consSeq_ne_empty (zfNat 0) t
        ((ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · rcases (mem_shiftRel h0w hCdom).mp s1 with ⟨t, _, _, he⟩
      exact (consSeq_ne_empty (zfNat 0) t
        ((ZFSet.pair_inj.mp he).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨t₁, y₁', ht₁, he₁⟩ := (mem_shiftRel h0w hCdom).mp s1
      obtain ⟨t₂, y₂', ht₂, he₂⟩ := (mem_shiftRel h0w hCdom).mp s2
      obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp he₂
      have hte := (consSeq_inj h0w h0w (hCdom _ _ ht₁) (hCdom _ _ ht₂) (ha1.symm.trans ha2)).2
      exact hb1.trans ((hdet t₁ y₁' y₂' ht₁ (hte ▸ ht₂)).trans hb2.symm)
  · rcases (hdom_iff hEdom).mp hs with rfl | ⟨t, ht, rfl⟩
    · right; left
      have hsn_eq : snocSeq (∅ : ZFSet.{u}) (zfNat 0) = consSeq (zfNat 0) ∅ :=
        consSeq_empty_eq.symm
      refine ⟨ZFSet.mem_insert _ _,
        by rw [hsn_eq]; exact (hdom_iff hEdom).mpr (.inr ⟨∅, hd0, rfl⟩),
        by rw [hsn_eq, happr0, happrs (hce.dom_eq.symm ▸ hd0)]; exact hce.rank_mem ∅ hd0,
        by
          rw [hsn_eq, happE0, happEs hd0, hA]
          exact ZFSet.ext fun y ↦ by simp [CaptureTraces.mem_neg, ZFSet.mem_sdiff]⟩
    · rcases hce.node t ht with ⟨i, hi, j, hj, k, hk, hC', hE'⟩ |
          ⟨hC', hsn, hrk, hE'⟩ | ⟨hC', hsn, hE'⟩
      · left
        exact ⟨i, hi, j, hj, k, hk,
          ZFSet.mem_insert_of_mem _ ((mem_shiftRel h0w hCdom).mpr ⟨t, _, hC', rfl⟩),
          by rw [happEs ht, hE']⟩
      · right; left
        have hce_eq := consSeq_snocSeq h0w (dom_sub_finSeqs' hCsub hce ht) h0w
        refine ⟨ZFSet.mem_insert_of_mem _ ((mem_shiftRel h0w hCdom).mpr ⟨t, _, hC', rfl⟩),
          by rw [← hce_eq]; exact (hdom_iff hEdom).mpr (.inr ⟨snocSeq t (zfNat 0), hsn, rfl⟩),
          by
            rw [← hce_eq, happrs (t := snocSeq t (zfNat 0)) (hce.dom_eq.symm ▸ hsn),
              happrs (t := t) (hce.dom_eq.symm ▸ ht)]
            exact hrk,
          by rw [← hce_eq, happEs ht, happEs hsn, hE']⟩
      · right; right
        refine ⟨ZFSet.mem_insert_of_mem _ ((mem_shiftRel h0w hCdom).mpr ⟨t, _, hC', rfl⟩),
          fun k hk ↦ by
            have hce_eq := consSeq_snocSeq h0w (dom_sub_finSeqs' hCsub hce ht) hk
            refine ⟨?_, ?_⟩
            · rw [← hce_eq]; exact (hdom_iff hEdom).mpr (.inr ⟨snocSeq t k, (hsn k hk).1, rfl⟩)
            · rw [← hce_eq, happrs (t := snocSeq t k) (hce.dom_eq.symm ▸ (hsn k hk).1),
                happrs (t := t) (hce.dom_eq.symm ▸ ht)]
              exact (hsn k hk).2,
          by rw [happEs ht, hE']
             exact ZFSet.ext fun y ↦ by
               simp only [ZFSet.mem_sep]
               refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
               rw [← consSeq_snocSeq h0w (dom_sub_finSeqs' hCsub hce ht) hk, happEs (hsn k hk).1]⟩

/-- `evalCodeOn` on `negCode C`. -/
theorem evalCodeOn_negCode {A : ZFSet.{u}}
    (hev : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (negCode C) z ↔ ¬ evalCodeOn W n C z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_negCode cantorRealsIn_mem hev),
    evalCodeOn_iff_of_hasEval hev, ZFSet.mem_sdiff]
  exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩

/-! ### 3. Countable union code `unionCode n F` -/

/-- Shifted union of an `ω`-indexed family `F` of deterministic Borel codes
of arity `n`. -/
def unionCode (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (∅ : ZFSet.{u}) (zfNat 1))
    (ZFSet.sep (fun w ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y)
      (codeBase (zfNat n)))

/-- `unionCode n F` belongs to `V` when `F ∈ V`. -/
theorem unionCode_mem (n : ℕ) (hF : F ∈ V) : unionCode n F ∈ V := by
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hlm : codeLabel (zfNat.{u} n) ∈ V := codeLabel_mem_V n
  have hdef : Definable1 V fun w ↦ ∃ k ∈ ZFSet.omega.{u},
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
  exact insert_mem (pair_mem (empty_mem V) (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)))
    (sep_mem_of_definable hdef (codeBase_mem_V n))

/-- Membership in `unionCode n F` when every `apply F k ⊆ codeBase (zfNat n)`. -/
theorem mem_unionCode (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {w : ZFSet.{u}} :
    w ∈ unionCode n F ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ t y, ZFSet.pair t y ∈ apply F k ∧
        w = ZFSet.pair (consSeq k t) y := by
  rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right ⟨fun ⟨_, k, hk, t, _, y, _, hty, hw⟩ ↦ ⟨k, hk, t, y, hty, hw⟩, ?_⟩
  rintro ⟨k, hk, t, y, hty, rfl⟩
  obtain ⟨t', ht', y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk hty)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' hk, hy'⟩, k, hk, t, ht', y, hy', hty, rfl⟩

set_option linter.longDeclaration false in
/-- `unionCode` evaluates to the `ω`-indexed union of the evaluations of `apply F k`. -/
theorem hasEval_unionCode (hX : X ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V X (zfNat n) (apply F k) (A k)) :
    HasEval V X (zfNat n) (unionCode n F)
      (ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) (tuples V X (zfNat n))) := by
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have htm := tuples_mem _ hX _ hnm
  have hce_def := def_isCodeEval_pair hX hnm
  let Wit (k w : ZFSet.{u}) : Prop :=
    ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      w = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
      IsCodeEval V X (zfNat n) (apply F k) E α r ∧
      (∅ : ZFSet.{u}) ∈ dom E
  have hW_def : Definable2 V Wit := by
    have h : Definable2 V fun k w ↦
        ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          w = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          (∃ C' ∈ V, ∃ E' ∈ V, ∃ α' ∈ V, ∃ r' ∈ V,
            ZFSet.pair (apply F k) E = ZFSet.pair C' E' ∧
            ZFSet.pair α r = ZFSet.pair α' r' ∧
            IsCodeEval V X (zfNat n) C' E' α' r') ∧
          (∅ : ZFSet.{u}) ∈ dom E := by
      zfdef [hce_def, def_app, app_mem, def_dom]
    refine h.of_iff fun ρ hρ ↦
      exists_congr fun E ↦ and_congr_right fun hEm ↦
      exists_congr fun α ↦ and_congr_right fun hαm ↦
      exists_congr fun r ↦ and_congr_right fun hrm ↦
      and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
    constructor
    · rintro ⟨C', -, E', -, α', -, r', -, e1, e2, hc⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      exact hc
    · intro hc; exact ⟨_, apply_mem hF (hρ 0), E, hEm, α, hαm, r, hrm, rfl, rfl, hc⟩
  obtain ⟨Wset, hWm, hW⟩ := collection_of_definable hW_def omega_mem fun k hk ↦ by
    obtain ⟨_, _, E, hEm, α, hαm, r, hrm, hce, hd0, -⟩ := hev k hk
    exact ⟨ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r),
      pair_mem (pair_mem (apply_mem hF (TransitiveModel.trans omega_mem hk)) hEm)
        (pair_mem hαm hrm),
      E, hEm, α, hαm, r, hrm, rfl, hce, hd0⟩
  obtain ⟨wf, hwfm, _, hwf⟩ := exists_selector_of_definable omega_mem hWm hW_def hW
  have hpp_inj : ∀ {a₁ b₁ c₁ d₁ a₂ b₂ c₂ d₂ : ZFSet.{u}},
      ZFSet.pair (ZFSet.pair a₁ b₁) (ZFSet.pair c₁ d₁) =
        ZFSet.pair (ZFSet.pair a₂ b₂) (ZFSet.pair c₂ d₂) →
      a₁ = a₂ ∧ b₁ = b₂ ∧ c₁ = c₂ ∧ d₁ = d₂ := fun h ↦ by
    obtain ⟨e1, e2⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    exact ⟨rfl, rfl, rfl, rfl⟩
  have hα_def : Definable2 V fun k α ↦
      ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) := by
    zfdef [def_app, app_mem]
  obtain ⟨Uα, hUαm, hUα⟩ := collection_of_definable hα_def omega_mem fun k hk ↦ by
    obtain ⟨E, hEm, α, hαm, r, hrm, he, -⟩ := hwf k hk
    exact ⟨α, hαm, E, hEm, r, hrm, he⟩
  have hord_def := definable1_isOrdinal (V := V)
  let Ords := ZFSet.sep ZFSet.IsOrdinal Uα
  have hOrds_m : Ords ∈ V := sep_mem_of_definable hord_def hUαm
  let β := ZFSet.sUnion Ords
  have hβm : β ∈ V := sUnion_mem hOrds_m
  have hβord : β.IsOrdinal := isOrdinal_sUnion_ord fun _ h ↦ (ZFSet.mem_sep.mp h).2
  have hα_sub : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      α.IsOrdinal → α ⊆ β := by
    intro k E α r hk he haord
    obtain ⟨α', hα'U, E', -, r', -, he'⟩ := hUα k hk
    obtain ⟨-, -, hαeq, -⟩ := hpp_inj (he.symm.trans he')
    subst hαeq
    exact fun x hx ↦ ZFSet.mem_sUnion.mpr ⟨α, ZFSet.mem_sep.mpr ⟨hα'U, haord⟩, hx⟩
  have hval_eq : ∀ {k E α r}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      apply E ∅ = A k := by
    intro k E α r hk he
    obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, hd0₀⟩ := hwf k hk
    obtain ⟨-, hEe, -, -⟩ := hpp_inj (he.symm.trans he₀)
    subst hEe
    obtain ⟨_, hdet, E₁, -, α₁, -, r₁, -, hce₁, hd0₁, hA₁⟩ := hev k hk
    have hiff := isCodeEval_mem_iff (fun _ h ↦ h) hX (zfNat_mem_omega n) hdet hce₀ hce₁ ∅ hd0₀ hd0₁
    have hsub_t : ∀ {E' α' r' : ZFSet.{u}}, IsCodeEval V X (zfNat n) (apply F k) E' α' r' →
        (∅ : ZFSet.{u}) ∈ dom E' → apply E' ∅ ⊆ tuples V X (zfNat n) := by
      intro E' α' r' hce' hd' x hx
      rcases hce'.node ∅ hd' with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
      · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
      · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
      · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    exact ZFSet.ext fun x ↦
      ⟨fun hx ↦ hA₁ ▸ (hiff x (hsub_t hce₀ hd0₀ hx)).mp hx,
       fun hx ↦ (hiff x (hsub_t hce₁ hd0₁ (hA₁.symm ▸ hx))).mpr (hA₁.symm ▸ hx)⟩
  let Tset := ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) (tuples V X (zfNat n))
  have hTset_m : Tset ∈ V := by
    have hTdef : Definable1 V fun t ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          t ∈ apply E ∅ := by
      zfdef [def_app, app_mem]
    refine (show Tset = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          t ∈ apply E ∅) (tuples V X (zfNat n)) from ZFSet.ext fun t ↦ by
      simp only [Tset, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
      obtain ⟨E, hEm, α, hαm, r, hrm, he, -, -⟩ := hwf k hk
      constructor
      · intro htA; exact ⟨E, hEm, α, hαm, r, hrm, he, (hval_eq hk he).symm ▸ htA⟩
      · rintro ⟨E', -, α', -, r', -, he', htE'⟩
        exact hval_eq hk he' ▸ htE') ▸ sep_mem_of_definable hTdef htm
  have hdom_E : ∀ {k E α r s y}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      ZFSet.pair s y ∈ E → s ∈ finSeqs ZFSet.omega.{u} := by
    intro k E α r s y hk he hsy
    obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
    obtain ⟨-, hEe, -, -⟩ := hpp_inj (he.symm.trans he₀)
    exact dom_sub_finSeqs' (hsub k hk) hce₀ (hEe ▸ mem_dom.mpr ⟨y, hsy⟩)
  have hdom_r : ∀ {k E α r s y}, k ∈ ZFSet.omega.{u} →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      ZFSet.pair s y ∈ r → s ∈ finSeqs ZFSet.omega.{u} := by
    intro k E α r s y hk he hsy
    obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
    obtain ⟨-, -, -, hre⟩ := hpp_inj (he.symm.trans he₀)
    exact dom_sub_finSeqs' (hsub k hk) hce₀ (hce₀.dom_eq ▸ hre ▸ mem_dom.mpr ⟨y, hsy⟩)
  have hmk_join : ∀ (isE : Bool) (v0 : ZFSet.{u}), v0 ∈ V →
      ∃ T ∈ V, ∀ w, w ∈ T ↔ w = ZFSet.pair ∅ v0 ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          ∃ t y, ZFSet.pair t y ∈ (if isE then E else r) ∧ w = ZFSet.pair (consSeq k t) y := by
    intro isE v0 hv0
    have hdef_sh : Definable2 V fun k U ↦
        ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          ∀ w ∈ V, w ∈ U ↔ ∃ t ∈ V, ∃ y ∈ V,
            ZFSet.pair t y ∈ (if isE then E else r) ∧ w = ZFSet.pair (consSeq k t) y := by
      cases isE
      · simp only [Bool.false_eq_true, ite_false]
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
      · simp only [ite_true]
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
    obtain ⟨Shs, hShs_m, hShs⟩ := collection_of_definable hdef_sh omega_mem fun k hk ↦ by
      obtain ⟨E, hEm, α, hαm, r, hrm, he, -, -⟩ := hwf k hk
      let B := if isE then E else r
      have hBm : B ∈ V := by cases isE <;> assumption
      have hBdom : ∀ s y, ZFSet.pair s y ∈ B → s ∈ finSeqs ZFSet.omega.{u} := fun s y hsy ↦ by
        cases isE
        · exact hdom_r hk he hsy
        · exact hdom_E hk he hsy
      refine ⟨shiftRel k B, shiftRel_mem (TransitiveModel.trans omega_mem hk) hBm,
        E, hEm, α, hαm, r, hrm, he, fun w _ ↦ ?_⟩
      rw [mem_shiftRel hk hBdom]
      exact ⟨fun ⟨t, y, ht, hw⟩ ↦
          let ⟨hl, hr⟩ := pair_lr_mem (TransitiveModel.trans hBm ht)
          ⟨t, hl, y, hr, ht, hw⟩,
        fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩⟩
    have hdef_clean : Definable1 V fun w ↦ w = ZFSet.pair ∅ v0 ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          ∃ t ∈ V, ∃ y ∈ V, ZFSet.pair t y ∈ (if isE then E else r) ∧
            w = ZFSet.pair (consSeq k t) y := by
      cases isE
      · simp only [Bool.false_eq_true, ite_false]
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
      · simp only [ite_true]
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, consSeq_mem_all]
    let T := insert (ZFSet.pair ∅ v0) (ZFSet.sUnion Shs)
    let Tclean := ZFSet.sep (fun w ↦ w = ZFSet.pair ∅ v0 ∨
        ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
          ∃ t ∈ V, ∃ y ∈ V, ZFSet.pair t y ∈ (if isE then E else r) ∧
            w = ZFSet.pair (consSeq k t) y) T
    have hTm : Tclean ∈ V :=
      sep_mem_of_definable hdef_clean (insert_mem (pair_mem (empty_mem V) hv0) (sUnion_mem hShs_m))
    refine ⟨Tclean, hTm, fun w ↦ ?_⟩
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, -, y, -, hty, rfl⟩⟩
      · exact .inl rfl
      · exact .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y, hty, rfl⟩
    · rintro (rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y, hty, rfl⟩)
      · exact ⟨ZFSet.mem_insert _ _, .inl rfl⟩
      · have hBm : (if isE then E else r) ∈ V := by cases isE <;> assumption
        have ⟨hl, hr⟩ := pair_lr_mem (TransitiveModel.trans hBm hty)
        obtain ⟨U, hU, E', -, α', -, r', -, he', hUiff⟩ := hShs k hk
        obtain ⟨-, hEe, -, hre⟩ := hpp_inj (he.symm.trans he')
        have hBeq : (if isE then E else r) = (if isE then E' else r') := by
          cases isE <;> simp [hEe, hre]
        have hw_in : ZFSet.pair (consSeq k t) y ∈ ZFSet.sUnion Shs :=
          ZFSet.mem_sUnion.mpr ⟨U, hU, (hUiff _ (pair_mem
            (consSeq_mem (TransitiveModel.trans omega_mem hk) hl) hr)).mpr
            ⟨t, hl, y, hr, hBeq ▸ hty, rfl⟩⟩
        exact ⟨ZFSet.mem_insert_of_mem _ hw_in,
          .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, hl, y, hr, hty, rfl⟩⟩
  obtain ⟨E', hE'm, hE'iff⟩ := hmk_join true Tset hTset_m
  obtain ⟨r', hr'm, hr'iff⟩ := hmk_join false β hβm
  simp only [↓reduceIte] at hE'iff
  simp only [Bool.false_eq_true, ↓reduceIte] at hr'iff
  have hE'f : IsFunction E' := by
    refine ⟨fun z hz ↦ by
        rcases (hE'iff z).mp hz with rfl | ⟨_, _, _, _, _, _, _, _, _, _, _, _, rfl⟩ <;>
          exact ⟨_, _, rfl⟩,
      fun a b₁ b₂ h1 h2 ↦ ?_⟩
    rcases (hE'iff _).mp h1 with e1 | ⟨k₁, hk₁, E₁, -, α₁, -, r₁, -, he₁, t₁, y₁, ht₁, heq₁⟩ <;>
    rcases (hE'iff _).mp h2 with e2 | ⟨k₂, hk₂, E₂, -, α₂, -, r₂, -, he₂, t₂, y₂, ht₂, heq₂⟩
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · exact (consSeq_ne_empty k₂ t₂
        ((ZFSet.pair_inj.mp heq₂).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · exact (consSeq_ne_empty k₁ t₁
        ((ZFSet.pair_inj.mp heq₁).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp heq₁
      obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp heq₂
      obtain ⟨hk_eq, ht_eq⟩ := consSeq_inj hk₁ hk₂
        (hdom_E hk₁ he₁ ht₁) (hdom_E hk₂ he₂ ht₂) (ha1.symm.trans ha2)
      subst hk_eq; subst ht_eq
      obtain ⟨-, hEe, -, -⟩ := hpp_inj (he₁.symm.trans he₂)
      obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k₁ hk₁
      obtain ⟨-, hE0, -, -⟩ := hpp_inj (he₁.symm.trans he₀)
      exact hb1.trans ((hce₀.eFun.2 t₁ y₁ y₂ (hE0 ▸ ht₁) (hE0 ▸ hEe ▸ ht₂)).trans hb2.symm)
  have hr'f : IsFunction r' := by
    refine ⟨fun z hz ↦ by
        rcases (hr'iff z).mp hz with rfl | ⟨_, _, _, _, _, _, _, _, _, _, _, _, rfl⟩ <;>
          exact ⟨_, _, rfl⟩,
      fun a b₁ b₂ h1 h2 ↦ ?_⟩
    rcases (hr'iff _).mp h1 with e1 | ⟨k₁, hk₁, E₁, -, α₁, -, r₁, -, he₁, t₁, y₁, ht₁, heq₁⟩ <;>
    rcases (hr'iff _).mp h2 with e2 | ⟨k₂, hk₂, E₂, -, α₂, -, r₂, -, he₂, t₂, y₂, ht₂, heq₂⟩
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · exact (consSeq_ne_empty k₂ t₂
        ((ZFSet.pair_inj.mp heq₂).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · exact (consSeq_ne_empty k₁ t₁
        ((ZFSet.pair_inj.mp heq₁).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp heq₁
      obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp heq₂
      obtain ⟨hk_eq, ht_eq⟩ := consSeq_inj hk₁ hk₂
        (hdom_r hk₁ he₁ ht₁) (hdom_r hk₂ he₂ ht₂) (ha1.symm.trans ha2)
      subst hk_eq; subst ht_eq
      obtain ⟨-, -, -, hre⟩ := hpp_inj (he₁.symm.trans he₂)
      obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k₁ hk₁
      obtain ⟨-, -, -, hr0⟩ := hpp_inj (he₁.symm.trans he₀)
      exact hb1.trans ((hce₀.rFun.2 t₁ y₁ y₂ (hr0 ▸ ht₁) (hr0 ▸ hre ▸ ht₂)).trans hb2.symm)
  have hdomE'_iff : ∀ s, s ∈ dom E' ↔ s = ∅ ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
        ∃ t ∈ dom E, s = consSeq k t := by
    intro s; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases (hE'iff _).mp hy with he | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y', ht, heq⟩
      · exact .inl (ZFSet.pair_inj.mp he).1
      · exact .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, mem_dom.mpr ⟨y', ht⟩,
          (ZFSet.pair_inj.mp heq).1⟩
    · rintro (rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩)
      · exact ⟨Tset, (hE'iff _).mpr (.inl rfl)⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp ht
        exact ⟨y, (hE'iff _).mpr (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y, hy, rfl⟩)⟩
  have hdomr'_iff : ∀ s, s ∈ dom r' ↔ s = ∅ ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) ∧
        ∃ t ∈ dom r, s = consSeq k t := by
    intro s; rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases (hr'iff _).mp hy with he | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y', ht, heq⟩
      · exact .inl (ZFSet.pair_inj.mp he).1
      · exact .inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, mem_dom.mpr ⟨y', ht⟩,
          (ZFSet.pair_inj.mp heq).1⟩
    · rintro (rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩)
      · exact ⟨β, (hr'iff _).mpr (.inl rfl)⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp ht
        exact ⟨y, (hr'iff _).mpr (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, y, hy, rfl⟩)⟩
  have happE0 : apply E' ∅ = Tset := apply_eq_of_mem hE'f ((hE'iff _).mpr (.inl rfl))
  have happr0 : apply r' ∅ = β := apply_eq_of_mem hr'f ((hr'iff _).mpr (.inl rfl))
  have happEk : ∀ {k E α r t}, k ∈ ZFSet.omega.{u} → E ∈ V → α ∈ V → r ∈ V →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      t ∈ dom E → apply E' (consSeq k t) = apply E t := by
    intro k E α r t hk hEm hαm hrm he ht
    obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
    obtain ⟨-, hEe, -, -⟩ := hpp_inj (he.symm.trans he₀)
    have hpt := pair_apply_mem (hEe.symm ▸ hce₀.eFun) ht
    exact apply_eq_of_mem hE'f
      ((hE'iff _).mpr (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, _, hpt, rfl⟩))
  have happrk : ∀ {k E α r t}, k ∈ ZFSet.omega.{u} → E ∈ V → α ∈ V → r ∈ V →
      apply wf k = ZFSet.pair (ZFSet.pair (apply F k) E) (ZFSet.pair α r) →
      t ∈ dom r → apply r' (consSeq k t) = apply r t := by
    intro k E α r t hk hEm hαm hrm he ht
    obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
    obtain ⟨-, -, -, hre⟩ := hpp_inj (he.symm.trans he₀)
    have hpt := pair_apply_mem (hre.symm ▸ hce₀.rFun) ht
    exact apply_eq_of_mem hr'f
      ((hr'iff _).mpr (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, _, hpt, rfl⟩))
  refine ⟨fun z hz ↦ ?_, fun s y₁ y₂ h1 h2 ↦ ?_,
    E', hE'm, insert β β, insert_mem hβm hβm, r', hr'm,
    ⟨ZFSet.isOrdinal_succ hβord, hE'f, hr'f,
      ZFSet.ext fun s ↦ by
        rw [hdomr'_iff, hdomE'_iff]
        refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun E ↦ and_congr_right fun _ ↦
          exists_congr fun α ↦ and_congr_right fun _ ↦
          exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun he ↦ ?_)
        obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
        obtain ⟨-, hEe, -, hre⟩ := hpp_inj (he.symm.trans he₀)
        rw [hEe, hre, hce₀.dom_eq],
      fun s hs ↦ ?_, fun s hs ↦ ?_⟩,
    (hdomE'_iff ∅).mpr (.inl rfl), happE0⟩
  · rcases (mem_unionCode hsub).mp hz with rfl | ⟨k, hk, t, y, hty, rfl⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs',
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
    · obtain ⟨t', ht', y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk hty)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht' hk, hy'⟩
  · rcases (mem_unionCode hsub).mp h1 with e1 | ⟨k₁, hk₁, t₁, y₁', ht₁, he₁⟩ <;>
    rcases (mem_unionCode hsub).mp h2 with e2 | ⟨k₂, hk₂, t₂, y₂', ht₂, he₂⟩
    · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
    · exact (consSeq_ne_empty k₂ t₂
        ((ZFSet.pair_inj.mp he₂).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
    · exact (consSeq_ne_empty k₁ t₁
        ((ZFSet.pair_inj.mp he₁).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
    · obtain ⟨ha1, hb1⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨ha2, hb2⟩ := ZFSet.pair_inj.mp he₂
      obtain ⟨t₁', ht₁', _, _, hp₁⟩ := ZFSet.mem_prod.mp (hsub k₁ hk₁ ht₁)
      obtain ⟨t₂', ht₂', _, _, hp₂⟩ := ZFSet.mem_prod.mp (hsub k₂ hk₂ ht₂)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hp₁
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp hp₂
      obtain ⟨hk_eq, ht_eq⟩ := consSeq_inj hk₁ hk₂ ht₁' ht₂' (ha1.symm.trans ha2)
      subst hk_eq; subst ht_eq
      exact hb1.trans (((hev k₁ hk₁).2.1 t₁ y₁' y₂' ht₁ ht₂).trans hb2.symm)
  · rcases (hdomE'_iff s).mp hs with rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩
    · rw [happr0]; exact ZFSet.mem_insert _ _
    · obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, hEe, hαe, hre⟩ := hpp_inj (he.symm.trans he₀)
      rw [happrk hk hEm hαm hrm he (hre ▸ hce₀.dom_eq.symm ▸ hEe ▸ ht)]
      exact ZFSet.mem_insert_of_mem _
        (hα_sub hk he₀ hce₀.ord (hre ▸ hαe ▸ hce₀.rank_mem t (hEe ▸ ht)))
  · rcases (hdomE'_iff s).mp hs with rfl | ⟨k, hk, E, hEm, α, hαm, r, hrm, he, t, ht, rfl⟩
    · right; right
      refine ⟨(mem_unionCode hsub).mpr (.inl rfl), fun k hk ↦ ?_, ?_⟩
      · obtain ⟨E, hEm, α, hαm, r, hrm, he, hce, hd0⟩ := hwf k hk
        have hsn_eq : snocSeq (∅ : ZFSet.{u}) k = consSeq k ∅ := consSeq_empty_eq.symm
        refine ⟨?_, ?_⟩
        · rw [hsn_eq]
          exact (hdomE'_iff _).mpr (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, ∅, hd0, rfl⟩)
        · rw [hsn_eq, happr0, happrk hk hEm hαm hrm he (hce.dom_eq.symm ▸ hd0)]
          exact hα_sub hk he hce.ord (hce.rank_mem ∅ hd0)
      · rw [happE0]
        ext y; simp only [Tset, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        obtain ⟨E, hEm, α, hαm, r, hrm, he, hce, hd0⟩ := hwf k hk
        rw [consSeq_empty_eq.symm, happEk hk hEm hαm hrm he hd0, hval_eq hk he]
    · obtain ⟨E₀, -, α₀, -, r₀, -, he₀, hce₀, -⟩ := hwf k hk
      obtain ⟨-, hEe, hαe, hre⟩ := hpp_inj (he.symm.trans he₀)
      subst hEe; subst hαe; subst hre
      have htfin := dom_sub_finSeqs' (hsub k hk) hce₀ ht
      rcases hce₀.node t ht with ⟨i, hi, j, hj, c, hc, hC', hE'⟩ |
          ⟨hC', hsn, hrk, hE'⟩ | ⟨hC', hsn, hE'⟩
      · left
        exact ⟨i, hi, j, hj, c, hc,
          (mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hC', rfl⟩),
          by rw [happEk hk hEm hαm hrm he ht, hE']⟩
      · right; left
        have hce_eq := consSeq_snocSeq hk htfin (zfNat_mem_omega 0)
        refine ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hC', rfl⟩), ?_, ?_, ?_⟩
        · rw [← hce_eq]
          exact (hdomE'_iff _).mpr
            (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, snocSeq t (zfNat 0), hsn, rfl⟩)
        · rw [← hce_eq,
            happrk hk hEm hαm hrm he (t := snocSeq t (zfNat 0)) (hce₀.dom_eq.symm ▸ hsn),
            happrk hk hEm hαm hrm he (t := t) (hce₀.dom_eq.symm ▸ ht)]
          exact hrk
        · rw [← hce_eq, happEk hk hEm hαm hrm he ht, happEk hk hEm hαm hrm he hsn, hE']
      · right; right
        refine ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hC', rfl⟩),
          fun m hm ↦ ?_, ?_⟩
        · have hce_eq := consSeq_snocSeq hk htfin hm
          refine ⟨?_, ?_⟩
          · rw [← hce_eq]
            exact (hdomE'_iff _).mpr
              (.inr ⟨k, hk, E, hEm, α, hαm, r, hrm, he, snocSeq t m, (hsn m hm).1, rfl⟩)
          · rw [← hce_eq,
              happrk hk hEm hαm hrm he (t := snocSeq t m) (hce₀.dom_eq.symm ▸ (hsn m hm).1),
              happrk hk hEm hαm hrm he (t := t) (hce₀.dom_eq.symm ▸ ht)]
            exact (hsn m hm).2
        · rw [happEk hk hEm hαm hrm he ht, hE']
          ext y; simp only [ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
          rw [← consSeq_snocSeq hk htfin hm, happEk hk hEm hαm hrm he (hsn m hm).1]

/-- `evalCodeOn` on `unionCode n F`. -/
theorem evalCodeOn_unionCode (hF : F ∈ W)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k))
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (unionCode n F) z ↔ ∃ k ∈ ZFSet.omega.{u}, evalCodeOn W n (apply F k) z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_unionCode cantorRealsIn_mem hF hsub hev), ZFSet.mem_sep,
    and_iff_right hz]
  exact exists_congr fun k ↦ and_congr_right fun hk ↦ (evalCodeOn_iff_of_hasEval (hev k hk)).symm

/-! ### 4. Countable intersection code `interCode V n F` -/

/-- Countable intersection code `¬ ⋃_k ¬ apply F k`. -/
def interCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  negCode (unionCode n
    (ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply F k))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))))

/-- `interCode V n F` belongs to `V` when `F ∈ V`. -/
theorem interCode_mem (n : ℕ) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply F k → s ∈ finSeqs ZFSet.omega.{u}) :
    interCode V n F ∈ V :=
  negCode_mem (unionCode_mem n
    (pairSep_mem (def_eq_negCode_apply hF hsub) omega_mem (powersetIn_mem (codeBase_mem_V n))))

/-- `interCode` evaluates to the `ω`-indexed intersection of the evaluations of `apply F k`. -/
theorem hasEval_interCode (hX : X ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V X (zfNat n) (apply F k) (A k)) :
    HasEval V X (zfNat n) (interCode V n F)
      (ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k) (tuples V X (zfNat n))) := by
  have hdom : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply F k → s ∈ finSeqs ZFSet.omega.{u} := fun k hk _ _ h ↦
    (ZFSet.pair_mem_prod.mp (hsub k hk h)).1
  let G := ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply F k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hneg_sub : ∀ k ∈ ZFSet.omega.{u}, negCode (apply F k) ⊆ codeBase (zfNat n) := by
    intro k hk w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs',
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨t, y, ht, rfl⟩ := (mem_shiftRel (zfNat_mem_omega 0) (hdom k hk)).mp hsh
      obtain ⟨t', htf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk ht)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf (zfNat_mem_omega 0), hy'⟩
  have hGm : G ∈ V :=
    pairSep_mem (def_eq_negCode_apply hF hdom) omega_mem (powersetIn_mem (codeBase_mem_V n))
  have hGf : IsFunction G := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hGapp : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → apply G k = negCode (apply F k) :=
    fun {k} hk ↦ apply_eq_of_mem hGf (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn (codeBase_mem_V n)).mpr
        ⟨negCode_mem (apply_mem hF (TransitiveModel.trans omega_mem hk)), hneg_sub k hk⟩, hk, rfl⟩)
  have hu := hasEval_unionCode hX hGm
    (fun k hk ↦ by rw [hGapp hk]; exact hneg_sub k hk)
    (fun k hk ↦ by rw [hGapp hk]; exact hasEval_negCode hX (hev k hk))
  have hn := hasEval_negCode hX hu
  have heq : tuples V X (zfNat n) \
      ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ tuples V X (zfNat n) \ A k)
        (tuples V X (zfNat n)) =
      ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k) (tuples V X (zfNat n)) := by
    ext t; simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
    exact ⟨fun ⟨ht, hno⟩ ↦ ⟨ht, fun k hk ↦ by
        by_contra h; exact hno ⟨ht, k, hk, ht, h⟩⟩,
      fun ⟨ht, hall⟩ ↦ ⟨ht, fun ⟨_, k, hk, _, h⟩ ↦ h (hall k hk)⟩⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `interCode W n F`. -/
theorem evalCodeOn_interCode (hF : F ∈ W)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k))
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (interCode W n F) z ↔ ∀ k ∈ ZFSet.omega.{u}, evalCodeOn W n (apply F k) z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_interCode cantorRealsIn_mem hF hsub hev),
    ZFSet.mem_sep, and_iff_right hz]
  exact forall₂_congr fun k hk ↦ (evalCodeOn_iff_of_hasEval (hev k hk)).symm

/-! ### 5. Binary union, binary intersection, `emptyCode`, and `topCode` -/

/-- Binary union code `C₁ ∪ C₂`. -/
def pairUnionCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  unionCode n (ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))

/-- Binary intersection code `C₁ ∩ C₂`. -/
def pairInterCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  negCode (pairUnionCode V n (negCode C₁) (negCode C₂))

/-- `pairUnionCode` evaluates to `A₁ ∪ A₂`. -/
theorem hasEval_pairUnionCode {A₁ A₂ : ZFSet.{u}} (hX : X ∈ V)
    (hC₁m : C₁ ∈ V) (hC₂m : C₂ ∈ V)
    (he₁ : HasEval V X (zfNat n) C₁ A₁) (he₂ : HasEval V X (zfNat n) C₂ A₂) :
    HasEval V X (zfNat n) (pairUnionCode V n C₁ C₂) (A₁ ∪ A₂) := by
  let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem (by zfdef) omega_mem (powersetIn_mem (codeBase_mem_V n))
  have hFf : IsFunction F := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ by
      rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨rfl, rfl⟩ | ⟨h1n, rfl⟩ <;>
      rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h2e, rfl⟩ | ⟨h2n, rfl⟩
      · rfl
      · exact (h2n rfl).elim
      · exact (h1n h2e).elim
      · rfl⟩
  have hF0 : apply F (zfNat 0) = C₁ := apply_eq_of_mem hFf (Filling.pair_mem_pairSep.mpr
    ⟨zfNat_mem_omega 0, (mem_powersetIn (codeBase_mem_V n)).mpr ⟨hC₁m, he₁.1⟩, .inl ⟨rfl, rfl⟩⟩)
  have hFs : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → k ≠ zfNat 0 → apply F k = C₂ :=
    fun hk hne ↦ apply_eq_of_mem hFf (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn (codeBase_mem_V n)).mpr ⟨hC₂m, he₂.1⟩, .inr ⟨hne, rfl⟩⟩)
  have hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    by_cases h0 : k = zfNat 0
    · rw [h0, hF0]; exact he₁.1
    · rw [hFs hk h0]; exact he₂.1
  classical
  have hu := hasEval_unionCode hX hFm hsub (A := fun k ↦ if k = zfNat 0 then A₁ else A₂)
    fun k hk ↦ by
      by_cases h0 : k = zfNat 0
      · rw [h0, hF0, ite_eq_left rfl]; exact he₁
      · rw [hFs hk h0, ite_eq_right h0]; exact he₂
  have hsub_t : ∀ {C' A' : ZFSet.{u}}, HasEval V X (zfNat n) C' A' →
      A' ⊆ tuples V X (zfNat n) := by
    intro C' A' he x hx
    obtain ⟨_, _, E, _, _, _, _, _, hce, hd0, hA⟩ := he
    rw [← hA] at hx
    rcases hce.node ∅ hd0 with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
  have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ if k = zfNat 0 then A₁ else A₂)
      (tuples V X (zfNat n)) = A₁ ∪ A₂ := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union]; constructor
    · rintro ⟨_, k, _, ht⟩
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0] at ht; exact .inl ht
      · rw [ite_eq_right h0] at ht; exact .inr ht
    · rintro (h1 | h2)
      · exact ⟨hsub_t he₁ h1, zfNat 0, zfNat_mem_omega 0, by rw [ite_eq_left rfl]; exact h1⟩
      · exact ⟨hsub_t he₂ h2, zfNat 1, zfNat_mem_omega 1,
          by rw [ite_eq_right (fun h ↦ by have := zfNat_injective h; omega)]; exact h2⟩
  rwa [heq] at hu

/-- `pairInterCode` evaluates to `A₁ ∩ A₂`. -/
theorem hasEval_pairInterCode {A₁ A₂ : ZFSet.{u}} (hX : X ∈ V)
    (hC₁m : C₁ ∈ V) (hC₂m : C₂ ∈ V)
    (he₁ : HasEval V X (zfNat n) C₁ A₁) (he₂ : HasEval V X (zfNat n) C₂ A₂) :
    HasEval V X (zfNat n) (pairInterCode V n C₁ C₂) (A₁ ∩ A₂) := by
  have hu := hasEval_pairUnionCode hX (negCode_mem hC₁m) (negCode_mem hC₂m)
    (hasEval_negCode hX he₁) (hasEval_negCode hX he₂)
  have hn := hasEval_negCode hX hu
  have hA₁s : A₁ ⊆ tuples V X (zfNat n) := by
    obtain ⟨_, _, E, _, _, _, _, _, hce, hd0, hA⟩ := he₁
    rw [← hA]; intro x hx
    rcases hce.node ∅ hd0 with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
  have heq : tuples V X (zfNat n) \ ((tuples V X (zfNat n) \ A₁) ∪ (tuples V X (zfNat n) \ A₂)) =
      A₁ ∩ A₂ := by
    ext t; simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_inter]
    constructor
    · rintro ⟨ht, hno⟩
      exact ⟨by by_contra h; exact hno (.inl ⟨ht, h⟩), by by_contra h; exact hno (.inr ⟨ht, h⟩)⟩
    · rintro ⟨h1, h2⟩
      exact ⟨hA₁s h1, fun h ↦ h.elim (fun h' ↦ h'.2 h1) (fun h' ↦ h'.2 h2)⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `pairInterCode`. -/
theorem evalCodeOn_pairInterCode {A₁ A₂ : ZFSet.{u}}
    (hC₁m : C₁ ∈ W) (hC₂m : C₂ ∈ W)
    (he₁ : HasEval W (cantorRealsIn W) (zfNat n) C₁ A₁)
    (he₂ : HasEval W (cantorRealsIn W) (zfNat n) C₂ A₂) :
    evalCodeOn W n (pairInterCode W n C₁ C₂) z ↔
      evalCodeOn W n C₁ z ∧ evalCodeOn W n C₂ z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_pairInterCode cantorRealsIn_mem hC₁m hC₂m he₁ he₂),
    evalCodeOn_iff_of_hasEval he₁, evalCodeOn_iff_of_hasEval he₂, ZFSet.mem_inter]

/-- Constant empty deterministic code (valid for `0 < n`). -/
def emptyCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) : ZFSet.{u} :=
  pairInterCode V n (cylCode 0 0 0) (cylCode 0 0 1)

/-- Constant full deterministic code (valid for `0 < n`). -/
def topCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) : ZFSet.{u} :=
  negCode (emptyCode V n)

/-- `emptyCode V n` belongs to `V`. -/
theorem emptyCode_mem (n : ℕ) : emptyCode V n ∈ V := by
  have h1 := negCode_mem (cylCode_mem (V := V) 0 0 0)
  have h2 := negCode_mem (cylCode_mem (V := V) 0 0 1)
  unfold emptyCode pairInterCode pairUnionCode
  exact negCode_mem (unionCode_mem n (pairSep_mem (by zfdef) omega_mem
    (powersetIn_mem (codeBase_mem_V n))))

/-- `topCode V n` belongs to `V`. -/
theorem topCode_mem (n : ℕ) : topCode V n ∈ V := negCode_mem (emptyCode_mem n)

/-- `emptyCode V n` evaluates to `∅` on any `X ∈ V` when `0 < n`. -/
theorem hasEval_emptyCode (hX : X ∈ V) (hn : 0 < n) :
    HasEval V X (zfNat n) (emptyCode V n) ∅ := by
  have h := hasEval_pairInterCode hX (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)
    (hasEval_cylCode hX hn 0 0) (hasEval_cylCode hX hn 0 1)
  have heq : cylSet V X (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0) ∩
      cylSet V X (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1) = ∅ := by
    ext t; simp only [cylSet, ZFSet.mem_inter, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
    rintro ⟨⟨_, h0⟩, ⟨_, h1⟩⟩
    exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (h0.symm.trans h1))
  rwa [heq] at h

/-- `topCode V n` evaluates to `tuples V X (zfNat n)` when `0 < n`. -/
theorem hasEval_topCode (hX : X ∈ V) (hn : 0 < n) :
    HasEval V X (zfNat n) (topCode V n) (tuples V X (zfNat n)) := by
  have h := hasEval_negCode hX (hasEval_emptyCode hX hn)
  have heq : tuples V X (zfNat n) \ ∅ = tuples V X (zfNat n) := ZFSet.ext fun x ↦ by simp
  rwa [heq] at h

/-- `evalCodeOn` on `emptyCode` is identically `False` for `0 < n`. -/
theorem evalCodeOn_emptyCode (hn : 0 < n) :
    ¬ evalCodeOn W n (emptyCode W n) z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_emptyCode cantorRealsIn_mem hn)]
  exact ZFSet.notMem_empty z

/-- `evalCodeOn` on `topCode` is identically `True` on `(2^ω)^n` for `0 < n`. -/
theorem evalCodeOn_topCode (hn : 0 < n)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (topCode W n) z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_topCode cantorRealsIn_mem hn)]
  exact hz

end TopologyByExample.Forcing.CaptureTheta
