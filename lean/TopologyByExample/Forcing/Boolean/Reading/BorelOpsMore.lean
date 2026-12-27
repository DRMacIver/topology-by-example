/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.BorelOps
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Countable and binary operations on deterministic Borel codes

The countable operations on codes, and the binary ones as a special case:

1. **Countable union**: `hasEval_unionCode`, `evalCodeOn_unionCode`.
2. **Countable intersection**: `interCode`, by De Morgan's law, with `*_mem`,
   `*_sub_codeBase`, `hasEval_interCode`, `evalCodeOn_interCode`.
3. **Binary operations & constants**: `pairUnionCode`, `pairInterCode`,
   `emptyCode`, and `topCode`, each with `*_mem`, `*_sub_codeBase`,
   `hasEval_*`, and `evalCodeOn_*`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-! ### 1. Definability -/

private theorem pair_lr_mem {a b : ZFSet.{u}} (hm : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  have hT := TransitiveModel.trans (M := V)
  ⟨hT (hT hm (by unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   hT (hT hm (by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
     (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem def_isCodeEval {U l : ZFSet.{u}} (hU : U ∈ V) (hl : l ∈ V) :
    DefinablePred V fun ρ ↦ IsCodeEval U l (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hu : TreePoset.Uniform.{u} fun V _ ρ ↦
      (ρ 2).IsOrdinal ∧
      ((∀ z ∈ ρ 1, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
        ∀ a ∈ V, ∀ b₁ ∈ V, ∀ b₂ ∈ V,
          ZFSet.pair a b₁ ∈ ρ 1 → ZFSet.pair a b₂ ∈ ρ 1 → b₁ = b₂) ∧
      ((∀ z ∈ ρ 3, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
        ∀ a ∈ V, ∀ b₁ ∈ V, ∀ b₂ ∈ V,
          ZFSet.pair a b₁ ∈ ρ 3 → ZFSet.pair a b₂ ∈ ρ 3 → b₁ = b₂) ∧
      (∀ s ∈ dom (ρ 3), s ∈ dom (ρ 1)) ∧ (∀ s ∈ dom (ρ 1), s ∈ dom (ρ 3)) ∧
      (∀ s ∈ dom (ρ 1), apply (ρ 3) s ∈ ρ 2) ∧
      ∀ s ∈ dom (ρ 1),
        (∃ i ∈ ρ 4, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ ρ 0 ∧
          (∀ t ∈ apply (ρ 1) s, t ∈ ρ 5 ∧ apply (apply t i) j = k) ∧
          (∀ t ∈ ρ 5, apply (apply t i) j = k → t ∈ apply (ρ 1) s)) ∨
        (ZFSet.pair s (zfNat 0) ∈ ρ 0 ∧
          insert (ZFSet.pair (dom s) (zfNat 0)) s ∈ dom (ρ 1) ∧
          apply (ρ 3) (insert (ZFSet.pair (dom s) (zfNat 0)) s) ∈ apply (ρ 3) s ∧
          (∀ t ∈ apply (ρ 1) s,
            t ∈ ρ 5 ∧ t ∉ apply (ρ 1) (insert (ZFSet.pair (dom s) (zfNat 0)) s)) ∧
          (∀ t ∈ ρ 5,
            t ∉ apply (ρ 1) (insert (ZFSet.pair (dom s) (zfNat 0)) s) → t ∈ apply (ρ 1) s)) ∨
        (ZFSet.pair s (zfNat 1) ∈ ρ 0 ∧
          (∀ k ∈ ZFSet.omega.{u}, insert (ZFSet.pair (dom s) k) s ∈ dom (ρ 1) ∧
            apply (ρ 3) (insert (ZFSet.pair (dom s) k) s) ∈ apply (ρ 3) s) ∧
          (∀ t ∈ apply (ρ 1) s, t ∈ ρ 5 ∧
            ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 1) (insert (ZFSet.pair (dom s) k) s)) ∧
          (∀ t ∈ ρ 5,
            (∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 1) (insert (ZFSet.pair (dom s) k) s)) →
            t ∈ apply (ρ 1) s)) := by uform_auto
  have hT := TransitiveModel.trans (M := V)
  have hfn {E : ZFSet.{u}} (hE : E ∈ V) :
      IsFunction E ↔ (∀ z ∈ E, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
        ∀ a ∈ V, ∀ b₁ ∈ V, ∀ b₂ ∈ V, ZFSet.pair a b₁ ∈ E → ZFSet.pair a b₂ ∈ E → b₁ = b₂ :=
    ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ let ⟨a, b, e⟩ := h1 z hz
        let ⟨ha, hb⟩ := pair_lr_mem (e ▸ hT hE hz); ⟨a, ha, b, hb, e⟩,
      fun a _ b₁ _ b₂ _ hm1 hm2 ↦ h2 a b₁ b₂ hm1 hm2⟩,
     fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ let ⟨a, _, b, _, e⟩ := h1 z hz; ⟨a, b, e⟩,
      fun a b₁ b₂ hm1 hm2 ↦ let ⟨ha, hb₁⟩ := pair_lr_mem (hT hE hm1)
        let ⟨_, hb₂⟩ := pair_lr_mem (hT hE hm2); h2 a ha b₁ hb₁ b₂ hb₂ hm1 hm2⟩⟩
  have hsep {X : ZFSet.{u}} {P : ZFSet.{u} → Prop} :
      X = ZFSet.sep P U ↔ (∀ t ∈ X, t ∈ U ∧ P t) ∧ ∀ t ∈ U, P t → t ∈ X :=
    ⟨fun e ↦ by
        rw [e]; exact ⟨fun _ h ↦ ZFSet.mem_sep.mp h, fun _ h hp ↦ ZFSet.mem_sep.mpr ⟨h, hp⟩⟩,
     fun ⟨h1, h2⟩ ↦ ZFSet.ext fun t ↦ by rw [ZFSet.mem_sep]; exact ⟨h1 t, fun h ↦ h2 t h.1 h.2⟩⟩
  have hdom {a b : ZFSet.{u}} :
      ((∀ s ∈ a, s ∈ b) ∧ ∀ s ∈ b, s ∈ a) ↔ a = b :=
    ⟨fun ⟨h1, h2⟩ ↦ ZFSet.ext fun s ↦ ⟨h1 s, h2 s⟩,
     fun e ↦ by rw [e]; exact ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩
  refine ((((uniform_toDefinablePred hu V).reindex
    fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 0 | _ => 1).spec hl).spec hU).of_iff
      fun ρ hρ ↦ ?_
  have hsd {X Y : ZFSet.{u}} : X = U \ Y ↔ (∀ t ∈ X, t ∈ U ∧ t ∉ Y) ∧ ∀ t ∈ U, t ∉ Y → t ∈ X :=
    ⟨fun e ↦ by
        rw [e]; exact ⟨fun _ h ↦ ZFSet.mem_sdiff.mp h, fun _ h hn ↦ ZFSet.mem_sdiff.mpr ⟨h, hn⟩⟩,
     fun ⟨h1, h2⟩ ↦ ZFSet.ext fun t ↦ by rw [ZFSet.mem_sdiff]; exact ⟨h1 t, fun h ↦ h2 t h.1 h.2⟩⟩
  simp only [Function.comp_def, envCons_zero, envCons_succ, ← hfn (hρ 1), ← hfn (hρ 3)]
  refine ⟨fun ⟨ho, he, hr, hd1, hd2, hrm, hn⟩ ↦
      ⟨ho, he, hr, hdom.mp ⟨hd1, hd2⟩, hrm, fun s hs ↦ ?_⟩,
    fun ⟨ho, he, hr, hd, hrm, hn⟩ ↦
      ⟨ho, he, hr, (hdom.mpr hd).1, (hdom.mpr hd).2, hrm, fun s hs ↦ ?_⟩⟩
  · have h := hn s hs; simp only [snocSeq, cylSetOn, hsep, hsd] at h ⊢; exact h
  · have h := hn s hs; simp only [snocSeq, cylSetOn, hsep, hsd] at h ⊢; exact h

private theorem def_eq_negCode_apply {F : ZFSet.{u}} (hF : F ∈ V) :
    Definable2 V fun k C ↦ C = negCode (apply F k) := by
  have hT := TransitiveModel.trans (M := V)
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have hN := TransitiveModel.nonempty (M := V)
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  have hcons : DefinablePred V fun ρ ↦ ρ 1 = consSeq (zfNat 0) (ρ 0) :=
    ((def_consSeq.reindex fun | 0 => 2 | 1 => 0 | _ => 1).spec h0m).of_iff fun _ _ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
  have hrest : DefinablePred V fun ρ ↦
      ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ ran (apply F (ρ 1)), ρ 0 = ZFSet.pair s' lbl ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
          ZFSet.pair s lbl ∈ apply F (ρ 1) := by
    have hlbl : DefinablePred V fun ρ ↦ ρ 0 ∈ ran (apply F (ρ 3)) :=
      (((uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
          ρ 0 ∈ ran (apply (ρ 2) (ρ 1))) V).reindex
        fun | 0 => 1 | 1 => 4 | _ => 0).spec hF).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    have hmem : DefinablePred V fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ apply F (ρ 4) :=
      (((uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
          ZFSet.pair (ρ 0) (ρ 1) ∈ apply (ρ 3) (ρ 2)) V).reindex
        fun | 0 => 1 | 1 => 2 | 2 => 5 | _ => 0).spec hF).of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hT hFS (DefinablePred.ex (hlbl.and
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hFS
          ((hcons.reindex fun | 0 => 0 | _ => 2).and hmem)))))).of_iff fun _ ρ ↦ by
      simp only [Function.comp_def, envCons_zero, envCons_succ]
      refine exists_congr fun s' ↦ and_congr_right fun _ ↦
        ⟨fun ⟨lbl, _, h1, h2, h3⟩ ↦ ⟨lbl, h1, h2, h3⟩,
         fun ⟨lbl, h1, h2, h3⟩ ↦ ⟨lbl, hT (ran_mem (apply_mem hF (ρ 1))) h1, h1, h2, h3⟩⟩
  have hdef : Definable2 V fun k C ↦ ∀ w ∈ V, w ∈ C ↔
      w = ZFSet.pair (zfNat 0) (zfNat 0) ∨
        ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ ran (apply F k), w = ZFSet.pair s' lbl ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
            ZFSet.pair s lbl ∈ apply F k := by
    have h0p : DefinablePred V fun ρ ↦ ρ 0 = ZFSet.pair (zfNat 0) (zfNat 0) :=
      (uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
        ρ 0 = ZFSet.pair (zfNat 0) (zfNat 0)) V)
    exact DefinablePred.all ((Delta0Pred.mem hN 0 2).toDefinable.iff
      (h0p.or (hrest.reindex fun | 0 => 0 | _ => 1)))
  refine hdef.of_iff fun ρ hρ ↦ ?_
  have hnm := negCode_mem (apply_mem hF (hρ 0))
  have hiff w : w ∈ negCode (apply F (ρ 0)) ↔ w = ZFSet.pair (zfNat 0) (zfNat 0) ∨
      ∃ s' ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ ran (apply F (ρ 0)), w = ZFSet.pair s' lbl ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, s' = consSeq (zfNat 0) s ∧
          ZFSet.pair s lbl ∈ apply F (ρ 0) := by
    rw [negCode, ZFSet.mem_insert_iff, shiftCode, ZFSet.mem_pairSep]; rfl
  exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hiff w).symm
      · exact ⟨fun h ↦ (hw (hT (hρ 1) h)).elim, fun h ↦ (hw (hT hnm h)).elim⟩,
    fun he w _ ↦ by rw [he]; exact hiff w⟩

/-! ### 2. Countable union (`hasEval_unionCode`, `evalCodeOn_unionCode`) -/

/-- A family of evaluations, a uniform rank bound, and union membership. -/
private theorem exists_union_witness {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    ∃ wf ∈ V, ∃ β₀ ∈ V, β₀.IsOrdinal ∧
      ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U ∈ V ∧
      (∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
        ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair E r ∧ IsCodeEval U (zfNat n) (apply F k) E α r ∧ ∅ ∈ dom E) ∧
      (∀ {k E α r t : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
        apply wf k = ZFSet.pair E r → IsCodeEval U (zfNat n) (apply F k) E α r →
        t ∈ dom E → apply r t ∈ insert β₀ β₀) := by
  have hT := TransitiveModel.trans (M := V)
  have hce := def_isCodeEval hU (hT omega_mem (zfNat_mem_omega n))
  have hwf_d : Definable2 V fun k w ↦
      ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        w = ZFSet.pair E r ∧ IsCodeEval U (zfNat n) (apply F k) E α r ∧ ∅ ∈ dom E := by
    have hpr : DefinablePred V fun ρ ↦ ρ 4 = ZFSet.pair (ρ 2) (ρ 0) ∧ ∅ ∈ dom (ρ 2) :=
      (uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
          ρ 4 = ZFSet.pair (ρ 2) (ρ 0) ∧ zfNat 0 ∈ dom (ρ 2)) V)
    have hca : DefinablePred V fun ρ ↦
        IsCodeEval U (zfNat n) (apply F (ρ 3)) (ρ 2) (ρ 1) (ρ 0) := by
      have hap : DefinablePred V fun ρ ↦ ρ 0 = apply F (ρ 4) :=
        (((uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
            ρ 0 = apply (ρ 2) (ρ 1)) V).reindex
          fun | 0 => 1 | 1 => 5 | _ => 0).spec hF).of_iff fun _ _ ↦ by
          simp only [Function.comp_def, envCons_zero, envCons_succ]
      exact (DefinablePred.ex (hap.and
        (hce.reindex fun | 0 => 0 | 1 => 3 | 2 => 2 | _ => 1))).of_iff fun ρ hρ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]
        exact ⟨fun ⟨_, _, e, c⟩ ↦ e ▸ c, fun c ↦ ⟨_, apply_mem hF (hρ 3), rfl, c⟩⟩
    exact (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex (hpr.and hca)))).of_iff
      fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨⟨e, d⟩, c⟩ ↦ ⟨e, c, d⟩, fun ⟨e, c, d⟩ ↦ ⟨⟨e, d⟩, c⟩⟩
  obtain ⟨Wset, hWm, hW⟩ := collection_of_definable hwf_d omega_mem fun k hk ↦ by
    obtain ⟨_, _, E, hEm, α, hαm, r, hrm, hco, hd0, -⟩ := hev k hk
    exact ⟨ZFSet.pair E r, pair_mem hEm hrm, E, hEm, α, hαm, r, hrm, rfl, hco, hd0⟩
  obtain ⟨wf, hwfm, -, hwf⟩ := exists_selector_of_definable omega_mem hWm hwf_d hW
  have hwf_at : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
      ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair E r ∧ IsCodeEval U (zfNat n) (apply F k) E α r ∧ ∅ ∈ dom E :=
    fun {_} h ↦ hwf _ h
  have hwf_val : ∀ {k E α r : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
      IsCodeEval U (zfNat n) (apply F k) E α r → ∅ ∈ dom E → apply E ∅ = A k :=
    fun {_ _ _ _} hk hco hd0 ↦ by
      obtain ⟨_, hdetk, _, -, _, -, _, -, hco', hd0', hAk⟩ := hev _ hk
      exact hAk ▸ hco.eq_on hdetk hco' hd0 hd0'
  have hRdef : Definable2 V fun k S ↦
      ∃ E ∈ V, ∃ r ∈ V, apply wf k = ZFSet.pair E r ∧ S = ran r := by
    have hu : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∃ E ∈ V, ∃ r ∈ V, apply (ρ 2) (ρ 0) = ZFSet.pair E r ∧ ρ 1 = ran r := by uform_auto
    exact (((uniform_toDefinablePred hu V).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hwfm).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  obtain ⟨Rset, hRm, hR⟩ := collection_of_definable hRdef omega_mem fun k hk ↦ by
    obtain ⟨E, hEm, -, -, r, hrm, he, -⟩ := hwf_at hk
    exact ⟨ran r, ran_mem hrm, E, hEm, r, hrm, he, rfl⟩
  let O := ZFSet.sep ZFSet.IsOrdinal (ZFSet.sUnion Rset)
  have hOm : O ∈ V := sep_mem_of_definable
    (uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
      (ρ 0).IsOrdinal) V) (sUnion_mem hRm)
  let β₀ := ZFSet.sUnion O
  have hβ₀ord : β₀.IsOrdinal := isOrdinal_sUnion fun _ h ↦ (ZFSet.mem_sep.mp h).2
  have hAm : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U ∈ V := by
    have hu : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ r ∈ V,
          apply (ρ 1) k = ZFSet.pair E r ∧ ρ 0 ∈ apply E (zfNat 0) := by uform_auto
    have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U =
        ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ r ∈ V,
          apply wf k = ZFSet.pair E r ∧ t ∈ apply E ∅) U := ZFSet.ext fun _ ↦ by
      simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
        ⟨fun ht ↦ by
            obtain ⟨E, hEm, _, -, r, hrm, he, hco, hd0⟩ := hwf_at hk
            exact ⟨E, hEm, r, hrm, he, (hwf_val hk hco hd0).symm ▸ ht⟩,
         fun ⟨_, _, _, _, he, ht⟩ ↦ by
            obtain ⟨_, -, _, -, _, -, he₀, hco₀, hd0₀⟩ := hwf_at hk
            obtain ⟨hE, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he₀)
            exact (hwf_val hk hco₀ hd0₀) ▸ hE ▸ ht⟩
    rw [heq]; exact sep_mem_of_definable
      (((uniform_toDefinablePred hu V).reindex fun | 0 => 1 | _ => 0).spec hwfm |>.of_iff
        fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]; rfl) hU
  refine ⟨wf, hwfm, β₀, sUnion_mem hOm, hβ₀ord, hAm, hwf_at, fun hk he hco ht ↦ ?_⟩
  obtain ⟨_, hSR, _, -, _, -, he', rfl⟩ := hR _ hk
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
  have hrm : apply _ _ ∈ ran _ := mem_ran.mpr ⟨_, pair_apply_mem hco.rFun (hco.dom_eq.symm ▸ ht)⟩
  have hsubβ : apply _ _ ⊆ β₀ := fun _ hz ↦ ZFSet.mem_sUnion.mpr
    ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨_, hSR, hrm⟩,
      hco.ord.mem (hco.rank_mem _ ht)⟩, hz⟩
  rcases (hco.ord.mem (hco.rank_mem _ ht)).mem_or_subset hβ₀ord with hm | hs
  · exact ZFSet.mem_insert_of_mem _ hm
  · exact ZFSet.mem_insert_iff.mpr (.inl (ZFSet.ext fun z ↦ ⟨fun h ↦ hsubβ h, fun h ↦ hs h⟩))

/-- `unionCode n F` evaluates to the `ω`-indexed union of the sets evaluated by `apply F k`. -/
theorem hasEval_unionCode {U F : ZFSet.{u}} {n : ℕ} {A : ZFSet.{u} → ZFSet.{u}}
    (hU : U ∈ V) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval V U (zfNat n) (apply F k) (A k)) :
    HasEval V U (zfNat n) (unionCode n F)
      (ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U) := by
  have hT := TransitiveModel.trans (M := V)
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have hPU := powersetIn_mem hU
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  obtain ⟨wf, hwfm, β₀, hβ₀m, hβ₀ord, hAm, hwf_at, hr_lt⟩ := exists_union_witness hU hF hev
  let β := insert β₀ β₀
  have hβm : β ∈ V := insert_mem hβ₀m hβ₀m
  let Aset := ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A k) U
  have hwf_val : ∀ {k E α r : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
      IsCodeEval U (zfNat n) (apply F k) E α r → ∅ ∈ dom E → apply E ∅ = A k :=
    fun {_ _ _ _} hk hco hd0 ↦ by
      obtain ⟨_, hdetk, _, -, _, -, _, -, hco', hd0', hAk⟩ := hev _ hk
      exact hAk ▸ hco.eq_on hdetk hco' hd0 hd0'
  have hE_U {k E α r t : ZFSet.{u}} (hco : IsCodeEval U (zfNat n) (apply F k) E α r)
      (ht : t ∈ dom E) : apply E t ⊆ U := by
    rcases hco.node t ht with ⟨_, -, _, -, _, -, -, e⟩ | ⟨-, -, -, e⟩ | ⟨-, -, e⟩
    · rw [e]; exact ZFSet.sep_subset
    · rw [e]; exact fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
    · rw [e]; exact ZFSet.sep_subset
  have hpick_mem (fst : Bool) {Cod : ZFSet.{u}} (hCod : Cod ∈ V) :
      ZFSet.sep (fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair E r ∧ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ Cod,
          ZFSet.pair t y ∈ (if fst then E else r) ∧ w = ZFSet.pair (consSeq k t) y)
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) Cod) ∈ V := by
    have hdef : Definable1 V fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair E r ∧ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ Cod,
          ZFSet.pair t y ∈ (if fst then E else r) ∧ w = ZFSet.pair (consSeq k t) y := by
      have hN := TransitiveModel.nonempty (M := V)
      have hwp : DefinablePred V fun ρ ↦ apply wf (ρ 4) = ZFSet.pair (ρ 3) (ρ 2) :=
        (((uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
            apply (ρ 3) (ρ 2) = ZFSet.pair (ρ 1) (ρ 0)) V).reindex
          fun | 0 => 3 | 1 => 4 | 2 => 5 | _ => 0).spec hwfm).of_iff fun _ _ ↦ by
          simp only [Function.comp_def, envCons_zero, envCons_succ]
      have hcw : DefinablePred V fun ρ ↦
          ∃ s' ∈ V, s' = consSeq (ρ 4) (ρ 1) ∧ ρ 5 = ZFSet.pair s' (ρ 0) :=
        (DefinablePred.ex ((def_consSeq.reindex fun | 0 => 0 | 1 => 5 | _ => 2).and
          (Delta0Pred.isPair hT hN 0 1 6).toDefinable)).of_iff fun _ _ ↦ by
          simp only [Function.comp_def, envCons_zero, envCons_succ]
      have hpair_mem : DefinablePred V fun ρ ↦
          ZFSet.pair (ρ 1) (ρ 0) ∈ (if fst then ρ 3 else ρ 2) := by
        cases fst
        · exact (Delta0Pred.pair_mem hT hN 1 0 2).toDefinable
        · exact (Delta0Pred.pair_mem hT hN 1 0 3).toDefinable
      exact (DefinablePred.bex_const hT omega_mem (DefinablePred.ex (DefinablePred.ex
        (DefinablePred.bex_const hT hFS (DefinablePred.bex_const hT hCod
          (hwp.and (hpair_mem.and hcw))))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun E ↦ and_congr_right fun _ ↦
          exists_congr fun r ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
        · rintro ⟨t, ht, y, hy, he, hp, _, _, hc, hw⟩; exact ⟨he, t, ht, y, hy, hp, hc ▸ hw⟩
        · rintro ⟨he, t, ht, y, hy, hp, hw⟩
          exact ⟨t, ht, y, hy, he, hp, consSeq k t,
            consSeq_mem (hT omega_mem hk) (hT hFS ht), rfl, hw⟩
    exact sep_mem_of_definable hdef (prod_mem hFS hCod)
  let mkJoin (fst : Bool) (Cod v : ZFSet.{u}) :=
    insert (ZFSet.pair ∅ v)
      (ZFSet.sep (fun w ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ r ∈ V,
        apply wf k = ZFSet.pair E r ∧ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ Cod,
          ZFSet.pair t y ∈ (if fst then E else r) ∧ w = ZFSet.pair (consSeq k t) y)
        (ZFSet.prod (finSeqs ZFSet.omega.{u}) Cod))
  let E' := mkJoin true (powersetIn V U) Aset
  let r' := mkJoin false β β
  have hjoin_fn (fst : Bool) (Cod v : ZFSet.{u}) : IsFunction (mkJoin fst Cod v) :=
    ⟨fun _ hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e ▸ ⟨_, _, rfl⟩)
      (fun h ↦ let ⟨a, _, b, _, e⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset h); ⟨a, b, e⟩),
     fun _ _ _ h1 h2 ↦ by
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | s1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with e2 | s2
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · obtain ⟨_, k, -, _, -, _, -, -, t, -, _, -, -, hw⟩ := ZFSet.mem_sep.mp s2
        exact (consSeq_ne_empty k t
          ((ZFSet.pair_inj.mp hw).1.symm.trans (ZFSet.pair_inj.mp e1).1)).elim
      · obtain ⟨_, k, -, _, -, _, -, -, t, -, _, -, -, hw⟩ := ZFSet.mem_sep.mp s1
        exact (consSeq_ne_empty k t
          ((ZFSet.pair_inj.mp hw).1.symm.trans (ZFSet.pair_inj.mp e2).1)).elim
      · obtain ⟨_, k₁, hk₁, _, -, _, -, he₁, t₁, ht₁, _, -, hp₁, hw₁⟩ := ZFSet.mem_sep.mp s1
        obtain ⟨_, k₂, hk₂, _, -, _, -, he₂, t₂, ht₂, _, -, hp₂, hw₂⟩ := ZFSet.mem_sep.mp s2
        obtain ⟨rfl, rfl⟩ := consSeq_inj hk₁ hk₂ ht₁ ht₂
          ((ZFSet.pair_inj.mp hw₁).1.symm.trans (ZFSet.pair_inj.mp hw₂).1)
        obtain ⟨hE12, hr12⟩ := ZFSet.pair_inj.mp (he₁.symm.trans he₂)
        rw [← hE12, ← hr12] at hp₂
        obtain ⟨_, -, _, -, _, -, he₀, hco₀, -⟩ := hwf_at hk₁
        obtain ⟨hE0, hr0⟩ := ZFSet.pair_inj.mp (he₁.symm.trans he₀)
        rw [hE0, hr0] at hp₁ hp₂
        rw [(ZFSet.pair_inj.mp hw₁).2, (ZFSet.pair_inj.mp hw₂).2]
        cases fst
        · exact hco₀.rFun.2 _ _ _ hp₁ hp₂
        · exact hco₀.eFun.2 _ _ _ hp₁ hp₂⟩
  have hE'f := hjoin_fn true (powersetIn V U) Aset
  have hr'f := hjoin_fn false β β
  have hE's {k E α r t : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hEm : E ∈ V) (hrm : r ∈ V)
      (he : apply wf k = ZFSet.pair E r) (hco : IsCodeEval U (zfNat n) (apply F k) E α r)
      (ht : t ∈ dom E) : consSeq k t ∈ dom E' ∧ apply E' (consSeq k t) = apply E t := by
    have htf := dom_eval_sub_finSeqs (hsub k hk) hco ht
    have hyU : apply E t ∈ powersetIn V U :=
      (mem_powersetIn hU).mpr ⟨apply_mem hEm (hT (dom_mem hEm) ht), hE_U hco ht⟩
    have hm : ZFSet.pair (consSeq k t) (apply E t) ∈ E' := ZFSet.mem_insert_of_mem _
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf hk, hyU⟩,
        k, hk, E, hEm, r, hrm, he, t, htf, apply E t, hyU, pair_apply_mem hco.eFun ht, rfl⟩)
    exact ⟨mem_dom.mpr ⟨_, hm⟩, apply_eq_of_mem hE'f hm⟩
  have hr's {k E α r t : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) (hEm : E ∈ V) (hrm : r ∈ V)
      (he : apply wf k = ZFSet.pair E r) (hco : IsCodeEval U (zfNat n) (apply F k) E α r)
      (ht : t ∈ dom E) : consSeq k t ∈ dom r' ∧ apply r' (consSeq k t) = apply r t := by
    have htf := dom_eval_sub_finSeqs (hsub k hk) hco ht
    have hyβ := hr_lt hk he hco ht
    have hm : ZFSet.pair (consSeq k t) (apply r t) ∈ r' := ZFSet.mem_insert_of_mem _
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf hk, hyβ⟩,
        k, hk, E, hEm, r, hrm, he, t, htf, apply r t, hyβ,
        pair_apply_mem hco.rFun (hco.dom_eq.symm ▸ ht), rfl⟩)
    exact ⟨mem_dom.mpr ⟨_, hm⟩, apply_eq_of_mem hr'f hm⟩
  have hdomE' s : s ∈ dom E' ↔ s = ∅ ∨ ∃ k ∈ ZFSet.omega.{u}, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      apply wf k = ZFSet.pair E r ∧ IsCodeEval U (zfNat n) (apply F k) E α r ∧
      ∃ t ∈ dom E, s = consSeq k t := by
    rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hs
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨_, k, hk, _, -, _, -, he, t, -, _, -, hp, hw⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hco₀, -⟩ := hwf_at hk
        obtain ⟨hE0, hr0⟩ := ZFSet.pair_inj.mp (he.symm.trans he₀)
        rw [hE0, hr0] at hp
        exact .inr ⟨k, hk, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hco₀, t,
          mem_dom.mpr ⟨y, (ZFSet.pair_inj.mp hw).2 ▸ hp⟩, (ZFSet.pair_inj.mp hw).1⟩
    · rintro (rfl | ⟨k, hk, _, hEm, _, -, _, hrm, he, hco, _, ht, rfl⟩)
      · exact ⟨Aset, ZFSet.mem_insert _ _⟩
      · exact mem_dom.mp (hE's hk hEm hrm he hco ht).1
  have hdomr' : dom r' = dom E' := ZFSet.ext fun s ↦ by
    rw [hdomE', mem_dom]; constructor
    · rintro ⟨y, hy⟩
      rcases ZFSet.mem_insert_iff.mp hy with e | hs
      · exact .inl (ZFSet.pair_inj.mp e).1
      · obtain ⟨_, k, hk, _, -, _, -, he, t, -, _, -, hp, hw⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hco₀, -⟩ := hwf_at hk
        obtain ⟨hE0, hr0⟩ := ZFSet.pair_inj.mp (he.symm.trans he₀)
        rw [hE0, hr0] at hp
        exact .inr ⟨k, hk, E₀, hEm₀, α₀, hαm₀, r₀, hrm₀, he₀, hco₀, t,
          hco₀.dom_eq ▸ mem_dom.mpr ⟨y, (ZFSet.pair_inj.mp hw).2 ▸ hp⟩, (ZFSet.pair_inj.mp hw).1⟩
    · rintro (rfl | ⟨k, hk, _, hEm, _, -, _, hrm, he, hco, _, ht, rfl⟩)
      · exact ⟨β, ZFSet.mem_insert _ _⟩
      · exact mem_dom.mp (hr's hk hEm hrm he hco ht).1
  refine ⟨unionCode_sub_codeBase n F,
    isDetCode_unionCode hsub fun k hk ↦ (hev k hk).2.1,
    E', insert_mem (pair_mem h0m hAm) (hpick_mem true hPU),
    insert β β, insert_mem hβm hβm,
    r', insert_mem (pair_mem h0m hβm) (hpick_mem false hβm),
    ⟨ZFSet.isOrdinal_succ (ZFSet.isOrdinal_succ hβ₀ord), hE'f, hr'f, hdomr', ?_, ?_⟩,
    (hdomE' ∅).mpr (.inl rfl), apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)⟩
  · intro s hs
    rcases (hdomE' s).mp hs with rfl | ⟨k, hk, _, hEm, _, -, _, hrm, he, hco, t, ht, rfl⟩
    · rw [apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]; exact ZFSet.mem_insert β β
    · rw [(hr's hk hEm hrm he hco ht).2]; exact ZFSet.mem_insert_of_mem β (hr_lt hk he hco ht)
  · intro s hs
    rcases (hdomE' s).mp hs with rfl | ⟨k, hk, _, hEm, _, -, _, hrm, he, hco, t, ht, rfl⟩
    · exact .inr (.inr ⟨ZFSet.mem_insert _ _, fun k hk ↦ by
          obtain ⟨_, hEm, _, -, _, hrm, he, hco, hd0⟩ := hwf_at hk
          rw [← consSeq_empty_eq_snocSeq]
          exact ⟨(hE's hk hEm hrm he hco hd0).1,
            by rw [(hr's hk hEm hrm he hco hd0).2, apply_eq_of_mem hr'f (ZFSet.mem_insert _ _)]
               exact hr_lt hk he hco hd0⟩,
        by rw [apply_eq_of_mem hE'f (ZFSet.mem_insert _ _)]; exact ZFSet.ext fun _ ↦ by
            simp only [Aset, ZFSet.mem_sep]
            exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
              obtain ⟨_, hEm, _, -, _, hrm, he, hco, hd0⟩ := hwf_at hk
              rw [← consSeq_empty_eq_snocSeq, (hE's hk hEm hrm he hco hd0).2,
                hwf_val hk hco hd0]⟩)
    · have htf := dom_eval_sub_finSeqs (hsub k hk) hco ht
      rcases hco.node t ht with ⟨i, hi, j, hj, m, hm, hc, hEt⟩ |
        ⟨hc, hsn, hlt, hEt⟩ | ⟨hc, hsn, hEt⟩
      · exact .inl ⟨i, hi, j, hj, m, hm, (mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          by rw [(hE's hk hEm hrm he hco ht).2, hEt]⟩
      · exact .inr (.inl ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0)]
             exact (hE's hk hEm hrm he hco hsn).1,
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0),
               (hr's hk hEm hrm he hco hsn).2, (hr's hk hEm hrm he hco ht).2]; exact hlt,
          by rw [← consSeq_snocSeq htf hk (zfNat_mem_omega 0),
               (hE's hk hEm hrm he hco hsn).2, (hE's hk hEm hrm he hco ht).2]; exact hEt⟩)
      · exact .inr (.inr ⟨(mem_unionCode hsub).mpr (.inr ⟨k, hk, t, _, hc, rfl⟩),
          fun m hm ↦ by
            rw [← consSeq_snocSeq htf hk hm]
            exact ⟨(hE's hk hEm hrm he hco (hsn m hm).1).1,
              by rw [(hr's hk hEm hrm he hco (hsn m hm).1).2,
                   (hr's hk hEm hrm he hco ht).2]; exact (hsn m hm).2⟩,
          by rw [(hE's hk hEm hrm he hco ht).2, hEt]; exact ZFSet.ext fun _ ↦ by
              simp only [ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ by
                rw [← consSeq_snocSeq htf hk hm, (hE's hk hEm hrm he hco (hsn m hm).1).2]⟩)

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

/-! ### 3. Countable intersection (`interCode`) -/

/-- Countable-intersection code via De Morgan's law. -/
def interCode (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (F : ZFSet.{u}) : ZFSet.{u} :=
  negCode (unionCode n (ZFSet.pairSep (fun k C ↦ C = negCode (apply F k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))))

/-- `interCode V n F ∈ V` when `F ∈ V`. -/
theorem interCode_mem (n : ℕ) {F : ZFSet.{u}} (hF : F ∈ V) : interCode V n F ∈ V :=
  negCode_mem (unionCode_mem n (pairSep_mem (def_eq_negCode_apply hF) omega_mem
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
  have hGm : G ∈ V := pairSep_mem (def_eq_negCode_apply hF) omega_mem (powersetIn_mem hcb)
  have hGf : IsFunction G :=
    ⟨fun _ hz ↦ by obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦ by
      obtain ⟨_, -, _, -, e1, r1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨_, -, _, -, e2, r2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      exact r1.trans r2.symm⟩
  have hGapp {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) : apply G k = negCode (apply F k) :=
    apply_eq_of_mem hGf (ZFSet.mem_pairSep.mpr
      ⟨k, hk, negCode (apply F k), (mem_powersetIn hcb).mpr
        ⟨negCode_mem (apply_mem hF (TransitiveModel.trans omega_mem hk)),
          negCode_sub_codeBase (hsub k hk)⟩, rfl, rfl⟩)
  have hn := hasEval_negCode hU (hasEval_unionCode hU hGm
    (fun k hk ↦ by rw [hGapp hk]; exact negCode_sub_codeBase (hsub k hk))
    (fun k hk ↦ by rw [hGapp hk]; exact hasEval_negCode hU (hev k hk)))
  have heq : U \ ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ U \ A k) U =
      ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k) U := ZFSet.ext fun _ ↦ by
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

/-! ### 4. Binary operations and constants -/

/-- Binary union code `C₁ ∪ C₂` (model-independent). -/
def pairUnionCode (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair ∅ (zfNat 1))
    (ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n), z = ZFSet.pair (consSeq k s) lbl ∧
        ((k = zfNat 0 ∧ ZFSet.pair s lbl ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s lbl ∈ C₂)))
      (codeBase (zfNat n)))

/-- `pairUnionCode n C₁ C₂ ⊆ codeBase (zfNat n)`. -/
theorem pairUnionCode_sub_codeBase (n : ℕ) (C₁ C₂ : ZFSet.{u}) :
    pairUnionCode n C₁ C₂ ⊆ codeBase (zfNat n) := fun _ hz ↦
  (ZFSet.mem_insert_iff.mp hz).elim
    (fun h ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩)
    (fun h ↦ ZFSet.sep_subset h)

/-- `pairUnionCode n C₁ C₂ ∈ V` when `C₁, C₂ ∈ V`. -/
theorem pairUnionCode_mem (n : ℕ) {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V) :
    pairUnionCode n C₁ C₂ ∈ V := by
  have hT := TransitiveModel.trans (M := V)
  have hN := TransitiveModel.nonempty (M := V)
  have hFS := finSeqs_mem_of_mem (M := V) omega_mem
  have hCL := codeLabel_mem (V := V) (hT omega_mem (zfNat_mem_omega n))
  have h0m : zfNat.{u} 0 ∈ V := empty_mem V
  have hbr : DefinablePred V fun ρ ↦
      ∃ s' ∈ V, s' = consSeq (ρ 2) (ρ 1) ∧ ρ 3 = ZFSet.pair s' (ρ 0) ∧
        ((ρ 2 = zfNat 0 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ C₁) ∨
          (ρ 2 ≠ zfNat 0 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ C₂)) :=
    (DefinablePred.ex
      ((def_consSeq.reindex fun | 0 => 0 | 1 => 3 | _ => 2).and
        ((Delta0Pred.isPair hT hN 0 1 4).toDefinable.and
          (((Delta0Pred.eq_const h0m 3).and
              (Delta0Pred.pair_mem_const hT hN hC₁ 2 1)).toDefinable.or
            ((Delta0Pred.eq_const h0m 3).not.and
              (Delta0Pred.pair_mem_const hT hN hC₂ 2 1)).toDefinable)))).of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ]
  have hd : Definable1 V fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
      ∃ lbl ∈ codeLabel (zfNat n), z = ZFSet.pair (consSeq k s) lbl ∧
        ((k = zfNat 0 ∧ ZFSet.pair s lbl ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s lbl ∈ C₂)) :=
    (DefinablePred.bex_const hT omega_mem (DefinablePred.bex_const hT hFS
      (DefinablePred.bex_const hT hCL hbr))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, e, hp, hb⟩ ↦ ⟨e ▸ hp, hb⟩,
         fun ⟨hp, hb⟩ ↦ ⟨consSeq k s, consSeq_mem (hT omega_mem hk) (hT hFS hs), rfl, hp, hb⟩⟩
  exact insert_mem (pair_mem h0m (hT omega_mem (zfNat_mem_omega 1)))
    (sep_mem_of_definable hd (codeBase_mem (hT omega_mem (zfNat_mem_omega n))))

open Classical in
/-- `pairUnionCode` evaluates to `A₁ ∪ A₂`. -/
theorem hasEval_pairUnionCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    HasEval V U (zfNat n) (pairUnionCode n C₁ C₂) (A₁ ∪ A₂) := by
  have hcb := codeBase_mem (V := V) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm : F ∈ V := pairSep_mem
    (((uniform_toDefinablePred (by uform_auto : TreePoset.Uniform.{u} fun _ _ ρ ↦
        (ρ 0 = zfNat 0 ∧ ρ 1 = ρ 2) ∨ (ρ 0 ≠ zfNat 0 ∧ ρ 1 = ρ 3)) V).reindex
      fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0).spec hC₂ |>.spec hC₁ |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ]) omega_mem (powersetIn_mem hcb)
  have hFf : IsFunction F :=
    ⟨fun _ hz ↦ by obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
     fun _ _ _ h1 h2 ↦ by
      obtain ⟨_, -, _, -, e1, r1⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨_, -, _, -, e2, r2⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      rcases r1 with ⟨rfl, rfl⟩ | ⟨h1n, rfl⟩ <;> rcases r2 with ⟨h2e, rfl⟩ | ⟨h2n, rfl⟩
      · rfl
      · exact (h2n rfl).elim
      · exact (h1n h2e).elim
      · rfl⟩
  have hFapp {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
      apply F k = if k = zfNat 0 then C₁ else C₂ := by
    by_cases h0 : k = zfNat 0
    · rw [ite_eq_left h0]; exact apply_eq_of_mem hFf (ZFSet.mem_pairSep.mpr
        ⟨k, hk, C₁, (mem_powersetIn hcb).mpr ⟨hC₁, he₁.1⟩, rfl, .inl ⟨h0, rfl⟩⟩)
    · rw [ite_eq_right h0]; exact apply_eq_of_mem hFf (ZFSet.mem_pairSep.mpr
        ⟨k, hk, C₂, (mem_powersetIn hcb).mpr ⟨hC₂, he₂.1⟩, rfl, .inr ⟨h0, rfl⟩⟩)
  have heq_code : pairUnionCode n C₁ C₂ = unionCode n F := ZFSet.ext fun _ ↦ by
    rw [pairUnionCode, unionCode, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff]
    refine or_congr_right ?_; simp only [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ by rw [hFapp hk]; by_cases h0 : k = zfNat 0 <;> simp [h0]
  rw [heq_code]
  have hu := hasEval_unionCode hU hFm
    (fun k hk ↦ by rw [hFapp hk]; split_ifs; exacts [he₁.1, he₂.1])
    (A := fun k ↦ if k = zfNat 0 then A₁ else A₂)
    (fun k hk ↦ by rw [hFapp hk]; split_ifs; exacts [he₁, he₂])
  have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ if k = zfNat 0 then A₁ else A₂) U =
      A₁ ∪ A₂ := ZFSet.ext fun _ ↦ by
    simp only [ZFSet.mem_sep, ZFSet.mem_union]
    exact ⟨fun ⟨_, k, _, ht⟩ ↦ by
        by_cases h0 : k = zfNat 0
        · rw [ite_eq_left h0] at ht; exact .inl ht
        · rw [ite_eq_right h0] at ht; exact .inr ht,
      fun h ↦ h.elim
        (fun h1 ↦ ⟨he₁.subset_ambient h1, zfNat 0, zfNat_mem_omega 0,
          by rw [ite_eq_left rfl]; exact h1⟩)
        (fun h2 ↦ ⟨he₂.subset_ambient h2, zfNat 1, zfNat_mem_omega 1,
          by rw [ite_eq_right (zfNat_ne_of_ne (by decide : 1 ≠ 0))]; exact h2⟩)⟩
  rwa [heq] at hu

/-- `evalCodeOn` on `pairUnionCode`. -/
theorem evalCodeOn_pairUnionCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    evalCodeOn U (zfNat n) (pairUnionCode n C₁ C₂) =
      evalCodeOn U (zfNat n) C₁ ∪ evalCodeOn U (zfNat n) C₂ := by
  rw [evalCodeOn_of_hasEval (hasEval_pairUnionCode hU hC₁ hC₂ he₁ he₂),
    evalCodeOn_of_hasEval he₁, evalCodeOn_of_hasEval he₂]

/-- Binary intersection code `C₁ ∩ C₂` via De Morgan's law. -/
def pairInterCode (n : ℕ) (C₁ C₂ : ZFSet.{u}) : ZFSet.{u} :=
  negCode (pairUnionCode n (negCode C₁) (negCode C₂))

/-- `pairInterCode n C₁ C₂ ⊆ codeBase (zfNat n)`. -/
theorem pairInterCode_sub_codeBase (n : ℕ) (C₁ C₂ : ZFSet.{u}) :
    pairInterCode n C₁ C₂ ⊆ codeBase (zfNat n) :=
  negCode_sub_codeBase (pairUnionCode_sub_codeBase n _ _)

/-- `pairInterCode n C₁ C₂ ∈ V` when `C₁, C₂ ∈ V`. -/
theorem pairInterCode_mem (n : ℕ) {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V) :
    pairInterCode n C₁ C₂ ∈ V :=
  negCode_mem (pairUnionCode_mem n (negCode_mem hC₁) (negCode_mem hC₂))

/-- `pairInterCode` evaluates to `A₁ ∩ A₂`. -/
theorem hasEval_pairInterCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    HasEval V U (zfNat n) (pairInterCode n C₁ C₂) (A₁ ∩ A₂) := by
  have hn := hasEval_negCode hU (hasEval_pairUnionCode hU (negCode_mem hC₁) (negCode_mem hC₂)
    (hasEval_negCode hU he₁) (hasEval_negCode hU he₂))
  have heq : U \ ((U \ A₁) ∪ (U \ A₂)) = A₁ ∩ A₂ := ZFSet.ext fun _ ↦ by
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_inter]
    exact ⟨fun ⟨ht, hno⟩ ↦ ⟨by by_contra h; exact hno (.inl ⟨ht, h⟩),
        by by_contra h; exact hno (.inr ⟨ht, h⟩)⟩,
      fun ⟨h1, h2⟩ ↦ ⟨he₁.subset_ambient h1, fun h ↦ h.elim (fun h' ↦ h'.2 h1) (fun h' ↦ h'.2 h2)⟩⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `pairInterCode`. -/
theorem evalCodeOn_pairInterCode {U C₁ C₂ A₁ A₂ : ZFSet.{u}} {n : ℕ} (hU : U ∈ V)
    (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V)
    (he₁ : HasEval V U (zfNat n) C₁ A₁) (he₂ : HasEval V U (zfNat n) C₂ A₂) :
    evalCodeOn U (zfNat n) (pairInterCode n C₁ C₂) =
      evalCodeOn U (zfNat n) C₁ ∩ evalCodeOn U (zfNat n) C₂ := by
  rw [evalCodeOn_of_hasEval (hasEval_pairInterCode hU hC₁ hC₂ he₁ he₂),
    evalCodeOn_of_hasEval he₁, evalCodeOn_of_hasEval he₂]

/-- Deterministic code for `∅ ⊆ U` (valid for `0 < n`). -/
def emptyCode (n : ℕ) : ZFSet.{u} :=
  pairInterCode n (cylCode 0 0 0) (cylCode 0 0 1)

/-- Deterministic code for the full ambient space `U` (valid for `0 < n`). -/
def topCode (n : ℕ) : ZFSet.{u} :=
  negCode (emptyCode n)

/-- `emptyCode n ∈ V`. -/
theorem emptyCode_mem (n : ℕ) : emptyCode.{u} n ∈ V :=
  pairInterCode_mem n (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)

/-- `emptyCode n ⊆ codeBase (zfNat n)`. -/
theorem emptyCode_sub_codeBase (n : ℕ) : emptyCode.{u} n ⊆ codeBase (zfNat n) :=
  pairInterCode_sub_codeBase n _ _

/-- `topCode n ∈ V`. -/
theorem topCode_mem (n : ℕ) : topCode.{u} n ∈ V :=
  negCode_mem (emptyCode_mem n)

/-- `topCode n ⊆ codeBase (zfNat n)`. -/
theorem topCode_sub_codeBase (n : ℕ) : topCode.{u} n ⊆ codeBase (zfNat n) :=
  negCode_sub_codeBase (emptyCode_sub_codeBase n)

/-- `emptyCode n` evaluates to `∅` on any `U ∈ V` when `0 < n`. -/
theorem hasEval_emptyCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    HasEval V U (zfNat n) (emptyCode n) ∅ := by
  have h := hasEval_pairInterCode hU (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)
    (hasEval_cylCode hU hn 0 0) (hasEval_cylCode hU hn 0 1)
  have heq : cylSetOn U (zfNat 0) (zfNat 0) (zfNat 0) ∩
      cylSetOn U (zfNat 0) (zfNat 0) (zfNat 1) = ∅ := ZFSet.ext fun _ ↦ by
    simp only [cylSetOn, ZFSet.mem_inter, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false]
    rintro ⟨⟨_, h0⟩, ⟨_, h1⟩⟩
    exact (by decide : (0 : ℕ) ≠ 1) (zfNat_injective (h0.symm.trans h1))
  rwa [heq] at h

/-- `topCode n` evaluates to `U` on any `U ∈ V` when `0 < n`. -/
theorem hasEval_topCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    HasEval V U (zfNat n) (topCode n) U := by
  have h := hasEval_negCode hU (hasEval_emptyCode hU hn)
  have heq : U \ ∅ = U := ZFSet.ext fun _ ↦ by simp
  rwa [heq] at h

/-- `evalCodeOn` on `emptyCode n` equals `∅` for `0 < n`. -/
theorem evalCodeOn_emptyCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    evalCodeOn U (zfNat n) (emptyCode n) = ∅ :=
  evalCodeOn_of_hasEval (hasEval_emptyCode hU hn)

/-- `evalCodeOn` on `topCode n` equals `U` for `0 < n`. -/
theorem evalCodeOn_topCode {U : ZFSet.{u}} {n : ℕ} (hU : U ∈ V) (hn : 0 < n) :
    evalCodeOn U (zfNat n) (topCode n) = U :=
  evalCodeOn_of_hasEval (hasEval_topCode hU hn)

end TopologyByExample.Forcing.Boolean.Reading
