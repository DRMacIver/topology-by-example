/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Martin's axiom and Souslin trees

A Souslin tree is a ccc poset, and a filter which meets `ℵ₁` dense sets gives an uncountable branch.
So under Martin's axiom for `ℵ₁` dense sets there is no Souslin tree.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section Consequences

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! #### Consequence 3: `MA(ℵ₁) → ¬ ExistsBinarySouslinTreeIn` (Souslin's Hypothesis) -/

/-- Reversed-inclusion forcing poset `(T, ⊇, ∅)` on a normal binary Souslin tree `T ∈ M`. -/
def souslinTreePoset (M : Set ZFSet.{u}) [TransitiveModel M] {T : ZFSet.{u}}
    (hTM : T ∈ M) (hEmptyT : (∅ : ZFSet.{u}) ∈ T) : ForcingPoset M where
  P := T
  le := ZFSet.sep (fun pr => ∃ s ∈ T, ∃ t ∈ T, pr = ZFSet.pair s t ∧ t ⊆ s) (ZFSet.prod T T)
  one := ∅
  P_mem := hTM
  le_mem := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧ ∀ z ∈ t, z ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [T] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact Iff.rfl)
      (TransitiveModel.prod_mem hTM hTM)
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := hEmptyT
  le_refl s hs := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hs⟩, s, hs, s, hs, rfl,
    fun _ h => h⟩
  le_trans s t u hst htu := by
    obtain ⟨_, s1, hs1, t1, _, h1, hts1⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨_, t2, _, u2, hu2, h2, hut2⟩ := ZFSet.mem_sep.mp htu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨htEq, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs1, hu2⟩, s, hs1, u, hu2, rfl,
      fun z hz => hts1 (htEq ▸ hut2 hz)⟩
  le_one s hs := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hEmptyT⟩, s, hs, ∅, hEmptyT, rfl,
    ZFSet.empty_subset _⟩

/-- Every normal binary Souslin tree `T ∈ M` contains `∅` and injects into `ω₁^M`. -/
theorem souslinTree_empty_and_inj {T : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T ∧ HasInjectionIn M T (aleph1In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hEmptyT : (∅ : ZFSet.{u}) ∈ T := by
    obtain ⟨t₀, ht₀T⟩ : ∃ t₀, t₀ ∈ T := by
      by_contra hNo; push Not at hNo
      exact hT.2.1 (ZFSet.ext fun x =>
        ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩)
    obtain ⟨α, hα1, ht₀F⟩ := hT.1 t₀ ht₀T
    by_cases hα0 : α = ∅
    · have ht₀0 : t₀ = ∅ := ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨x, hx, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht₀F.1 hz)
          exact (ZFSet.notMem_empty _ (hα0 ▸ hx)).elim,
        fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact ht₀0 ▸ ht₀T
    · have h0α : (∅ : ZFSet.{u}) ∈ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
            (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
        · exact hlt
        · exact (hα0 heq.symm).elim
        · exact (ZFSet.notMem_empty _ hgt).elim
      have h0Dom : (∅ : ZFSet.{u}) ∈ dom t₀ := (dom_eq_of_isFunc ht₀F).symm ▸ h0α
      have hSeg := hT.2.2.1 t₀ ht₀T ∅ h0Dom
      have hSeg0 : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
          p = ZFSet.pair γ b) t₀ = ∅ := ZFSet.ext fun z =>
        ⟨fun hz => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hz; (ZFSet.notMem_empty _ hγ).elim,
         fun hz => (ZFSet.notMem_empty _ hz).elim⟩
      exact hSeg0 ▸ hSeg
  -- Each level `L_α = { t ∈ T | dom t = α }` is an antichain, hence countable.
  let ℒ := ZFSet.sep (fun L => ∃ α ∈ aleph1In M,
      (∀ t ∈ L, dom t = α) ∧ (∀ t ∈ T, dom t = α → t ∈ L)) (TransitiveModel.powersetIn M T)
  have hℒM : ℒ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ t ∈ ρ 0, (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) ∧
          (∀ t ∈ ρ 2, ((∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) → t ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)))).and
         (PureDelta0.ball 3 (((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hω1M
      · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ => and_congr
        (forall_congr' fun t => imp_congr_right fun _ =>
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
           fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
        (forall_congr' fun t => imp_congr_right fun _ => imp_congr
          ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
           fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩ Iff.rfl))
      (TransitiveModel.powersetIn_mem hTM)
  have hLvlMem : ∀ α ∈ aleph1In M, ZFSet.sep (fun t => dom t = α) T ∈ ℒ := by
    intro α hα1
    have hM : ZFSet.sep (fun t => dom t = α) T ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ x ∈ dom (ρ 0), x ∈ ρ 1) ∧ (∀ x ∈ ρ 1, x ∈ dom (ρ 0))) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [α] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hω1M hα1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
          fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩) hTM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hTM).mpr ⟨hM, ZFSet.sep_subset⟩,
      α, hα1, fun t ht => (ZFSet.mem_sep.mp ht).2, fun t ht h => ZFSet.mem_sep.mpr ⟨ht, h⟩⟩
  have hSurj : HasSurjectionIn M (aleph1In M) ℒ := by
    let g := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ L ∈ ℒ, pr = ZFSet.pair α L ∧
        (∀ t ∈ L, dom t = α) ∧ (∀ t ∈ T, dom t = α → t ∈ L)) (ZFSet.prod (aleph1In M) ℒ)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ L ∈ ρ 2, ρ 0 = ZFSet.pair α L ∧
            (∀ t ∈ L, (∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) ∧
            (∀ t ∈ ρ 3, ((∀ x ∈ dom t, x ∈ α) ∧ (∀ x ∈ α, x ∈ dom t)) → t ∈ L)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1)))).and
           (PureDelta0.ball 5 (((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
            (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ℒ, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hω1M
        · exact hℒM
        · exact hTM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun α => and_congr_right fun _ => exists_congr fun L =>
          and_congr_right fun _ => and_congr_right fun _ => and_congr
            (forall_congr' fun t => imp_congr_right fun _ =>
              ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
               fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩)
            (forall_congr' fun t => imp_congr_right fun _ => imp_congr
              ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => ⟨h1 x, h2 x⟩,
               fun h => ⟨fun x hx => h ▸ hx, fun x hx => h.symm ▸ hx⟩⟩ Iff.rfl))
        (TransitiveModel.prod_mem hω1M hℒM)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun L hL => ?_⟩
    · refine ⟨ZFSet.sep (fun t => dom t = α) T,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hLvlMem α hα⟩, α, hα, _, hLvlMem α hα,
          rfl, fun t ht => (ZFSet.mem_sep.mp ht).2, fun t ht h => ZFSet.mem_sep.mpr ⟨ht, h⟩⟩,
        fun L' hL' => ?_⟩
      obtain ⟨_, _, _, _, hL'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hL'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hL'In).1).2
      exact ZFSet.ext fun t => ⟨fun ht => ZFSet.mem_sep.mpr ⟨hSub ht, h1 t ht⟩,
        fun ht => h2 t (ZFSet.mem_sep.mp ht).1 (ZFSet.mem_sep.mp ht).2⟩
    · obtain ⟨_, α, hα, h1, h2⟩ := ZFSet.mem_sep.mp hL
      exact ⟨α, hα, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hL⟩, α, hα, L, hL, rfl, h1, h2⟩⟩
  have hEqT : T = ZFSet.sUnion ℒ := by
    ext t; rw [ZFSet.mem_sUnion]; constructor
    · intro ht
      obtain ⟨α, hα1, htF⟩ := hT.1 t ht
      exact ⟨ZFSet.sep (fun s => dom s = α) T, hLvlMem α hα1,
        ZFSet.mem_sep.mpr ⟨ht, dom_eq_of_isFunc htF⟩⟩
    · rintro ⟨L, hL, htL⟩
      exact ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hL).1).2 htL
  refine ⟨hEmptyT, hEqT.symm ▸ hasInjectionIn_sUnion_of_aleph1 hℒM
    (hasInjectionIn_of_hasSurjectionIn hℒM hω1M hSurj) fun L hL => ?_⟩
  obtain ⟨hLP, α, _, hDom, _⟩ := ZFSet.mem_sep.mp hL
  obtain ⟨hLM, hLSub⟩ := (TransitiveModel.mem_powersetIn hTM).mp hLP
  have hLCnt : IsCountableIn M L := hT.2.2.2.2.2 L hLM hLSub fun s hs t ht hne hst => by
    apply hne
    obtain ⟨_, _, hsF⟩ := hT.1 s (hLSub hs)
    obtain ⟨_, _, htF⟩ := hT.1 t (hLSub ht)
    have hDomEq : dom s = dom t := (hDom s hs).trans (hDom t ht).symm
    ext z; refine ⟨fun hz => hst hz, fun hz => ?_⟩
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
    have hxs : x ∈ dom s := hDomEq.symm ▸ (dom_eq_of_isFunc htF).symm ▸ hx
    have hPair := pair_apply_mem (isFunction_of_isFunc hsF) hxs
    have hyEq : y = apply s x := (isFunction_of_isFunc htF).2 x y _ hz (hst hPair)
    exact hyEq.symm ▸ hPair
  exact hasInjectionIn_trans hLM TransitiveModel.omega_mem hω1M hLCnt
    (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 1))

/-- The dense family `𝒟 = { D_β | β ∈ ω₁^M }` for forcing a cofinal branch through a normal binary
Souslin tree `T`. -/
theorem souslinTree_dense_family {T : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hEmptyT : ∅ ∈ T) :
    let poset := souslinTreePoset M hTM hEmptyT
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧ (∀ D ∈ 𝒟, poset.IsDense D) ∧
      (∀ β ∈ aleph1In M, ZFSet.sep (fun s => β ∈ dom s) T ∈ 𝒟) := by
  let poset := souslinTreePoset M hTM hEmptyT
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  let Dβ (β : ZFSet.{u}) := ZFSet.sep (fun s => β ∈ dom s) T
  let 𝒟 := ZFSet.sep (fun D => ∃ β ∈ aleph1In M,
      (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ T, β ∈ dom s → s ∈ D)) (TransitiveModel.powersetIn M T)
  have h𝒟M : 𝒟 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, (∀ s ∈ ρ 0, β ∈ dom s) ∧ (∀ s ∈ ρ 2, β ∈ dom s → s ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 1 0)).and
        (PureDelta0.ball 3 ((PureDelta0.mem_dom 1 0).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, T] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hω1M
      · exact hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hTM)
  have hDβMem : ∀ β ∈ aleph1In M, Dβ β ∈ 𝒟 := by
    intro β hβ1
    have hM : Dβ β ∈ M := by
      have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M) [β] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hω1M hβ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hTM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hTM).mpr ⟨hM, ZFSet.sep_subset⟩,
      β, hβ1, fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hs h => ZFSet.mem_sep.mpr ⟨hs, h⟩⟩
  have h𝒟Surj : HasSurjectionIn M (aleph1In M) 𝒟 := by
    let g := ZFSet.sep (fun pr => ∃ β ∈ aleph1In M, ∃ D ∈ 𝒟, pr = ZFSet.pair β D ∧
        (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ T, β ∈ dom s → s ∈ D)) (ZFSet.prod (aleph1In M) 𝒟)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ β ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair β D ∧
            (∀ s ∈ D, β ∈ dom s) ∧ (∀ s ∈ ρ 3, β ∈ dom s → s ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 2 0)).and
            (PureDelta0.ball 5 ((PureDelta0.mem_dom 2 0).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, T] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hω1M
        · exact h𝒟M
        · exact hTM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dβ β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hDβMem β hβ⟩,
        β, hβ, Dβ β, hDβMem β hβ, rfl, fun s hs => (ZFSet.mem_sep.mp hs).2,
        fun s hs h => ZFSet.mem_sep.mpr ⟨hs, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hTM).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSub hs, h1 s hs⟩,
        fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · obtain ⟨_, β, hβ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hD⟩, β, hβ, D, hD, rfl, h1, h2⟩⟩
  refine ⟨𝒟, h𝒟M, hasInjectionIn_of_hasSurjectionIn h𝒟M hω1M h𝒟Surj, fun D hD t htT => ?_, hDβMem⟩
  obtain ⟨_, β, hβ1, _, h2⟩ := ZFSet.mem_sep.mp hD
  obtain ⟨α, hα1, htF⟩ := hT.1 t htT
  let γ := insert (α ∪ β) (α ∪ β)
  have hαβ1 : α ∪ β ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · have hEq : α ∪ β = β := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hz) id,
          Or.inr⟩
      rw [hEq]; exact hβ1
    · have hEq : α ∪ α = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
      rw [hEq]; exact hα1
    · have hEq : α ∪ β = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hz),
          Or.inl⟩
      rw [hEq]; exact hα1
  have hγ1 : γ ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 (α ∪ β) hαβ1
  have hDomSub : dom t ⊆ γ := fun x hx =>
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl ((dom_eq_of_isFunc htF) ▸ hx)))
  obtain ⟨s, hsT, hsDom, hts⟩ := hT.2.2.2.2.1 t htT γ hγ1 hDomSub
  have hβγ : β ∈ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | rfl | hgt
    · have hEq : α ∪ β = β := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim (fun hz => (isOrdinal_aleph1In.mem hβ1).isTransitive _ hlt hz) id,
          Or.inr⟩
      exact hEq.symm ▸ ZFSet.mem_insert _ _
    · have hEq : α ∪ α = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id id, Or.inl⟩
      exact hEq.symm ▸ ZFSet.mem_insert _ _
    · have hEq : α ∪ β = α := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]
        exact ⟨fun h => h.elim id (fun hz => (isOrdinal_aleph1In.mem hα1).isTransitive _ hgt hz),
          Or.inl⟩
      exact ZFSet.mem_insert_of_mem _ (hEq.symm ▸ hgt)
  exact ⟨s, h2 s hsT (hsDom.symm ▸ hβγ), (hLeIff s t).mpr ⟨hsT, htT, hts⟩⟩

/-- A cofinal branch `B : ω₁^M → 2` through a normal binary Souslin tree `T` produces an
uncountable off-branch antichain, yielding a contradiction. -/
theorem souslinTree_no_cofinal_branch {T B : ZFSet.{u}}
    (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) (hBM : B ∈ M)
    (hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B)
    (hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T) : False := by
  classical
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h0ne1 : (∅ : ZFSet.{u}) ≠ {∅} := fun h => by
    have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← h] at hMem; exact ZFSet.notMem_empty _ hMem
  have hZf1 : zfNat.{u} 1 = {∅} := ZFSet.ext fun x => by
    simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.mem_singleton, ZFSet.notMem_empty, or_false]
  have hMem2 : ∀ b : ZFSet.{u}, b ∈ zfNat.{u} 2 ↔ b = ∅ ∨ b = {∅} := fun b => by
    simp only [zfNat, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false]
    rw [show insert (∅ : ZFSet.{u}) ∅ = {∅} from hZf1]; tauto
  let flip (b : ZFSet.{u}) : ZFSet.{u} := if b = ∅ then {∅} else ∅
  have hFlip0 : flip ∅ = {∅} := by dsimp only [flip]; simp
  have hFlip1 : flip {∅} = ∅ := by dsimp only [flip]; simp [h0ne1.symm]
  have hFlipMem : ∀ b, flip b ∈ zfNat.{u} 2 := fun b =>
    (hMem2 _).mpr (by dsimp only [flip]; split_ifs <;> simp)
  have hFlipNe : ∀ b ∈ zfNat.{u} 2, flip b ≠ b := fun b hb => by
    rcases (hMem2 b).mp hb with rfl | rfl
    · rw [hFlip0]; exact h0ne1.symm
    · rw [hFlip1]; exact h0ne1
  let A := ZFSet.sep (fun u => ∃ α ∈ aleph1In M,
      (∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
      (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
      (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
      (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) T
  have hAM : A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∀ z ∈ ρ 0, (z ∈ ρ 2 ∧ ∃ γ ∈ α, ∃ b ∈ ρ 3, z = ZFSet.pair γ b) ∨
            ((ZFSet.pair α (ρ 4) ∈ ρ 2 ∧ z = ZFSet.pair α (ρ 5)) ∨
             (ZFSet.pair α (ρ 5) ∈ ρ 2 ∧ z = ZFSet.pair α (ρ 4)))) ∧
          (∀ z ∈ ρ 2, (∃ γ ∈ α, ∃ b ∈ ρ 3, z = ZFSet.pair γ b) → z ∈ ρ 0) ∧
          (ZFSet.pair α (ρ 4) ∈ ρ 2 → ZFSet.pair α (ρ 5) ∈ ρ 0) ∧
          (ZFSet.pair α (ρ 5) ∈ ρ 2 → ZFSet.pair α (ρ 4) ∈ ρ 0)) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 1
          (((PureDelta0.mem 0 4).and (PureDelta0.bex 1 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2)))).or
           (((PureDelta0.pair_mem 1 6 4).and (PureDelta0.isPair 1 7 0)).or
            ((PureDelta0.pair_mem 1 7 4).and (PureDelta0.isPair 1 6 0))))).and
         ((PureDelta0.ball 3 ((PureDelta0.bex 1 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))).and
          (((PureDelta0.pair_mem 0 5 3).imp (PureDelta0.pair_mem 0 6 1)).and
           ((PureDelta0.pair_mem 0 6 3).imp (PureDelta0.pair_mem 0 5 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, B, zfNat.{u} 2, ∅, {∅}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;>
        first | exact hω1M | exact hBM | exact TransitiveModel.empty_mem M
              | exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
              | exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hTM
  have hSibSpec : ∀ α ∈ aleph1In M, ∀ u,
      ((∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
       (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
       (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
       (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) ↔
      u = insert (ZFSet.pair α (flip (apply B α))) (restrict B α) := by
    intro α hα1 u
    have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc)
      ((dom_eq_of_isFunc hBFunc).symm ▸ hα1)
    have hValCases : apply B α = ∅ ∨ apply B α = {∅} :=
      (hMem2 _).mp (ZFSet.pair_mem_prod.mp (hBFunc.1 hPairB)).2
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      ext z; rw [ZFSet.mem_insert_iff]; constructor
      · intro hzu
        rcases h1 z hzu with ⟨hzB, γ, hγα, b, _, hzeq⟩ | ⟨h0, rfl⟩ | ⟨h1', rfl⟩
        · exact Or.inr (mem_restrict.mpr ⟨hzB, γ, hγα, b, hzeq⟩)
        · have hEq : apply B α = ∅ := (isFunction_of_isFunc hBFunc).2 α _ ∅ hPairB h0
          rw [hEq, hFlip0]; exact Or.inl rfl
        · have hEq : apply B α = {∅} := (isFunction_of_isFunc hBFunc).2 α _ {∅} hPairB h1'
          rw [hEq, hFlip1]; exact Or.inl rfl
      · rintro (rfl | hzR)
        · rcases hValCases with h0 | h1'
          · rw [h0, hFlip0]; exact h3 (h0 ▸ hPairB)
          · rw [h1', hFlip1]; exact h4 (h1' ▸ hPairB)
        · obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hzR
          exact h2 _ hzB ⟨γ, hγα, b, (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
    · rintro rfl
      refine ⟨fun z hz => ?_, fun z hzB ⟨γ, hγα, b, _, hzeq⟩ =>
        ZFSet.mem_insert_of_mem _ (mem_restrict.mpr ⟨hzB, γ, hγα, b, hzeq⟩),
        fun h0 => by
          rw [(isFunction_of_isFunc hBFunc).2 α _ ∅ hPairB h0, hFlip0]; exact ZFSet.mem_insert _ _,
        fun h1 => by
          rw [(isFunction_of_isFunc hBFunc).2 α _ {∅} hPairB h1, hFlip1]
          exact ZFSet.mem_insert _ _⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzR
      · rcases hValCases with h0 | h1
        · rw [h0, hFlip0]; exact Or.inr (Or.inl ⟨h0 ▸ hPairB, rfl⟩)
        · rw [h1, hFlip1]; exact Or.inr (Or.inr ⟨h1 ▸ hPairB, rfl⟩)
      · obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hzR
        exact Or.inl ⟨hzB, γ, hγα, b, (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
  have hSibMem : ∀ α ∈ aleph1In M,
      insert (ZFSet.pair α (flip (apply B α))) (restrict B α) ∈ A := by
    intro α hα1
    have hDomR : dom (restrict B α) = α := by
      ext γ; rw [dom_restrict, ZFSet.mem_inter, dom_eq_of_isFunc hBFunc]
      exact ⟨And.right, fun h => ⟨isOrdinal_aleph1In.isTransitive _ hα1 h, h⟩⟩
    have hInT :=
      hDomR ▸ hT.2.2.2.1 (restrict B α) (hRestrT α hα1) (flip (apply B α)) (hFlipMem _)
    exact ZFSet.mem_sep.mpr ⟨hInT, α, hα1, (hSibSpec α hα1 _).mpr rfl⟩
  have hACnt : IsCountableIn M A :=
    hT.2.2.2.2.2 A hAM ZFSet.sep_subset fun u hu v hv hne huv => by
      obtain ⟨_, α, hα1, hαS⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨_, β, hβ1, hβS⟩ := ZFSet.mem_sep.mp hv
      have huEq := (hSibSpec α hα1 u).mp hαS
      have hvEq := (hSibSpec β hβ1 v).mp hβS
      subst huEq hvEq
      have hαne : α ≠ β := fun hEq => hne (hEq ▸ rfl)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hβ1) with hlt | hEq | hgt
      · rcases ZFSet.mem_insert_iff.mp (huv (ZFSet.mem_insert _ _)) with hP | hR
        · exact hαne (ZFSet.pair_inj.mp hP).1
        · have hFlipB : ZFSet.pair α (flip (apply B α)) ∈ B := (mem_restrict.mp hR).1
          have hPairB := pair_apply_mem (isFunction_of_isFunc hBFunc)
            ((dom_eq_of_isFunc hBFunc).symm ▸ hα1)
          exact hFlipNe _ (ZFSet.pair_mem_prod.mp (hBFunc.1 hPairB)).2
            ((isFunction_of_isFunc hBFunc).2 α _ _ hFlipB hPairB)
      · exact hαne hEq
      · rcases ZFSet.mem_insert_iff.mp (huv (ZFSet.mem_insert _ _)) with hP | hR
        · exact hαne (ZFSet.pair_inj.mp hP).1
        · obtain ⟨_, γ, hγβ, _, hEq⟩ := mem_restrict.mp hR
          exact ZFSet.mem_asymm hgt ((ZFSet.pair_inj.mp hEq).1 ▸ hγβ)
  let ι := ZFSet.sep (fun pr => ∃ α ∈ aleph1In M, ∃ u ∈ A, pr = ZFSet.pair α u ∧
      (∀ z ∈ u, (z ∈ B ∧ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) ∨
        ((ZFSet.pair α ∅ ∈ B ∧ z = ZFSet.pair α {∅}) ∨
         (ZFSet.pair α {∅} ∈ B ∧ z = ZFSet.pair α ∅))) ∧
      (∀ z ∈ B, (∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) → z ∈ u) ∧
      (ZFSet.pair α ∅ ∈ B → ZFSet.pair α {∅} ∈ u) ∧
      (ZFSet.pair α {∅} ∈ B → ZFSet.pair α ∅ ∈ u)) (ZFSet.prod (aleph1In M) A)
  have hιM : ι ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair α u ∧
          (∀ z ∈ u, (z ∈ ρ 3 ∧ ∃ γ ∈ α, ∃ b ∈ ρ 4, z = ZFSet.pair γ b) ∨
            ((ZFSet.pair α (ρ 5) ∈ ρ 3 ∧ z = ZFSet.pair α (ρ 6)) ∨
             (ZFSet.pair α (ρ 6) ∈ ρ 3 ∧ z = ZFSet.pair α (ρ 5)))) ∧
          (∀ z ∈ ρ 3, (∃ γ ∈ α, ∃ b ∈ ρ 4, z = ZFSet.pair γ b) → z ∈ u) ∧
          (ZFSet.pair α (ρ 5) ∈ ρ 3 → ZFSet.pair α (ρ 6) ∈ u) ∧
          (ZFSet.pair α (ρ 6) ∈ ρ 3 → ZFSet.pair α (ρ 5) ∈ u)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0
          (((PureDelta0.mem 0 6).and (PureDelta0.bex 2 (PureDelta0.bex 8
            (PureDelta0.isPair 1 0 2)))).or
           (((PureDelta0.pair_mem 2 8 6).and (PureDelta0.isPair 2 9 0)).or
            ((PureDelta0.pair_mem 2 9 6).and (PureDelta0.isPair 2 8 0))))).and
         ((PureDelta0.ball 5 ((PureDelta0.bex 2 (PureDelta0.bex 8
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))).and
          (((PureDelta0.pair_mem 1 7 5).imp (PureDelta0.pair_mem 1 8 0)).and
           ((PureDelta0.pair_mem 1 8 5).imp (PureDelta0.pair_mem 1 7 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, A, B, zfNat.{u} 2, ∅, {∅}]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | exact hω1M | exact hAM | exact hBM | exact TransitiveModel.empty_mem M
                | exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
                | exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hAM)
  have hInj : HasInjectionIn M (aleph1In M) A := by
    refine ⟨ι, hιM, ⟨ZFSet.sep_subset, fun α hα1 => ?_⟩, fun α₁ hα₁ α₂ hα₂ u _ h1 h2 => ?_⟩
    · refine ⟨insert (ZFSet.pair α (flip (apply B α))) (restrict B α),
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα1, hSibMem α hα1⟩, α, hα1, _, hSibMem α hα1,
          rfl, (hSibSpec α hα1 _).mpr rfl⟩, fun u' hu' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, hSpec⟩ := ZFSet.mem_sep.mp hu'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact (hSibSpec α hα1 u').mp hSpec
    · obtain ⟨_, _, _, _, _, hpq1, hSpec1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hpq2, hSpec2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have hEqU : insert (ZFSet.pair α₁ (flip (apply B α₁))) (restrict B α₁) =
          insert (ZFSet.pair α₂ (flip (apply B α₂))) (restrict B α₂) :=
        ((hSibSpec α₁ hα₁ u).mp hSpec1).symm.trans ((hSibSpec α₂ hα₂ u).mp hSpec2)
      have hDomOf (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In M) :
          dom (insert (ZFSet.pair γ (flip (apply B γ))) (restrict B γ)) = insert γ γ := by
        ext δ; simp only [mem_dom, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨b, hP | hR⟩
          · exact Or.inl (ZFSet.pair_inj.mp hP).1
          · obtain ⟨_, δ', hδ'γ, _, hP⟩ := mem_restrict.mp hR
            exact Or.inr ((ZFSet.pair_inj.mp hP).1 ▸ hδ'γ)
        · rintro (rfl | hδγ)
          · exact ⟨flip (apply B δ), Or.inl rfl⟩
          · exact ⟨apply B δ, Or.inr (mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hBFunc)
              ((dom_eq_of_isFunc hBFunc).symm ▸ isOrdinal_aleph1In.isTransitive _ hγ hδγ),
              δ, hδγ, _, rfl⟩)⟩
      have hEqDom : insert α₁ α₁ = insert α₂ α₂ := (hDomOf α₁ hα₁).symm.trans (hEqU ▸ hDomOf α₂ hα₂)
      rcases ZFSet.mem_insert_iff.mp (hEqDom ▸ ZFSet.mem_insert _ _) with h | h
      · exact h
      · exact (ZFSet.mem_insert_iff.mp (hEqDom.symm ▸ ZFSet.mem_insert _ _)).elim
          Eq.symm (fun h' => (ZFSet.mem_asymm h h').elim)
  exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn hω1M hAM hInj hACnt)

/-- Consequence 3 of `MA(ℵ₁)` (Souslin's Hypothesis): Martin's Axiom at `ℵ₁` implies there is no
normal binary Souslin tree of height `ω₁^M`. -/
theorem martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn
    (hMA : MartinAxiomAleph1In M) : ¬ ExistsBinarySouslinTreeIn M := by
  rintro ⟨T, hTM, hT⟩
  obtain ⟨hEmptyT, hTInj⟩ := souslinTree_empty_and_inj hTM hT
  let poset := souslinTreePoset M hTM hEmptyT
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  have hCCC : HasCCC M poset := fun A hAM ⟨hASub, hAAnti⟩ =>
    hT.2.2.2.2.2 A hAM hASub fun s hs t ht hne hst =>
      hAAnti s hs t ht hne ⟨t, hASub ht, (hLeIff t s).mpr ⟨hASub ht, hASub hs, hst⟩,
        poset.le_refl t (hASub ht)⟩
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Dense, hDβMem⟩ := souslinTree_dense_family hTM hT hEmptyT
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hCCC hTInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let B := ZFSet.sUnion H
  have hBM : B ∈ M := TransitiveModel.sUnion_mem hHM
  have hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B := by
    refine ⟨fun pr hpr => ?_, fun α hα1 => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (hHSub hsH)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ1 hξ, hb⟩
    · obtain ⟨s, hsH, hsD⟩ := hHMeet _ (hDβMem α hα1)
      have hαs : α ∈ dom s := (ZFSet.mem_sep.mp hsD).2
      obtain ⟨_, _, hsF⟩ := hT.1 s (hHSub hsH)
      have hαb := pair_apply_mem (isFunction_of_isFunc hsF) hαs
      refine ⟨apply s α, ZFSet.mem_sUnion.mpr ⟨s, hsH, hαb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hαb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨u, huH, hus, hus'⟩ := hHDir s hsH s' hs'H
      obtain ⟨_, _, huF⟩ := hT.1 u (hHSub huH)
      exact (isFunction_of_isFunc huF).2 α b' _ (((hLeIff u s').mp hus').2.2 hαb')
        (((hLeIff u s).mp hus).2.2 hαb)
  have hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T := by
    intro α hα1
    obtain ⟨s, hsH, hsD⟩ := hHMeet _ (hDβMem α hα1)
    have hαs : α ∈ dom s := (ZFSet.mem_sep.mp hsD).2
    have hSeg := hT.2.2.1 s (hHSub hsH) α hαs
    have hEq : restrict B α =
        ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
      ext z; constructor
      · intro hz
        obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hz
        obtain ⟨δ, hδ1, hsF'⟩ := hT.1 s (hHSub hsH)
        have hγs' : γ ∈ dom s := (dom_eq_of_isFunc hsF').symm ▸
          (isOrdinal_aleph1In.mem hδ1).isTransitive _ ((dom_eq_of_isFunc hsF') ▸ hαs) hγα
        have hPair := pair_apply_mem (isFunction_of_isFunc hsF') hγs'
        have hbEq : b = apply s γ := (isFunction_of_isFunc hBFunc).2 γ b _ hzB
          (ZFSet.mem_sUnion.mpr ⟨s, hsH, hPair⟩)
        exact ZFSet.mem_sep.mpr ⟨hbEq.symm ▸ hPair, γ, hγα, b,
          (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
      · intro hz
        obtain ⟨hzs, γ, hγα, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsH, hzs⟩, γ, hγα, b, rfl⟩
    exact hEq.symm ▸ hSeg
  exact souslinTree_no_cofinal_branch hTM hT hBM hBFunc hRestrT

end Consequences

end TopologyByExample.Forcing
