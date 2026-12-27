/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Nice names for sets of finite sequences

`laverNiceB M P le` is the set of nice `P`-names for subsets of the tree of finite sequences of
natural numbers: for every sequence `s` the conditions which are paired with the check name of `s`
form an antichain. The set is in the model and is definable from the poset. The check names are
members of every countable elementary submodel of a structure `H(θ)`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Precomputed map `s ↦ check ∅ s` on `finSeqs ω` inside `M`. -/
theorem exists_finSeqsCkMap (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ Φ ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (ran Φ) Φ ∧
      ∀ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s (check (∅ : ZFSet.{u}) s) ∈ Φ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hCk := definable2_check (M := M) h0M
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hCk hFS fun s hs =>
    ⟨check ∅ s, ⟨check_mem h0M (hTrans hFS hs), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let Φ := ZFSet.sep (fun z => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ c ∈ S,
    z = ZFSet.pair s c ∧ c = check (∅ : ZFSet.{u}) s) (ZFSet.prod (finSeqs ZFSet.omega.{u}) S)
  have hΦM : Φ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hFS (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hCk.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hFS hSM)
  refine ⟨Φ, hΦM, ⟨fun z hz => by
      obtain ⟨_, s, hs, _, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hz⟩⟩,
    fun s hs => by
      have hcS : check ∅ s ∈ S := (hSMem _).mpr ⟨check_mem h0M (hTrans hFS hs), s, hs, rfl⟩
      refine ⟨check ∅ s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hcS⟩,
        s, hs, check ∅ s, hcS, rfl, rfl⟩, fun c' hc' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hc'Eq⟩ := ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hc'Eq⟩,
    fun s hs => by
      have hcS : check ∅ s ∈ S := (hSMem _).mpr ⟨check_mem h0M (hTrans hFS hs), s, hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hcS⟩, s, hs, check ∅ s, hcS, rfl, rfl⟩⟩

/-- Lookup map `s ↦ check ∅ s` on `finSeqs ω`. -/
noncomputable def finSeqsCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  (exists_finSeqsCkMap M).choose

/-- Image `{ check ∅ s | s ∈ finSeqs ω }`. -/
noncomputable def finSeqsCkImg (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ran (finSeqsCkMap M)

theorem finSeqsCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] : finSeqsCkMap M ∈ M :=
  (exists_finSeqsCkMap M).choose_spec.1

theorem finSeqsCkImg_mem (M : Set ZFSet.{u}) [TransitiveModel M] : finSeqsCkImg M ∈ M :=
  ran_mem (finSeqsCkMap_mem M)

theorem finSeqsCkMap_isFunc (M : Set ZFSet.{u}) [TransitiveModel M] :
    ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (finSeqsCkImg M) (finSeqsCkMap M) :=
  (exists_finSeqsCkMap M).choose_spec.2.1

theorem pair_mem_finSeqsCkMap {M : Set ZFSet.{u}} [TransitiveModel M] {s c : ZFSet.{u}} :
    ZFSet.pair s c ∈ finSeqsCkMap M ↔ s ∈ finSeqs ZFSet.omega.{u} ∧ c = check (∅ : ZFSet.{u}) s :=
  ⟨fun h => let hs := (ZFSet.pair_mem_prod.mp ((finSeqsCkMap_isFunc M).1 h)).1
      ⟨hs, (isFunction_of_isFunc (finSeqsCkMap_isFunc M)).2 s c _ h
        ((exists_finSeqsCkMap M).choose_spec.2.2 s hs)⟩,
    fun ⟨hs, hc⟩ => hc ▸ (exists_finSeqsCkMap M).choose_spec.2.2 s hs⟩

theorem mem_finSeqsCkImg {M : Set ZFSet.{u}} [TransitiveModel M] {c : ZFSet.{u}} :
    c ∈ finSeqsCkImg M ↔ ∃ s ∈ finSeqs ZFSet.omega.{u}, c = check (∅ : ZFSet.{u}) s := by
  simp only [finSeqsCkImg, mem_ran, pair_mem_finSeqsCkMap]

/-- Nice `P`-names for subsets of `finSeqs ω`: subsets `τ ⊆ finSeqsCkImg M × P`
whose fibers `{ q ∈ P | (c, q) ∈ τ }` are antichains with respect to `(P, le)`. -/
noncomputable def laverNiceB (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun τ => ∀ c ∈ finSeqsCkImg M, ∀ p₁ ∈ P, ∀ p₂ ∈ P,
    ZFSet.pair c p₁ ∈ τ → ZFSet.pair c p₂ ∈ τ → p₁ ≠ p₂ →
      ¬ ∃ r ∈ P, ZFSet.pair r p₁ ∈ le ∧ ZFSet.pair r p₂ ∈ le)
    (TransitiveModel.powersetIn M (ZFSet.prod (finSeqsCkImg M) P))

theorem laverNiceB_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverNiceB M P le ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ρ 1, ∀ p₁ ∈ ρ 2, ∀ p₂ ∈ ρ 2,
        ZFSet.pair c p₁ ∈ ρ 0 → ZFSet.pair c p₂ ∈ ρ 0 → p₁ ≠ p₂ →
          ¬ ∃ r ∈ ρ 2, ZFSet.pair r p₁ ∈ ρ 3 ∧ ZFSet.pair r p₂ ∈ ρ 3) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.ball 4
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 7))).not)))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqsCkImg M, P, le] fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact finSeqsCkImg_mem M
    · exact hPM
    · exact hleM
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (finSeqsCkImg_mem M) hPM))

theorem mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M] {P le τ : ZFSet.{u}}
    (hPM : P ∈ M) :
    τ ∈ laverNiceB M P le ↔
      τ ∈ M ∧ τ ⊆ ZFSet.prod (finSeqsCkImg M) P ∧
      ∀ c ∈ finSeqsCkImg M, ∀ p₁ ∈ P, ∀ p₂ ∈ P,
        ZFSet.pair c p₁ ∈ τ → ZFSet.pair c p₂ ∈ τ → p₁ ≠ p₂ →
          ¬ ∃ r ∈ P, ZFSet.pair r p₁ ∈ le ∧ ZFSet.pair r p₂ ∈ le := by
  unfold laverNiceB
  rw [ZFSet.mem_sep,
    TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem (finSeqsCkImg_mem M) hPM)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem definable_laverNiceB (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverNiceB M (ρ 0) (ρ 1)) := by
  have hCkImgM : finSeqsCkImg M ∈ M := finSeqsCkImg_mem M
  have hSubRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=τ, 1=P, 2=le, 3=CkImg`
      (∀ z ∈ ρ 0, ∃ c ∈ ρ 3, ∃ p ∈ ρ 1, z = ZFSet.pair c p) ∧
      (∀ c ∈ ρ 3, ∀ p₁ ∈ ρ 1, ∀ p₂ ∈ ρ 1,
        ZFSet.pair c p₁ ∈ ρ 0 → ZFSet.pair c p₂ ∈ ρ 0 → p₁ ≠ p₂ →
          ¬ ∃ r ∈ ρ 1, ZFSet.pair r p₁ ∈ ρ 2 ∧ ZFSet.pair r p₂ ∈ ρ 2)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball 3 (PureDelta0.ball 2 (PureDelta0.ball 3
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))).not))))))
  have hMemB : DefinablePred M (fun ρ => ρ 0 ∈ laverNiceB M (ρ 1) (ρ 2)) :=
    ((hSubRaw.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec hCkImgM
      |>.of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        rw [mem_laverNiceB (hρ 1), and_iff_right (hρ 0)]
        refine and_congr ⟨fun h z hz => let ⟨c, hc, p, hp, hEq⟩ := h z hz
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hc, hp⟩,
          fun h z hz => let ⟨c, hc, p, hp, hEq⟩ := ZFSet.mem_prod.mp (h hz)
            ⟨c, hc, p, hp, hEq⟩⟩ Iff.rfl)
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemB.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll
    ext τ; constructor
    · intro hτ; exact (hAll τ (TransitiveModel.trans (hρ 2) hτ)).mp hτ
    · intro hτ; exact (hAll τ (TransitiveModel.trans (laverNiceB_mem (hρ 0) (hρ 1)) hτ)).mpr hτ
  · rintro hEq τ _; rw [hEq]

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
