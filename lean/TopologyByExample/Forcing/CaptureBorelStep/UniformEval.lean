/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete
public import TopologyByExample.Forcing.FormulaMeta.Tactic
public import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Uniform definability of deterministic Borel-code evaluation

We lift `IsCodeEval` and `HasEval` from `Definable` to `TreePoset.Uniform`
using `FormulaMeta` (`uform_auto`), allowing `evalFilterTest` in
`CaptureBorelStep/BuildTable.lean` to use `CaptureIteration.Requirement.Forced`
directly when building `checkPool` names for arbitrary positive Borel guides.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureFormula TreePoset FormulaMeta

private theorem fst_mem_pair_V {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ V) : a ∈ V :=
  TransitiveModel.trans (TransitiveModel.trans hp (by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl)

private theorem snd_mem_pair_V {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (hp : ZFSet.pair a b ∈ V) : b ∈ V :=
  TransitiveModel.trans (TransitiveModel.trans hp (by
    unfold ZFSet.pair
    exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))

/-- Constant `Term` for a natural numeral `zfNat n`. -/
theorem term_zfNat (n : ℕ) : Term.{u} fun _ _ _ ↦ zfNat.{u} n := by
  induction n with
  | zero => exact Term.empty
  | succ n ih => exact Term.insert ih ih

/-- `Term` for `snocSeq s k`. -/
theorem term_snocSeq {s k : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      (ℕ → ZFSet.{u}) → ZFSet.{u}} (hs : Term s) (hk : Term k) :
    Term fun V _ ρ ↦ snocSeq (s V ρ) (k V ρ) := by
  unfold snocSeq
  uform_auto [hs, hk]

/-- `Term` for `tuples V X l`. -/
theorem term_tuples {X l : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      (ℕ → ZFSet.{u}) → ZFSet.{u}} (hX : Term X) (hl : Term l) :
    Term fun V _ ρ ↦ tuples V (X V ρ) (l V ρ) := by
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 = tuples V (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun V _ ↦ tuples V) (fun _ _ ↦ tuples_mem) ?_
    exact (by uform_auto : Uniform.{u} fun _ _ ρ ↦ ZFSet.IsFunc (ρ 2) (ρ 1) (ρ 0)).of_iff
      fun _ _ _ hρ ↦ (and_iff_right (hρ 0)).symm.trans (mem_funsIn (hρ 2) (hρ 1)).symm
  exact ⟨fun V _ ρ h ↦ tuples_mem _ (hX.mem V ρ h) _ (hl.mem V ρ h),
    app₃ (R := fun V _ y x m ↦ y = tuples V x m) h (.var 0) hX.shift hl.shift⟩

/-- `Uniform` predicate for `ZFSet.IsOrdinal`. -/
theorem uniform_isOrdinal : Uniform.{u} fun _ _ ρ ↦ ZFSet.IsOrdinal (ρ 0) := by
  uform_auto

/-- `Uniform` predicate for `IsFunction`. -/
theorem uniform_isFunction : Uniform.{u} fun _ _ ρ ↦ IsFunction (ρ 0) := by
  uform_auto

/-- `Uniform` predicate for `IsDetCode`. -/
theorem uniform_isDetCode : Uniform.{u} fun _ _ ρ ↦ IsDetCode (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∀ s ∈ V, ∀ l₁ ∈ V, ∀ l₂ ∈ V,
        ZFSet.pair s l₁ ∈ ρ 0 → ZFSet.pair s l₂ ∈ ρ 0 → l₁ = l₂ := by uform_auto
  refine h.of_iff fun V _ ρ hρ ↦ ⟨fun h s l₁ l₂ h1 h2 ↦
    h s (fst_mem_pair_V (TransitiveModel.trans (hρ 0) h1))
      l₁ (snd_mem_pair_V (TransitiveModel.trans (hρ 0) h1))
      l₂ (snd_mem_pair_V (TransitiveModel.trans (hρ 0) h2)) h1 h2,
    fun h s _ l₁ _ l₂ _ h1 h2 ↦ h s l₁ l₂ h1 h2⟩

/-- `Uniform` predicate for `codeLabel l` membership. -/
theorem uniform_mem_codeLabel : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ codeLabel (ρ 1) := by
  have h : Uniform.{u} fun _ _ ρ ↦
      ρ 0 = zfNat 0 ∨ ρ 0 = zfNat 1 ∨
        ∃ i ∈ ρ 1, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ρ 0 = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    uform_auto [term_zfNat]
  refine h.of_iff fun _ _ ρ _ ↦ ?_
  rw [codeLabel, ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.mem_sep]
  constructor
  · rintro (h0 | h1 | ⟨i, hi, j, hj, k, hk, he⟩)
    · exact .inl (.inl h0)
    · exact .inl (.inr h1)
    · exact .inr ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
        i, hi, j, hj, k, hk, he⟩
  · rintro ((h0 | h1) | ⟨-, hrest⟩)
    · exact .inl h0
    · exact .inr (.inl h1)
    · exact .inr (.inr hrest)

/-- `Uniform` predicate for `s ∈ finSeqs ZFSet.omega`. -/
theorem uniform_mem_finSeqs_omega :
    Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ finSeqs ZFSet.omega.{u} := by
  have h : Uniform.{u} fun _ _ ρ ↦
      ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n ZFSet.omega.{u} (ρ 0) := by uform_auto
  exact h.of_iff fun _ _ _ _ ↦ mem_finSeqs.symm

/-- `Uniform` predicate for `C ⊆ codeBase l`. -/
theorem uniform_sub_codeBase : Uniform.{u} fun _ _ ρ ↦ ρ 0 ⊆ codeBase (ρ 1) := by
  have h : Uniform.{u} fun V _ ρ ↦
      ∀ z ∈ ρ 0, ∃ s ∈ V, ∃ y ∈ V, z = ZFSet.pair s y ∧
        (∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n ZFSet.omega.{u} s) ∧
        (y = zfNat 0 ∨ y = zfNat 1 ∨
          ∃ i ∈ ρ 1, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) := by
    uform_auto [term_zfNat]
  have hmem_lbl {l y : ZFSet.{u}} : y ∈ codeLabel l ↔
      y = zfNat 0 ∨ y = zfNat 1 ∨
        ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    rw [codeLabel, ZFSet.mem_union, ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.mem_sep]
    constructor
    · rintro ((h0 | h1) | ⟨-, hr⟩)
      · exact .inl h0
      · exact .inr (.inl h1)
      · exact .inr (.inr hr)
    · rintro (h0 | h1 | ⟨i, hi, j, hj, k, hk, he⟩)
      · exact .inl (.inl h0)
      · exact .inl (.inr h1)
      · exact .inr ⟨he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
          i, hi, j, hj, k, hk, he⟩
  refine h.of_iff fun V _ ρ hρ ↦ ⟨fun h z hz ↦ ?_, fun h z hz ↦ ?_⟩
  · obtain ⟨s, -, y, -, rfl, hs, hy⟩ := h z hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr hs, hmem_lbl.mpr hy⟩
  · obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h hz)
    have hp : ZFSet.pair s y ∈ V := TransitiveModel.trans (hρ 0) hz
    exact ⟨s, fst_mem_pair_V hp, y, snd_mem_pair_V hp, rfl, mem_finSeqs.mp hs, hmem_lbl.mp hy⟩

/-- `Uniform` predicate for `IsCodeEval V X l C E α r` (indices:
`0=X, 1=l, 2=C, 3=E, 4=α, 5=r`). -/
theorem uniform_isCodeEval : Uniform.{u} fun V _ ρ ↦
    IsCodeEval V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have hhead : Uniform.{u} fun _ _ ρ ↦
      ZFSet.IsOrdinal (ρ 4) ∧ IsFunction (ρ 3) ∧ IsFunction (ρ 5) ∧
      dom (ρ 5) = dom (ρ 3) ∧ ∀ s ∈ dom (ρ 3), apply (ρ 5) s ∈ ρ 4 := by
    uform_auto
  have h0 : Uniform.{u} fun V _ ρ ↦
      ∃ i ∈ ρ 2, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ρ 0) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ ρ 3 ∧
        ∀ t ∈ V, t ∈ apply (ρ 4) (ρ 0) ↔
          t ∈ tuples V (ρ 1) (ρ 2) ∧ apply (apply t i) j = k := by
    uform_auto [term_zfNat, term_tuples]
  have h1 : Uniform.{u} fun V _ ρ ↦
      ZFSet.pair (ρ 0) (zfNat 0) ∈ ρ 3 ∧
      snocSeq (ρ 0) (zfNat 0) ∈ dom (ρ 4) ∧
      apply (ρ 6) (snocSeq (ρ 0) (zfNat 0)) ∈ apply (ρ 6) (ρ 0) ∧
      ∀ t ∈ V, t ∈ apply (ρ 4) (ρ 0) ↔
        t ∈ tuples V (ρ 1) (ρ 2) ∧ t ∉ apply (ρ 4) (snocSeq (ρ 0) (zfNat 0)) := by
    uform_auto [term_zfNat, term_snocSeq, term_tuples]
  have h2 : Uniform.{u} fun V _ ρ ↦
      ZFSet.pair (ρ 0) (zfNat 1) ∈ ρ 3 ∧
      (∀ k ∈ ZFSet.omega.{u},
        snocSeq (ρ 0) k ∈ dom (ρ 4) ∧ apply (ρ 6) (snocSeq (ρ 0) k) ∈ apply (ρ 6) (ρ 0)) ∧
      ∀ t ∈ V, t ∈ apply (ρ 4) (ρ 0) ↔
        t ∈ tuples V (ρ 1) (ρ 2) ∧
          ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 4) (snocSeq (ρ 0) k) := by
    uform_auto [term_zfNat, term_snocSeq, term_tuples]
  have h : Uniform.{u} fun V _ ρ ↦
      (ZFSet.IsOrdinal (ρ 4) ∧ IsFunction (ρ 3) ∧ IsFunction (ρ 5) ∧
        dom (ρ 5) = dom (ρ 3) ∧ ∀ s ∈ dom (ρ 3), apply (ρ 5) s ∈ ρ 4) ∧
      ∀ s ∈ dom (ρ 3),
        (∃ i ∈ ρ 1, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ ρ 2 ∧
          ∀ t ∈ V, t ∈ apply (ρ 3) s ↔
            t ∈ tuples V (ρ 0) (ρ 1) ∧ apply (apply t i) j = k) ∨
        (ZFSet.pair s (zfNat 0) ∈ ρ 2 ∧
          snocSeq s (zfNat 0) ∈ dom (ρ 3) ∧
          apply (ρ 5) (snocSeq s (zfNat 0)) ∈ apply (ρ 5) s ∧
          ∀ t ∈ V, t ∈ apply (ρ 3) s ↔
            t ∈ tuples V (ρ 0) (ρ 1) ∧ t ∉ apply (ρ 3) (snocSeq s (zfNat 0))) ∨
        (ZFSet.pair s (zfNat 1) ∈ ρ 2 ∧
          (∀ k ∈ ZFSet.omega.{u},
            snocSeq s k ∈ dom (ρ 3) ∧ apply (ρ 5) (snocSeq s k) ∈ apply (ρ 5) s) ∧
          ∀ t ∈ V, t ∈ apply (ρ 3) s ↔
            t ∈ tuples V (ρ 0) (ρ 1) ∧
              ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 3) (snocSeq s k)) :=
    hhead.and (ball (Term.domain (.var 3)) ((h0.or (h1.or h2)).of_iff fun _ _ _ _ ↦ Iff.rfl))
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  have hT := tuples_mem _ (hρ 0) _ (hρ 1)
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans (omega_mem (M := V)) (zfNat_mem_omega 0)
  have extV {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
      a = b ↔ ∀ t ∈ V, t ∈ a ↔ t ∈ b :=
    ⟨fun he _ _ ↦ by rw [he], fun he ↦ ZFSet.ext fun t ↦
      ⟨fun ht ↦ (he t (TransitiveModel.trans ha ht)).mp ht,
       fun ht ↦ (he t (TransitiveModel.trans hb ht)).mpr ht⟩⟩
  constructor
  · rintro ⟨⟨hord, heF, hrF, hdom, hrk⟩, hnd⟩
    refine ⟨hord, heF, hrF, hdom, hrk, fun s hs ↦ ?_⟩
    have hsm : s ∈ V := TransitiveModel.trans (dom_mem (hρ 3)) hs
    have hEs : apply (ρ 3) s ∈ V := apply_mem (hρ 3) hsm
    rcases hnd s hs with ⟨i, hi, j, hj, k, hk, hc, hiff⟩ |
      ⟨hc, hch, hr, hiff⟩ | ⟨hc, hch, hiff⟩
    · left
      refine ⟨i, hi, j, hj, k, hk, hc, ?_⟩
      rw [extV hEs (cylSet_mem_V (hρ 0) (hρ 1) (TransitiveModel.trans (hρ 1) hi)
        (TransitiveModel.trans omega_mem hj) (TransitiveModel.trans omega_mem hk))]
      exact fun t ht ↦ (hiff t ht).trans (by rw [cylSet, ZFSet.mem_sep])
    · right; left
      refine ⟨hc, hch, hr, ?_⟩
      rw [extV hEs (neg_mem _ hT _ (apply_mem (hρ 3) (snocSeq_mem hsm h0)))]
      exact fun t ht ↦ (hiff t ht).trans mem_neg.symm
    · right; right
      have hUm : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply (ρ 3) (snocSeq s k))
          (tuples V (ρ 0) (ρ 1)) ∈ V :=
        sep_mem_of_definable (by
          have hwm : ZFSet.omega.{u} ∈ V := omega_mem
          have hρ3 : ρ 3 ∈ V := hρ 3
          have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
          zfdef [def_snocSeq, hsn, def_app, app_mem]) hT
      refine ⟨hc, hch, ?_⟩
      rw [extV hEs hUm]
      exact fun t ht ↦ (hiff t ht).trans (by rw [ZFSet.mem_sep])
  · intro hev
    refine ⟨⟨hev.ord, hev.eFun, hev.rFun, hev.dom_eq, hev.rank_mem⟩, fun s hs ↦ ?_⟩
    rcases hev.node s hs with ⟨i, hi, j, hj, k, hk, hc, heq⟩ |
      ⟨hc, hch, hr, heq⟩ | ⟨hc, hch, heq⟩
    · left; exact ⟨i, hi, j, hj, k, hk, hc, fun t _ ↦ by rw [heq, cylSet, ZFSet.mem_sep]⟩
    · right; left; exact ⟨hc, hch, hr, fun t _ ↦ by rw [heq, mem_neg]⟩
    · right; right; exact ⟨hc, hch, fun t _ ↦ by rw [heq, ZFSet.mem_sep]⟩

/-- `Uniform` predicate for `HasEval V X l C A` (indices: `0=X, 1=l, 2=C, 3=A`). -/
theorem uniform_hasEval : Uniform.{u} fun V _ ρ ↦
    HasEval V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h1 : Uniform.{u} fun V _ ρ ↦ ρ 2 ⊆ codeBase (ρ 1) :=
    (uniform_sub_codeBase.reindex (fun | 0 => 2 | _ => 1)).of_iff fun _ _ _ _ ↦ Iff.rfl
  have h2 : Uniform.{u} fun V _ ρ ↦ IsDetCode (ρ 2) :=
    (uniform_isDetCode.reindex (fun _ ↦ 2)).of_iff fun _ _ _ _ ↦ Iff.rfl
  have h3 : Uniform.{u} fun V _ ρ ↦
      ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        IsCodeEval V (ρ 0) (ρ 1) (ρ 2) E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = ρ 3 :=
    ex (ex (ex (((uniform_isCodeEval.reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 2 | 4 => 1 | _ => 0)).of_iff
      fun _ _ _ _ ↦ Iff.rfl).and (by uform_auto))))
  exact (h1.and (h2.and h3)).of_iff fun _ _ _ _ ↦ Iff.rfl

end TopologyByExample.Forcing.CaptureBorelStep
