/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# `♢*` implies `♢`

A theorem of Kunen, proved in every transitive model of ZFC: if countably many guesses are allowed
at each countable ordinal and every set is guessed on a club, then one guess at each ordinal
suffices for stationary many correct guesses.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: every nonempty countable `S ∈ M` with `S ⊆ B` receives a surjection from `ω`
inside `M`. -/
theorem exists_surjection_omega_of_isCountableIn {S B : ZFSet.{u}}
    (hSM : S ∈ M) (hBM : B ∈ M) (hSB : S ⊆ B) (hCnt : IsCountableIn M S) (hne : ∃ s₀, s₀ ∈ S) :
    ∃ g ∈ TransitiveModel.funsIn M ZFSet.omega.{u} B,
      ∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := hCnt
  obtain ⟨s₀, hs₀S⟩ := hne
  have hs₀M : s₀ ∈ M := TransitiveModel.trans hSM hs₀S
  let g := ZFSet.sep (fun p => ∃ n s, p = ZFSet.pair n s ∧ n ∈ ZFSet.omega.{u} ∧ s ∈ B ∧
      (ZFSet.pair s n ∈ e ∨ ((∀ s' ∈ S, ZFSet.pair s' n ∉ e) ∧ s = s₀)))
    (ZFSet.prod ZFSet.omega.{u} B)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=w, 2=B, 3=e, 4=S, 5=s₀`
        ∃ n s, ρ 0 = ZFSet.pair n s ∧ n ∈ ρ 1 ∧ s ∈ ρ 2 ∧
          (ZFSet.pair s n ∈ ρ 3 ∨ ((∀ s' ∈ ρ 4, ZFSet.pair s' n ∉ ρ 3) ∧ s = ρ 5))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 7)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, B, e, S, s₀] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hW hBM)
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} B g := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    by_cases hHit : ∃ s ∈ S, ZFSet.pair s n ∈ e
    · obtain ⟨s, hsS, hsn⟩ := hHit
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hsS⟩,
        n, s, rfl, hnW, hSB hsS, Or.inl hsn⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, hsn' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hs'S : s' ∈ S := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn')).1
        exact heInj.2 s' hs'S s hsS n hnW hsn' hsn
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo s hsS hsn).elim
    · have hNo : ∀ s' ∈ S, ZFSet.pair s' n ∉ e := fun s' hs' h => hHit ⟨s', hs', h⟩
      refine ⟨s₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hs₀S⟩,
        n, s₀, rfl, hnW, hSB hs₀S, Or.inr ⟨hNo, rfl⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, hsn' | ⟨_, hEq⟩⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hNo s' (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn')).1 hsn').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
  refine ⟨g, (TransitiveModel.mem_funsIn hW hBM).mpr ⟨hgM, hgFunc⟩, fun s hsS => ?_⟩
  obtain ⟨n, hsn, _⟩ := heInj.1.2 s hsS
  have hnW : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (heInj.1.1 hsn)).2
  exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSB hsS⟩,
    n, s, rfl, hnW, hSB hsS, Or.inl hsn⟩⟩

/-- Uniformly enumerate every `apply A α` by a function
`apply E α : ω → 𝒫^M(ω₁^M)` in `M`. -/
private theorem diamondStar_enum_exists {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M (aleph1In M))) A)
    (hACount : ∀ α ∈ aleph1In M, IsCountableIn M (apply A α)) :
    ∃ E ∈ M,
      ZFSet.IsFunc (aleph1In M)
        (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E ∧
      ∀ α ∈ aleph1In M, ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair n s ∈ apply E α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let Funs := TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))
  have hFunsM : Funs ∈ M := TransitiveModel.funsIn_mem hW hPow1M
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hFunsM
  have hSurjPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 1, ∃ n ∈ ρ 2, ZFSet.pair n s ∈ ρ 0) :=
    PureDelta0.ball 1 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 2))
  let E := ZFSet.sep (fun p => ∃ α g, p = ZFSet.pair α g ∧ α ∈ aleph1In M ∧ g ∈ Funs ∧
      ∃ S ∈ ran A, ZFSet.pair α S ∈ A ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ g ∈ W ∧ (∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g) ∧
        ∀ ξ' ∈ ξ, ∀ g' ∈ Funs, ZFSet.pair ξ' g' ∈ W →
          ¬ (∀ s ∈ S, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g')) (ZFSet.prod (aleph1In M) Funs)
  have hEM : E ∈ M := by
    let sh0 : ℕ → ℕ | 0 => 2 | 1 => 1 | _ => 10
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 3 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α g, ρ 0 = ZFSet.pair α g ∧ α ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair α S ∈ ρ 3 ∧
            ∃ ξ ∈ ρ 4, ZFSet.pair ξ g ∈ ρ 5 ∧ (∀ s ∈ S, ∃ n ∈ ρ 6, ZFSet.pair n s ∈ g) ∧
            ∀ ξ' ∈ ξ, ∀ g' ∈ ρ 2, ZFSet.pair ξ' g' ∈ ρ 5 →
              ¬ (∀ s ∈ S, ∃ n ∈ ρ 6, ZFSet.pair n s ∈ g')) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 9).and
            ((hSurjPred.reindex sh0).and
              (PureDelta0.ball 0 (PureDelta0.ball 7
                ((PureDelta0.pair_mem 1 0 11).imp (hSurjPred.reindex sh1).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, Funs, A, θ, W, ZFSet.omega] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hFunsM)
  have hEFunc : ZFSet.IsFunc (aleph1In M) Funs E := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    have hαA : ZFSet.pair α (apply A α) ∈ A :=
      pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα)
    have hSA := apply_mem_codomain hAFunc hα
    have hSsub : apply A α ⊆ TransitiveModel.powersetIn M (aleph1In M) :=
      ((TransitiveModel.mem_powersetIn hPow1M).mp hSA).2
    have hSM : apply A α ∈ M := apply_mem hAM (TransitiveModel.trans hω1M hα)
    have hExG : ∃ g ∈ Funs, ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g := by
      by_cases hne : ∃ s₀, s₀ ∈ apply A α
      · exact exists_surjection_omega_of_isCountableIn hSM hPow1M hSsub (hACount α hα) hne
      · let c0 := ZFSet.sep (fun p => ∃ n, p = ZFSet.pair n ∅) (ZFSet.prod ZFSet.omega.{u} {∅})
        have hc0M : c0 ∈ M := TransitiveModel.sep_mem_of_definable
          (((PureDelta0.bex_pair 0 (PureDelta0.isEmpty 0)).toDefinable1 (M := M) []
            (by simp)).of_iff fun ρ _ => by
              simp only [envCons_zero]
              exact ⟨fun ⟨n, y, hp, hy⟩ => ⟨n, hy ▸ hp⟩, fun ⟨n, hp⟩ => ⟨n, ∅, hp, rfl⟩⟩)
          (TransitiveModel.prod_mem hW
            (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)))
        have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (aleph1In M) :=
          (TransitiveModel.mem_powersetIn hω1M).mpr
            ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
        have hc0F : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) c0 :=
          ⟨fun p hp => by
            obtain ⟨_, n, rfl⟩ := ZFSet.mem_sep.mp hp
            exact ZFSet.pair_mem_prod.mpr
              ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hp).1).1, h0Pow⟩,
           fun n hnW => ⟨∅, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, ZFSet.mem_singleton.mpr rfl⟩, n, rfl⟩,
            fun y hy => (ZFSet.pair_inj.mp (ZFSet.mem_sep.mp hy).2.choose_spec).2⟩⟩
        exact ⟨c0, (TransitiveModel.mem_funsIn hW hPow1M).mpr ⟨hc0M, hc0F⟩,
          fun s hs => (hne ⟨s, hs⟩).elim⟩
    obtain ⟨g₀, hg₀F, hg₀S⟩ := hExG
    obtain ⟨ξ₀, hξ₀θ, hξ₀g₀⟩ := hWSurj g₀ hg₀F
    have hne : { ξ | ξ ∈ θ ∧ ∃ g ∈ Funs, ZFSet.pair ξ g ∈ W ∧
        ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g }.Nonempty :=
      ⟨ξ₀, hξ₀θ, g₀, hg₀F, hξ₀g₀, hg₀S⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, g, hgF, hξg, hgS⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ ξ' ∈ ξ, ∀ g' ∈ Funs, ZFSet.pair ξ' g' ∈ W →
        ¬ (∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g') :=
      fun ξ' hξ' g' hg'F hξ'g' hg'S => ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ θ ∧ ∃ g ∈ Funs, ZFSet.pair ξ g ∈ W ∧
          ∀ s ∈ apply A α, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n s ∈ g }
        ⟨hθOrd.isTransitive _ hξθ hξ', g', hg'F, hξ'g', hg'S⟩ hξ'
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hgF⟩, α, g, rfl, hα, hgF,
        apply A α, mem_ran.mpr ⟨α, hαA⟩, hαA, ξ, hξθ, hξg, hgS, hMin⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'F, S', _, hαS', ξ', hξ'θ, hξ'g', hg'S, hMin'⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hS'Eq : S' = apply A α := (isFunction_of_isFunc hAFunc).2 α S' _ hαS' hαA
    subst hS'Eq
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt g' hg'F hξ'g' hg'S).elim
      · exact heq
      · exact (hMin' ξ hgt g hgF hξg hgS).elim
    exact (isFunction_of_isFunc hWFunc).2 ξ g' g (hξEq ▸ hξ'g') hξg
  refine ⟨E, hEM, hEFunc, fun α hα s hs => ?_⟩
  have hαE := pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hα)
  obtain ⟨_, _, _, hp, _, _, S, _, hαS, _, _, _, hESurj, _⟩ := ZFSet.mem_sep.mp hαE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hSEq : S = apply A α := (isFunction_of_isFunc hAFunc).2 α S _ hαS
    (pair_apply_mem (isFunction_of_isFunc hAFunc) ((dom_eq_of_isFunc hAFunc).symm ▸ hα))
  exact hESurj s (hSEq ▸ hs)

/-- For each `n ∈ ω`, the decoded sequence
`D n : α ↦ { ξ ∈ α | φ(n, ξ) ∈ E(α)(n) }` lives in `M`. -/
private theorem diamondStar_decode_exists {E φ : ZFSet.{u}} (hEM : E ∈ M) (hφM : φ ∈ M)
    (hEFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    {n : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u}) :
    let decode (α : ZFSet.{u}) :=
      ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
    ∃ Dn ∈ M,
      ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) Dn ∧
      ∀ α ∈ aleph1In M, apply Dn α = decode α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  have hnM : n ∈ M := TransitiveModel.trans hW hnW
  let decode (α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  let Dn := ZFSet.sep (fun p => ∃ α d, p = ZFSet.pair α d ∧ α ∈ aleph1In M ∧ d = decode α)
    (ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)))
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hDecRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ α d, ρ 0 = ZFSet.pair α d ∧ α ∈ ρ 1 ∧
        ∃ g ∈ ran (ρ 2), ZFSet.pair α g ∈ ρ 2 ∧ ∃ s ∈ ran g, ZFSet.pair (ρ 3) s ∈ g ∧
          (∀ ξ ∈ d, ξ ∈ α ∧ ∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 3) ξ) v ∈ ρ 4) ∧
          (∀ ξ ∈ α, (∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 3) ξ) v ∈ ρ 4) → ξ ∈ d)) :=
    PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
        (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 7 0 1).and
          ((PureDelta0.ball 2 ((PureDelta0.mem 0 4).and
            (PureDelta0.bex 1 (hPairMem 9 1 0 10)))).and
           (PureDelta0.ball 3 ((PureDelta0.bex 1 (hPairMem 9 1 0 10)).imp
            (PureDelta0.mem 0 3)))))))))
  have hD1 := hDecRaw.toDefinable1 (M := M) [aleph1In M, E, n, φ] (fun x hx => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl <;> assumption)
  have hDM' : Dn ∈ M := by
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hω1M hPow1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => exists_congr fun d => and_congr_right fun _ =>
      and_congr_right fun hα => ?_
    have hαE : ZFSet.pair α (apply E α) ∈ E :=
      pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hα)
    have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hα)).2
    have hns : ZFSet.pair n (apply (apply E α) n) ∈ apply E α :=
      pair_apply_mem (isFunction_of_isFunc hEgF) ((dom_eq_of_isFunc hEgF).symm ▸ hnW)
    constructor
    · rintro ⟨g, _, hαg, s, _, hns', h1, h2⟩
      have hgEq : g = apply E α := (isFunction_of_isFunc hEFunc).2 α g _ hαg hαE
      subst hgEq
      have hsEq : s = apply (apply E α) n := (isFunction_of_isFunc hEgF).2 n s _ hns' hns
      subst hsEq
      ext ξ; rw [ZFSet.mem_sep]
      constructor
      · intro hξd; obtain ⟨hξα, v, hvs, hφv⟩ := h1 ξ hξd
        have hvEq : v = apply φ (ZFSet.pair n ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ⟨hξα, hvEq ▸ hvs⟩
      · rintro ⟨hξα, hMem⟩
        exact h2 ξ hξα ⟨apply φ (ZFSet.pair n ξ), hMem,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩
    · intro hdeq; rw [hdeq]
      refine ⟨apply E α, mem_ran.mpr ⟨α, hαE⟩, hαE, apply (apply E α) n,
        mem_ran.mpr ⟨n, hns⟩, hns, fun ξ hξ => ?_, fun ξ hξα ⟨v, hvs, hφv⟩ => ?_⟩
      · obtain ⟨hξα, hMem⟩ := ZFSet.mem_sep.mp hξ
        exact ⟨hξα, apply φ (ZFSet.pair n ξ), hMem,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩
      · have hvEq : v = apply φ (ZFSet.pair n ξ) :=
          (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv).symm
        exact ZFSet.mem_sep.mpr ⟨hξα, hvEq ▸ hvs⟩
  have hDFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) Dn := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun α hα => ?_⟩
    have hDecM : decode α ∈ M := by
      have hSαM : apply (apply E α) n ∈ M :=
        apply_mem (apply_mem hEM (TransitiveModel.trans hω1M hα)) hnM
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ v ∈ ρ 1, ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) v ∈ ρ 3) :=
        PureDelta0.bex 1 (hPairMem 3 1 0 4)
      have hP1 := hRaw.toDefinable1 (M := M) [apply (apply E α) n, n, φ] (fun x hx => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl <;> assumption)
      have hEq : decode α = ZFSet.sep (fun ξ =>
          ∃ v ∈ apply (apply E α) n, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ) α := by
        ext ξ; simp only [decode, ZFSet.mem_sep]
        refine and_congr_right fun hξα => ⟨fun h => ⟨_, h,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hα hξα⟩)⟩,
          fun ⟨v, hvs, hφv⟩ => (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hP1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.trans hω1M hα)
    have hDecPow : decode α ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨hDecM, fun ξ hξ => hω1Ord.isTransitive _ hα (ZFSet.mem_sep.mp hξ).1⟩
    refine ⟨decode α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hDecPow⟩,
      α, decode α, rfl, hα, rfl⟩, fun d hd => ?_⟩
    obtain ⟨_, _, _, hp, _, rfl⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  refine ⟨Dn, hDM', hDFunc, fun α hα => ?_⟩
  have hMem : ZFSet.pair α (apply Dn α) ∈ Dn :=
    pair_apply_mem (isFunction_of_isFunc hDFunc) ((dom_eq_of_isFunc hDFunc).symm ▸ hα)
  obtain ⟨_, _, _, hp, _, hEq⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq

/-- Given that every decoded sequence `n` fails `♢`, pick a single
sequence `seqXC : ω → 𝒫^M(ω₁^M) × 𝒫^M(ω₁^M)` in `M` witnessing the failures. -/
private theorem diamondStar_counterexample_seq {E φ : ZFSet.{u}} (hEM : E ∈ M) (hφM : φ ∈ M)
    (hEFunc : ZFSet.IsFunc (aleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M))) E)
    (hφFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ)
    (hFail : ∀ n ∈ ZFSet.omega.{u},
      ∃ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ Cn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsClubIn M Cn ∧ ∀ α ∈ Cn,
          ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α ≠ Xn ∩ α) :
    ∃ seqXC ∈ M,
      ZFSet.IsFunc ZFSet.omega.{u}
        (ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
          (TransitiveModel.powersetIn M (aleph1In M))) seqXC ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ Xn Cn,
        ZFSet.pair n (ZFSet.pair Xn Cn) ∈ seqXC ∧ IsClubIn M Cn ∧
        ∀ α ∈ Cn,
          ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α ≠ Xn ∩ α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  let decode (n α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  obtain ⟨η, hηM, hηOrd, W₂, hW₂M, hW₂Func, hW₂Surj⟩ :=
    TransitiveModel.choice (TransitiveModel.prod_mem hPow1M hPow1M)
  have hClubPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 1 ∧ (∀ α ∈ ρ 1, ∃ β ∈ ρ 0, α ∈ β) ∧
      ∀ α ∈ ρ 1, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) :=
    (PureDelta0.subset 0 1).and ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and
      (PureDelta0.ball 1 ((PureDelta0.isEmpty 0).not.imp
        ((PureDelta0.ball 0 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp
          (PureDelta0.mem 0 1)))))
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hFailPred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ Xn Cn, ρ 0 = ZFSet.pair Xn Cn ∧
        (Cn ⊆ ρ 2 ∧ (∀ α ∈ ρ 2, ∃ β ∈ Cn, α ∈ β) ∧
          ∀ α ∈ ρ 2, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
        ∀ α ∈ Cn, ∃ g ∈ ran (ρ 3), ZFSet.pair α g ∈ ρ 3 ∧ ∃ s ∈ ran g, ZFSet.pair (ρ 1) s ∈ g ∧
          ∃ ξ ∈ α,
            ((∃ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 1) ξ) v ∈ ρ 4) ∧ ξ ∉ Xn) ∨
            ((∀ v ∈ s, ZFSet.pair (ZFSet.pair (ρ 1) ξ) v ∉ ρ 4) ∧ ξ ∈ Xn)) := by
    let shC : ℕ → ℕ | 0 => 0 | _ => 4
    have hDisj := PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 1 0 7).and
      (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 6 0 1).and
        (PureDelta0.bex 2
          (((PureDelta0.bex 1 (hPairMem 8 1 0 11)).and (PureDelta0.mem 0 5).not).or
           ((PureDelta0.ball 1 (hPairMem 8 1 0 11).not).and (PureDelta0.mem 0 5)))))))
    exact PureDelta0.bex_pair 0 ((hClubPred.reindex shC).and (PureDelta0.ball 0 hDisj))
  let FFail (n q : ZFSet.{u}) : Prop :=
    ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ IsClubIn M Cn ∧ ∀ α ∈ Cn, decode n α ≠ Xn ∩ α
  have hFailIff : ∀ n ∈ ZFSet.omega.{u}, ∀ q, FFail n q ↔
      ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧
        (Cn ⊆ aleph1In M ∧ (∀ α ∈ aleph1In M, ∃ β ∈ Cn, α ∈ β) ∧
          ∀ α ∈ aleph1In M, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
        ∀ α ∈ Cn, ∃ g ∈ ran E, ZFSet.pair α g ∈ E ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
          ∃ ξ ∈ α,
            ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ) v ∈ φ) ∧ ξ ∉ Xn) ∨
            ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ) v ∉ φ) ∧ ξ ∈ Xn) := by
    intro n hnW q
    refine exists_congr fun Xn => exists_congr fun Cn => and_congr_right fun _ =>
      and_congr_right fun hClub => forall_congr' fun α => imp_congr_right fun hαC => ?_
    have hαω1 := hClub.1 hαC
    have hαE := pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hαω1)
    have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hαω1)).2
    have hns := pair_apply_mem (isFunction_of_isFunc hEgF) ((dom_eq_of_isFunc hEgF).symm ▸ hnW)
    constructor
    · intro hne
      have hDiff : ∃ ξ ∈ α, (ξ ∈ decode n α ∧ ξ ∉ Xn) ∨ (ξ ∉ decode n α ∧ ξ ∈ Xn) := by
        by_contra hall; push Not at hall
        apply hne; ext ξ; rw [ZFSet.mem_inter]
        constructor
        · intro hξ; have hξα := (ZFSet.mem_sep.mp hξ).1
          exact ⟨(hall ξ hξα).1 hξ, hξα⟩
        · rintro ⟨hξX, hξα⟩; by_contra hnD; exact (hall ξ hξα).2 hnD hξX
      obtain ⟨ξ, hξα, hOr⟩ := hDiff
      refine ⟨apply E α, mem_ran.mpr ⟨α, hαE⟩, hαE, apply (apply E α) n, mem_ran.mpr ⟨n, hns⟩, hns,
        ξ, hξα, ?_⟩
      rcases hOr with ⟨hξD, hξnX⟩ | ⟨hξnD, hξX⟩
      · exact Or.inl ⟨⟨apply φ (ZFSet.pair n ξ), (ZFSet.mem_sep.mp hξD).2,
          pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hαω1 hξα⟩)⟩, hξnX⟩
      · refine Or.inr ⟨fun v hvs hφv => hξnD (ZFSet.mem_sep.mpr ⟨hξα, ?_⟩), hξX⟩
        exact (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs
    · rintro ⟨g, _, hαg, s, _, hns', ξ, hξα, hOr⟩ hEq
      have hgEq : g = apply E α := (isFunction_of_isFunc hEFunc).2 α g _ hαg hαE; subst hgEq
      have hsEq : s = apply (apply E α) n :=
        (isFunction_of_isFunc hEgF).2 n s _ hns' hns; subst hsEq
      rcases hOr with ⟨⟨v, hvs, hφv⟩, hξnX⟩ | ⟨hNo, hξX⟩
      · have hξD : ξ ∈ decode n α := ZFSet.mem_sep.mpr
          ⟨hξα, (apply_eq_of_mem (isFunction_of_isFunc hφFunc) hφv) ▸ hvs⟩
        rw [hEq, ZFSet.mem_inter] at hξD; exact hξnX hξD.1
      · have hξD : ξ ∈ decode n α := by rw [hEq]; exact ZFSet.mem_inter.mpr ⟨hξX, hξα⟩
        exact hNo (apply φ (ZFSet.pair n ξ)) (ZFSet.mem_sep.mp hξD).2
          (pair_apply_mem (isFunction_of_isFunc hφFunc) ((dom_eq_of_isFunc hφFunc).symm ▸
            ZFSet.pair_mem_prod.mpr ⟨hnW, hω1Ord.isTransitive _ hαω1 hξα⟩))
  let P2 := ZFSet.prod (TransitiveModel.powersetIn M (aleph1In M))
    (TransitiveModel.powersetIn M (aleph1In M))
  have hP2M : P2 ∈ M := TransitiveModel.prod_mem hPow1M hPow1M
  let seqXC := ZFSet.sep (fun p => ∃ n q, p = ZFSet.pair n q ∧ n ∈ ZFSet.omega.{u} ∧ q ∈ P2 ∧
      ∃ ξ ∈ η, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q ∧
        ∀ ξ' ∈ ξ, ∀ q' ∈ P2, ZFSet.pair ξ' q' ∈ W₂ → ¬ FFail n q') (ZFSet.prod ZFSet.omega.{u} P2)
  have hSeqXCM : seqXC ∈ M := by
    let sh0 : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 8 | 3 => 9 | _ => 10
    let sh1 : ℕ → ℕ | 0 => 0 | 1 => 4 | 2 => 10 | 3 => 11 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n q, ρ 0 = ZFSet.pair n q ∧ n ∈ ρ 1 ∧ q ∈ ρ 2 ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∃ Xn Cn, q = ZFSet.pair Xn Cn ∧
              (Cn ⊆ ρ 5 ∧ (∀ α ∈ ρ 5, ∃ β ∈ Cn, α ∈ β) ∧
                ∀ α ∈ ρ 5, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
              ∀ α ∈ Cn, ∃ g ∈ ran (ρ 6), ZFSet.pair α g ∈ ρ 6 ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
                ∃ ξ₀ ∈ α,
                  ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∈ ρ 7) ∧ ξ₀ ∉ Xn) ∨
                  ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∉ ρ 7) ∧ ξ₀ ∈ Xn)) ∧
            ∀ ξ' ∈ ξ, ∀ q' ∈ ρ 2, ZFSet.pair ξ' q' ∈ ρ 4 →
              ¬ (∃ Xn Cn, q' = ZFSet.pair Xn Cn ∧
                (Cn ⊆ ρ 5 ∧ (∀ α ∈ ρ 5, ∃ β ∈ Cn, α ∈ β) ∧
                  ∀ α ∈ ρ 5, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ Cn, β ∈ γ ∧ γ ∈ α) → α ∈ Cn) ∧
                ∀ α ∈ Cn, ∃ g ∈ ran (ρ 6), ZFSet.pair α g ∈ ρ 6 ∧ ∃ s ∈ ran g, ZFSet.pair n s ∈ g ∧
                  ∃ ξ₀ ∈ α,
                    ((∃ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∈ ρ 7) ∧ ξ₀ ∉ Xn) ∨
                    ((∀ v ∈ s, ZFSet.pair (ZFSet.pair n ξ₀) v ∉ ρ 7) ∧ ξ₀ ∈ Xn))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
          ((hFailPred.reindex sh0).and
            (PureDelta0.ball 0 (PureDelta0.ball 6
              ((PureDelta0.pair_mem 1 0 9).imp (hFailPred.reindex sh1).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, P2, η, W₂, aleph1In M, E, φ]
      (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => exists_congr fun q => and_congr_right fun _ =>
        and_congr_right fun hnW => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr (hFailIff n hnW q).symm (forall_congr' fun _ => imp_congr_right fun _ =>
          forall_congr' fun q' => imp_congr_right fun _ => imp_congr_right fun _ =>
            not_congr (hFailIff n hnW q').symm)) (TransitiveModel.prod_mem hW hP2M)
  have hSeqXCFunc : ZFSet.IsFunc ZFSet.omega.{u} P2 seqXC := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    obtain ⟨Xn, hXnP, Cn, hCnP, hCnClub, hCnFail⟩ := hFail n hnW
    obtain ⟨ξ₀, hξ₀η, hξ₀q⟩ := hW₂Surj (ZFSet.pair Xn Cn) (ZFSet.pair_mem_prod.mpr ⟨hXnP, hCnP⟩)
    have hne : { ξ | ξ ∈ η ∧ ∃ q ∈ P2, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q }.Nonempty :=
      ⟨ξ₀, hξ₀η, ZFSet.pair Xn Cn, ZFSet.pair_mem_prod.mpr ⟨hXnP, hCnP⟩, hξ₀q,
        Xn, Cn, rfl, hCnClub, hCnFail⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξη, q, hqP2, hξq, hqF⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ ξ' ∈ ξ, ∀ q' ∈ P2, ZFSet.pair ξ' q' ∈ W₂ → ¬ FFail n q' :=
      fun ξ' hξ' q' hq'P hξ'q' hq'F => ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ η ∧ ∃ q ∈ P2, ZFSet.pair ξ q ∈ W₂ ∧ FFail n q }
        ⟨hηOrd.isTransitive _ hξη hξ', q', hq'P, hξ'q', hq'F⟩ hξ'
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqP2⟩, n, q, rfl, hnW, hqP2,
      ξ, hξη, hξq, hqF, hMin⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, hp, _, hq'P, ξ', hξ'η, hξ'q', hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hηOrd.mem hξ'η) (hηOrd.mem hξη) with hlt | heq | hgt
      · exact (hMin ξ' hlt q' hq'P hξ'q' hq'F).elim
      · exact heq
      · exact (hMin' ξ hgt q hqP2 hξq hqF).elim
    exact (isFunction_of_isFunc hW₂Func).2 ξ q' q (hξEq ▸ hξ'q') hξq
  refine ⟨seqXC, hSeqXCM, hSeqXCFunc, fun n hnW => ?_⟩
  have hnq := pair_apply_mem (isFunction_of_isFunc hSeqXCFunc)
    ((dom_eq_of_isFunc hSeqXCFunc).symm ▸ hnW)
  obtain ⟨_, _, _, hp, _, _, _, _, _, ⟨Xn, Cn, rfl, hClub, hDisj⟩, _⟩ := ZFSet.mem_sep.mp hnq
  obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp
  exact ⟨Xn, Cn, hEq ▸ hnq, hClub, hDisj⟩

/-- **Kunen's Theorem (`♢* → ♢` in ZFC)**: inside any `[TransitiveModel M]`, `DiamondStarIn M`
implies `DiamondIn M`. -/
theorem diamondStarIn_implies_diamondIn (hDS : DiamondStarIn M) : DiamondIn M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M) := isOrdinal_alephNatIn 1
  have hPow1M : TransitiveModel.powersetIn M (aleph1In M) ∈ M :=
    TransitiveModel.powersetIn_mem hω1M
  obtain ⟨A, hAM, hAFunc, hACount, hAGuess⟩ := hDS
  -- Step 1: Injection `φ : ω × ω₁^M ↪ ω₁^M` in `M`.
  obtain ⟨φ₀, hφ₀M, hφ₀Inj⟩ :=
    hasInjectionIn_card_prod_self hω1M (isCardinalIn_alephNatIn 1) (omega_subset_alephNatIn 1)
  have hProdM : ZFSet.prod ZFSet.omega.{u} (aleph1In M) ∈ M := TransitiveModel.prod_mem hW hω1M
  let φ := restrict φ₀ (ZFSet.prod ZFSet.omega.{u} (aleph1In M))
  have hφM : φ ∈ M := restrict_mem hφ₀M hProdM
  have hφInj : IsInjection (ZFSet.prod ZFSet.omega.{u} (aleph1In M)) (aleph1In M) φ := by
    have hSub : ZFSet.prod ZFSet.omega.{u} (aleph1In M) ⊆ ZFSet.prod (aleph1In M) (aleph1In M) :=
      fun p hp => by
        obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨omega_subset_alephNatIn 1 hn, hξ⟩
    refine ⟨⟨fun q hq => ?_, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ v hv h1 h2 =>
      hφ₀Inj.2 p₁ (hSub hp₁) p₂ (hSub hp₂) v hv (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    · obtain ⟨hq0, p, hp, v, rfl⟩ := mem_restrict.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨hp, (ZFSet.pair_mem_prod.mp (hφ₀Inj.1.1 hq0)).2⟩
    · obtain ⟨v, hpv, hvU⟩ := hφ₀Inj.1.2 p (hSub hp)
      exact ⟨v, mem_restrict.mpr ⟨hpv, p, hp, v, rfl⟩, fun v' hv' => hvU v' (mem_restrict.mp hv').1⟩
  -- Step 2: Uniform enumeration `E : ω₁^M → (ω → 𝒫^M(ω₁^M))` of every `apply A α`.
  obtain ⟨E, hEM, hEFunc, hESurj⟩ :=
    diamondStar_enum_exists hAM hAFunc (fun α hα => (hACount α hα).1)
  let decode (n α : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun ξ => apply φ (ZFSet.pair n ξ) ∈ apply (apply E α) n) α
  -- Step 3: If no `n ∈ ω` gives a `♢`-sequence, assemble a single sequence `seqXC` of failures.
  by_contra hNoD
  have hFail : ∀ n ∈ ZFSet.omega.{u},
      ∃ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
      ∃ Cn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsClubIn M Cn ∧ ∀ α ∈ Cn, decode n α ≠ Xn ∩ α := by
    intro n hnW
    obtain ⟨Dn, hDnM, hDnFunc, hDnApp⟩ := diamondStar_decode_exists hEM hφM hEFunc hφInj.1 hnW
    have hNotStat : ¬ ∀ Xn ∈ TransitiveModel.powersetIn M (aleph1In M),
        IsStationaryIn M (ZFSet.sep (fun α => apply Dn α = Xn ∩ α) (aleph1In M)) := fun hAll =>
      hNoD ⟨Dn, hDnM, hDnFunc, fun α hα => by
        rw [hDnApp α hα]; exact fun _ h => (ZFSet.mem_sep.mp h).1, hAll⟩
    push Not at hNotStat
    obtain ⟨Xn, hXnP, hNotS⟩ := hNotStat
    simp only [IsStationaryIn, IsStationaryInAt, not_and, not_forall, not_exists] at hNotS
    obtain ⟨Cn, hCnM, hCnClub, hDisj⟩ := hNotS (fun _ h => (ZFSet.mem_sep.mp h).1)
    refine ⟨Xn, hXnP, Cn, (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hCnM, hCnClub.1⟩,
      hCnClub, fun α hαC hEq => hDisj α (ZFSet.mem_sep.mpr ⟨hCnClub.1 hαC, by
        rw [hDnApp α (hCnClub.1 hαC)]; exact hEq⟩) hαC⟩
  obtain ⟨seqXC, hSeqXCM, hSeqXCFunc, hSeqXCProp⟩ :=
    diamondStar_counterexample_seq hEM hφM hEFunc hφInj.1 hFail
  -- Step 4: Extract `F : ω → 𝒫(ω₁)` (clubs `C_n`) and `X ⊆ ω₁` (coding all `X_n` via `φ`).
  let F := ZFSet.sep (fun p => ∃ n Cn, p = ZFSet.pair n Cn ∧ n ∈ ZFSet.omega.{u} ∧
      ∃ q ∈ ran seqXC, ZFSet.pair n q ∈ seqXC ∧ ∃ Xn, q = ZFSet.pair Xn Cn)
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)))
  have hFM : F ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n Cn, ρ 0 = ZFSet.pair n Cn ∧ n ∈ ρ 1 ∧
          ∃ q ∈ ran (ρ 2), ZFSet.pair n q ∈ ρ 2 ∧ ∃ Xn Cn', q = ZFSet.pair Xn Cn' ∧ Cn' = Cn) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and
        (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 0 3)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seqXC] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => exists_congr fun Cn => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun q => and_congr_right fun _ =>
        and_congr_right fun _ => ⟨fun ⟨Xn, _, hq, rfl⟩ => ⟨Xn, hq⟩,
          fun ⟨Xn, hq⟩ => ⟨Xn, Cn, hq, rfl⟩⟩) (TransitiveModel.prod_mem hW hPow1M)
  have hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (aleph1In M)) F := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun n hnW => ?_⟩
    have hnq : ZFSet.pair n (apply seqXC n) ∈ seqXC :=
      pair_apply_mem (isFunction_of_isFunc hSeqXCFunc) ((dom_eq_of_isFunc hSeqXCFunc).symm ▸ hnW)
    obtain ⟨Xn, _, Cn, hCnP, hqEq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hSeqXCFunc hnW)
    refine ⟨Cn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hCnP⟩,
      n, Cn, rfl, hnW, apply seqXC n, mem_ran.mpr ⟨n, hnq⟩, hnq, Xn, hqEq⟩, fun C' hC' => ?_⟩
    obtain ⟨_, _, _, hp, _, q', _, hnq', Xn', hq'Eq⟩ := ZFSet.mem_sep.mp hC'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqeq : q' = apply seqXC n := (isFunction_of_isFunc hSeqXCFunc).2 n q' _ hnq' hnq
    exact (ZFSet.pair_inj.mp (hq'Eq.symm.trans (hqeq.trans hqEq))).2
  have hFClub : ∀ n ∈ ZFSet.omega.{u}, IsClubIn M (apply F n) ∧
      ∃ Xn, ZFSet.pair n (ZFSet.pair Xn (apply F n)) ∈ seqXC ∧
        ∀ α ∈ apply F n, decode n α ≠ Xn ∩ α := by
    intro n hnW
    have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
    obtain ⟨_, _, _, hp, _, q, _, hnq, Xn, rfl⟩ := ZFSet.mem_sep.mp hnF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨Xn', Cn', hnq', hClub, hDisj⟩ := hSeqXCProp n hnW
    have hqEq := (isFunction_of_isFunc hSeqXCFunc).2 n _ _ hnq hnq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqEq
    exact ⟨hClub, Xn, hnq, hDisj⟩
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  let X := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ ran seqXC, ZFSet.pair n q ∈ seqXC ∧
      ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ ∃ ξ ∈ Xn, ZFSet.pair (ZFSet.pair n ξ) z ∈ φ) (aleph1In M)
  have hXM : X ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ q ∈ ran (ρ 2), ZFSet.pair n q ∈ ρ 2 ∧
          ∃ Xn Cn, q = ZFSet.pair Xn Cn ∧ ∃ ξ ∈ Xn, ZFSet.pair (ZFSet.pair n ξ) (ρ 0) ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_pair 0 (PureDelta0.bex 1 (hPairMem 4 0 5 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, seqXC, φ] (fun x hx => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hω1M
  have hXP : X ∈ TransitiveModel.powersetIn M (aleph1In M) :=
    (TransitiveModel.mem_powersetIn hω1M).mpr ⟨hXM, fun _ h => (ZFSet.mem_sep.mp h).1⟩
  -- Step 5: Intersect `C_φ`, `C_X`, and `⋂_{n ∈ ω} C_n` to obtain a contradiction.
  obtain ⟨hCφM, hCφClub⟩ := isClubIn_closedUnder_omega_prod hφM hφInj.1
  obtain ⟨CX, hCXM, hCXClub, hCXGuess⟩ := hAGuess X hXP
  obtain ⟨hCFM, hCFClub⟩ := isClubIn_iInter_omega hFM hFFunc (fun n hn => (hFClub n hn).1)
  have hC1M := TransitiveModel.inter_mem hCφM hCXM
  have hC1Club := isClubIn_inter hCφM hCXM hCφClub hCXClub
  have hCAllM := TransitiveModel.inter_mem hC1M hCFM
  have hCAllClub := isClubIn_inter hC1M hCFM hC1Club hCFClub
  obtain ⟨α, hαAll, _⟩ := hCAllClub.2.1 ∅
    (hω1Ord.isTransitive _ (alephNatIn_mem_succ 0) (zfNat_mem_omega 0))
  obtain ⟨hα1, hαCF⟩ := ZFSet.mem_inter.mp hαAll
  obtain ⟨hαφ, hαCX⟩ := ZFSet.mem_inter.mp hα1
  have hαω1 := hCAllClub.1 hαAll
  obtain ⟨n, hnW, hnXα⟩ := hESurj α hαω1 (X ∩ α) (hCXGuess α hαCX)
  have hEgF := ((TransitiveModel.mem_funsIn hW hPow1M).mp (apply_mem_codomain hEFunc hαω1)).2
  have hAppEn : apply (apply E α) n = X ∩ α := (apply_eq_of_mem (isFunction_of_isFunc hEgF) hnXα)
  obtain ⟨_, Xn, hnq, hDisj⟩ := hFClub n hnW
  have hαCn : α ∈ apply F n := (ZFSet.mem_sep.mp hαCF).2 n hnW
  apply hDisj α hαCn
  ext ξ; rw [ZFSet.mem_sep, ZFSet.mem_inter, hAppEn, ZFSet.mem_inter]
  constructor
  · rintro ⟨hξα, hφX, _⟩
    obtain ⟨_, n', hn'W, q', _, hn'q', Xn', Cn', rfl, ξ', hξ'X', hφ'⟩ := ZFSet.mem_sep.mp hφX
    have hξ1 := hω1Ord.isTransitive _ hαω1 hξα
    have hξ'1 : ξ' ∈ aleph1In M :=
      ((TransitiveModel.mem_powersetIn hω1M).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hSeqXCFunc.1 hn'q')).2).1).2 hξ'X'
    have hpair := hφInj.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hn'W, hξ'1⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩)
      (apply_eq_of_mem (isFunction_of_isFunc hφInj.1) hφ')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have hqEq := (isFunction_of_isFunc hSeqXCFunc).2 n' _ _ hn'q' hnq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact ⟨hξ'X', hξα⟩
  · rintro ⟨hξXn, hξα⟩
    have hξ1 := hω1Ord.isTransitive _ hαω1 hξα
    have hφMem : apply φ (ZFSet.pair n ξ) ∈ α := (ZFSet.mem_sep.mp hαφ).2 n hnW ξ hξα
    have hφX : apply φ (ZFSet.pair n ξ) ∈ X := ZFSet.mem_sep.mpr
      ⟨apply_mem_codomain hφInj.1 (ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩),
        n, hnW, ZFSet.pair Xn (apply F n), mem_ran.mpr ⟨n, hnq⟩, hnq, Xn, apply F n, rfl,
        ξ, hξXn, pair_apply_mem (isFunction_of_isFunc hφInj.1)
          ((dom_eq_of_isFunc hφInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hnW, hξ1⟩)⟩
    exact ⟨hξα, hφX, hφMem⟩

end TopologyByExample.Forcing
