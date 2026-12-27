/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.Iterand.Names
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Nice names for sets of finite sequences

`laverNiceB M P le` is the set of nice `P`-names for subsets of the tree of finite sequences of
natural numbers: for every sequence `s` the conditions which are paired with the check name of `s`
form an antichain. The set is in the model and is definable from the poset. The canonical names are
members of every countable elementary submodel of a structure `H(θ)`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The nice names for sets of finite sequences of natural numbers. -/
def laverNiceB (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) : ZFSet.{u} :=
  Iterand.niceN M (Iterand.checkN (finSeqs ZFSet.omega)) P le

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P le τ : ZFSet.{u}}

/-- The set of nice names belongs to the model. -/
theorem laverNiceB_mem (hP : P ∈ M) (hl : le ∈ M) : laverNiceB M P le ∈ M :=
  Iterand.niceN_mem (Iterand.checkN_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)) hP hl

/-- The members of the set of nice names. -/
theorem mem_laverNiceB (hP : P ∈ M) :
    τ ∈ laverNiceB M P le ↔
      τ ∈ M ∧ τ ⊆ ZFSet.prod (Iterand.checkN (finSeqs ZFSet.omega)) P ∧
      ∀ c ∈ Iterand.checkN (finSeqs ZFSet.omega.{u}), ∀ p₁ ∈ P, ∀ p₂ ∈ P,
        ZFSet.pair c p₁ ∈ τ → ZFSet.pair c p₂ ∈ τ → p₁ ≠ p₂ →
          ¬ ∃ r ∈ P, ZFSet.pair r p₁ ∈ le ∧ ZFSet.pair r p₂ ∈ le := by
  rw [laverNiceB, Iterand.niceN, ZFSet.mem_sep, Iterand.mem_powN hP
    (Iterand.checkN_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)), and_assoc]

variable (M) in
/-- The set of nice names is definable from the poset. -/
theorem definable_laverNiceB : DefinablePred M (fun ρ ↦ ρ 2 = laverNiceB M (ρ 0) (ρ 1)) :=
  Iterand.definable_niceN (Iterand.checkN_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem))

/-- Nice names are names. -/
theorem isName_of_mem_laverNiceB (P : ForcingPoset M) (ho : P.one = ∅)
    (hτ : τ ∈ laverNiceB M P.P P.le) : IsName P.P τ :=
  Iterand.isName_niceN (Iterand.checkN_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)) P.P_mem
    (fun _ ↦ Iterand.isName_checkN (ho ▸ P.one_mem_P)) hτ

end

/-- A countable elementary submodel of `H(θ)`, where `ω ∈ θ`, contains the check name of the tree of
finite sequences and the check name of every finite sequence. -/
theorem elemSubmodel_check_finSeqs {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ)) (hNNe : ∃ x, x ∈ N) :
    check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u}) ∈ N ∧
    ∀ s ∈ finSeqs ZFSet.omega.{u}, check (∅ : ZFSet.{u}) s ∈ N := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 hNNe
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := hEl.2.2.1 h0N
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl.2.2 hNNe
  -- `finSeqs ω ∈ H(θ)^M` and `finSeqs ω ∈ N`.
  have hFSH : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M θ := by
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hFS (fun s hs => ?_)
      ⟨ZFSet.omega.{u}, hWθ, isCountableIn_finSeqs_omega⟩
    have hsM := hTrans hFS hs
    have hsSub : s ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun z hz => by
      obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn ha, hb⟩
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hsM (fun z hz => ?_)
      ⟨ZFSet.omega.{u}, hWθ, hasInjectionIn_trans hsM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_of_subset hsM hsSub) hasInjectionIn_omega_prod_omega⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsSub hz)
    exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hWH ha) (hHTrans _ hWH hb)
  have hFSN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hIsFnRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=t, 1=ω`
        ∃ n ∈ ρ 1, (∀ pr ∈ ρ 0, ∃ a ∈ n, ∃ b ∈ ρ 1, pr = ZFSet.pair a b) ∧
          (∀ a ∈ n, ∃ b ∈ ρ 1, ZFSet.pair a b ∈ ρ 0 ∧
            ∀ b' ∈ ρ 1, ZFSet.pair a b' ∈ ρ 0 → b' = b)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4
          (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball 0 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))))
    obtain ⟨φFS, hφFS⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
      (hIsFnRaw.toPureFormula.reindex (fun | 0 => 0 | _ => 2)))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φFS) (ρ := fun _ => ZFSet.omega.{u})
      (fun _ => hWN) hFSH fun F hFH => ?_
    rw [hφFS { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by cases i <;> [exact hFH; exact hWH]]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hIffT : ∀ t, (∃ n ∈ ZFSet.omega.{u},
        (∀ pr ∈ t, ∃ a ∈ n, ∃ b ∈ ZFSet.omega.{u}, pr = ZFSet.pair a b) ∧
        (∀ a ∈ n, ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ t ∧
          ∀ b' ∈ ZFSet.omega.{u}, ZFSet.pair a b' ∈ t → b' = b)) ↔ t ∈ finSeqs ZFSet.omega.{u} :=
      fun t => by
        rw [mem_finSeqs]; refine exists_congr fun n => and_congr_right fun _ => ?_
        constructor
        · rintro ⟨h1, h2⟩
          refine ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := h1 pr hpr
              hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun a ha => ?_⟩
          obtain ⟨b, _, hab, huniq⟩ := h2 a ha
          exact ⟨b, hab, fun b' hb' =>
            let ⟨_, _, _, hb'W, hEq⟩ := h1 _ hb'
            huniq b' ((ZFSet.pair_inj.mp hEq).2 ▸ hb'W) hb'⟩
        · rintro ⟨h1, h2⟩
          refine ⟨fun pr hpr => ZFSet.mem_prod.mp (h1 hpr), fun a ha => ?_⟩
          obtain ⟨b, hab, huniq⟩ := h2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' => huniq b' hb'⟩
    constructor
    · intro hAll; ext t; constructor
      · intro htF; exact (hIffT t).mp ((hAll t (hHTrans _ hFH htF)).mp htF)
      · intro htFS; exact (hAll t (hHTrans _ hFSH htFS)).mpr ((hIffT t).mpr htFS)
    · rintro rfl t _; exact (hIffT t).symm
  -- `x ∈ N → check ∅ x ∈ N` (via `pureFormula_isCheck`).
  have hCkOf : ∀ x ∈ N, check (∅ : ZFSet.{u}) x ∈ N := fun x hxN => by
    have hCkH := check_mem_heredCardLtIn hθM hθReg hWθ h0H (hEl.2.2.1 hxN)
    obtain ⟨φCk, hφCk⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φCk)
      (ρ := fun | 0 => ∅ | _ => x) (fun i => by cases i <;> [exact h0N; exact hxN]) hCkH
      fun c hcH => ?_
    rw [hφCk { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;> [exact hcH; exact h0H; exact hEl.2.2.1 hxN]]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨f, _, hfA, hxd, hxc⟩ => (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd),
      fun hEq => hEq ▸ exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H (hEl.2.2.1 hxN)⟩
  -- Every `s ∈ finSeqs ω` belongs to `N` since `finSeqs ω ∈ N` is countable.
  have hSubN : finSeqs ZFSet.omega.{u} ⊆ N := by
    have h1M : aleph1In M ∈ M := aleph1In_mem
    have hInj := isCountableIn_finSeqs_omega (M := M)
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
      mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨e, heM, heFunc, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hFS hW h0FS hInj
    have heH : e ∈ heredCardLtIn M θ := by
      refine mem_heredCardLtIn_of_subset hθM hθReg hWθ heM (fun z hz => ?_)
        ⟨ZFSet.omega.{u}, hWθ, hasInjectionIn_trans heM (TransitiveModel.prod_mem hW hFS) hW
          (hasInjectionIn_of_subset heM heFunc.1)
          (hasInjectionIn_trans (TransitiveModel.prod_mem hW hFS)
            (TransitiveModel.prod_mem hW hW) hW
            (hasInjectionIn_prod_map hW hFS hW hW (hasInjectionIn_refl hW) hInj)
            hasInjectionIn_omega_prod_omega)⟩
      obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
      exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hWH hn) (hHTrans _ hFSH hs)
    have hSurjRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=e, 1=ω, 2=FS`
        (∀ pr ∈ ρ 0, ∃ n ∈ ρ 1, ∃ s ∈ ρ 2, pr = ZFSet.pair n s) ∧
        (∀ n ∈ ρ 1, ∃ s ∈ ρ 2, ZFSet.pair n s ∈ ρ 0 ∧
          ∀ s' ∈ ρ 2, ZFSet.pair n s' ∈ ρ 0 → s' = s) ∧
        ∀ s ∈ ρ 2, ∃ n ∈ ρ 1, ZFSet.pair n s ∈ ρ 0) :=
      (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 2).and
            (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))))).and
          (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2))))
    obtain ⟨φSurj, _, hφSurj⟩ := hSurjRaw
    have hExH : ∃ e' ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } φSurj
          (envCons e' (fun | 0 => ZFSet.omega.{u} | _ => finSeqs ZFSet.omega.{u})) := by
      refine ⟨e, heH, ?_⟩
      rw [hφSurj { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        fun i => by rcases i with _ | _ | _ <;> [exact heH; exact hWH; exact hFSH]]
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun pr hpr => ZFSet.mem_prod.mp (heFunc.1 hpr),
        fun n hn => let ⟨s, hns, hu⟩ := heFunc.2 n hn
          ⟨s, (ZFSet.pair_mem_prod.mp (heFunc.1 hns)).2, hns, fun s' _ hns' => hu s' hns'⟩,
        fun s hs => let ⟨n, hn, hns⟩ := heSurj s hs; ⟨n, hn, hns⟩⟩
    obtain ⟨e', he'N, he'R⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact hWN; exact hFSN]) hExH
    rw [hφSurj { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;> [exact hEl.2.2.1 he'N; exact hWH; exact hFSH]] at he'R
    simp only [envCons_zero, envCons_succ] at he'R
    have he'Fn : IsFunction e' :=
      ⟨fun pr hpr => let ⟨n, _, s, _, hE⟩ := he'R.1 pr hpr; ⟨n, s, hE⟩,
      fun n s₁ s₂ h1 h2 => by
        obtain ⟨n', hn', s', hs', hE1⟩ := he'R.1 _ h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, s'', hs'', hE2⟩ := he'R.1 _ h2; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE2
        obtain ⟨_, _, _, hu⟩ := he'R.2.1 n hn'
        exact (hu s₁ hs' h1).trans (hu s₂ hs'' h2).symm⟩
    have hNatN : ∀ n : ℕ, zfNat.{u} n ∈ N := fun n => by
      induction n with
      | zero => exact h0N
      | succ m ih =>
        obtain ⟨φS, _, hφS⟩ := (PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.subset 1 0))
        refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φS) (ρ := fun _ => zfNat.{u} m)
          (fun _ => ih) (hHTrans _ hWH (zfNat_mem_omega (m + 1))) fun u huH => ?_
        rw [hφS { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
          fun i => by cases i <;> [exact huH; exact hEl.2.2.1 ih]]
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
            change z ∈ u ↔ z ∈ insert (zfNat m) (zfNat m)
            rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun h => h.elim (· ▸ h2) (fun hz => h3 hz)⟩,
          fun hEq => hEq ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun _ hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    intro s hs
    obtain ⟨n, hnW, hns⟩ := he'R.2.2 s hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨φApp, _, hφApp⟩ := PureDelta0.pair_mem.{u} 1 0 2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φApp)
      (ρ := fun | 0 => zfNat.{u} m | _ => e')
      (fun i => by cases i <;> [exact hNatN m; exact he'N]) (hHTrans _ hFSH hs) fun v hvH => ?_
    rw [hφApp { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;>
        [exact hvH; exact hEl.2.2.1 (hNatN m); exact hEl.2.2.1 he'N]]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hv => he'Fn.2 _ v s hv hns, fun hEq => hEq ▸ hns⟩
  exact ⟨hCkOf _ hFSN, fun s hs => hCkOf s (hSubN hs)⟩

end TopologyByExample.Forcing
