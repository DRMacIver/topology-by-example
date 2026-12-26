/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countable supports in Cohen forcing

For a countable set `S` the Cohen conditions with support in `S` form a countable set. A name which
assigns countably many Cohen conditions to the elements of a countable set only depends on countably
many coordinates.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Helper: `cohenPoset M I hIM` is countable in `M` whenever `I ∈ M` is countable in `M`. -/
theorem isCountableIn_cohenPoset_of_isCountableIn {I : ZFSet.{u}}
    (hIM : I ∈ M) (hICnt : IsCountableIn M I) :
    IsCountableIn M (cohenPoset M I hIM).P := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hICnt
  let posI := cohenPoset M I hIM
  let posW := cohenPoset M ZFSet.omega.{u} hW
  have hPI_to_PW : HasInjectionIn M posI.P posW.P := by
    let Φ := ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ posI.P ∧ q ∈ posW.P ∧
        (∀ z ∈ q, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair α k ∈ e ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
          z = ZFSet.pair (ZFSet.pair k m) b) ∧
        (∀ α ∈ I, ∀ m ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
          ZFSet.pair (ZFSet.pair α m) b ∈ p → ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair α k ∈ e →
          ZFSet.pair (ZFSet.pair k m) b ∈ q))
      (ZFSet.prod posI.P posW.P)
    have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
          ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
    have hIsPairPair (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p q, ρ 0 = ZFSet.pair p q ∧ p ∈ ρ 1 ∧ q ∈ ρ 2 ∧
            (∀ z ∈ q, ∃ α ∈ ρ 3, ∃ m ∈ ρ 4, ∃ b ∈ ρ 5, ∃ k ∈ ρ 4,
              ZFSet.pair α k ∈ ρ 6 ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
              z = ZFSet.pair (ZFSet.pair k m) b) ∧
            (∀ α ∈ ρ 3, ∀ m ∈ ρ 4, ∀ b ∈ ρ 5,
              ZFSet.pair (ZFSet.pair α m) b ∈ p → ∀ k ∈ ρ 4, ZFSet.pair α k ∈ ρ 6 →
              ZFSet.pair (ZFSet.pair k m) b ∈ q)) :=
        PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
            (PureDelta0.bex 10 ((PureDelta0.pair_mem 3 0 13).and
              ((hPairMem 3 2 1 6).and (hIsPairPair 0 2 1 4)))))))).and
           (PureDelta0.ball 5 (PureDelta0.ball 7 (PureDelta0.ball 9
            ((hPairMem 2 1 0 4).imp (PureDelta0.ball 9 ((PureDelta0.pair_mem 3 0 12).imp
              (hPairMem 0 2 1 4))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [posI.P, posW.P, I, ZFSet.omega.{u}, zfNat.{u} 2, e]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact posI.P_mem
          · exact posW.P_mem
          · exact hIM
          · exact hW
          · exact h2M
          · exact heM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem posI.P_mem posW.P_mem)
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun p hp => ?_⟩,
      fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
    · obtain ⟨hpM, hpSub, hpFn, k_fin, f_fin, hfM, hfI, hfS⟩ := (mem_cohenPoset_P hIM).mp hp
      let q := ZFSet.sep (fun z => ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
          ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair α k ∈ e ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p ∧
          z = ZFSet.pair (ZFSet.pair k m) b)
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (zfNat.{u} 2))
      have hqM : q ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ α ∈ ρ 1, ∃ m ∈ ρ 2, ∃ b ∈ ρ 3, ∃ k ∈ ρ 2,
              ZFSet.pair α k ∈ ρ 4 ∧ ZFSet.pair (ZFSet.pair α m) b ∈ ρ 5 ∧
              ρ 0 = ZFSet.pair (ZFSet.pair k m) b) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 5
            ((PureDelta0.pair_mem 3 0 8).and ((hPairMem 3 2 1 9).and (hIsPairPair 0 2 1 4))))))
        have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, zfNat.{u} 2, e, p]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) h2M)
      have hqFn : IsFunction q := by
        refine ⟨fun z hz => ?_, fun u b₁ b₂ h1' h2' => ?_⟩
        · obtain ⟨_, _, _, _, _, b, _, k, _, _, _, rfl⟩ := ZFSet.mem_sep.mp hz
          exact ⟨_, b, rfl⟩
        · obtain ⟨_, α₁, hα₁, m₁, hm₁, _, _, k₁, hk₁, hα₁k, h1p, heq1⟩ := ZFSet.mem_sep.mp h1'
          obtain ⟨_, α₂, hα₂, m₂, hm₂, _, _, k₂, hk₂, hα₂k, h2p, heq2⟩ := ZFSet.mem_sep.mp h2'
          obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp heq1
          obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp heq2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          have hαEq := heInj.2 α₁ hα₁ α₂ hα₂ k₁ hk₁ hα₁k hα₂k
          subst hαEq
          exact hpFn.2 _ _ _ h1p h2p
      have hDomqFin : IsFiniteIn M (dom q) := by
        -- `dom p ≃ dom q` via `(α, m) ↦ (e(α), m)`, so `k_fin ≃ dom p ≃ dom q`!
        let ψ := ZFSet.sep (fun pr => ∃ u v, pr = ZFSet.pair u v ∧
            ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
              u = ZFSet.pair α m ∧ v = ZFSet.pair k m ∧ ZFSet.pair α k ∈ e)
          (ZFSet.prod (dom p) (dom q))
        have hψM : ψ ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ u v, ρ 0 = ZFSet.pair u v ∧ ∃ α ∈ ρ 1, ∃ m ∈ ρ 2, ∃ k ∈ ρ 2,
                u = ZFSet.pair α m ∧ v = ZFSet.pair k m ∧ ZFSet.pair α k ∈ ρ 3) :=
            PureDelta0.bex_pair 0 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 6
              ((PureDelta0.isPair 2 1 4).and ((PureDelta0.isPair 0 1 3).and
                (PureDelta0.pair_mem 2 0 8))))))
          have hD1 := hRaw.toDefinable1 (M := M) [I, ZFSet.omega.{u}, e] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (dom_mem hpM) (dom_mem hqM))
        have hψFunc : ZFSet.IsFunc (dom p) (dom q) ψ := by
          refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun u hu => ?_⟩
          obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨huP, hb2⟩ := ZFSet.pair_mem_prod.mp (hpSub hub)
          obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp huP
          obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
          have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
          have hvDom : ZFSet.pair k m ∈ dom q := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hm⟩, hb2⟩,
              α, hα, m, hm, b, hb2, k, hkW, hαk, hub, rfl⟩⟩
          refine ⟨ZFSet.pair k m, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hvDom⟩, ZFSet.pair α m, ZFSet.pair k m, rfl,
              α, hα, m, hm, k, hkW, rfl, rfl, hαk⟩, fun v' hv' => ?_⟩
          obtain ⟨_, _, _, hp', α', _, m', _, k', _, hu', rfl, hα'k'⟩ := ZFSet.mem_sep.mp hv'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
          rw [(isFunction_of_isFunc heInj.1).2 α k' k hα'k' hαk]
        have hψBij : HasBijectionIn M (dom p) (dom q) := by
          refine ⟨ψ, hψM, ⟨hψFunc, fun u₁ _ u₂ _ v _ h1' h2' => ?_⟩, hψFunc, fun v hv => ?_⟩
          · obtain ⟨_, _, _, hp1, α₁, hα₁, m₁, _, k₁, hk₁, rfl, hv1, hα₁k⟩ := ZFSet.mem_sep.mp h1'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨_, _, _, hp2, α₂, hα₂, m₂, _, k₂, _, rfl, hv2, hα₂k⟩ := ZFSet.mem_sep.mp h2'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv1.symm.trans hv2)
            rw [heInj.2 α₁ hα₁ α₂ hα₂ k₁ hk₁ hα₁k hα₂k]
          · obtain ⟨b, hvb⟩ := mem_dom.mp hv
            obtain ⟨_, α, hα, m, hm, _, _, k, hk, hαk, hpab, hveq⟩ := ZFSet.mem_sep.mp hvb
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hveq
            have huDom : ZFSet.pair α m ∈ dom p := mem_dom.mpr ⟨b, hpab⟩
            exact ⟨ZFSet.pair α m, huDom, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huDom, hv⟩,
              ZFSet.pair α m, ZFSet.pair k m, rfl, α, hα, m, hm, k, hk, rfl, rfl, hαk⟩⟩
        exact ⟨k_fin, hasBijectionIn_trans (TransitiveModel.trans hW (zfNat_mem_omega k_fin))
          (dom_mem hpM) (dom_mem hqM) ⟨f_fin, hfM, hfI, hfS⟩ hψBij⟩
      have hqP : q ∈ posW.P := (mem_cohenPoset_P hW).mpr ⟨hqM, ZFSet.sep_subset, hqFn, hDomqFin⟩
      refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqP⟩, p, q, rfl, hp, hqP,
        fun z hz => (ZFSet.mem_sep.mp hz).2, fun α hα m hm b hb hpab k hk hαk =>
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hm⟩, hb⟩,
            α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, hp', _, _, h1', h2'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hz'
        obtain ⟨α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩ := h1' z hz'
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hm⟩, hb⟩,
          α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩
      · rintro ⟨_, α, hα, m, hm, b, hb, k, hk, hαk, hpab, rfl⟩
        exact h2' α hα m hm b hb hpab k hk hαk
    · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hp1Sub := ((mem_cohenPoset_P hIM).mp hp₁).2.1
      have hp2Sub := ((mem_cohenPoset_P hIM).mp hp₂).2.1
      ext z; constructor
      · intro hz
        obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp1Sub hz)
        obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
        have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
        obtain ⟨α', hα', m', _, b', _, k', _, hα'k', hp2', hzeq⟩ :=
          h2a _ (h1b α hα m hm b hb hz k hkW hαk)
        obtain ⟨hu', rfl⟩ := ZFSet.pair_inj.mp hzeq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        rw [heInj.2 α hα α' hα' k hkW hαk hα'k']; exact hp2'
      · intro hz
        obtain ⟨u, hu, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hp2Sub hz)
        obtain ⟨α, hα, m, hm, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨k, hαk, _⟩ := heInj.1.2 α hα
        have hkW := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαk)).2
        obtain ⟨α', hα', m', _, b', _, k', _, hα'k', hp1', hzeq⟩ :=
          h1a _ (h2b α hα m hm b hb hz k hkW hαk)
        obtain ⟨hu', rfl⟩ := ZFSet.pair_inj.mp hzeq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        rw [heInj.2 α hα α' hα' k hkW hαk hα'k']; exact hp1'
  exact hasInjectionIn_trans posI.P_mem posW.P_mem hW hPI_to_PW
    (hasInjectionIn_cohenPoset_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h))

/-- Helper: given a `poset`-name `τ` for an infinite subset of `ω` in `Add(ω, κ)`, the set of
coordinates `I ⊆ κ` mentioned by a nice-antichain map `F : ω → antichainsIn M poset` is countable
in `M`. -/
theorem cohenPoset_nice_support_countable {κ F : ZFSet.{u}} (hκM : κ ∈ M)
    (hFFuns : F ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (antichainsIn M (cohenPoset M κ hκM))) :
    let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
    I ∈ M ∧ IsCountableIn M I := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let poset := cohenPoset M κ hκM
  have hAntM := antichainsIn_mem poset
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hW hAntM).mp hFFuns
  have hccc := cohenPoset_hasCCC (M := M) hκM
  let I := ZFSet.sep (fun α => ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply F n,
    ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2, ZFSet.pair (ZFSet.pair α m) b ∈ p) κ
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  have hIM : I ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=α, 1=ω, 2=F, 3=2`
        ∃ n ∈ ρ 1, ∃ A ∈ ran (ρ 2), ZFSet.pair n A ∈ ρ 2 ∧ ∃ p ∈ A,
          ∃ m ∈ ρ 1, ∃ b ∈ ρ 3, ZFSet.pair (ZFSet.pair (ρ 0) m) b ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex 0 (PureDelta0.bex 4 (PureDelta0.bex 7 (hPairMem 5 1 0 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, F, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun hnW => ?_
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      constructor
      · rintro ⟨A, _, hnA, hrest⟩
        exact ((isFunction_of_isFunc hFFunc).2 n A _ hnA hnF) ▸ hrest
      · intro hrest; exact ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hnF, hrest⟩) hκM
  -- `U := ⋃_{n ∈ ω} apply F n` is countable, `D := ⋃_{p ∈ U} dom p` is countable, and `I` is a
  -- surjective image of `D` (or `I = ∅`)!
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hRanCnt : IsCountableIn M (ran F) :=
    isCountableIn_of_hasSurjectionIn (ran_mem hFM) hW ⟨F, hFM,
      ⟨fun z hz => let ⟨n, A, h⟩ := (isFunction_of_isFunc hFFunc).1 z hz
        h ▸ ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (hFFunc.1 (h ▸ hz))).1,
          mem_ran.mpr ⟨n, h ▸ hz⟩⟩,
       fun n hn => hFFunc.2 n hn⟩,
      fun A hA => let ⟨n, hnA⟩ := mem_ran.mp hA
        ⟨n, (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).1, hnA⟩⟩ (hasInjectionIn_refl hW)
  have hUCnt : IsCountableIn M U := isCountableIn_sUnion_of_isCountableIn (ran_mem hFM) hRanCnt
    fun A hA => by
      obtain ⟨n, hnA⟩ := mem_ran.mp hA
      have hAAnt := (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2
      obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hAAnt
      exact hccc A hAM hAnti
  -- `D := ⋃_{p ∈ U} dom p` via `mkFuncIn_mem` (or direct `sep` inside `κ × ω`).
  let D := ZFSet.sep (fun u => ∃ p ∈ U, u ∈ dom p) (ZFSet.prod κ ZFSet.omega.{u})
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ρ 0 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M) [U] (by simp [hUM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hκM hW)
  have hDCnt : IsCountableIn M D := by
    let Doms := ZFSet.sep (fun d => ∃ p ∈ U, d = dom p)
      (TransitiveModel.powersetIn M (ZFSet.prod κ ZFSet.omega.{u}))
    have hDomsM : Doms ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, (∀ u ∈ ρ 0, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
          (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
      have hD1 := hRaw.toDefinable1 (M := M) [U] (by simp [hUM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact exists_congr fun p => and_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun u => ⟨h1 u, h2 u⟩,
           fun h => h ▸ ⟨fun _ hu => hu, fun _ hu => hu⟩⟩)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hW))
    have hDomsCnt : IsCountableIn M Doms := by
      let Φ := ZFSet.sep (fun pr => ∃ p d, pr = ZFSet.pair p d ∧ p ∈ U ∧ d ∈ Doms ∧ d = dom p)
        (ZFSet.prod U Doms)
      have hΦM : Φ ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ p d, ρ 0 = ZFSet.pair p d ∧ p ∈ ρ 1 ∧ d ∈ ρ 2 ∧
              (∀ u ∈ d, u ∈ dom p) ∧ (∀ u ∈ dom p, u ∈ d)) :=
          PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
            ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
             (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
        have hD1 := hRaw.toDefinable1 (M := M) [U, Doms] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          refine exists_congr fun p => exists_congr fun d => and_congr_right fun _ =>
            and_congr_right fun _ => and_congr_right fun _ =>
            ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun u => ⟨h1 u, h2 u⟩,
             fun h => h ▸ ⟨fun _ hu => hu, fun _ hu => hu⟩⟩) (TransitiveModel.prod_mem hUM hDomsM)
      refine isCountableIn_of_hasSurjectionIn hDomsM hUM
        ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun p hp => ?_⟩, fun d hd => ?_⟩ hUCnt
      · obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hp
        obtain ⟨n, hnA⟩ := mem_ran.mp hAran
        have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
        obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
        have hdpD : dom p ∈ Doms := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mpr
            ⟨dom_mem hpM, fun u hu => let ⟨b, hub⟩ := mem_dom.mp hu
              (ZFSet.pair_mem_prod.mp (hpSub hub)).1⟩, p, hp, rfl⟩
        refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdpD⟩,
          p, dom p, rfl, hp, hdpD, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, hp', _, _, rfl⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; rfl
      · obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨p, hpU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hd⟩,
          p, dom p, rfl, hpU, hd, rfl⟩⟩
    have hDEq : D = ZFSet.sUnion Doms := by
      ext u; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨huP, p, hpU, hup⟩
        obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
        obtain ⟨n, hnA⟩ := mem_ran.mp hAran
        have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
        obtain ⟨hpM, hpSub, _, _⟩ := (mem_cohenPoset_P hκM).mp hpP
        exact ⟨dom p, ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mpr
            ⟨dom_mem hpM, fun v hv => let ⟨b, hvb⟩ := mem_dom.mp hv
              (ZFSet.pair_mem_prod.mp (hpSub hvb)).1⟩, p, hpU, rfl⟩, hup⟩
      · rintro ⟨d, hd, hud⟩
        obtain ⟨hdP, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
        exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hW)).mp hdP).2 hud,
          p, hpU, hud⟩
    rw [hDEq]
    refine isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => ?_
    obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
    obtain ⟨n, hnA⟩ := mem_ran.mp hAran
    have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
    obtain ⟨k, f, hfM, hfI, hfS⟩ := ((mem_cohenPoset_P hκM).mp hpP).2.2.2
    have hInv := hasBijectionIn_symm (TransitiveModel.trans hW (zfNat_mem_omega k))
      (dom_mem (TransitiveModel.trans hUM hpU)) ⟨f, hfM, hfI, hfS⟩
    obtain ⟨g, hgM, hgI, _⟩ := hInv
    exact hasInjectionIn_trans (dom_mem (TransitiveModel.trans hUM hpU))
      (TransitiveModel.trans hW (zfNat_mem_omega k)) hW ⟨g, hgM, hgI⟩
      (hasInjectionIn_of_subset (TransitiveModel.trans hW (zfNat_mem_omega k))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k)))
  -- Project `D ↠ I` via `(α, m) ↦ α`.
  refine ⟨hIM, ?_⟩
  let proj := ZFSet.sep (fun pr => ∃ u α, pr = ZFSet.pair u α ∧ u ∈ D ∧ α ∈ I ∧
      ∃ m ∈ ZFSet.omega.{u}, u = ZFSet.pair α m) (ZFSet.prod D I)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u α, ρ 0 = ZFSet.pair u α ∧ u ∈ ρ 1 ∧ α ∈ ρ 2 ∧ ∃ m ∈ ρ 3, u = ZFSet.pair α m) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [D, I, ZFSet.omega.{u}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hIM)
  have hSurj : HasSurjectionIn M D I := by
    refine ⟨proj, hProjM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun u hu => ?_⟩, fun α hα => ?_⟩
    · obtain ⟨huP, p, hpU, hup⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨α, hακ, m, hmW, rfl⟩ := ZFSet.mem_prod.mp huP
      obtain ⟨A, hAran, hpA⟩ := ZFSet.mem_sUnion.mp hpU
      obtain ⟨n, hnA⟩ := mem_ran.mp hAran
      have hnW := (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).1
      have hAEq : A = apply F n := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hnA).symm
      have hpP := ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hnA)).2).2.1 hpA
      obtain ⟨b, hub⟩ := mem_dom.mp hup
      have hb2 := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hκM).mp hpP).2.1 hub)).2
      have hαI : α ∈ I := ZFSet.mem_sep.mpr ⟨hακ, n, hnW, p, hAEq ▸ hpA, m, hmW, b, hb2, hub⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hαI⟩,
        ZFSet.pair α m, α, rfl, hu, hαI, m, hmW, rfl⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, hp', _, _, m', _, hu'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact (ZFSet.pair_inj.mp hu').1.symm
    · obtain ⟨hακ, n, hnW, p, hpFn, m, hmW, b, _, hmem⟩ := ZFSet.mem_sep.mp hα
      have hnF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hnW)
      have hpU : p ∈ U := ZFSet.mem_sUnion.mpr ⟨apply F n, mem_ran.mpr ⟨n, hnF⟩, hpFn⟩
      have huD : ZFSet.pair α m ∈ D := ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hακ, hmW⟩, p, hpU, mem_dom.mpr ⟨b, hmem⟩⟩
      exact ⟨ZFSet.pair α m, huD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨huD, hα⟩,
        ZFSet.pair α m, α, rfl, huD, hα, m, hmW, rfl⟩⟩
  exact isCountableIn_of_hasSurjectionIn hIM hDM hSurj hDCnt

end TopologyByExample.Forcing
