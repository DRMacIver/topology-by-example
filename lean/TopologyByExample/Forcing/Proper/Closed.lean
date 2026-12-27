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
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Posets with the ccc and closed posets are proper

Every ccc poset and every countably closed poset in the model is proper.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

/-- Every ccc forcing poset in `M` is proper (every `p ∈ poset.P ∩ N` is already `(N,
poset)`-generic). -/
theorem isProperIn_of_hasCCC (poset : ForcingPoset M) (hccc : HasCCC M poset) :
    IsProperIn M poset := by
  intro θ hθM hθReg h1θ _ N hEl hPN hLeN p hpP _
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense r hrp => ?_⟩
  obtain ⟨A, hAN, hAMax, hASubD⟩ :=
    elemSubmodel_exists_maxAntichain_in hθM hθReg hEl.2.2 poset hPN hLeN hDN hDSub hDense
  have hAM : A ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.2.2.1 hAN)).1
  have hACnt : IsCountableIn M A := hccc A hAM hAMax.1
  have hASubN : A ⊆ N := elemSubmodel_countable_subset hθM hθReg hWθ hEl.2.2 hAN hACnt
  obtain ⟨a, haA, hCompat⟩ := hAMax.2 r hrp.mem_left
  exact ⟨a, ZFSet.mem_inter.mpr ⟨hASubD haA, hASubN haA⟩, hCompat⟩

/-- `PureDelta0` predicate for picking the `e`-least condition in `N ∩ enumD(n)` below the
previous condition. -/
private theorem pureDelta0_ccStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=q, 1=n, 2=r, 3=p, 4=N, 5=enumD, 6=le, 7=γ, 8=e, 9=P`
      (ρ 1 = ∅ ∧ ρ 0 = ρ 3) ∨
      (∃ k ∈ ρ 1, ρ 1 = insert k k ∧ ∃ prev ∈ ran (ρ 2), ZFSet.pair k prev ∈ ρ 2 ∧
        ∃ D ∈ ran (ρ 5), ZFSet.pair k D ∈ ρ 5 ∧
        ρ 0 ∈ ρ 4 ∧ ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) prev ∈ ρ 6 ∧
        ∃ ξ ∈ ρ 7, ZFSet.pair ξ (ρ 0) ∈ ρ 8 ∧
          ∀ η ∈ ξ, ∀ q' ∈ ρ 9, ZFSet.pair η q' ∈ ρ 8 →
            ¬ (q' ∈ ρ 4 ∧ q' ∈ D ∧ ZFSet.pair q' prev ∈ ρ 6))) :=
  ((PureDelta0.isEmpty 1).and (PureDelta0.eq 0 3)).or
    (PureDelta0.bex 1 ((PureDelta0.isSucc 0 2).and
      (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 2 0 8).and
          ((PureDelta0.mem 3 7).and ((PureDelta0.mem 3 0).and
            ((PureDelta0.pair_mem 3 1 9).and
              (PureDelta0.bex 10 ((PureDelta0.pair_mem 0 4 12).and
                (PureDelta0.ball 0 (PureDelta0.ball 14
                  ((PureDelta0.pair_mem 1 0 14).imp
                    ((PureDelta0.mem 0 10).and ((PureDelta0.mem 0 3).and
                      (PureDelta0.pair_mem 0 4 12))).not))))))))))))))

/-- Every countably closed forcing poset in `M` is proper. -/
theorem isProperIn_of_isCountablyClosed (poset : ForcingPoset M)
    (hClosed : IsCountablyClosedIn M poset) :
    IsProperIn M poset := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  intro θ hθM hθReg _ _ N hEl hPN hLeN p hpP hpN
  have hpM : p ∈ M := hTrans poset.P_mem hpP
  -- Collect `𝒟 = { D ∈ N | D ⊆ poset.P ∧ poset.IsDense D } ∈ M`.
  let 𝒟 := ZFSet.sep (fun D => D ⊆ poset.P ∧ poset.IsDense D) N
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ ρ 0, ZFSet.pair d u ∈ ρ 2) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 4)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> [exact poset.P_mem; exact poset.le_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ForcingPoset.IsDense, ForcingPoset.Le]) hEl.1
  rcases ZFSet.eq_empty_or_nonempty 𝒟 with h𝒟0 | ⟨D₀, hD₀𝒟⟩
  · refine ⟨p, hpP, poset.le_refl p hpP, hpP, fun D hDN hDSub hDense => ?_⟩
    exfalso; exact ZFSet.notMem_empty D (h𝒟0 ▸ ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
  · have h𝒟Cnt : IsCountableIn M 𝒟 :=
      isCountableIn_of_subset h𝒟M hEl.1 ZFSet.sep_subset hEl.2.1
    obtain ⟨enumD, hEnumM, hEnumSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn h𝒟M hW hD₀𝒟 h𝒟Cnt
    obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
    let l := [p, N, enumD, poset.le, γ, e, poset.P]
    have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hpM
      · exact hEl.1
      · exact hEnumM
      · exact poset.le_mem
      · exact hγM
      · exact heM
      · exact poset.P_mem
    obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_ccStep poset.P_mem l hl
    let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r =>
      ZFSet.sep (fun q =>
        (n = ∅ ∧ q = p) ∨
        (∃ k ∈ n, n = insert k k ∧ ∃ prev ∈ ran r, ZFSet.pair k prev ∈ r ∧
          ∃ D ∈ ran enumD, ZFSet.pair k D ∈ enumD ∧
          q ∈ N ∧ q ∈ D ∧ poset.Le q prev ∧
          ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧
            ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
              ¬ (q' ∈ N ∧ q' ∈ D ∧ poset.Le q' prev))) poset.P
    -- Define `step(n, r) = ⋃₀ (G n r)` so each stage is a single condition in `poset.P ∩ N`!
    let H : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun n r => ZFSet.sUnion (G n r)
    have hHM : ∀ n ∈ M, ∀ r ∈ M, H n r ∈ M := fun n hn r hr =>
      TransitiveModel.sUnion_mem (hGM n hn r hr)
    have hHDef : Definable3 M (fun n r y => y = H n r) := by
      have hEx : DefinablePred M (fun ρ =>
          ∃ s ∈ M, s = G (ρ 0) (ρ 1) ∧ ρ 2 = ZFSet.sUnion s) :=
        DefinablePred.ex ((hGDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
          (PureDelta0.isSUnion 0 3).toDefinablePred)
      exact hEx.of_iff fun ρ hρ =>
        ⟨fun ⟨s, _, hs, hy⟩ => by dsimp only [H]; rw [hy, hs],
         fun hy => ⟨G (ρ 0) (ρ 1), hGM _ (hρ 0) _ (hρ 1), rfl, hy⟩⟩
    let s := wfRecGraph H ZFSet.omega.{u}
    have hsM : s ∈ M := wfRecGraph_mem hHM hHDef hW
    have hStage : ∀ k : ℕ,
        wfRec H (zfNat.{u} k) ∈ poset.P ∧ wfRec H (zfNat.{u} k) ∈ N ∧
        (k = 0 → wfRec H (zfNat.{u} 0) = p) ∧
        (∀ m : ℕ, k = m + 1 →
          wfRec H (zfNat.{u} (m + 1)) ∈ apply enumD (zfNat.{u} m) ∧
          poset.Le (wfRec H (zfNat.{u} (m + 1))) (wfRec H (zfNat.{u} m))) := by
      intro k; induction k with
      | zero =>
        have hG0 : G (zfNat.{u} 0) (wfRecGraph H (zfNat.{u} 0)) = {p} := by
          ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton, zfNat]
          exact ⟨fun ⟨_, h⟩ => by
              rcases h with ⟨_, hq⟩ | ⟨k, hk, _⟩
              · exact hq
              · exact (ZFSet.notMem_empty _ hk).elim,
            fun hq => ⟨hq ▸ hpP, Or.inl ⟨trivial, hq⟩⟩⟩
        have h0 : wfRec H (zfNat.{u} 0) = p := by
          rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} 0) _) = p
          rw [hG0, ZFSet.sUnion_singleton]
        exact ⟨h0.symm ▸ hpP, h0.symm ▸ hpN, fun _ => h0, fun _ h => by omega⟩
      | succ m ih =>
        obtain ⟨hmP, hmN, _, _⟩ := ih
        have hDmIn : apply enumD (zfNat.{u} m) ∈ 𝒟 :=
          apply_mem_codomain hEnumSurj.1 (zfNat_mem_omega m)
        obtain ⟨hDmN, hDmSub, hDmDense⟩ := ZFSet.mem_sep.mp hDmIn
        obtain ⟨d₀, hd₀D, hd₀N, hd₀Le⟩ :=
          elemSubmodel_dense_witness hθM hθReg hEl.2.2 poset hPN hLeN hDmN hDmDense hmP hmN
        obtain ⟨ξ₀, hξ₀γ, hξ₀d₀⟩ := heSurj d₀ (hDmSub hd₀D)
        let S : Set Ordinal.{u} :=
          { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧
            q ∈ N ∧ q ∈ apply enumD (zfNat.{u} m) ∧ poset.Le q (wfRec H (zfNat.{u} m)) }
        obtain ⟨ξ, hξγ, hξrk, q₀, hq₀P, hξq₀, hq₀N, hq₀D, hq₀Le⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, d₀, hDmSub hd₀D, hξ₀d₀, hd₀N, hd₀D, hd₀Le⟩
        have hMin : ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e →
            ¬ (q' ∈ N ∧ q' ∈ apply enumD (zfNat.{u} m) ∧ poset.Le q' (wfRec H (zfNat.{u} m))) :=
          fun η hη q' hq' hηq' ⟨h1, h2, h3⟩ =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, q', hq', hηq', h1, h2, h3⟩
              (hξrk ▸ ZFSet.rank_lt_of_mem hη)
        have hGsucc : G (zfNat.{u} (m + 1)) (wfRecGraph H (zfNat.{u} (m + 1))) = {q₀} := by
          ext q; simp only [G, ZFSet.mem_sep, ZFSet.mem_singleton]
          have hne0 : zfNat.{u} (m + 1) ≠ ∅ := fun h =>
            ZFSet.notMem_empty (zfNat m) (h ▸ ZFSet.mem_insert _ _)
          have hDpair : ZFSet.pair (zfNat.{u} m) (apply enumD (zfNat.{u} m)) ∈ enumD :=
            pair_apply_mem (isFunction_of_isFunc hEnumSurj.1)
              ((dom_eq_of_isFunc hEnumSurj.1).symm ▸ zfNat_mem_omega m)
          constructor
          · rintro ⟨hqP, ⟨h0, _⟩ | ⟨k, hk, hkeq, prev, _, hkp, D, _, hkD, hqN, hqD, hqLe,
                ξ', hξ'γ, hξ'q, hMin'⟩⟩
            · exact (hne0 h0).elim
            · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega (m + 1)))
              have hjm : j = m := Nat.succ.inj (zfNat_injective hkeq.symm)
              subst j
              obtain ⟨k', _, hpk⟩ := mem_wfRecGraph.mp hkp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpk
              have hDeq : D = apply enumD (zfNat.{u} m) :=
                (isFunction_of_isFunc hEnumSurj.1).2 _ D _ hkD hDpair
              subst hDeq
              have hξEq : ξ' = ξ := by
                rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with
                  hlt | heq | hgt
                · exact (hMin ξ' hlt q hqP hξ'q ⟨hqN, hqD, hqLe⟩).elim
                · exact heq
                · exact (hMin' ξ hgt q₀ hq₀P hξq₀ ⟨hq₀N, hq₀D, hq₀Le⟩).elim
              subst hξEq
              exact (isFunction_of_isFunc heFunc).2 ξ' q q₀ hξ'q hξq₀
          · rintro rfl
            exact ⟨hq₀P, Or.inr ⟨zfNat m, ZFSet.mem_insert _ _, rfl, wfRec H (zfNat m),
              mem_ran.mpr ⟨zfNat m, mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩,
              mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩,
              apply enumD (zfNat m), mem_ran.mpr ⟨zfNat m, hDpair⟩, hDpair,
              hq₀N, hq₀D, hq₀Le, ξ, hξγ, hξq₀, hMin⟩⟩
        have hEq : wfRec H (zfNat.{u} (m + 1)) = q₀ := by
          rw [wfRec_eq]; change ZFSet.sUnion (G (zfNat.{u} (m + 1)) _) = q₀
          rw [hGsucc, ZFSet.sUnion_singleton]
        refine ⟨hEq.symm ▸ hq₀P, hEq.symm ▸ hq₀N, fun h => by omega, fun m' hm' => ?_⟩
        have hmm : m' = m := Nat.succ.inj hm'.symm
        subst hmm; exact ⟨hEq.symm ▸ hq₀D, hEq.symm ▸ hq₀Le⟩
    have hsFunc : ZFSet.IsFunc ZFSet.omega.{u} poset.P s := by
      refine ⟨fun pr hpr => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hkW, rfl⟩ := mem_wfRecGraph.mp hpr
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
        exact ZFSet.pair_mem_prod.mpr ⟨hkW, (hStage m).1⟩
      · refine ⟨wfRec H k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp'⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rfl
    have hsApp : ∀ m : ℕ, apply s (zfNat.{u} m) = wfRec H (zfNat.{u} m) := fun m =>
      apply_eq_of_mem (isFunction_of_isFunc hsFunc)
        (mem_wfRecGraph.mpr ⟨zfNat m, zfNat_mem_omega m, rfl⟩)
    obtain ⟨q, hqP, hqLe⟩ :=
      (isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed s hsM hsFunc fun m => by
        rw [hsApp (m + 1), hsApp m]; exact ((hStage (m + 1)).2.2.2 m rfl).2
    refine ⟨q, hqP, ?_, hqP, fun D hDN hDSub hDense r hrq => ?_⟩
    · have h0 := hqLe 0; rw [hsApp 0, (hStage 0).2.2.1 rfl] at h0; exact h0
    · obtain ⟨k, hkW, hkD⟩ := hEnumSurj.2 D (ZFSet.mem_sep.mpr ⟨hDN, hDSub, hDense⟩)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hkW
      have hDeq : D = apply enumD (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hEnumSurj.1) hkD).symm
      have hm1 := hqLe (m + 1)
      rw [hsApp (m + 1)] at hm1
      refine ⟨wfRec H (zfNat (m + 1)),
        ZFSet.mem_inter.mpr ⟨hDeq ▸ ((hStage (m + 1)).2.2.2 m rfl).1, (hStage (m + 1)).2.1⟩,
        r, hrq.mem_left, poset.le_refl r hrq.mem_left, hrq.trans hm1⟩

theorem isProperIn_of_isSigmaClosed (poset : ForcingPoset M) (hClosed : IsSigmaClosed M poset) :
    IsProperIn M poset :=
  isProperIn_of_isCountablyClosed poset ((isCountablyClosedIn_iff_isSigmaClosed poset).mpr hClosed)

end

end TopologyByExample.Forcing
