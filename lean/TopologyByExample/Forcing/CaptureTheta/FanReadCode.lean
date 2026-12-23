/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FamilyLift
public import TopologyByExample.Forcing.CaptureRank.Approximate

/-!
# Reading `ω`-sequences of extension Borel sets by ground Cantor codes

Given a ccc forcing poset `P : ForcingPoset M.carrier`, a reading table
`f_read ∈ W₀` (`M.carrier ⊆ W₀ ⊆ M[G]`) reading `P.P` at `z_n ∈ (2^ω)^n`
(`0 < n`), and any internal sequence `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))`:

1. `bigUnionCode`: canonical, unique `V`-definable union of a `V`-countable
   family of deterministic Borel codes indexed via an injection `e : S → ω`.
2. `exists_cantor_code_seq_of_read_table`: using `CaptureBorelStep.exists_code_of_borel`,
   `exists_countable_max_antichain` on `D_flat`/`r_flat`, and transfinite
   recursion (`exists_recursion_of_definable`) along `aleph1In M.carrier` in `W₀`,
   builds an internal sequence
   `C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` of
   deterministic Cantor codes in `W₀` evaluating to `apply R m` at
   `concatTuple n k z_n y` for all `m ∈ ω` and `y ∈ tuples M[G] X (zfNat k)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S U₀ C e f z : ZFSet.{u}} {n k m : ℕ}

/-! ### 1. Canonical countable-indexed `bigUnionCode` -/

private theorem cbMem_rc (V : Set ZFSet.{u}) [TransitiveModel V] (l : ℕ) :
    codeBase.{u} (zfNat l) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l))

private theorem emptyCode_eq_of_sub_rc (hVW : V ⊆ W) (l : ℕ) (hl : 0 < l) :
    emptyCode V l = emptyCode W l := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcbV : codeBase.{u} (zfNat l) ∈ V := cbMem_rc V l
  have hcbW : codeBase.{u} (zfNat l) ∈ W := cbMem_rc W l
  have h0s := (hasEval_negCode (V := V) hcr (hasEval_cylCode hcr hl 0 0)).1
  have h1s := (hasEval_negCode (V := V) hcr (hasEval_cylCode hcr hl 0 1)).1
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

private theorem pairInterCode_eq_of_sub_rc (hVW : V ⊆ W) {C₁ C₂ : ZFSet.{u}}
    (l : ℕ) (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (hs1 : negCode C₁ ⊆ codeBase (zfNat l))
    (hs2 : negCode C₂ ⊆ codeBase (zfNat l)) :
    pairInterCode V l C₁ C₂ = pairInterCode W l C₁ C₂ := by
  have hcbV : codeBase.{u} (zfNat l) ∈ V := cbMem_rc V l
  have hcbW : codeBase.{u} (zfNat l) ∈ W := cbMem_rc W l
  unfold pairInterCode pairUnionCode; congr 1; congr 1
  ext w; simp only [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, rfl, hr⟩
    exact ⟨a, ha, b, (mem_powersetIn hcbW).mpr
      ⟨hVW ((mem_powersetIn hcbV).mp hb).1, ((mem_powersetIn hcbV).mp hb).2⟩, rfl, hr⟩
  · rintro ⟨a, ha, b, _, rfl, hr⟩
    rcases hr with ⟨h0, rfl⟩ | ⟨hne, rfl⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨negCode_mem h1, hs1⟩, rfl, .inl ⟨h0, rfl⟩⟩
    · exact ⟨a, ha, _, (mem_powersetIn hcbV).mpr ⟨negCode_mem h2, hs2⟩, rfl, .inr ⟨hne, rfl⟩⟩

private theorem pairInterCode_mem_rc {C₁ C₂ : ZFSet.{u}} (l : ℕ) (h1 : C₁ ∈ V) (h2 : C₂ ∈ V) :
    pairInterCode V l C₁ C₂ ∈ V := by
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have _ := negCode_mem h1
  have _ := negCode_mem h2
  exact negCode_mem (unionCode_mem l
    (pairSep_mem (by zfdef) omega_mem (powersetIn_mem (cbMem_rc V l))))

/-- Turn a `V`-internal map `f : S → powersetIn V (codeBase (zfNat l))` (indexed
by an injection `e : S → ω`) into an `ω`-sequence padded with `emptyCode`. -/
def padSeq (V : Set ZFSet.{u}) [TransitiveModel V] (l : ℕ) (S e f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun j C ↦
    (∃ a ∈ S, ZFSet.pair a j ∈ e ∧ C = apply f a) ∨
    ((¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) ∧ C = emptyCode V l))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat l)))

/-- Canonical union code of a `V`-countable family `f : S → codeBase (zfNat l)`. -/
def bigUnionCode (V : Set ZFSet.{u}) [TransitiveModel V] (l : ℕ) (S e f : ZFSet.{u}) : ZFSet.{u} :=
  unionCode l (padSeq V l S e f)

/-- `padSeq` is an internal `ω`-sequence of valid codes. -/
theorem padSeq_spec (l : ℕ) (hl : 0 < l)
    (hSm : S ∈ V) (hem : e ∈ V) (hfm : f ∈ V)
    (he_inj : IsInjection S ZFSet.omega.{u} e)
    (hff : ZFSet.IsFunc S (powersetIn V (codeBase (zfNat l))) f) :
    padSeq V l S e f ∈ V ∧
      ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat l))) (padSeq V l S e f) ∧
      (∀ j ∈ ZFSet.omega.{u}, ∀ a ∈ S, ZFSet.pair a j ∈ e →
        apply (padSeq V l S e f) j = apply f a) ∧
      (∀ j ∈ ZFSet.omega.{u}, (¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) →
        apply (padSeq V l S e f) j = emptyCode V l) := by
  have hcbm : codeBase.{u} (zfNat l) ∈ V := cbMem_rc V l
  have hpcbm : powersetIn V (codeBase (zfNat l)) ∈ V := powersetIn_mem hcbm
  have hec : emptyCode V l ∈ V := emptyCode_mem l
  have hdef : Definable2 V fun j C ↦
      (∃ a ∈ S, ZFSet.pair a j ∈ e ∧ C = apply f a) ∨
      ((¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) ∧ C = emptyCode V l) := by
    zfdef [def_app, app_mem]
  have hpm : padSeq V l S e f ∈ V := pairSep_mem hdef omega_mem hpcbm
  have hpf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat l)))
      (padSeq V l S e f) := by
    refine ⟨Filling.pairSep_subset, fun j hj ↦ ?_⟩
    by_cases hex : ∃ a ∈ S, ZFSet.pair a j ∈ e
    · obtain ⟨a, ha, haj⟩ := hex
      refine ⟨apply f a, Filling.pair_mem_pairSep.mpr
        ⟨hj, apply_mem_codomain hff ha, .inl ⟨a, ha, haj, rfl⟩⟩, fun C hC ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨a', ha', ha'j, rfl⟩ | ⟨hno, -⟩
      · exact congrArg (apply f) (he_inj.2 a' ha' a ha j hj ha'j haj)
      · exact (hno ⟨a, ha, haj⟩).elim
    · refine ⟨emptyCode V l, Filling.pair_mem_pairSep.mpr
        ⟨hj, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode cantorRealsIn_mem hl).1⟩,
         .inr ⟨hex, rfl⟩⟩, fun C hC ↦ ?_⟩
      rcases (Filling.pair_mem_pairSep.mp hC).2.2 with ⟨a, ha, haj, -⟩ | ⟨-, rfl⟩
      · exact (hex ⟨a, ha, haj⟩).elim
      · rfl
  refine ⟨hpm, hpf, fun j hj a ha haj ↦ ?_, fun j hj hno ↦ ?_⟩
  · exact apply_eq_of_mem (isFunction_of_isFunc hpf)
      (Filling.pair_mem_pairSep.mpr ⟨hj, apply_mem_codomain hff ha, .inl ⟨a, ha, haj, rfl⟩⟩)
  · exact apply_eq_of_mem (isFunction_of_isFunc hpf)
      (Filling.pair_mem_pairSep.mpr
        ⟨hj, (mem_powersetIn hcbm).mpr ⟨hec, (hasEval_emptyCode cantorRealsIn_mem hl).1⟩,
         .inr ⟨hno, rfl⟩⟩)

/-- Full membership, evaluation, and extension semantics of `bigUnionCode`. -/
theorem bigUnionCode_spec (l : ℕ) (hl : 0 < l)
    (hSm : S ∈ V) (hem : e ∈ V) (hfm : f ∈ V)
    (he_inj : IsInjection S ZFSet.omega.{u} e)
    (hff : ZFSet.IsFunc S (powersetIn V (codeBase (zfNat l))) f)
    (hev : ∀ a ∈ S, ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat l) (apply f a) B) :
    bigUnionCode V l S e f ∈ V ∧
      bigUnionCode V l S e f ⊆ codeBase (zfNat l) ∧
      (∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat l) (bigUnionCode V l S e f) B) ∧
      ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], V ⊆ W' →
        ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
          evalCodeOn W' l (bigUnionCode V l S e f) z ↔
            ∃ a ∈ S, evalCodeOn W' l (apply f a) z := by
  obtain ⟨hpm, hpf, happ, hdef⟩ := padSeq_spec l hl hSm hem hfm he_inj hff
  have hcbm : codeBase.{u} (zfNat l) ∈ V := cbMem_rc V l
  have hsub : ∀ j ∈ ZFSet.omega.{u}, apply (padSeq V l S e f) j ⊆ codeBase (zfNat l) :=
    fun j hj ↦ ((mem_powersetIn hcbm).mp (apply_mem_codomain hpf hj)).2
  have hevj : ∀ j ∈ ZFSet.omega.{u},
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat l) (apply (padSeq V l S e f) j) B :=
    fun j hj ↦ by
      by_cases hex : ∃ a ∈ S, ZFSet.pair a j ∈ e
      · obtain ⟨a, ha, haj⟩ := hex
        rw [happ j hj a ha haj]; exact hev a ha
      · rw [hdef j hj hex]; exact ⟨∅, empty_mem V, hasEval_emptyCode cantorRealsIn_mem hl⟩
  obtain ⟨hUm, hUsub, hUev, hUiff⟩ := exists_eval_unionCode_of_sub hpm hsub hevj
  refine ⟨hUm, hUsub, hUev, fun W' _ hVW' z hz ↦ ?_⟩
  unfold bigUnionCode
  rw [hUiff W' hVW' z hz]
  constructor
  · rintro ⟨j, hj, hev_j⟩
    by_cases hex : ∃ a ∈ S, ZFSet.pair a j ∈ e
    · obtain ⟨a, ha, haj⟩ := hex
      exact ⟨a, ha, by rwa [happ j hj a ha haj] at hev_j⟩
    · rw [hdef j hj hex, emptyCode_eq_of_sub_rc hVW' l hl] at hev_j
      exact (evalCodeOn_emptyCode hl hev_j).elim
  · rintro ⟨a, ha, hev_a⟩
    obtain ⟨j, haj⟩ := mem_dom.mp ((dom_eq_of_isFunc he_inj.1).symm ▸ ha)
    have hjω : j ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (he_inj.1.1 haj)).2
    exact ⟨j, hjω, by rwa [happ j hjω a ha haj]⟩

/-- Definability of `C = bigUnionCode V l S e f` in `V`. -/
theorem def_bigUnionCode (l : ℕ) (hl : 0 < l)
    (hSm : S ∈ V) (hem : e ∈ V) (he_inj : IsInjection S ZFSet.omega.{u} e) :
    Definable2 V fun f C ↦
      ZFSet.IsFunc S (powersetIn V (codeBase (zfNat l))) f → C = bigUnionCode V l S e f := by
  have hcbm : codeBase.{u} (zfNat l) ∈ V := cbMem_rc V l
  have hpcbm : powersetIn V (codeBase (zfNat l)) ∈ V := powersetIn_mem hcbm
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
  have hfm_s : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hclm : codeLabel (zfNat.{u} l) ∈ V := by
    have hpm := prod_mem omega_mem (prod_mem hlm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦ ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have hcs_m : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb
  have hec : emptyCode V l ∈ V := emptyCode_mem l
  have hdef_isFunc_S : Definable1 V fun f ↦
      ZFSet.IsFunc S (powersetIn V (codeBase (zfNat l))) f := by
    have h : Definable1 V fun f ↦
        (∀ z ∈ f, ∃ a ∈ S, ∃ b ∈ powersetIn V (codeBase (zfNat l)), z = ZFSet.pair a b) ∧
        (∀ a ∈ S, ∃ b ∈ powersetIn V (codeBase (zfNat l)), ZFSet.pair a b ∈ f ∧
          ∀ b' ∈ powersetIn V (codeBase (zfNat l)), ZFSet.pair a b' ∈ f → b' = b) := by zfdef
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
  have hdef_raw : Definable2 V fun f C ↦
      ZFSet.IsFunc S (powersetIn V (codeBase (zfNat l))) f →
      ∀ w ∈ V, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((∃ a ∈ S, ZFSet.pair a j ∈ e ∧ ZFSet.pair t y ∈ apply f a) ∨
             ((¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) ∧ ZFSet.pair t y ∈ emptyCode V l)) ∧
            w = ZFSet.pair (consSeq j t) y) := by
    have _ := empty_mem V
    have _ := omega_mem (M := V)
    zfdef [hdef_isFunc_S, def_app, app_mem, CaptureBorelStep.def_consSeq, hcs_m]
  refine hdef_raw.of_iff fun ρ hρ ↦ imp_congr_right fun hff ↦ ?_
  obtain ⟨hpm, -, happ, hdef⟩ := padSeq_spec l hl hSm hem (hρ 0) he_inj hff
  have hpad_iff : ∀ j ∈ ZFSet.omega.{u}, ∀ t y,
      ((∃ a ∈ S, ZFSet.pair a j ∈ e ∧ ZFSet.pair t y ∈ apply (ρ 0) a) ∨
       ((¬ ∃ a ∈ S, ZFSet.pair a j ∈ e) ∧ ZFSet.pair t y ∈ emptyCode V l)) ↔
      ZFSet.pair t y ∈ apply (padSeq V l S e (ρ 0)) j := fun j hj t y ↦ by
    by_cases hex : ∃ a ∈ S, ZFSet.pair a j ∈ e
    · obtain ⟨a, ha, haj⟩ := hex
      rw [happ j hj a ha haj]
      exact ⟨fun h ↦ h.elim (fun ⟨a', ha', ha'j, hty⟩ ↦ by
          have := he_inj.2 a' ha' a ha j hj ha'j haj; subst this; exact hty)
          (fun ⟨hno, _⟩ ↦ (hno ⟨a, ha, haj⟩).elim),
        fun hty ↦ .inl ⟨a, ha, haj, hty⟩⟩
    · rw [hdef j hj hex]
      exact ⟨fun h ↦ h.elim (fun ⟨a, ha, haj, _⟩ ↦ (hex ⟨a, ha, haj⟩).elim) And.right,
        fun hty ↦ .inr ⟨hex, hty⟩⟩
  constructor
  · intro hall
    exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (by
          unfold bigUnionCode unionCode
          rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
          exact or_congr_right (and_congr_right fun _ ↦
            exists_congr fun j ↦ and_congr_right fun hj ↦
              exists_congr fun t ↦ and_congr_right fun _ ↦
                exists_congr fun y ↦ and_congr_right fun _ ↦
                  and_congr_left fun _ ↦ hpad_iff j hj t y))
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem l hpm) h1)).elim⟩
  · intro he w _
    rw [he]; unfold bigUnionCode unionCode
    rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
    exact or_congr_right (and_congr_right fun _ ↦
      exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun t ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ and_congr_right fun _ ↦
            and_congr_left fun _ ↦ (hpad_iff j hj t y).symm)

end TopologyByExample.Forcing.CaptureTheta
