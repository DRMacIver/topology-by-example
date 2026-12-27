/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# A poset which avoids a ladder system

For a ladder system on `ω₁` a condition is a pair `(a, F)` of a finite set of countable ordinals and
a finite set of countable limit ordinals. A stronger condition adds to `a` no member of a ladder at
a point of `F`. The poset has size at most `ℵ₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section MAClubGuessing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `A ∈ M` injects into `ω₁^M`, then `finSubsetsIn M A` injects into `ω₁^M` (embedding
`s ↦ { ((x, 0), 1) | x ∈ s } ∈ (Add(ω, A)).P`). -/
private theorem hasInjectionIn_finSubsetsIn_aleph1 {A : ZFSet.{u}} (hAM : A ∈ M)
    (hAInj : HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M (finSubsetsIn M A) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFsM := finSubsetsIn_mem hAM
  let posA := cohenPoset M A hAM
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
    (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
      ⟨fun ⟨z, hz, heq⟩ => by simpa only using heq ▸ hz,
       fun h => ⟨_, h, rfl⟩⟩
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSubsetsIn M A, ∃ p ∈ posA.P, pr = ZFSet.pair s p ∧
      (∀ x ∈ s, ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1) ∈ p) ∧
      (∀ z ∈ p, ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1)))
    (ZFSet.prod (finSubsetsIn M A) posA.P)
  have hΦM : Φ ∈ M := by
    -- Env: `0=pr, 1=finSub, 2=posA.P, 3=∅, 4=1`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair s p ∧
          (∀ x ∈ s, ZFSet.pair (ZFSet.pair x (ρ 3)) (ρ 4) ∈ p) ∧
          (∀ z ∈ p, ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x (ρ 3)) (ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 1 (hPM 0 6 7 1)).and
         (PureDelta0.ball 0 (PureDelta0.bex 2 (hPP 0 7 8 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSubsetsIn M A, posA.P, ∅, zfNat.{u} 1]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hFsM
        · exact posA.P_mem
        · exact h0M
        · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFsM posA.P_mem)
  have hFsToPosA : HasInjectionIn M (finSubsetsIn M A) posA.P := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun s₁ hs₁ s₂ hs₂ p _ h1 h2 => ?_⟩
    · obtain ⟨hsM, hsSub, hsFin⟩ := (mem_finSubsetsIn hAM).mp hs
      let p := ZFSet.sep (fun z => ∃ x ∈ s, z = ZFSet.pair (ZFSet.pair x ∅) (zfNat.{u} 1))
        (ZFSet.prod (ZFSet.prod A ZFSet.omega.{u}) (zfNat.{u} 2))
      have hpM : p ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ x ∈ ρ 1, ρ 0 = ZFSet.pair (ZFSet.pair x (ρ 2)) (ρ 3)) :=
          PureDelta0.bex 1 (hPP 0 3 4 1)
        have hD1 := hRaw.toDefinable1 (M := M) [s, ∅, zfNat.{u} 1] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem hAM hW) h2M)
      have hpFn : IsFunction p := ⟨fun z hz => by
          obtain ⟨_, x, _, rfl⟩ := ZFSet.mem_sep.mp hz; exact ⟨ZFSet.pair x ∅, zfNat 1, rfl⟩,
        fun u b₁ b₂ hb1 hb2 => by
          obtain ⟨_, _, _, h1⟩ := ZFSet.mem_sep.mp hb1
          obtain ⟨_, _, _, h2⟩ := ZFSet.mem_sep.mp hb2
          exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm⟩
      have hpFin : IsFiniteIn M (dom p) := by
        obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hsFin
        let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom p, pr = ZFSet.pair i u ∧
            ∃ x ∈ s, ZFSet.pair i x ∈ g ∧ u = ZFSet.pair x ∅)
          (ZFSet.prod (zfNat.{u} k) (dom p))
        have hg'M : g' ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ x ∈ ρ 3,
                ZFSet.pair i x ∈ ρ 4 ∧ u = ZFSet.pair x (ρ 5)) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 0 8 1)))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom p, s, g, ∅] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hpM
            · exact hsM
            · exact hgM
            · exact h0M)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ])
            (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hpM))
        have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom p) g' := by
          refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
          obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
          have hxs : x ∈ s := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
          have huP : ZFSet.pair x ∅ ∈ dom p := mem_dom.mpr ⟨zfNat 1, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsSub hxs, ZFSet.omega_zero⟩,
              zfNat_mem_iff.mpr (by omega)⟩, x, hxs, rfl⟩⟩
          refine ⟨ZFSet.pair x ∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huP⟩,
            i, hi, ZFSet.pair x ∅, huP, rfl, x, hxs, hix, rfl⟩, fun u' hu' => ?_⟩
          obtain ⟨_, _, _, _, _, hp', x', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [(isFunction_of_isFunc hgInj.1).2 i x' x hix' hix]
        refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
          ⟨hg'Func, fun u hu => ?_⟩⟩
        · obtain ⟨_, _, _, _, _, hp1, x₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
          obtain ⟨_, _, _, _, _, hp2, x₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
          exact hgInj.2 i₁ hi₁ i₂ hi₂ x₁ (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 hg2
        · obtain ⟨b, hub⟩ := mem_dom.mp hu
          obtain ⟨_, x, hxs, hpeq⟩ := ZFSet.mem_sep.mp hub
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨i, hi, hix⟩ := hgSurj.2 x hxs
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
            i, hi, ZFSet.pair x ∅, hu, rfl, x, hxs, hix, rfl⟩⟩
      have hpP : p ∈ posA.P := (mem_cohenPoset_P hAM).mpr ⟨hpM, ZFSet.sep_subset, hpFn, hpFin⟩
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hpP⟩, s, hs, p, hpP, rfl,
        fun x hx => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hsSub hx, ZFSet.omega_zero⟩, zfNat_mem_iff.mpr (by omega)⟩,
          x, hx, rfl⟩,
        fun z hz => (ZFSet.mem_sep.mp hz).2⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpEq, h1, h2⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      ext z; rw [ZFSet.mem_sep]; constructor
      · intro hz; exact ⟨((mem_cohenPoset_P hAM).mp hp'P).2.1 hz, h2 z hz⟩
      · rintro ⟨_, x, hx, rfl⟩; exact h1 x hx
    · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      ext x; constructor
      · intro hx
        obtain ⟨x', hx', hEq⟩ := h2b _ (h1a x hx)
        obtain ⟨h1', _⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp h1').1 ▸ hx'
      · intro hx
        obtain ⟨x', hx', hEq⟩ := h1b _ (h2a x hx)
        obtain ⟨h1', _⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp h1').1 ▸ hx'
  exact hasInjectionIn_trans hFsM posA.P_mem aleph1In_mem hFsToPosA
    (hasInjectionIn_trans posA.P_mem (cohenPoset M (aleph1In M) aleph1In_mem).P_mem aleph1In_mem
      (hasInjectionIn_cohenPoset_of_hasInjectionIn hAM aleph1In_mem hAInj)
      (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)))

/-- The set of limit ordinals below `ω₁^M`. -/
def limAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep IsLimitOrdinal (aleph1In M)

theorem limAleph1In_mem : limAleph1In M ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧ ∀ β ∈ ρ 0, ∃ γ ∈ ρ 0, γ = insert β β) :=
    (PureDelta0.isEmpty 0).not.and (PureDelta0.ball 0 (PureDelta0.bex 1 (PureDelta0.isSucc 1 0)))
  have hD1 := hRaw.toDefinable1 (M := M) [] (fun _ h => by simp only [List.not_mem_nil] at h)
  have hEq : limAleph1In M = ZFSet.sep (fun α => α ≠ ∅ ∧ ∀ β ∈ α, ∃ γ ∈ α, γ = insert β β)
      (aleph1In M) := by
    ext α; simp only [limAleph1In, ZFSet.mem_sep, IsLimitOrdinal]
    refine and_congr_right fun hα => ⟨fun ⟨_, hne, hsucc⟩ =>
      ⟨hne, fun β hβ => ⟨insert β β, hsucc β hβ, rfl⟩⟩,
      fun ⟨hne, hsucc⟩ => ⟨isOrdinal_aleph1In.mem hα, hne,
        fun β hβ => let ⟨γ, hγ, heq⟩ := hsucc β hβ; heq ▸ hγ⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero]) aleph1In_mem

/-- If `L ∈ M` gives a ladder `apply L α` at each limit ordinal `α < ω₁^M`, then some function
`L' : limAleph1In M → funsIn M ω ω₁^M` in `M` has the same ladders. -/
theorem normalize_ladder_system {L : ZFSet.{u}} (hLM : L ∈ M)
    (hL : ∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α)) :
    ∃ L' ∈ M, ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L' ∧
      ∀ α ∈ limAleph1In M, apply L' α = apply L α := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFW1M := TransitiveModel.funsIn_mem hW h1M
  let L' := ZFSet.sep (fun pr => ∃ α ∈ limAleph1In M,
      ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M), pr = ZFSet.pair α f ∧
        (∀ z ∈ f, ∃ y ∈ ran L, ZFSet.pair α y ∈ L ∧ z ∈ y) ∧
        (∀ y ∈ ran L, ZFSet.pair α y ∈ L → ∀ z ∈ y, z ∈ f))
    (ZFSet.prod (limAleph1In M) (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)))
  have hL'M : L' ∈ M := by
    -- Env: `0=pr, 1=Lim1, 2=FW1, 3=L`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair α f ∧
          (∀ z ∈ f, ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ z ∈ y) ∧
          (∀ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 → ∀ z ∈ y, z ∈ f)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex_ran 6 ((PureDelta0.pair_mem 3 0 7).and
          (PureDelta0.mem 1 0)))).and
         (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 2 0 6).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [limAleph1In M, TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M), L] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact limAleph1In_mem
        · exact hFW1M
        · exact hLM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem limAleph1In_mem hFW1M)
  have hAppIff : ∀ α f, ((∀ z ∈ f, ∃ y ∈ ran L, ZFSet.pair α y ∈ L ∧ z ∈ y) ∧
      (∀ y ∈ ran L, ZFSet.pair α y ∈ L → ∀ z ∈ y, z ∈ f)) ↔ f = apply L α := fun α f => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
      · intro hz; obtain ⟨y, hyr, hαy, hzy⟩ := h1 z hz
        exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hαy⟩, hzy⟩
      · rintro ⟨y, hysep, hzy⟩; obtain ⟨hyr, hαy⟩ := ZFSet.mem_sep.mp hysep
        exact h2 y hyr hαy z hzy
    · rintro rfl; refine ⟨fun z hz => ?_, fun y hyr hαy z hzy => ?_⟩
      · obtain ⟨y, hysep, hzy⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hyr, hαy⟩ := ZFSet.mem_sep.mp hysep; exact ⟨y, hyr, hαy, hzy⟩
      · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hαy⟩, hzy⟩
  have hL'Func : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L' := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨hα1, hαLim⟩ := ZFSet.mem_sep.mp hα
    have hLad := hL α hα1 hαLim
    have hfIn : apply L α ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) :=
      (TransitiveModel.mem_funsIn hW h1M).mpr
        ⟨apply_mem hLM (TransitiveModel.trans h1M hα1),
         fun z hz => by
           obtain ⟨n, hn, β, hβ, rfl⟩ := ZFSet.mem_prod.mp (hLad.2.1.1 hz)
           exact ZFSet.pair_mem_prod.mpr ⟨hn, isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
         hLad.2.1.2⟩
    refine ⟨apply L α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hfIn⟩,
      α, hα, apply L α, hfIn, rfl, (hAppIff α (apply L α)).mpr rfl⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (hAppIff α f').mp ⟨h1, h2⟩
  refine ⟨L', hL'M, hL'Func, fun α hα => ?_⟩
  obtain ⟨f, hαf, _⟩ := hL'Func.2 α hα
  obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hαf
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact (apply_eq_of_mem (isFunction_of_isFunc hL'Func) hαf).trans ((hAppIff α f).mp ⟨h1, h2⟩)

/-- The ladder-avoiding forcing poset `P(L)` for a normalized ladder system
`L : limAleph1In M → funsIn M ω ω₁^M`. Conditions are `(a, F) ∈ [ω₁]^{<ω} × [Lim(ω₁)]^{<ω}`, ordered
by `(a', F') ≤ (a, F)` iff `a ⊆ a'`, `F ⊆ F'`, and no element of `a' \ a` lies in `ran (L(α))` for
any `α ∈ F`. -/
def ladderAvoidPoset (M : Set ZFSet.{u}) [TransitiveModel M] {L : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L) : ForcingPoset M where
  P := ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M))
  le := ZFSet.sep (fun pr =>
      ∃ a' ∈ finSubsetsIn M (aleph1In M), ∃ F' ∈ finSubsetsIn M (limAleph1In M),
      ∃ a ∈ finSubsetsIn M (aleph1In M), ∃ F ∈ finSubsetsIn M (limAleph1In M),
        pr = ZFSet.pair (ZFSet.pair a' F') (ZFSet.pair a F) ∧
        a ⊆ a' ∧ F ⊆ F' ∧
        ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n ξ ∉ apply L α)
    (ZFSet.prod (ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M)))
      (ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M))))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSubsetsIn_mem aleph1In_mem)
    (finSubsetsIn_mem limAleph1In_mem)
  le_mem := by
    have hF1 := finSubsetsIn_mem (M := M) aleph1In_mem
    have hFL := finSubsetsIn_mem (M := M) limAleph1In_mem
    have hPM := TransitiveModel.prod_mem hF1 hFL
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    -- Env: `0=pr, 1=F1, 2=FL, 3=L, 4=P, 5=ω`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ a' ∈ ρ 1, ∃ F' ∈ ρ 2, p' = ZFSet.pair a' F' ∧
          ∃ a ∈ ρ 1, ∃ F ∈ ρ 2, p = ZFSet.pair a F ∧
          (∀ ξ ∈ a, ξ ∈ a') ∧ (∀ α ∈ F, α ∈ F') ∧
          ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ f ∈ ran (ρ 3), ZFSet.pair α f ∈ ρ 3 →
            ∀ n ∈ ρ 5, ZFSet.pair n ξ ∉ f) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball 3 ((PureDelta0.mem 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 1 0 12).imp
                  (PureDelta0.ball 14 (PureDelta0.pair_mem 0 3 1).not))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [finSubsetsIn M (aleph1In M), finSubsetsIn M (limAleph1In M), L,
       ZFSet.prod (finSubsetsIn M (aleph1In M)) (finSubsetsIn M (limAleph1In M)), ZFSet.omega]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hF1
        · exact hFL
        · exact hLM
        · exact hPM
        · exact hW)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨p', _, p, _, hpr, a', ha', F', hF', hp', a, ha, F, hF, hp, haa, hFF, hAv⟩
        refine ⟨a', ha', F', hF', a, ha, F, hF, hp' ▸ hp ▸ hpr, haa, hFF,
          fun ξ hξa' hξa α hαF n hnW => ?_⟩
        have hαLim := ((mem_finSubsetsIn limAleph1In_mem).mp hF).2.1 hαF
        have hPairL := pair_apply_mem (isFunction_of_isFunc hLFunc)
          ((dom_eq_of_isFunc hLFunc).symm ▸ hαLim)
        exact hAv ξ hξa' hξa α hαF (apply L α) (mem_ran.mpr ⟨α, hPairL⟩) hPairL n hnW
      · rintro ⟨a', ha', F', hF', a, ha, F, hF, hpr, haa, hFF, hAv⟩
        refine ⟨ZFSet.pair a' F', ZFSet.pair_mem_prod.mpr ⟨ha', hF'⟩,
          ZFSet.pair a F, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩, hpr,
          a', ha', F', hF', rfl, a, ha, F, hF, rfl, haa, hFF,
          fun ξ hξa' hξa α hαF f _ hαf n hnW => ?_⟩
        rw [← apply_eq_of_mem (isFunction_of_isFunc hLFunc) hαf]
        exact hAv ξ hξa' hξa α hαF n hnW)
      (TransitiveModel.prod_mem hPM hPM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨(mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩,
     (mem_finSubsetsIn limAleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩
  le_refl p hp := by
    obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, a, ha, F, hF, a, ha, F, hF, rfl,
      fun _ h => h, fun _ h => h, fun _ h hnot => (hnot h).elim⟩
  le_trans p q r hpq hqr := by
    obtain ⟨_, a'', ha'', F'', hF'', a', ha', F', hF', h1, haa1, hFF1, hAv1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨_, a'2, _, F'2, _, a, ha, F, hF, h2, haa2, hFF2, hAv2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, h1r⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨h2l, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1r.symm.trans h2l)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha'', hF''⟩, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩⟩,
      a'', ha'', F'', hF'', a, ha, F, hF, rfl,
      fun ξ hξ => haa1 (haa2 hξ), fun α hα => hFF1 (hFF2 hα), fun ξ hξa'' hξa α hαF n hnW => ?_⟩
    by_cases hξa' : ξ ∈ a'
    · exact hAv2 ξ hξa' hξa α hαF n hnW
    · exact hAv1 ξ hξa'' hξa' α (hFF2 hαF) n hnW
  le_one p hp := by
    obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp hp
    have h01 : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (aleph1In M) :=
      (mem_finSubsetsIn aleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have h0L : (∅ : ZFSet.{u}) ∈ finSubsetsIn M (limAleph1In M) :=
      (mem_finSubsetsIn limAleph1In_mem).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h01, h0L⟩⟩,
      a, ha, F, hF, ∅, h01, ∅, h0L, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _,
      fun _ _ _ α hα => (ZFSet.notMem_empty _ hα).elim⟩

theorem ladderAvoidPoset_le_iff {L a' F' a F : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (ha' : a' ∈ finSubsetsIn M (aleph1In M)) (hF' : F' ∈ finSubsetsIn M (limAleph1In M))
    (ha : a ∈ finSubsetsIn M (aleph1In M)) (hF : F ∈ finSubsetsIn M (limAleph1In M)) :
    (ladderAvoidPoset M hLM hLFunc).Le (ZFSet.pair a' F') (ZFSet.pair a F) ↔
      a ⊆ a' ∧ F ⊆ F' ∧
        ∀ ξ ∈ a', ξ ∉ a → ∀ α ∈ F, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n ξ ∉ apply L α := by
  rw [ForcingPoset.Le]; simp only [ladderAvoidPoset]
  constructor
  · intro hle
    obtain ⟨_, a'1, _, F'1, _, a1, _, F1, _, hEq, haa, hFF, hAv⟩ := ZFSet.mem_sep.mp hle
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨haa, hFF, hAv⟩
  · rintro ⟨haa, hFF, hAv⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ha', hF'⟩, ZFSet.pair_mem_prod.mpr ⟨ha, hF⟩⟩,
      a', ha', F', hF', a, ha, F, hF, rfl, haa, hFF, hAv⟩

/-- `|ladderAvoidPoset| ≤ ℵ₁` inside `M`. -/
theorem ladderAvoidPoset_P_inj {L : ZFSet.{u}} (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L) :
    HasInjectionIn M (ladderAvoidPoset M hLM hLFunc).P (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hF1M := finSubsetsIn_mem (M := M) h1M
  have hFLM := finSubsetsIn_mem (M := M) limAleph1In_mem
  exact hasInjectionIn_trans (TransitiveModel.prod_mem hF1M hFLM)
    (TransitiveModel.prod_mem h1M h1M) h1M
    (hasInjectionIn_prod_map hF1M hFLM h1M h1M
      (hasInjectionIn_finSubsetsIn_aleph1 h1M (hasInjectionIn_refl h1M))
      (hasInjectionIn_finSubsetsIn_aleph1 limAleph1In_mem
        (hasInjectionIn_of_subset limAleph1In_mem ZFSet.sep_subset)))
    (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))

end MAClubGuessing

end TopologyByExample.Forcing
