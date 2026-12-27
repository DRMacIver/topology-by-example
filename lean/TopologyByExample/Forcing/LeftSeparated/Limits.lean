/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# Limit ordinals below `ω₂`

The limit ordinals below `ω₂` form an unbounded set of size `ℵ₂` in the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Limit ordinals in `ω₂^M` -/

/-- The set of limit ordinals below `ω₂^M`. Every successor ordinal `zfSucc α` lies outside
`limitOrdsOmega2 M`, while `limitOrdsOmega2 M` is unbounded in `ω₂^M` (hence has size `ℵ₂^M`). -/
def limitOrdsOmega2 (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep IsLimitOrd (aleph2In M)

lemma mem_limitOrdsOmega2 {α : ZFSet.{u}} :
    α ∈ limitOrdsOmega2 M ↔ α ∈ aleph2In M ∧ IsLimitOrd α :=
  ZFSet.mem_sep

lemma limitOrdsOmega2_mem : limitOrdsOmega2 M ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable1 M IsLimitOrd :=
    ((Delta0Pred.isOrdinal hT hNe 0).and
      ((Delta0Pred.bex hT 0 (Delta0Pred.eq hNe 0 0)).and
        (Delta0Pred.ball hT 0 (Delta0Pred.bex hT 1
          ((Delta0Pred.ball hT 0 ((Delta0Pred.eq hNe 0 2).or (Delta0Pred.mem hNe 0 2))).and
            ((Delta0Pred.mem hNe 1 0).and
              (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)))))))).toDefinable.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, IsLimitOrd]
      refine and_congr_right fun hOrd => and_congr ?_ ?_
      · constructor
        · rintro ⟨x, hx, _⟩ h0; exact ZFSet.notMem_empty x (h0 ▸ hx)
        · intro hne
          by_contra hAll; push Not at hAll
          exact hne (ZFSet.ext fun x => ⟨fun hx => (hAll x hx).elim,
            fun hx => (ZFSet.notMem_empty x hx).elim⟩)
      · refine forall_congr' fun β => imp_congr_right fun hβ => ?_
        constructor
        · rintro ⟨s, hs, hSub, hβs, hTrans⟩
          have hsEq : s = zfSucc β := by
            ext z; rw [mem_zfSucc]
            exact ⟨fun hz => hSub z hz, fun hz =>
              hz.elim (fun h => h ▸ hβs) (hTrans z)⟩
          exact hsEq ▸ hs
        · intro hs
          refine ⟨zfSucc β, hs, fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self β,
            fun z hz => mem_zfSucc.mpr (Or.inr hz)⟩
  exact TransitiveModel.sep_mem_of_definable hD aleph2In_mem

lemma zfSucc_notMem_limitOrdsOmega2 (α : ZFSet.{u}) :
    zfSucc α ∉ limitOrdsOmega2 M := fun h =>
  ZFSet.mem_irrefl (zfSucc α) ((mem_limitOrdsOmega2.mp h).2.2.2 α (mem_zfSucc_self α))

/-- Every `β ∈ ω₂^M` is strictly below some limit ordinal `λ ∈ limitOrdsOmega2 M`. -/
lemma exists_limitOrd_above {β : ZFSet.{u}} (hβ : β ∈ aleph2In M) :
    ∃ lam ∈ limitOrdsOmega2 M, β ∈ lam := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hβM : β ∈ M := hT h2M hβ
  have hSucc2 : ∀ x ∈ aleph2In M, zfSucc x ∈ aleph2In M := fun x hx =>
    zfSucc_mem_of_isCard h2M (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2) hx
  -- Build `f : ω → ω₂^M` by `f(0) = zfSucc β`, `f(n+1) = zfSucc (f n)`.
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n r y =>
    (n = ∅ ∧ y = zfSucc β) ∨
    (∃ k ∈ n, n = zfSucc k ∧ ∃ x ∈ aleph2In M, ZFSet.pair k x ∈ r ∧ y = zfSucc x)
  have hStepDef : Definable3 M Step := by
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have hSβM : zfSucc β ∈ M := TransitiveModel.insert_mem hβM hβM
    have hIsSucc : Delta0Pred M (fun ρ => ρ 0 = zfSucc (ρ 1)) :=
      ((Delta0Pred.ball hT 0 ((Delta0Pred.eq hNe 0 2).or (Delta0Pred.mem hNe 0 2))).and
        ((Delta0Pred.mem hNe 1 0).and
          (Delta0Pred.ball hT 1 (Delta0Pred.mem hNe 0 1)))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
          exact ⟨fun hz => h1 z hz, fun hz => hz.elim (fun h => h ▸ h2) (h3 z)⟩
        · intro h; rw [h]
          exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self _, fun z hz =>
            mem_zfSucc.mpr (Or.inr hz)⟩
    have hC1 : Delta0Pred M (fun ρ => ρ 0 = ∅ ∧ ρ 2 = zfSucc β) :=
      (((Delta0Pred.eq hNe 1 0).spec h0M).and
        (((Delta0Pred.eq hNe 3 0).spec hSβM))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hC2 : Delta0Pred M (fun ρ =>
        ∃ k ∈ ρ 0, ρ 0 = zfSucc k ∧ ∃ x ∈ aleph2In M, ZFSet.pair k x ∈ ρ 1 ∧ ρ 2 = zfSucc x) :=
      (Delta0Pred.bex hT 0
        ((hIsSucc.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
          (Delta0Pred.bex_const hT h2M
            ((Delta0Pred.pair_mem hT hNe 1 0 3).and
              (hIsSucc.reindex (fun | 0 => 4 | 1 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (hC1.or hC2).toDefinable
  have hStepEx : ∀ n ∈ ZFSet.omega, ∀ r ∈ M, ZFSet.IsFunc n (aleph2In M) r →
      (∀ k ∈ n, Step k (restrict r k) (apply r k)) → ∃ y ∈ aleph2In M, Step n r y := by
    intro n hnW r _ hrFunc _
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    cases m with
    | zero => exact ⟨zfSucc β, hSucc2 β hβ, Or.inl ⟨rfl, rfl⟩⟩
    | succ k =>
      have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := mem_zfSucc_self _
      have hx2 : apply r (zfNat k) ∈ aleph2In M := apply_mem_codomain hrFunc hkMem
      exact ⟨zfSucc (apply r (zfNat k)), hSucc2 _ hx2, Or.inr ⟨zfNat k, hkMem, rfl,
        apply r (zfNat k), hx2,
        pair_apply_mem (isFunction_of_isFunc hrFunc) (dom_eq_of_isFunc hrFunc ▸ hkMem), rfl⟩⟩
  obtain ⟨f, hfFuns, hfStep⟩ :=
    exists_ord_seq_of_step hW isOrdinal_omega h2M (hSucc2 β hβ) hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW h2M).mp hfFuns
  have hf0 : apply f ∅ = zfSucc β := by
    rcases hfStep ∅ ZFSet.omega_zero with ⟨_, h⟩ | ⟨k, hk, _⟩
    · exact h
    · exact (ZFSet.notMem_empty k hk).elim
  have hfSucc : ∀ k ∈ ZFSet.omega, apply f (zfSucc k) = zfSucc (apply f k) := by
    intro k hk
    rcases hfStep (zfSucc k) (zfSucc_mem_omega hk) with ⟨h0, _⟩ | ⟨k', hk', hEq, x, _, hkx, hy⟩
    · exact (ZFSet.notMem_empty k (h0 ▸ mem_zfSucc_self k)).elim
    · have hkEq : k' = k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
          (zfSucc_mem_omega hk) hk')) (isOrdinal_omega.mem hk) with hlt | rfl | hgt
        · exfalso
          have h1 : k ∈ zfSucc k' := hEq ▸ mem_zfSucc_self k
          rcases mem_zfSucc.mp h1 with heq | h2
          · exact ZFSet.mem_irrefl k (heq ▸ hlt)
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ hlt h2)
        · rfl
        · exfalso
          have h1 : k' ∈ zfSucc k := hk'
          rcases mem_zfSucc.mp h1 with heq | h2
          · exact ZFSet.mem_irrefl k (heq ▸ hgt)
          · exact ZFSet.mem_irrefl k ((isOrdinal_omega.mem hk).isTransitive _ h2 hgt)
      subst hkEq
      have hxEq : x = apply f k' :=
        (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hkx).1).symm
      rw [hy, hxEq]
  let lam := ZFSet.sUnion (ran f)
  have hRanSub : ran f ⊆ aleph2In M := fun y hy =>
    let ⟨_, hxy⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfFunc.1 hxy)).2
  have hRanInj1 : HasInjectionIn M (ran f) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hfM) hW aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) hW
        ⟨f, hfM, ⟨fun z hz => by
          obtain ⟨k, hk, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hz⟩⟩, hfFunc.2⟩,
         fun y hy => let ⟨k, hky⟩ := mem_ran.mp hy
           ⟨k, (ZFSet.pair_mem_prod.mp (hfFunc.1 hky)).1, hky⟩⟩)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hLamOrd : ZFSet.IsOrdinal lam := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun x hx y hy => ?_, fun x hx => ?_⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact ZFSet.mem_sUnion.mpr ⟨a, ha,
        (isOrdinal_aleph2In.mem (hRanSub ha)).isTransitive _ hxa hy⟩
    · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem (hRanSub ha)).mem hxa
  have hLam2 : lam ∈ aleph2In M := by
    obtain ⟨δ, hδ2, hδB⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hfM) hRanSub hRanInj1
    have hSub : lam ⊆ δ := fun x hx => by
      obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
      exact (isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδB ha) hxa
    rcases ZFSet.IsOrdinal.mem_trichotomous hLamOrd
      (isOrdinal_aleph2In.mem hδ2) with hlt | rfl | hgt
    · exact isOrdinal_aleph2In.isTransitive _ hδ2 hlt
    · exact hδ2
    · exact (ZFSet.mem_irrefl _ (hSub hgt)).elim
  have hβLam : β ∈ lam := ZFSet.mem_sUnion.mpr ⟨apply f ∅,
    mem_ran.mpr ⟨∅, pair_apply_mem (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc ▸ ZFSet.omega_zero)⟩, hf0 ▸ mem_zfSucc_self β⟩
  refine ⟨lam, mem_limitOrdsOmega2.mpr ⟨hLam2, hLamOrd, fun h0 => ZFSet.notMem_empty β (h0 ▸ hβLam),
    fun γ hγ => ?_⟩, hβLam⟩
  obtain ⟨a, haRan, hγa⟩ := ZFSet.mem_sUnion.mp hγ
  obtain ⟨k, hka⟩ := mem_ran.mp haRan
  have hkW : k ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfFunc.1 hka)).1
  have haEq : a = apply f k := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hka).symm
  have hSkIn : apply f (zfSucc k) ∈ ran f :=
    mem_ran.mpr ⟨zfSucc k, pair_apply_mem (isFunction_of_isFunc hfFunc)
      (dom_eq_of_isFunc hfFunc ▸ zfSucc_mem_omega hkW)⟩
  refine ZFSet.mem_sUnion.mpr ⟨apply f (zfSucc k), hSkIn, ?_⟩
  rw [hfSucc k hkW, ← haEq]
  have haOrd : ZFSet.IsOrdinal a := isOrdinal_aleph2In.mem (hRanSub haRan)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (haOrd.mem hγa)) haOrd with
    hlt | heq | hgt
  · exact mem_zfSucc.mpr (Or.inr hlt)
  · exact heq ▸ mem_zfSucc_self a
  · exfalso
    rcases mem_zfSucc.mp hgt with heq' | hlt'
    · exact ZFSet.mem_irrefl γ (heq' ▸ hγa)
    · exact ZFSet.mem_irrefl γ ((haOrd.mem hγa).isTransitive _ hlt' hγa)

/-- `limitOrdsOmega2 M` has cardinality `ℵ₂^M`. -/
lemma hasInjectionIn_aleph2_limitOrdsOmega2 :
    HasInjectionIn M (aleph2In M) (limitOrdsOmega2 M) := by
  have hNotInj1 : ¬ HasInjectionIn M (limitOrdsOmega2 M) (aleph1In M) := by
    intro hInj
    obtain ⟨δ, hδ2, hδB⟩ :=
      exists_bound_of_hasInjectionIn_aleph1_aleph2 limitOrdsOmega2_mem ZFSet.sep_subset hInj
    obtain ⟨lam, hlamE, hδlam⟩ := exists_limitOrd_above hδ2
    exact ZFSet.mem_irrefl δ ((isOrdinal_aleph2In.mem hδ2).isTransitive _ (hδB hlamE) hδlam)
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn limitOrdsOmega2_mem aleph1In_mem hNotInj1

end

end TopologyByExample.Forcing
