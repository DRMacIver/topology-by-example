/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadLift
public import TopologyByExample.Forcing.CaptureRank.Borel

/-!
# Reading `ω`-sequences of extension Borel sets by ground Cantor codes

Using `FanReadLift.hasEval_countable_rank`, `FanReadSeq.exists_flat_antichain_table`,
`FanReadCode.bigUnionCode`, `FanCodeSeq.def_negCode_sub`/`def_pairInterCode_sub`,
and `exists_recursion_of_definable` along `aleph1In M.carrier` in `W₀`, we prove:

1. `childCode` and `childCode_spec`: combines a reading table `f_read` with a
   history `h : β → (K → powersetIn W₀ (codeBase l))` at node `(m, s')`.
2. `exists_cantor_code_seq_of_read_table`: lifts any internal sequence
   `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))` to an internal `W₀`-sequence
   `C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` evaluating
   on Cantor space in `W₀` such that for all `m ∈ ω` and
   `y ∈ tuples M[G] X (zfNat k)`:
   `y ∈ apply R m ↔ evalCodeOn M[G] (n + k) (apply C_seq m) (concatTuple n k z_n y)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {V W W₀ : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel W₀]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X f_read z_n R : ZFSet.{u}} {n k l : ℕ}

/-! ### 1. Helpers -/

/-- Local abbreviation: `codeBase (zfNat m) ∈ V`. -/
theorem cbMem_as (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

/-- Both components of a pair in `V` lie in `V`. -/
theorem pair_lr_as {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- `emptyCode` is invariant across transitive extensions `V ⊆ W`. -/
theorem emptyCode_eq_of_sub_as (hVW : V ⊆ W) (m : ℕ) (hm : 0 < m) :
    emptyCode V m = emptyCode W m := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcbV : codeBase.{u} (zfNat m) ∈ V := cbMem_as V m
  have hcbW : codeBase.{u} (zfNat m) ∈ W := cbMem_as W m
  have h0s := (hasEval_negCode (V := V) hcr (hasEval_cylCode hcr hm 0 0)).1
  have h1s := (hasEval_negCode (V := V) hcr (hasEval_cylCode hcr hm 0 1)).1
  have h0m : negCode (cylCode 0 0 0) ∈ V := negCode_mem (cylCode_mem 0 0 0)
  have h1m : negCode (cylCode 0 0 1) ∈ V := negCode_mem (cylCode_mem 0 0 1)
  unfold emptyCode pairInterCode pairUnionCode; congr 1; congr 1
  ext w; simp only [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, rfl, hr⟩
    exact ⟨a, ha, b, (mem_powersetIn hcbW).mpr
      ⟨hVW ((mem_powersetIn hcbV).mp hb).1, ((mem_powersetIn hcbV).mp hb).2⟩, rfl, hr⟩
  · rintro ⟨a, ha, b, _, rfl, hr⟩
    rcases hr with ⟨h0, rfl⟩ | ⟨hne, rfl⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨h0m, h0s⟩, rfl, .inl ⟨h0, rfl⟩⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨h1m, h1s⟩, rfl, .inr ⟨hne, rfl⟩⟩

private theorem def_isFunc_var {V : Set ZFSet.{u}} [TransitiveModel V]
    {B : ZFSet.{u}} (hB : B ∈ V) :
    Definable2 V fun A f ↦ ZFSet.IsFunc A B f := by
  have h : Definable2 V fun A f ↦
      (∀ z ∈ f, ∃ a ∈ A, ∃ b ∈ B, z = ZFSet.pair a b) ∧
      (∀ a ∈ A, ∃ b ∈ B, ZFSet.pair a b ∈ f ∧ ∀ b' ∈ B, ZFSet.pair a b' ∈ f → b' = b) := by
    zfdef
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
    fun a ha ↦ by
      obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩⟩,
    fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩,
    fun a ha ↦ by
      obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩

private theorem empty_mem_finSeqs_as : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩

/-- `codeLabel (zfNat m) ∈ V`. -/
theorem codeLabel_mem_as (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeLabel (zfNat.{u} m) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hmm : zfNat.{u} m ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem omega_mem (prod_mem hmm (prod_mem omega_mem omega_mem))
  have hd : Definable1 V fun y ↦ ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)

/-- Evaluated set of a `HasEval` witness belongs to `V`. -/
theorem hasEval_mem_val {C A : ZFSet.{u}}
    (he : HasEval V (cantorRealsIn V) (zfNat l) C A) : A ∈ V := by
  obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he
  rw [← hA]; exact apply_mem hEm (empty_mem V)

/-- Explicit membership characterization of `bigUnionCode`. -/
theorem mem_bigUnionCode_iff (l : ℕ) (hl : 0 < l)
    {S e f : ZFSet.{u}} (hSm : S ∈ W₀) (hem : e ∈ W₀) (hfm : f ∈ W₀)
    (he_inj : IsInjection S ZFSet.omega.{u} e)
    (hff : ZFSet.IsFunc S (powersetIn W₀ (codeBase (zfNat l))) f) (w : ZFSet.{u}) :
    w ∈ bigUnionCode W₀ l S e f ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat l),
          ((∃ a ∈ S, ZFSet.pair a j ∈ e ∧ ZFSet.pair t y ∈ apply f a) ∨
           ((¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) ∧ ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
          w = ZFSet.pair (consSeq j t) y) := by
  obtain ⟨_, _, happ, hdef⟩ := padSeq_spec l hl hSm hem hfm he_inj hff
  unfold bigUnionCode unionCode
  rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
  refine or_congr_right (and_congr_right fun _ ↦
    exists_congr fun j ↦ and_congr_right fun hj ↦
      exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_)
  by_cases hex : ∃ a ∈ S, ZFSet.pair a j ∈ e
  · obtain ⟨a, ha, haj⟩ := hex
    rw [happ j hj a ha haj]
    exact ⟨fun hty ↦ .inl ⟨a, ha, haj, hty⟩,
      fun h ↦ h.elim (fun ⟨a', ha', ha'j, hty⟩ ↦ by
        rw [he_inj.2 a' ha' a ha j hj ha'j haj] at hty; exact hty)
        (fun ⟨hno, _⟩ ↦ (hno ⟨a, ha, haj⟩).elim)⟩
  · rw [hdef j hj hex]
    exact ⟨fun hty ↦ .inr ⟨hex, hty⟩,
      fun h ↦ h.elim (fun ⟨a, ha, haj, _⟩ ↦ (hex ⟨a, ha, haj⟩).elim) And.right⟩

/-- Finite graph sending `zfNat m ↦ zfNat (n + m)` for `m < k`. -/
def shiftNat (n : ℕ) : ℕ → ZFSet.{u}
  | 0 => ∅
  | m + 1 => insert (ZFSet.pair (zfNat m) (zfNat (n + m))) (shiftNat n m)

/-- `shiftNat n k ∈ V`. -/
theorem shiftNat_mem (V : Set ZFSet.{u}) [TransitiveModel V] (n k : ℕ) :
    shiftNat.{u} n k ∈ V := by
  induction k with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem
      (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))
      (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + m)))) ih

/-- Membership characterization of `shiftNat n k`. -/
theorem mem_shiftNat {n k : ℕ} {i i' : ZFSet.{u}} :
    ZFSet.pair i i' ∈ shiftNat.{u} n k ↔ ∃ m < k, i = zfNat m ∧ i' = zfNat (n + m) := by
  induction k with
  | zero =>
    simp only [shiftNat, ZFSet.notMem_empty, Nat.not_lt_zero, false_and, exists_false]
  | succ m ih =>
    simp only [shiftNat, ZFSet.mem_insert_iff, ZFSet.pair_inj, ih]
    constructor
    · rintro (⟨rfl, rfl⟩ | ⟨j, hj, rfl, rfl⟩)
      · exact ⟨m, Nat.lt_succ_self m, rfl, rfl⟩
      · exact ⟨j, Nat.lt_succ_of_lt hj, rfl, rfl⟩
    · rintro ⟨j, hj, rfl, rfl⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
      · exact .inr ⟨j, hlt, rfl, rfl⟩
      · exact .inl ⟨rfl, rfl⟩

/-- First-order definability of `C = unionCode l u`. -/
theorem def_unionCode_eq (l : ℕ) :
    Definable2 W₀ fun u C ↦
      ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ZFSet.pair t y ∈ apply u j ∧ w = ZFSet.pair (consSeq j t) y) := by
  have _ := cbMem_as W₀ l
  have _ := codeLabel_mem_as W₀ l
  have _ := finSeqs_mem_of_mem (M := W₀) omega_mem
  have _ := empty_mem W₀
  have _ := omega_mem (M := W₀)
  have _ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
  have hcs : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
  zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs]

/-- Equality with `unionCode l u` from the explicit membership formula. -/
theorem unionCode_eq_of_pred (l : ℕ) {u C : ZFSet.{u}} (hum : u ∈ W₀) (hCm : C ∈ W₀)
    (h : ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat l),
          ZFSet.pair t y ∈ apply u j ∧ w = ZFSet.pair (consSeq j t) y)) :
    C = unionCode l u := ZFSet.ext fun w ↦ by
  by_cases hw : w ∈ W₀
  · exact (h w hw).trans (by unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep])
  · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans hCm h1)).elim,
      fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem l hum) h1)).elim⟩

/-! ### 2. `childCode` and its evaluation semantics -/

/-- Helper: `childCode` for a node `(m, s')` at stage `β` with history `h`. -/
def childCode (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (l : ℕ)
    (f_read D_tab Y_tab E_tab h β m s' : ZFSet.{u}) : ZFSet.{u} :=
  let x := ZFSet.pair m s'
  let S := apply D_tab x
  let Y := apply Y_tab x
  let e := apply E_tab x
  let g := ZFSet.pairSep (fun q C ↦
    (∃ y ∈ W₀, ∃ β' ∈ β, apply Y q = ZFSet.pair y β' ∧
      C = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
    ((¬ ∃ y ∈ W₀, ∃ β' ∈ β, apply Y q = ZFSet.pair y β') ∧ C = emptyCode W₀ l))
    S (powersetIn W₀ (codeBase (zfNat l)))
  bigUnionCode W₀ l S e g

/-- Evaluation semantics of `childCode` in any extension `W' ⊇ W₀`. -/
theorem childCode_spec (hl : 0 < l)
    {D_tab Y_tab E_tab h β m s' : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_sub : ∀ q ∈ apply D_tab (ZFSet.pair m s'), apply f_read q ⊆ codeBase (zfNat l))
    (hf_ev : ∀ q ∈ apply D_tab (ZFSet.pair m s'),
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply f_read q) B)
    (hSm : apply D_tab (ZFSet.pair m s') ∈ W₀)
    (hYm : apply Y_tab (ZFSet.pair m s') ∈ W₀)
    (hem : apply E_tab (ZFSet.pair m s') ∈ W₀)
    (hhm : h ∈ W₀) (hβm : β ∈ W₀) (hmm : m ∈ W₀) (hs'm : s' ∈ W₀)
    (he_inj : IsInjection (apply D_tab (ZFSet.pair m s')) ZFSet.omega.{u}
      (apply E_tab (ZFSet.pair m s')))
    (hh_sub : ∀ β' ∈ β, apply (apply h β') (ZFSet.pair m s') ⊆ codeBase (zfNat l))
    (hh_ev : ∀ β' ∈ β, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply (apply h β') (ZFSet.pair m s')) B) :
    let x := ZFSet.pair m s'
    let C := childCode W₀ l f_read D_tab Y_tab E_tab h β m s'
    C ∈ W₀ ∧ C ⊆ codeBase (zfNat l) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) C B) ∧
      ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W₀ ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
          evalCodeOn W' l C z ↔
            ∃ q ∈ apply D_tab x, ∃ y β', β' ∈ β ∧
              apply (apply Y_tab x) q = ZFSet.pair y β' ∧
              evalCodeOn W' l (apply f_read q) z ∧
              evalCodeOn W' l (apply (apply h β') x) z := by
  intro x
  have hcbm : codeBase.{u} (zfNat l) ∈ W₀ := cbMem_as W₀ l
  have hpcbm : powersetIn W₀ (codeBase (zfNat l)) ∈ W₀ := powersetIn_mem hcbm
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hxm : x ∈ W₀ := pair_mem hmm hs'm
  have hdef_pi := def_pairInterCode_sub (V := W₀) l
  have hec : emptyCode W₀ l ∈ W₀ := emptyCode_mem l
  let g := ZFSet.pairSep (fun q C ↦
    (∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β' ∧
      C = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
    ((¬ ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β') ∧
      C = emptyCode W₀ l))
    (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l)))
  have hdef_gs : Definable2 W₀ fun q C ↦ q ∈ apply D_tab x ∧
      ((∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β' ∧
          C = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
        ((¬ ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β') ∧
          C = emptyCode W₀ l)) := by
    have h1 : Definable2 W₀ fun q C ↦ q ∈ apply D_tab x ∧
        ((∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β' ∧
            (apply f_read q ⊆ codeBase (zfNat l) ∧
             apply (apply h β') x ⊆ codeBase (zfNat l) ∧
             C = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x))) ∨
          ((¬ ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β') ∧
            C = emptyCode W₀ l)) := by
      zfdef [def_app, app_mem, hdef_pi]
    exact h1.of_iff fun ρ _ ↦ and_congr_right fun hq ↦
      or_congr_left (exists_congr fun y ↦ and_congr_right fun _ ↦
        exists_congr fun β' ↦ and_congr_right fun hβ' ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, hC⟩ ↦ hC, fun hC ↦ ⟨hf_sub _ hq, hh_sub β' hβ', hC⟩⟩)
  have hgm : g ∈ W₀ := by
    have heq : g = ZFSet.pairSep (fun q C ↦ q ∈ apply D_tab x ∧
      ((∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β' ∧
          C = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
        ((¬ ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β') ∧
          C = emptyCode W₀ l)))
      (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l))) := by
      ext z; simp only [g, ZFSet.mem_pairSep]
      exact exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun h ↦ ⟨ha, h⟩, And.right⟩
    rw [heq]; exact pairSep_mem hdef_gs hSm hpcbm
  have hgf : ZFSet.IsFunc (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l))) g := by
    refine ⟨Filling.pairSep_subset, fun q hq ↦ ?_⟩
    have hqm := TransitiveModel.trans hSm hq
    by_cases hex : ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β'
    · obtain ⟨y, hy, β', hβ', hYq⟩ := hex
      have hfm1 := apply_mem hf_mem hqm
      have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
      obtain ⟨B₁, -, hB₁⟩ := hf_ev q hq
      obtain ⟨B₂, -, hB₂⟩ := hh_ev β' hβ'
      have hp_sub : pairInterCode W₀ l (apply f_read q) (apply (apply h β') x) ⊆
          codeBase (zfNat l) := (hasEval_pairInterCode hcr hfm1 hhm1 hB₁ hB₂).1
      refine ⟨_, Filling.pair_mem_pairSep.mpr
        ⟨hq, (mem_powersetIn hcbm).mpr ⟨pairInterCode_mem_cs l hfm1 hhm1, hp_sub⟩,
         .inl ⟨y, hy, β', hβ', hYq, rfl⟩⟩, fun C hC ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨_, _, β'', _, hYq', rfl⟩ | ⟨hno, _⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hYq'.symm.trans hYq); rfl
      · exact (hno ⟨y, hy, β', hβ', hYq⟩).elim
    · refine ⟨emptyCode W₀ l, Filling.pair_mem_pairSep.mpr
        ⟨hq, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode hcr hl).1⟩,
         .inr ⟨hex, rfl⟩⟩, fun C hC ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨y, hy, β', hβ', hYq, _⟩ | ⟨_, rfl⟩
      · exact (hex ⟨y, hy, β', hβ', hYq⟩).elim
      · rfl
  have hgev : ∀ q ∈ apply D_tab x,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply g q) B := fun q hq ↦ by
    have hqm := TransitiveModel.trans hSm hq
    by_cases hex : ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β'
    · obtain ⟨y, hy, β', hβ', hYq⟩ := hex
      have hfm1 := apply_mem hf_mem hqm
      have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
      obtain ⟨B₁, -, hB₁⟩ := hf_ev q hq
      obtain ⟨B₂, -, hB₂⟩ := hh_ev β' hβ'
      have happ : apply g q = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x) :=
        apply_eq_of_mem (isFunction_of_isFunc hgf)
          (Filling.pair_mem_pairSep.mpr
            ⟨hq, (mem_powersetIn hcbm).mpr ⟨pairInterCode_mem_cs l hfm1 hhm1,
              (hasEval_pairInterCode hcr hfm1 hhm1 hB₁ hB₂).1⟩,
             .inl ⟨y, hy, β', hβ', hYq, rfl⟩⟩)
      rw [happ]; exact hasEval_pairInterCode_cs l hfm1 hhm1 hB₁ hB₂
    · have happ : apply g q = emptyCode W₀ l :=
        apply_eq_of_mem (isFunction_of_isFunc hgf)
          (Filling.pair_mem_pairSep.mpr
            ⟨hq, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode hcr hl).1⟩,
             .inr ⟨hex, rfl⟩⟩)
      rw [happ]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode hcr hl⟩
  obtain ⟨hCm, hCsub, hCev, hCiff⟩ := bigUnionCode_spec l hl hSm hem hgm he_inj hgf hgev
  refine ⟨hCm, hCsub, hCev, fun W' _ hW₀W' z hz ↦ ?_⟩
  change evalCodeOn W' l (bigUnionCode W₀ l (apply D_tab x) (apply E_tab x) g) z ↔ _
  rw [hCiff W' hW₀W' z hz]
  refine exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
  have hqm := TransitiveModel.trans hSm hq
  by_cases hex : ∃ y ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair y β'
  · obtain ⟨y, hy, β', hβ', hYq⟩ := hex
    have hfm1 := apply_mem hf_mem hqm
    have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
    obtain ⟨B₁, -, hB₁⟩ := hf_ev q hq
    obtain ⟨B₂, -, hB₂⟩ := hh_ev β' hβ'
    have happ : apply g q = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x) :=
      apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr
          ⟨hq, (mem_powersetIn hcbm).mpr ⟨pairInterCode_mem_cs l hfm1 hhm1,
            (hasEval_pairInterCode hcr hfm1 hhm1 hB₁ hB₂).1⟩,
           .inl ⟨y, hy, β', hβ', hYq, rfl⟩⟩)
    rw [happ, evalCodeOn_pairInterCode_sub hW₀W' l hfm1 hhm1 hB₁ hB₂]
    exact ⟨fun ⟨h1, h2⟩ ↦ ⟨y, β', hβ', hYq, h1, h2⟩,
      fun ⟨_, _, hβ'', hYq', h1, h2⟩ ↦ by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hYq'.symm.trans hYq)
        exact ⟨h1, h2⟩⟩
  · have happ : apply g q = emptyCode W₀ l :=
      apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr
          ⟨hq, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode hcr hl).1⟩,
           .inr ⟨hex, rfl⟩⟩)
    rw [happ, emptyCode_eq_of_sub_as hW₀W' l hl]
    refine ⟨fun h ↦ (evalCodeOn_emptyCode hl h).elim, fun ⟨y, β', hβ', hYq, _⟩ ↦ ?_⟩
    exact (hex ⟨y, (pair_lr_as (hYq ▸ apply_mem hYm hqm)).1, β', hβ', hYq⟩).elim

/-- First-order definability of `C = childCode W₀ l f_read D_tab Y_tab E_tab h β m s'`
as a ternary relation on `(ZFSet.pair h β, ZFSet.pair m s', C)`. -/
theorem def_childCode_rel (_hl : 0 < l)
    {D_tab Y_tab E_tab : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀) (hDm : D_tab ∈ W₀) (hYm : Y_tab ∈ W₀) (hEm : E_tab ∈ W₀) :
    Definable3 W₀ fun hb ms' C ↦
      ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((∃ a ∈ apply D_tab ms', ZFSet.pair a j ∈ apply E_tab ms' ∧
              ∃ h ∈ W₀, ∃ β ∈ W₀, hb = ZFSet.pair h β ∧
                ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab ms') a = ZFSet.pair lbl β' ∧
                    ∃ P_a ∈ W₀,
                      (apply f_read a ⊆ codeBase (zfNat l) ∧
                       apply (apply h β') ms' ⊆ codeBase (zfNat l) ∧
                       P_a = pairInterCode W₀ l (apply f_read a) (apply (apply h β') ms')) ∧
                      ZFSet.pair t y ∈ P_a) ∨
                 ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab ms') a = ZFSet.pair lbl β') ∧
                    ZFSet.pair t y ∈ emptyCode W₀ l))) ∨
             ((¬ ∃ a ∈ apply D_tab ms', ZFSet.pair a j ∈ apply E_tab ms') ∧
                ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
            w = ZFSet.pair (consSeq j t) y) := by
  have _ := cbMem_as W₀ l
  have _ := codeLabel_mem_as W₀ l
  have _ := finSeqs_mem_of_mem (M := W₀) omega_mem
  have _ := empty_mem W₀
  have _ := omega_mem (M := W₀)
  have _ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
  have _ := emptyCode_mem (V := W₀) l
  have hcs : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
  have hdef_pi := def_pairInterCode_sub (V := W₀) l
  zfdef [def_app, app_mem, hdef_pi, CaptureBorelStep.def_consSeq, hcs]

set_option linter.longDeclaration false in
/-- Equivalence between `def_childCode_rel` and equality with `childCode`. -/
theorem childCode_eq_of_rel (hl : 0 < l)
    {D_tab Y_tab E_tab h β m s' C : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_sub : ∀ q ∈ apply D_tab (ZFSet.pair m s'), apply f_read q ⊆ codeBase (zfNat l))
    (hf_ev : ∀ q ∈ apply D_tab (ZFSet.pair m s'),
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply f_read q) B)
    (hSm : apply D_tab (ZFSet.pair m s') ∈ W₀)
    (hYm : apply Y_tab (ZFSet.pair m s') ∈ W₀)
    (hem : apply E_tab (ZFSet.pair m s') ∈ W₀)
    (hhm : h ∈ W₀) (hβm : β ∈ W₀) (hmm : m ∈ W₀) (hs'm : s' ∈ W₀)
    (he_inj : IsInjection (apply D_tab (ZFSet.pair m s')) ZFSet.omega.{u}
      (apply E_tab (ZFSet.pair m s')))
    (hh_sub : ∀ β' ∈ β, apply (apply h β') (ZFSet.pair m s') ⊆ codeBase (zfNat l))
    (hh_ev : ∀ β' ∈ β, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply (apply h β') (ZFSet.pair m s')) B)
    (hCm : C ∈ W₀) :
    (∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat l),
          ((∃ a ∈ apply D_tab (ZFSet.pair m s'), ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m s') ∧
            ∃ h' ∈ W₀, ∃ β₁ ∈ W₀, ZFSet.pair h β = ZFSet.pair h' β₁ ∧
              ((∃ lbl ∈ W₀, ∃ β' ∈ β₁,
                  apply (apply Y_tab (ZFSet.pair m s')) a = ZFSet.pair lbl β' ∧
                  ∃ P_a ∈ W₀,
                    (apply f_read a ⊆ codeBase (zfNat l) ∧
                     apply (apply h' β') (ZFSet.pair m s') ⊆ codeBase (zfNat l) ∧
                     P_a = pairInterCode W₀ l (apply f_read a)
                       (apply (apply h' β') (ZFSet.pair m s'))) ∧
                    ZFSet.pair t y ∈ P_a) ∨
               ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β₁,
                  apply (apply Y_tab (ZFSet.pair m s')) a = ZFSet.pair lbl β') ∧
                  ZFSet.pair t y ∈ emptyCode W₀ l))) ∨
           ((¬ ∃ a ∈ apply D_tab (ZFSet.pair m s'),
              ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m s')) ∧
              ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
          w = ZFSet.pair (consSeq j t) y)) ↔
    C = childCode W₀ l f_read D_tab Y_tab E_tab h β m s' := by
  let x := ZFSet.pair m s'
  have hxm : x ∈ W₀ := pair_mem hmm hs'm
  have hcbm : codeBase.{u} (zfNat l) ∈ W₀ := cbMem_as W₀ l
  have hpcbm : powersetIn W₀ (codeBase (zfNat l)) ∈ W₀ := powersetIn_mem hcbm
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hec : emptyCode W₀ l ∈ W₀ := emptyCode_mem l
  let g := ZFSet.pairSep (fun q D ↦
    (∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β' ∧
      D = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
    ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β') ∧
      D = emptyCode W₀ l))
    (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l)))
  have hdef_pi := def_pairInterCode_sub (V := W₀) l
  have hdef_gs : Definable2 W₀ fun q D ↦ q ∈ apply D_tab x ∧
      ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β' ∧
          D = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
        ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β') ∧
          D = emptyCode W₀ l)) := by
    have h1 : Definable2 W₀ fun q D ↦ q ∈ apply D_tab x ∧
        ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β' ∧
            (apply f_read q ⊆ codeBase (zfNat l) ∧
             apply (apply h β') x ⊆ codeBase (zfNat l) ∧
             D = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x))) ∨
          ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β') ∧
            D = emptyCode W₀ l)) := by
      zfdef [def_app, app_mem, hdef_pi]
    exact h1.of_iff fun ρ _ ↦ and_congr_right fun hq ↦
      or_congr_left (exists_congr fun lbl ↦ and_congr_right fun _ ↦
        exists_congr fun β' ↦ and_congr_right fun hβ' ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, hD⟩ ↦ hD, fun hD ↦ ⟨hf_sub _ hq, hh_sub β' hβ', hD⟩⟩)
  have hgm : g ∈ W₀ := by
    have heq : g = ZFSet.pairSep (fun q D ↦ q ∈ apply D_tab x ∧
      ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β' ∧
          D = pairInterCode W₀ l (apply f_read q) (apply (apply h β') x)) ∨
        ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β') ∧
          D = emptyCode W₀ l)))
      (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l))) := by
      ext z; simp only [g, ZFSet.mem_pairSep]
      exact exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun hp ↦ ⟨ha, hp⟩, And.right⟩
    rw [heq]; exact pairSep_mem hdef_gs hSm hpcbm
  have hgf : ZFSet.IsFunc (apply D_tab x) (powersetIn W₀ (codeBase (zfNat l))) g := by
    refine ⟨Filling.pairSep_subset, fun q hq ↦ ?_⟩
    have hqm := TransitiveModel.trans hSm hq
    by_cases hex : ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) q = ZFSet.pair lbl β'
    · obtain ⟨lbl, hlbl, β', hβ', hYq⟩ := hex
      have hfm1 := apply_mem hf_mem hqm
      have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
      obtain ⟨B₁, -, hB₁⟩ := hf_ev q hq
      obtain ⟨B₂, -, hB₂⟩ := hh_ev β' hβ'
      refine ⟨_, Filling.pair_mem_pairSep.mpr
        ⟨hq, (mem_powersetIn hcbm).mpr ⟨pairInterCode_mem_cs l hfm1 hhm1,
          (hasEval_pairInterCode hcr hfm1 hhm1 hB₁ hB₂).1⟩,
         .inl ⟨lbl, hlbl, β', hβ', hYq, rfl⟩⟩, fun D hD ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hD).2.2 with ⟨_, _, β'', _, hYq', rfl⟩ | ⟨hno, _⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hYq'.symm.trans hYq); rfl
      · exact (hno ⟨lbl, hlbl, β', hβ', hYq⟩).elim
    · refine ⟨emptyCode W₀ l, Filling.pair_mem_pairSep.mpr
        ⟨hq, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode hcr hl).1⟩,
         .inr ⟨hex, rfl⟩⟩, fun D hD ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hD).2.2 with ⟨lbl, hlbl, β', hβ', hYq, _⟩ | ⟨_, rfl⟩
      · exact (hex ⟨lbl, hlbl, β', hβ', hYq⟩).elim
      · rfl
  have hinner : ∀ a ∈ apply D_tab x, ∀ t y,
      (∃ h' ∈ W₀, ∃ β₁ ∈ W₀, ZFSet.pair h β = ZFSet.pair h' β₁ ∧
        ((∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β' ∧
            ∃ P_a ∈ W₀,
              (apply f_read a ⊆ codeBase (zfNat l) ∧
               apply (apply h' β') x ⊆ codeBase (zfNat l) ∧
               P_a = pairInterCode W₀ l (apply f_read a) (apply (apply h' β') x)) ∧
              ZFSet.pair t y ∈ P_a) ∨
         ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β') ∧
            ZFSet.pair t y ∈ emptyCode W₀ l))) ↔
      ZFSet.pair t y ∈ apply g a := fun a ha t y ↦ by
    have ham := TransitiveModel.trans hSm ha
    have hsimp : (∃ h' ∈ W₀, ∃ β₁ ∈ W₀, ZFSet.pair h β = ZFSet.pair h' β₁ ∧
        ((∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β' ∧
            ∃ P_a ∈ W₀,
              (apply f_read a ⊆ codeBase (zfNat l) ∧
               apply (apply h' β') x ⊆ codeBase (zfNat l) ∧
               P_a = pairInterCode W₀ l (apply f_read a) (apply (apply h' β') x)) ∧
              ZFSet.pair t y ∈ P_a) ∨
         ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β') ∧
            ZFSet.pair t y ∈ emptyCode W₀ l))) ↔
        ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) a = ZFSet.pair lbl β' ∧
            ZFSet.pair t y ∈ pairInterCode W₀ l (apply f_read a) (apply (apply h β') x)) ∨
         ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) a = ZFSet.pair lbl β') ∧
            ZFSet.pair t y ∈ emptyCode W₀ l)) := by
      constructor
      · rintro ⟨_, _, _, _, hp, hbranch⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        refine hbranch.elim (fun ⟨lbl, hlbl, β', hβ', hYa, _, _, ⟨_, _, rfl⟩, hty⟩ ↦
          .inl ⟨lbl, hlbl, β', hβ', hYa, hty⟩) .inr
      · intro hbranch
        refine ⟨h, hhm, β, hβm, rfl, hbranch.elim (fun ⟨lbl, hlbl, β', hβ', hYa, hty⟩ ↦ ?_) .inr⟩
        have hfm1 := apply_mem hf_mem ham
        have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
        exact .inl ⟨lbl, hlbl, β', hβ', hYa, _, pairInterCode_mem_cs l hfm1 hhm1,
          ⟨hf_sub a ha, hh_sub β' hβ', rfl⟩, hty⟩
    rw [hsimp]
    by_cases hex : ∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab x) a = ZFSet.pair lbl β'
    · obtain ⟨lbl, hlbl, β', hβ', hYa⟩ := hex
      have hfm1 := apply_mem hf_mem ham
      have hhm1 := apply_mem (apply_mem hhm (TransitiveModel.trans hβm hβ')) hxm
      obtain ⟨B₁, -, hB₁⟩ := hf_ev a ha
      obtain ⟨B₂, -, hB₂⟩ := hh_ev β' hβ'
      have happ : apply g a = pairInterCode W₀ l (apply f_read a) (apply (apply h β') x) :=
        apply_eq_of_mem (isFunction_of_isFunc hgf)
          (Filling.pair_mem_pairSep.mpr
            ⟨ha, (mem_powersetIn hcbm).mpr ⟨pairInterCode_mem_cs l hfm1 hhm1,
              (hasEval_pairInterCode hcr hfm1 hhm1 hB₁ hB₂).1⟩,
             .inl ⟨lbl, hlbl, β', hβ', hYa, rfl⟩⟩)
      rw [happ]
      exact ⟨fun hd ↦ hd.elim (fun ⟨_, _, β'', _, hYa', hty⟩ ↦ by
          obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hYa'.symm.trans hYa); exact hty)
          (fun ⟨hno, _⟩ ↦ (hno ⟨lbl, hlbl, β', hβ', hYa⟩).elim),
        fun hty ↦ .inl ⟨lbl, hlbl, β', hβ', hYa, hty⟩⟩
    · have happ : apply g a = emptyCode W₀ l :=
        apply_eq_of_mem (isFunction_of_isFunc hgf)
          (Filling.pair_mem_pairSep.mpr
            ⟨ha, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode hcr hl).1⟩,
             .inr ⟨hex, rfl⟩⟩)
      rw [happ]
      exact ⟨fun hd ↦ hd.elim (fun ⟨lbl, hlbl, β', hβ', hYa, _⟩ ↦
          (hex ⟨lbl, hlbl, β', hβ', hYa⟩).elim) And.right,
        fun hty ↦ .inr ⟨hex, hty⟩⟩
  have hRHS_m : childCode W₀ l f_read D_tab Y_tab E_tab h β m s' ∈ W₀ :=
    (childCode_spec hl hf_mem hf_sub hf_ev hSm hYm hem hhm hβm hmm hs'm he_inj hh_sub hh_ev).1
  have hRHS_iff : ∀ w,
      w ∈ childCode W₀ l f_read D_tab Y_tab E_tab h β m s' ↔
      w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x ∧
              ∃ h' ∈ W₀, ∃ β₁ ∈ W₀, ZFSet.pair h β = ZFSet.pair h' β₁ ∧
                ((∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β' ∧
                    ∃ P_a ∈ W₀,
                      (apply f_read a ⊆ codeBase (zfNat l) ∧
                       apply (apply h' β') x ⊆ codeBase (zfNat l) ∧
                       P_a = pairInterCode W₀ l (apply f_read a) (apply (apply h' β') x)) ∧
                      ZFSet.pair t y ∈ P_a) ∨
                 ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β₁, apply (apply Y_tab x) a = ZFSet.pair lbl β') ∧
                    ZFSet.pair t y ∈ emptyCode W₀ l))) ∨
             ((¬ ∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x) ∧
                ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
            w = ZFSet.pair (consSeq j t) y) := fun w ↦ by
    change w ∈ bigUnionCode W₀ l (apply D_tab x) (apply E_tab x) g ↔ _
    rw [mem_bigUnionCode_iff l hl hSm hem hgm he_inj hgf w]
    refine or_congr_right (and_congr_right fun _ ↦
      exists_congr fun j ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ and_congr_right fun _ ↦
            and_congr_left fun _ ↦ or_congr_left
              (exists_congr fun a ↦ and_congr_right fun ha ↦
                and_congr_right fun _ ↦ (hinner a ha t y).symm))
  constructor
  · intro hall
    exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀
      · exact (hall w hw).trans (hRHS_iff w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans hCm h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hRHS_m h1)).elim⟩
  · intro he w _; rw [he]; exact hRHS_iff w

/-! ### 3. Main theorem: `exists_cantor_code_seq_of_read_table` -/

/-- Arity-`0` case of `exists_cantor_code_seq_of_read_table`. -/
theorem exists_cantor_code_seq_k0
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀) (hn : 0 < n)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hW₀W : W₀ ⊆ (M.extend P hG).carrier)
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔
      evalCodeOn (M.extend P hG).carrier n (apply f_read q) z_n)
    (hz_W : z_n ∈ tuples (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat n))
    (hR : R ∈ funsIn (M.extend P hG).carrier ZFSet.omega.{u}
      (borel (M.extend P hG).carrier X (zfNat 0))) :
    ∃ C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat (n + 0)))),
      (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat (n + 0)) (apply C_seq m) B) ∧
      (∀ m ∈ ZFSet.omega.{u}, ∀ y ∈ tuples (M.extend P hG).carrier X (zfNat 0),
        y ∈ apply R m ↔
          evalCodeOn (M.extend P hG).carrier (n + 0) (apply C_seq m) (concatTuple n 0 z_n y)) := by
  let W := (M.extend P hG).carrier
  have hMW : M.carrier ⊆ W := hMW₀.trans hW₀W
  have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_as W₀ n
  have hpcb_n : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_n
  have hω₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hXW : X ∈ W := hW₀W hX
  have hXsubW : X ⊆ cantorRealsIn W := fun r hr ↦ by
    obtain ⟨hrm, hrf⟩ := mem_cantorRealsIn.mp (hXsub hr)
    exact mem_cantorRealsIn.mpr ⟨hW₀W hrm, hrf⟩
  have hRm := ((mem_funsIn omega_mem (borel_mem _ hXW _
    (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)))).mp hR).1
  let A := ZFSet.sep (fun m ↦ (∅ : ZFSet.{u}) ∈ apply R m) ZFSet.omega.{u}
  have hAm : A ∈ W := sep_mem_of_definable (by
    have _ := empty_mem W; zfdef [def_app, app_mem]) omega_mem
  let K0 := ZFSet.prod ZFSet.omega.{u} ({(∅ : ZFSet.{u})} : ZFSet.{u})
  have hK0m : K0 ∈ M.carrier := prod_mem hωM (singleton_mem (empty_mem M.carrier))
  let F0 := ZFSet.sep (fun p ↦ ∃ m ∈ A, p = ZFSet.pair (ZFSet.pair m ∅) ∅)
    (ZFSet.prod K0 ({(∅ : ZFSet.{u})} : ZFSet.{u}))
  have hF0m : F0 ∈ W := sep_mem_of_definable (by
    have _ := empty_mem W; have _ := hAm; zfdef)
    (prod_mem (hMW hK0m) (singleton_mem (empty_mem W)))
  obtain ⟨σ0, hσ0m, hσ0N, hσ0val⟩ := hF0m
  obtain ⟨D_tab, hDM, Y_tab, _, E_tab, hEM, hDp, hYf, hEj, hDf, hDhit⟩ :=
    exists_flat_antichain_table hccc hK0m (singleton_mem (empty_mem M.carrier)) hσ0m hσ0N
  have hdef_C0 : Definable2 W₀ fun m C ↦
      ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat n) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n),
            ((∃ a ∈ apply D_tab (ZFSet.pair m ∅), ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m ∅) ∧
                ZFSet.pair t y ∈ apply f_read a) ∨
             ((¬ ∃ a ∈ apply D_tab (ZFSet.pair m ∅),
                ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m ∅)) ∧
                ZFSet.pair t y ∈ emptyCode W₀ n)) ∧
            w = ZFSet.pair (consSeq j t) y) := by
    have _ := hMW₀ hDM; have _ := hMW₀ hEM
    have _ := empty_mem W₀; have _ := codeLabel_mem_as W₀ n
    have _ := finSeqs_mem_of_mem (M := W₀) omega_mem
    have _ := TransitiveModel.trans hω₀ (zfNat_mem_omega 1)
    have _ := emptyCode_mem (V := W₀) n
    have hcs : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
      fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs]
  have hC0_spec : ∀ m ∈ ZFSet.omega.{u},
      let x := ZFSet.pair m ∅
      let g := ZFSet.pairSep (fun q C ↦ C = apply f_read q) (apply D_tab x)
        (powersetIn W₀ (codeBase (zfNat n)))
      let C := bigUnionCode W₀ n (apply D_tab x) (apply E_tab x) g
      C ∈ W₀ ∧ C ⊆ codeBase (zfNat n) ∧
        (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B) ∧
        (∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          (w ∈ codeBase (zfNat n) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n),
              ((∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x ∧
                  ZFSet.pair t y ∈ apply f_read a) ∨
               ((¬ ∃ a ∈ apply D_tab x, ZFSet.pair a j ∈ apply E_tab x) ∧
                  ZFSet.pair t y ∈ emptyCode W₀ n)) ∧
              w = ZFSet.pair (consSeq j t) y)) ∧
        (∀ z ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n C z ↔ ∃ q ∈ apply D_tab x, evalCodeOn W n (apply f_read q) z) := by
    intro m hm
    have hxK : ZFSet.pair m ∅ ∈ K0 := ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩
    have hxM : ZFSet.pair m ∅ ∈ M.carrier := TransitiveModel.trans hK0m hxK
    have hSm : apply D_tab (ZFSet.pair m ∅) ∈ W₀ := hMW₀ (apply_mem hDM hxM)
    have hSP : apply D_tab (ZFSet.pair m ∅) ⊆ P.P :=
      ((mem_powersetIn P.P_mem).mp (hDp _ hxK)).2
    have hem : apply E_tab (ZFSet.pair m ∅) ∈ W₀ := hMW₀ (apply_mem hEM hxM)
    let g := ZFSet.pairSep (fun q C ↦ C = apply f_read q) (apply D_tab (ZFSet.pair m ∅))
      (powersetIn W₀ (codeBase (zfNat n)))
    have hgm : g ∈ W₀ := pairSep_mem (by zfdef [def_app, app_mem]) hSm hpcb_n
    have hgf : ZFSet.IsFunc (apply D_tab (ZFSet.pair m ∅))
        (powersetIn W₀ (codeBase (zfNat n))) g :=
      ⟨Filling.pairSep_subset, fun q hq ↦
        ⟨apply f_read q, Filling.pair_mem_pairSep.mpr
          ⟨hq, apply_mem_codomain hf_func (hSP hq), rfl⟩,
          fun _ hC ↦ (Filling.pair_mem_pairSep.mp hC).2.2⟩⟩
    have hgap : ∀ q ∈ apply D_tab (ZFSet.pair m ∅), apply g q = apply f_read q := fun q hq ↦
      apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr ⟨hq, apply_mem_codomain hf_func (hSP hq), rfl⟩)
    have hgev : ∀ q ∈ apply D_tab (ZFSet.pair m ∅),
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply g q) B := fun q hq ↦ by
      rw [hgap q hq]; exact hf_ev q (hSP hq)
    obtain ⟨hCm, hCsub, hCev, hCiff⟩ :=
      bigUnionCode_spec n hn hSm hem hgm (hEj _ hxK) hgf hgev
    refine ⟨hCm, hCsub, hCev, fun w _ ↦ ?_, fun z hz ↦ ?_⟩
    · rw [mem_bigUnionCode_iff n hn hSm hem hgm (hEj _ hxK) hgf w]
      refine or_congr_right (and_congr_right fun _ ↦
        exists_congr fun j ↦ and_congr_right fun _ ↦
          exists_congr fun t ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ and_congr_right fun _ ↦
              and_congr_left fun _ ↦ or_congr_left
                (exists_congr fun a ↦ and_congr_right fun ha ↦
                  and_congr_right fun _ ↦ by rw [hgap a ha]))
    · rw [hCiff W hW₀W z hz]
      exact exists_congr fun q ↦ and_congr_right fun hq ↦ by rw [hgap q hq]
  obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable hω₀ hpcb_n hdef_C0
    fun m hm ↦ by
      obtain ⟨hCm, hCsub, -, hpred, -⟩ := hC0_spec m hm
      exact ⟨_, (mem_powersetIn hcb_n).mpr ⟨hCm, hCsub⟩, hpred⟩
  refine ⟨C_seq, (mem_funsIn hω₀ hpcb_n).mpr ⟨hCsm, hCsf⟩,
    fun m hm ↦ ?_, fun m hm y hy ↦ ?_⟩
  · obtain ⟨hCm, -, hCev, hpred, -⟩ := hC0_spec m hm
    have heq : apply C_seq m = _ := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀
      · exact (hCsr m hm w hw).trans (hpred w hw).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans
            (apply_mem hCsm (TransitiveModel.trans hω₀ hm)) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hCm h1)).elim⟩
    rw [heq]; exact hCev
  · obtain ⟨hCm, -, -, hpred, heval⟩ := hC0_spec m hm
    have heq : apply C_seq m = _ := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W₀
      · exact (hCsr m hm w hw).trans (hpred w hw).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans
            (apply_mem hCsm (TransitiveModel.trans hω₀ hm)) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hCm h1)).elim⟩
    have hy0 : y = ∅ := by
      have hyf := (mem_tuples hXW (zfNat_mem_omega 0)).mp hy
      exact ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨a, ha, _, _, _⟩ := ZFSet.mem_prod.mp (hyf.1 hw)
        exact (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim,
        fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    have hy_cr : y ∈ tuples W (cantorRealsIn W) (zfNat 0) :=
      tuples_sub_cantor hXW hXsubW _ (zfNat_mem_omega 0) hy
    have hcy_mem : concatTuple n 0 z_n y ∈ tuples W (cantorRealsIn W) (zfNat n) := by
      exact concatTuple_mem_cantor (W := W) (l := n) (n := 0) hz_W hy_cr
    have hcy : concatTuple n 0 z_n y = z_n := func_ext
      ((mem_tuples (V := W) hcrW (zfNat_mem_omega n)).mp hcy_mem)
      ((mem_tuples (V := W) hcrW (zfNat_mem_omega n)).mp hz_W)
      fun i hi ↦ by
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
        exact apply_concatTuple_lt' (l := n) (n := 0) (zfNat_mem_iff.mp hi)
    rw [heq, hcy]
    change y ∈ apply R m ↔ evalCodeOn W n _ z_n
    rw [heval z_n hz_W, hy0]
    have hxK : ZFSet.pair m ∅ ∈ K0 := ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩
    have hSP : apply D_tab (ZFSet.pair m ∅) ⊆ P.P :=
      ((mem_powersetIn P.P_mem).mp (hDp _ hxK)).2
    constructor
    · intro h0m
      have hmA : m ∈ A := ZFSet.mem_sep.mpr ⟨hm, h0m⟩
      have hmemF : ZFSet.pair (ZFSet.pair m ∅) ∅ ∈ val G σ0 := by
        rw [hσ0val]
        exact ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxK, ZFSet.mem_singleton.mpr rfl⟩, m, hmA, rfl⟩
      obtain ⟨q, hqD, hqG, -⟩ := hDhit _ hxK G hG
        (fun y₁ hy₁ y₂ hy₂ _ _ ↦ (ZFSet.mem_singleton.mp hy₁).trans
          (ZFSet.mem_singleton.mp hy₂).symm)
        ∅ (ZFSet.mem_singleton.mpr rfl) hmemF
      exact ⟨q, hqD, (hf_read q (hSP hqD)).mp hqG⟩
    · rintro ⟨q, hqD, hevq⟩
      have hqG : q ∈ G := (hf_read q (hSP hqD)).mpr hevq
      have hy0_eq : apply (apply Y_tab (ZFSet.pair m ∅)) q = ∅ :=
        ZFSet.mem_singleton.mp (apply_mem_codomain (hYf _ hxK) hqD)
      have hf_q := hDf _ hxK q hqD
      rw [hy0_eq] at hf_q
      have hmemF : ZFSet.pair (ZFSet.pair m ∅) ∅ ∈ val G σ0 := by
        have := (truth_mem hG (check_mem P.one_mem (pair_mem
          (TransitiveModel.trans hK0m hxK) (empty_mem M.carrier))) hσ0m
          (isName_check P.one_mem_P _) hσ0N).mpr ⟨q, hqG, hf_q⟩
        rwa [val_check hG.one_mem _] at this
      rw [hσ0val] at hmemF
      obtain ⟨_, m', hm'A, hmeq⟩ := ZFSet.mem_sep.mp hmemF
      have hme : m = m' := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hmeq).1).1
      have hmA : m ∈ A := hme.symm ▸ hm'A
      exact (ZFSet.mem_sep.mp hmA).2

end TopologyByExample.Forcing.CaptureTheta
