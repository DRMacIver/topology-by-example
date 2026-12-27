/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Conditions for all clubs at once

For a transitive model `M` we define the finite partial functions which assign to a pair of a club
of `ω₁` and a natural number two finite sets of triples for that club. Under GCH there are at most
`ℵ₂` of them. Let `B ∈ M` be a tower. The numbers which lie in basic sets of both sides of such a
function at one coordinate form a set in `M`, and so do the numbers which lie in basic sets of
opposite sides of two such functions at a common coordinate.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Absoluteness of `nsvPosetP` between transitive models `M ⊆ N` sharing the same `ω₁`. -/
theorem nsvPosetP_eq_of_aleph1_eq {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) (h1Eq : aleph1In N = aleph1In M)
    {A C : ZFSet.{u}} (hCM : C ∈ M) :
    nsvPosetP N A C = nsvPosetP M A C := by
  have hTrEq : nsvTriplesIn N C = nsvTriplesIn M C := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  unfold nsvPosetP
  rw [hTrEq, finSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hCM)]

/-- The set of clubs in `ω₁^M` inside `M`. -/
def clubsIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun C => IsClubIn M C) (TransitiveModel.powersetIn M (aleph1In M))

theorem mem_clubsIn {C : ZFSet.{u}} :
    C ∈ clubsIn M ↔ C ∈ M ∧ IsClubIn M C := by
  unfold clubsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn aleph1In_mem]
  exact ⟨fun ⟨⟨hM, _⟩, hC⟩ => ⟨hM, hC⟩, fun ⟨hM, hC⟩ => ⟨⟨hM, hC.1⟩, hC⟩⟩

theorem clubsIn_mem : clubsIn M ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ⊆ ρ 1 ∧ (∀ α ∈ ρ 1, ∃ β ∈ ρ 0, α ∈ β) ∧
      ∀ α ∈ ρ 1, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ ρ 0, β ∈ γ ∧ γ ∈ α) → α ∈ ρ 0) :=
    (PureDelta0.subset 0 1).and
      ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0))).and
       (PureDelta0.ball 1 ((PureDelta0.isEmpty 0).not.imp
        ((PureDelta0.ball 0 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and
          (PureDelta0.mem 0 2)))).imp (PureDelta0.mem 0 1)))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, IsClubIn, IsClubInAt])
    (TransitiveModel.powersetIn_mem h1M)

/-- Index set `Clubs(M) × ω` for the finite-support NSV product. -/
def nsvProdIdx (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (clubsIn M) ZFSet.omega

theorem nsvProdIdx_mem : nsvProdIdx M ∈ M :=
  TransitiveModel.prod_mem clubsIn_mem TransitiveModel.omega_mem

/-- The set `(ω₁^M × ω₁^M) × ω` of all triples. -/
def nsvAllTriples (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega

/-- Universal domain of raw NSV condition pairs `(F₀, F₁)` of finite sets of triples in `M`. -/
def nsvAllConds (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (finSubsetsIn M (nsvAllTriples M)) (finSubsetsIn M (nsvAllTriples M))

theorem nsvAllTriples_mem : nsvAllTriples M ∈ M :=
  TransitiveModel.prod_mem (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    TransitiveModel.omega_mem

theorem nsvAllConds_mem : nsvAllConds M ∈ M :=
  TransitiveModel.prod_mem (finSubsetsIn_mem nsvAllTriples_mem)
    (finSubsetsIn_mem nsvAllTriples_mem)

/-- Raw ground-model conditions of the finite-support product `∏_{(C, n) ∈ Clubs(M) × ω} P(_, C)`:
finite partial functions `q : (Clubs(M) × ω) ⇀ nsvAllConds M` whose value `(F₀, F₁)` at `(C, n)`
consists of subsets of `nsvTriplesIn M C`. -/
def nsvProdRaw (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
      ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C)
    (finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M))

theorem mem_nsvProdRaw {q : ZFSet.{u}} :
    q ∈ nsvProdRaw M ↔
      q ∈ finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M) ∧
      ∀ i ∈ dom q, ∀ C n, i = ZFSet.pair C n →
        ∀ F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
          F₀ ⊆ nsvTriplesIn M C ∧ F₁ ⊆ nsvTriplesIn M C := by
  unfold nsvProdRaw; exact ZFSet.mem_sep

theorem nsvProdRaw_mem : nsvProdRaw M ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- `t ∈ nsvTriplesIn M C` in env `0=t, 1=C, 2=ω₁, 3=ω`:
  have hIsTr : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ 2, ∃ α ∈ ρ 2, ∃ k ∈ ρ 3,
        (∃ p ∈ ρ 0, ∃ u ∈ p, ρ 0 = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
        ξ ∈ α ∧ ∀ β ∈ ρ 1, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) :=
    PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
       ((PureDelta0.mem 2 1).and (PureDelta0.ball 4
         ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).not)))))
  -- Outer env: `0=q, 1=ω₁, 2=ω`.
  -- Inside `∀ p ∈ q, ∀ i v, p = (i, v) → ∀ C n, i = (C, n) → ∀ F₀ F₁, v = (F₀, F₁) → ...`:
  -- Depth 7: `0=F₁, 1=F₀, 2=n, 3=C, 4=v, 5=i, 6=p, 7=q, 8=ω₁, 9=ω`.
  let idxTr : ℕ → ℕ | 0 => 0 | 1 => 4 | 2 => 9 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.ball 0 (PureDelta0.ball_pair 0 (PureDelta0.ball_pair 1 (PureDelta0.ball_pair 2
      ((PureDelta0.ball 1 (hIsTr.reindex idxTr)).and
       (PureDelta0.ball 0 (hIsTr.reindex idxTr))))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hTrIff : ∀ C t, (∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      (∃ p ∈ t, ∃ u ∈ p, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
      ξ ∈ α ∧ ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) ↔ t ∈ nsvTriplesIn M C := fun C t => by
    rw [mem_nsvTriplesIn]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun α =>
      and_congr_right fun _ => exists_congr fun k => and_congr_right fun _ =>
      and_congr ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
        fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
          ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩ Iff.rfl
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idxTr, hTrIff]
    constructor
    · intro h i _ C n hi F₀ F₁ hpair
      exact h (ZFSet.pair i (ZFSet.pair F₀ F₁)) hpair i (ZFSet.pair F₀ F₁) rfl C n hi F₀ F₁ rfl
    · intro h p hp i v hpEq C n hi F₀ F₁ hvEq
      exact h i (mem_dom.mpr ⟨v, hpEq ▸ hp⟩) C n hi F₀ F₁ (hvEq ▸ hpEq ▸ hp))
    (finPartialFunsIn_mem nsvProdIdx_mem nsvAllConds_mem)

/-- Under `GCHIn M`, `nsvProdRaw M` injects into `ω₂^M`. -/
theorem hasInjectionIn_nsvProdRaw_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (nsvProdRaw M) (aleph2In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hClubsTo2 : HasInjectionIn M (clubsIn M) (aleph2In M) :=
    hasInjectionIn_trans clubsIn_mem (TransitiveModel.powersetIn_mem h1M) h2M
      (hasInjectionIn_of_subset clubsIn_mem ZFSet.sep_subset)
      (hGCH (aleph1In M) h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  have hIdxTo2 : HasInjectionIn M (nsvProdIdx M) (aleph2In M) :=
    hasInjectionIn_trans nsvProdIdx_mem (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map clubsIn_mem hW h2M h2M hClubsTo2
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2)))
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hTrTo1 : HasInjectionIn M (nsvAllTriples M) (aleph1In M) :=
    hasInjectionIn_trans nsvAllTriples_mem (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h1M h1M) hW h1M h1M
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  have hFinTrTo1 : HasInjectionIn M (finSubsetsIn M (nsvAllTriples M)) (aleph1In M) :=
    hasInjectionIn_finSubsetsIn nsvAllTriples_mem h1M isCardinalIn_aleph1In
      omega_subset_aleph1In hTrTo1
  have hCondTo2 : HasInjectionIn M (nsvAllConds M) (aleph2In M) :=
    hasInjectionIn_trans nsvAllConds_mem h1M h2M
      (hasInjectionIn_trans nsvAllConds_mem (TransitiveModel.prod_mem h1M h1M) h1M
        (hasInjectionIn_prod_map (finSubsetsIn_mem nsvAllTriples_mem)
          (finSubsetsIn_mem nsvAllTriples_mem) h1M h1M hFinTrTo1 hFinTrTo1)
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In))
      (hasInjectionIn_of_subset h1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  -- Embed `nsvProdRaw M ⊆ finPartialFunsIn M (nsvProdIdx M) (nsvAllConds M)` into `finSeqs ω₂`.
  let B := ZFSet.prod (nsvProdIdx M) (nsvAllConds M)
  have hBM : B ∈ M := TransitiveModel.prod_mem nsvProdIdx_mem nsvAllConds_mem
  have hBTo2 : HasInjectionIn M B (aleph2In M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map nsvProdIdx_mem nsvAllConds_mem h2M h2M hIdxTo2 hCondTo2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  have hRawSubFin : nsvProdRaw M ⊆ finSubsetsIn M B := fun q hq => by
    obtain ⟨hqM, hqSub, hqFn, hqDomFin⟩ :=
      (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp (mem_nsvProdRaw.mp hq).1
    obtain ⟨k, e, heM, heBij⟩ := hqDomFin
    have hSurj : HasSurjectionIn M (zfNat.{u} k) q := by
      let g := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} k, ∃ z ∈ q, pr = ZFSet.pair j z ∧
          ∃ i v, z = ZFSet.pair i v ∧ ZFSet.pair j i ∈ e) (ZFSet.prod (zfNat.{u} k) q)
      have hgM : g ∈ M := by
        have hRaw' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ j ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair j z ∧
              ∃ i v, z = ZFSet.pair i v ∧ ZFSet.pair j i ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex_pair 0 (PureDelta0.pair_mem 3 1 7))))
        have hD1 := hRaw'.toDefinable1 (M := M) [zfNat k, q, e] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact TransitiveModel.trans hW (zfNat_mem_omega k)
          · exact hqM
          · exact heM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) hqM)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun j hj => ?_⟩, fun z hz => ?_⟩
      · obtain ⟨i, hji, _⟩ := heBij.1.1.2 j hj
        obtain ⟨v, hiv⟩ := mem_dom.mp (ZFSet.pair_mem_prod.mp (heBij.1.1.1 hji)).2
        refine ⟨ZFSet.pair i v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hiv⟩,
          j, hj, ZFSet.pair i v, hiv, rfl, i, v, rfl, hji⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, hz'q, hp, i', v', rfl, hji'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hiEq := (isFunction_of_isFunc heBij.1.1).2 j i' i hji' hji
        subst hiEq
        rw [hqFn.2 i' v' v hz'q hiv]
      · obtain ⟨i, v, rfl⟩ := hqFn.1 z hz
        obtain ⟨j, hj, hji⟩ := heBij.2.2 i (mem_dom.mpr ⟨v, hz⟩)
        exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hz⟩,
          j, hj, ZFSet.pair i v, hz, rfl, i, v, rfl, hji⟩⟩
    exact (mem_finSubsetsIn hBM).mpr ⟨hqM, hqSub, isFiniteIn_of_hasInjectionIn_zfNat hqM
      (hasInjectionIn_of_hasSurjectionIn hqM (TransitiveModel.trans hW (zfNat_mem_omega k)) hSurj)⟩
  exact hasInjectionIn_trans nsvProdRaw_mem (finSubsetsIn_mem hBM) h2M
    (hasInjectionIn_of_subset nsvProdRaw_mem hRawSubFin)
    (hasInjectionIn_finSubsetsIn hBM h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hBTo2)

/-- Predicate: `n ∈ u_B(t)` for a coded triple `t = ((ξ, α), k)`. -/
def NSVBasicHit (B t n : ZFSet.{u}) : Prop :=
  ∃ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k ∧ n ∈ nsvBasicSet B ξ α k

/-- Ground-model set of integers `n ∈ ω` lying in `u_B(t₀) ∩ u_B(t₁)` for some `i ∈ dom q`
with `q(i) = (F₀, F₁)`, `t₀ ∈ F₀`, `t₁ ∈ F₁`. -/
def nsvBadSet (B q : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ZFSet.omega

/-- Ground-model set of integers `n ∈ ω` creating a cross-clash between `q₁` and `q₂` at some
shared coordinate `i ∈ dom q₁ ∩ dom q₂`. -/
def nsvCrossBad (B q₁ q₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun n => ∃ i F₀ F₁ G₀ G₁,
      ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧ ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
      ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n) ∨
       (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁, NSVBasicHit B t₀ n ∧ NSVBasicHit B t₁ n))) ZFSet.omega

/-- Bounded-quantifier expansion of `NSVBasicHit B t n` (opaque `def` to avoid `whnf` blowup). -/
def NSVBasicHitRaw (ω₁ ω B t n : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ ω₁, ∃ α ∈ ω₁, ∃ k ∈ ω,
    (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
    (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ∧
    ¬ (∃ a ∈ ran B, ZFSet.pair ξ a ∈ B ∧ n ∈ a) ∧ n ∉ k

/-- Reusable `PureDelta0` witness for `NSVBasicHitRaw` (env: `0=t, 1=n, 2=ω₁, 3=ω, 4=B`). -/
theorem pureDelta0_nsvBasicHit :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => NSVBasicHitRaw (ρ 2) (ρ 3) (ρ 4) (ρ 0) (ρ 1)) := by
  have hMemApp (nI αI BI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ BI), ZFSet.pair (ρ αI) a ∈ ρ BI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran BI ((PureDelta0.pair_mem (αI + 1) 0 (BI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  exact (PureDelta0.bex 2 (PureDelta0.bex 3 (PureDelta0.bex 5
    ((PureDelta0.bex 3 (PureDelta0.bex 0
      ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
     ((hMemApp 4 1 7).and ((hMemApp 4 2 7).not.and (PureDelta0.mem 4 0).not)))))).of_iff
    fun _ => Iff.rfl

theorem nsvBasicHit_iff_raw {B t n : ZFSet.{u}} (ht : t ∈ nsvAllTriples M) :
    NSVBasicHitRaw (aleph1In M) ZFSet.omega B t n ↔ NSVBasicHit B t n := by
  obtain ⟨u, hu, k', hk', htEq⟩ := ZFSet.mem_prod.mp ht
  obtain ⟨ξ', hξ', α', hα', rfl⟩ := ZFSet.mem_prod.mp hu
  have hApp : ∀ α, (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ n ∈ a) ↔ n ∈ apply B α := fun α => by
    simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
      fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
  simp only [NSVBasicHitRaw, NSVBasicHit, nsvBasicSet_mem_iff, hApp]
  constructor
  · rintro ⟨ξ, _, α, _, k, _, ⟨_, _, v, _, h1, rfl⟩, h2, h3, h4⟩
    exact ⟨ξ, α, k, h1, h2, h3, h4⟩
  · rintro ⟨ξ, α, k, h1, h2, h3, h4⟩
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (h1.symm.trans htEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact ⟨ξ, hξ', α, hα', k, hk',
      ⟨{ZFSet.pair ξ α}, htEq ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
        ZFSet.mem_singleton.mpr rfl, htEq, rfl⟩, h2, h3, h4⟩

/-- Ground-model function `nsvBadMap M B : nsvProdRaw M → 𝒫^M(ω)` mapping `q ↦ nsvBadSet B q`. -/
def nsvBadMap (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q ∈ nsvProdRaw M, ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
      pr = ZFSet.pair q S ∧ S = nsvBadSet B q)
    (ZFSet.prod (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega))

theorem nsvBadMap_mem_and_isFunc {B : ZFSet.{u}} (hBM : B ∈ M) :
    nsvBadMap M B ∈ M ∧
    ZFSet.IsFunc (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega) (nsvBadMap M B) ∧
    ∀ q ∈ nsvProdRaw M, apply (nsvBadMap M B) q = nsvBadSet B q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  have hRawM : nsvProdRaw M ∈ M := nsvProdRaw_mem
  let idx0 : ℕ → ℕ | 0 => 1 | 1 => 7 | 2 => 9 | 3 => 10 | _ => 11
  let idx1 : ℕ → ℕ | 0 => 0 | 1 => 7 | 2 => 9 | 3 => 10 | _ => 11
  have hBadRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.bex 1 (PureDelta0.bex 1
        ((pureDelta0_nsvBasicHit.reindex idx0).and (pureDelta0_nsvBasicHit.reindex idx1))))))
  have hBadIff : ∀ q ∈ nsvProdRaw M, ∀ n ∈ ZFSet.omega,
      (∃ p ∈ q, ∃ i v, p = ZFSet.pair i v ∧ ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧
        ∃ t₀ ∈ F₀, ∃ t₁ ∈ F₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n) ↔
      n ∈ nsvBadSet B q := by
    intro q hq n hnW
    have hqSub := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq).1).2.1
    simp only [nsvBadSet, ZFSet.mem_sep, hnW, true_and]
    constructor
    · rintro ⟨p, hpq, i, v, rfl, F₀, F₁, rfl, t₀, ht₀, t₁, ht₁, h0, h1⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqSub hpq)).2
      have ht₀T := ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀
      have ht₁T := ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁
      exact ⟨i, F₀, F₁, hpq, t₀, ht₀, t₁, ht₁, (nsvBasicHit_iff_raw ht₀T).mp h0,
        (nsvBasicHit_iff_raw ht₁T).mp h1⟩
    · rintro ⟨i, F₀, F₁, hpq, t₀, ht₀, t₁, ht₁, h0, h1⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqSub hpq)).2
      have ht₀T := ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀
      have ht₁T := ((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁
      exact ⟨_, hpq, i, _, rfl, F₀, F₁, rfl, t₀, ht₀, t₁, ht₁,
        (nsvBasicHit_iff_raw ht₀T).mpr h0, (nsvBasicHit_iff_raw ht₁T).mpr h1⟩
  have hBadSetM : ∀ q ∈ nsvProdRaw M, nsvBadSet B q ∈ M := fun q hq => by
    have hD1 := ((PureDelta0.mem 0 3).and hBadRaw).toDefinable1 (M := M)
      [q, aleph1In M, ZFSet.omega, B] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hRawM hq
        · exact h1M
        · exact hW
        · exact hBM)
    have hSep : ZFSet.sep (fun n => n ∈ nsvBadSet B q) ZFSet.omega = nsvBadSet B q := by
      ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    rw [← hSep]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idx0, idx1]
      by_cases hnW : ρ 0 ∈ ZFSet.omega
      · exact (and_iff_right hnW).trans (hBadIff q hq (ρ 0) hnW)
      · exact ⟨fun h => (hnW h.1).elim, fun h => (hnW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let idxBad : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | _ => 8
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 7).and (hBadRaw.reindex idxBad))).and
       (PureDelta0.ball 6 ((hBadRaw.reindex idxBad).imp (PureDelta0.mem 0 1))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [nsvProdRaw M, TransitiveModel.powersetIn M ZFSet.omega, aleph1In M, ZFSet.omega, B]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : nsvBadMap M B ∈ M :=
    TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxBad]
      refine exists_congr fun q => and_congr_right fun hq => exists_congr fun S =>
        and_congr_right fun hSPW => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩
        ext n; constructor
        · intro hnS; exact (hBadIff q hq n (h1 n hnS).1).mp (h1 n hnS).2
        · intro hnB
          have hnW := (ZFSet.mem_sep.mp hnB).1
          exact h2 n hnW ((hBadIff q hq n hnW).mpr hnB)
      · rintro rfl
        exact ⟨fun n hnB => ⟨(ZFSet.mem_sep.mp hnB).1,
            (hBadIff q hq n (ZFSet.mem_sep.mp hnB).1).mpr hnB⟩,
          fun n hnW h => (hBadIff q hq n hnW).mp h⟩) (TransitiveModel.prod_mem hRawM hPW)
  have hMapFunc : ZFSet.IsFunc (nsvProdRaw M) (TransitiveModel.powersetIn M ZFSet.omega)
      (nsvBadMap M B) := by
    refine ⟨ZFSet.sep_subset, fun q hq => ?_⟩
    have hSPW : nsvBadSet B q ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hBadSetM q hq, ZFSet.sep_subset⟩
    refine ⟨nsvBadSet B q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hSPW⟩,
      q, hq, _, hSPW, rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨hMapM, hMapFunc, fun q hq => ?_⟩
  have hSPW : nsvBadSet B q ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hBadSetM q hq, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hSPW⟩, q, hq, _, hSPW, rfl, rfl⟩)

/-- Ground-model function `nsvCrossMap M B : (nsvProdRaw M × nsvProdRaw M) → 𝒫^M(ω)` mapping
`(q₁, q₂) ↦ nsvCrossBad B q₁ q₂`. -/
def nsvCrossMap (M : Set ZFSet.{u}) [TransitiveModel M] (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q₁ ∈ nsvProdRaw M, ∃ q₂ ∈ nsvProdRaw M,
      ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
        pr = ZFSet.pair (ZFSet.pair q₁ q₂) S ∧ S = nsvCrossBad B q₁ q₂)
    (ZFSet.prod (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega))

theorem nsvCrossMap_mem_and_isFunc {B : ZFSet.{u}} (hBM : B ∈ M) :
    nsvCrossMap M B ∈ M ∧
    ZFSet.IsFunc (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega) (nsvCrossMap M B) ∧
    ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M,
      apply (nsvCrossMap M B) (ZFSet.pair q₁ q₂) = nsvCrossBad B q₁ q₂ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M) hW
  have hRawM : nsvProdRaw M ∈ M := nsvProdRaw_mem
  let idx0 : ℕ → ℕ | 0 => 1 | 1 => 12 | 2 => 15 | 3 => 16 | _ => 17
  let idx1 : ℕ → ℕ | 0 => 0 | 1 => 12 | 2 => 15 | 3 => 16 | _ => 17
  have hCrossRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
      (PureDelta0.bex 7 (PureDelta0.bex_pair 0 ((PureDelta0.eq 6 1).and
        (PureDelta0.bex_pair 0
          ((PureDelta0.bex 6 (PureDelta0.bex 1
            ((pureDelta0_nsvBasicHit.reindex idx0).and (pureDelta0_nsvBasicHit.reindex idx1)))).or
           (PureDelta0.bex 1 (PureDelta0.bex 6
            ((pureDelta0_nsvBasicHit.reindex idx0).and
              (pureDelta0_nsvBasicHit.reindex idx1)))))))))))
  have hCrossIff : ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M, ∀ n ∈ ZFSet.omega,
      (∃ p₁ ∈ q₁, ∃ i v₁, p₁ = ZFSet.pair i v₁ ∧ ∃ F₀ F₁, v₁ = ZFSet.pair F₀ F₁ ∧
        ∃ p₂ ∈ q₂, ∃ i' v₂, p₂ = ZFSet.pair i' v₂ ∧ i = i' ∧ ∃ G₀ G₁, v₂ = ZFSet.pair G₀ G₁ ∧
        ((∃ t₀ ∈ F₀, ∃ t₁ ∈ G₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n) ∨
         (∃ t₀ ∈ G₀, ∃ t₁ ∈ F₁,
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₀ n ∧
          NSVBasicHitRaw (aleph1In M) ZFSet.omega B t₁ n))) ↔
      n ∈ nsvCrossBad B q₁ q₂ := by
    intro q₁ hq₁ q₂ hq₂ n hnW
    have hq₁S := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq₁).1).2.1
    have hq₂S := ((mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp hq₂).1).2.1
    simp only [nsvCrossBad, ZFSet.mem_sep, hnW, true_and]
    constructor
    · rintro ⟨p₁, hp₁, i, v₁, rfl, F₀, F₁, rfl, p₂, hp₂, i', v₂, rfl, rfl, G₀, G₁, rfl, hDisj⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp₁)).2
      obtain ⟨hG₀, hG₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp₂)).2
      refine ⟨i, F₀, F₁, G₀, G₁, hp₁, hp₂, hDisj.elim
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inl ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀)).mp h0,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hG₁).2.1 ht₁)).mp h1⟩)
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inr ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hG₀).2.1 ht₀)).mp h0,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁)).mp h1⟩)⟩
    · rintro ⟨i, F₀, F₁, G₀, G₁, hp₁, hp₂, hDisj⟩
      obtain ⟨hF₀, hF₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp₁)).2
      obtain ⟨hG₀, hG₁⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp₂)).2
      refine ⟨_, hp₁, i, _, rfl, F₀, F₁, rfl, _, hp₂, i, _, rfl, rfl, G₀, G₁, rfl, hDisj.elim
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inl ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hF₀).2.1 ht₀)).mpr h0,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hG₁).2.1 ht₁)).mpr h1⟩)
        (fun ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ => Or.inr ⟨t₀, ht₀, t₁, ht₁,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hG₀).2.1 ht₀)).mpr h0,
          (nsvBasicHit_iff_raw (((mem_finSubsetsIn nsvAllTriples_mem).mp hF₁).2.1 ht₁)).mpr h1⟩)⟩
  have hCrossSetM : ∀ q₁ ∈ nsvProdRaw M, ∀ q₂ ∈ nsvProdRaw M, nsvCrossBad B q₁ q₂ ∈ M :=
    fun q₁ hq₁ q₂ hq₂ => by
      have hD1 := ((PureDelta0.mem 0 4).and hCrossRaw).toDefinable1 (M := M)
        [q₁, q₂, aleph1In M, ZFSet.omega, B] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact TransitiveModel.trans hRawM hq₁
          · exact TransitiveModel.trans hRawM hq₂
          · exact h1M
          · exact hW
          · exact hBM)
      have hSep : ZFSet.sep (fun n => n ∈ nsvCrossBad B q₁ q₂) ZFSet.omega =
          nsvCrossBad B q₁ q₂ := by
        ext n; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
          fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
      rw [← hSep]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          Function.comp_apply, idx0, idx1]
        by_cases hnW : ρ 0 ∈ ZFSet.omega
        · exact (and_iff_right hnW).trans (hCrossIff q₁ hq₁ q₂ hq₂ (ρ 0) hnW)
        · exact ⟨fun h => (hnW h.1).elim, fun h => (hnW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let idxCr : ℕ → ℕ | 0 => 0 | 1 => 3 | 2 => 2 | 3 => 7 | 4 => 8 | _ => 9
  have hPairPair (a b c d : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ d = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hMapRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((hPairPair 2 1 0 3).and
      ((PureDelta0.ball 0 ((PureDelta0.mem 0 8).and (hCrossRaw.reindex idxCr))).and
       (PureDelta0.ball 7 ((hCrossRaw.reindex idxCr).imp (PureDelta0.mem 0 1)))))))
  have hD1 := hMapRaw.toDefinable1 (M := M)
    [nsvProdRaw M, TransitiveModel.powersetIn M ZFSet.omega, aleph1In M, ZFSet.omega, B]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hMapM : nsvCrossMap M B ∈ M :=
    TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxCr]
      refine exists_congr fun q₁ => and_congr_right fun hq₁ => exists_congr fun q₂ =>
        and_congr_right fun hq₂ => exists_congr fun S => and_congr_right fun _ =>
        and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩
        ext n; constructor
        · intro hnS; exact (hCrossIff q₁ hq₁ q₂ hq₂ n (h1 n hnS).1).mp (h1 n hnS).2
        · intro hnC
          have hnW := (ZFSet.mem_sep.mp hnC).1
          exact h2 n hnW ((hCrossIff q₁ hq₁ q₂ hq₂ n hnW).mpr hnC)
      · rintro rfl
        exact ⟨fun n hnC => ⟨(ZFSet.mem_sep.mp hnC).1,
            (hCrossIff q₁ hq₁ q₂ hq₂ n (ZFSet.mem_sep.mp hnC).1).mpr hnC⟩,
          fun n hnW h => (hCrossIff q₁ hq₁ q₂ hq₂ n hnW).mp h⟩)
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hRawM hRawM) hPW)
  have hMapFunc : ZFSet.IsFunc (ZFSet.prod (nsvProdRaw M) (nsvProdRaw M))
      (TransitiveModel.powersetIn M ZFSet.omega) (nsvCrossMap M B) := by
    refine ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp hpr
    have hSPW : nsvCrossBad B q₁ q₂ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hCrossSetM q₁ hq₁ q₂ hq₂, ZFSet.sep_subset⟩
    refine ⟨nsvCrossBad B q₁ q₂, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hSPW⟩,
      q₁, hq₁, q₂, hq₂, _, hSPW, rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨h12, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h12
    rfl
  refine ⟨hMapM, hMapFunc, fun q₁ hq₁ q₂ hq₂ => ?_⟩
  have hSPW : nsvCrossBad B q₁ q₂ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hCrossSetM q₁ hq₁ q₂ hq₂, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq₁, hq₂⟩, hSPW⟩,
      q₁, hq₁, q₂, hq₂, _, hSPW, rfl, rfl⟩)

end

end TopologyByExample.Forcing
