/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# The generic tree

The union of the trees in a generic filter. We also prepare the enumerations for the proof that it
has no large antichain.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-! ### The generic tree `T = ⋃_{(α, t) ∈ G} t` -/

/-- The generic tree `T = ⋃_{(α, t) ∈ G} t` in `M[G]`. -/
def genericHigherTree {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u =>
      ∃ p ∈ genericSet (higherSouslinPoset M hκM hκCard hWκ) G,
      ∃ α ∈ cardSuccIn M κ,
      ∃ t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M (cardSuccIn M κ)),
        p = ZFSet.pair α t ∧ u ∈ t)
    (binSeqsLtIn M (cardSuccIn M κ))

lemma genericHigherTree_mem (M : CTM.{u})
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκCard hWκ) G) :
    genericHigherTree hκM hκCard hWκ G ∈
      (M.extend (higherSouslinPoset M.carrier hκM hκCard hWκ) hG).carrier := by
  let poset := higherSouslinPoset M.carrier hκM hκCard hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hD : Definable1 MG (fun u =>
      ∃ p ∈ genericSet poset G, ∃ α ∈ κp,
      ∃ t ∈ TransitiveModel.powersetIn M.carrier (binSeqsLtIn M.carrier κp),
        p = ZFSet.pair α t ∧ u ∈ t) :=
    (Delta0Pred.bex_const hTMG hGSetMG (Delta0Pred.bex_const hTMG (hSub hκpM)
      (Delta0Pred.bex_const hTMG (hSub hPowBinM)
        ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and (Delta0Pred.mem hNeMG 3 0))))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hD (hSub hBinM)

lemma mem_genericHigherTree_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsFilter (higherSouslinPoset M hκM hκCard hWκ) G) {u : ZFSet.{u}} :
    u ∈ genericHigherTree hκM hκCard hWκ G ↔
      ∃ α t, ZFSet.pair α t ∈ G ∧ u ∈ t := by
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  unfold genericHigherTree
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, p, hpGSet, α, _, t, _, rfl, hut⟩
    exact ⟨α, t, (mem_genericSet hG.subset).mp hpGSet, hut⟩
  · rintro ⟨α, t, hpG, hut⟩
    obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp (hG.subset hpG)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    have htIn : t ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
      (TransitiveModel.mem_powersetIn (binSeqsLtIn_mem hκpM)).mpr ⟨hC.2.1, hC.2.2.1⟩
    exact ⟨hC.2.2.1 hut, ZFSet.pair α t, (mem_genericSet hG.subset).mpr hpG,
      α, hC.1, t, htIn, rfl, hut⟩

/-- Extend any antichain `A ⊆ T` inside a transitive model `N` to a maximal antichain `A' ⊆ T`. -/
lemma exists_maximal_antichain_extending {N : Set ZFSet.{u}} [TransitiveModel N]
    {T A : ZFSet.{u}} (hTM : T ∈ N) (hAM : A ∈ N) (hASub : A ⊆ T)
    (hAAnti : ∀ s₁ ∈ A, ∀ s₂ ∈ A, s₁ ≠ s₂ → ¬ s₁ ⊆ s₂) :
    ∃ A' ∈ N, A ⊆ A' ∧ A' ⊆ T ∧
      (∀ s₁ ∈ A', ∀ s₂ ∈ A', s₁ ≠ s₂ → ¬ s₁ ⊆ s₂) ∧
      (∀ u ∈ T, ∃ a ∈ A', u ⊆ a ∨ a ⊆ u) := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hTM
  have h2M : zfNat.{u} 2 ∈ N := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ N := TransitiveModel.empty_mem N
  have h1M : ({∅} : ZFSet.{u}) ∈ N := TransitiveModel.singleton_mem h0M
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    rw [zfNat, zfNat]; exact mem_zfSucc.mpr (Or.inr (mem_zfSucc_self ∅))
  have h12 : ({∅} : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfSucc ∅ ∈ zfSucc (zfSucc ∅); exact mem_zfSucc_self _
  -- `Step ι r b`: `b = 1` iff `W(ι)` is in `A` or incomparable with `A` and all previous `1`-nodes.
  let Good : ZFSet.{u} → ZFSet.{u} → Prop := fun ι r =>
    ∃ u ∈ T, ZFSet.pair ι u ∈ W ∧
      (u ∈ A ∨
        ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
         ∀ η ∈ ι, ZFSet.pair η {∅} ∈ r →
           ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u))
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ι r b =>
    (Good ι r ∧ b = {∅}) ∨ (¬ Good ι r ∧ b = ∅)
  have hGoodDef : Definable2 N Good := by
    have hSub : Delta0Pred N (fun ρ => ρ 0 ⊆ ρ 1) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.mem hNe 0 2)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    have hD : Delta0Pred N (fun ρ =>
        ∃ u ∈ T, ZFSet.pair (ρ 0) u ∈ W ∧
          (u ∈ A ∨
            ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
             ∀ η ∈ ρ 0, ZFSet.pair η {∅} ∈ ρ 1 →
               ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u))) :=
      (Delta0Pred.bex_const hT hTM
        ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).and
          ((Delta0Pred.mem_const hAM 0).or
            ((Delta0Pred.ball_const hT hAM
              ((hSub.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not.and
                (hSub.reindex (fun | 0 => 0 | 1 => 1 | n => n)).not)).and
             (Delta0Pred.ball hT 1
               ((((Delta0Pred.pair_mem hT hNe 1 0 2).spec h1M).reindex
                 (fun | 0 => 0 | 1 => 3 | n => n)).imp
                 (Delta0Pred.ball_const hT hTM
                   ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).imp
                     ((hSub.reindex (fun | 0 => 2 | 1 => 0 | n => n)).not.and
                       (hSub.reindex (fun | 0 => 0 | 1 => 2 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact hD.toDefinable
  have hStepDef : Definable3 N Step :=
    ((hGoodDef.and (((Delta0Pred.eq hNe 1 0).spec h1M).reindex
        (fun | 0 => 2 | n => n)).toDefinable).or
      (hGoodDef.not.and (((Delta0Pred.eq hNe 1 0).spec h0M).reindex
        (fun | 0 => 2 | n => n)).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Step]
  have hStepEx : ∀ ι ∈ θ, ∀ r ∈ N, ZFSet.IsFunc ι (zfNat.{u} 2) r →
      (∀ η ∈ ι, Step η (restrict r η) (apply r η)) → ∃ b ∈ zfNat.{u} 2, Step ι r b := by
    intro ι _ r _ _ _
    by_cases h : Good ι r
    · exact ⟨{∅}, h12, Or.inl ⟨h, rfl⟩⟩
    · exact ⟨∅, h02, Or.inr ⟨h, rfl⟩⟩
  obtain ⟨f, hfIn, hfStep⟩ := exists_ord_seq_of_step hθM hθOrd h2M h02 hStepDef hStepEx
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hθM h2M).mp hfIn
  let A' := ZFSet.sep (fun u => ∃ ι ∈ θ, ZFSet.pair ι u ∈ W ∧ ZFSet.pair ι {∅} ∈ f) T
  have hA'M : A' ∈ N := by
    have hD : Definable1 N (fun u => ∃ ι ∈ θ, ZFSet.pair ι u ∈ W ∧ ZFSet.pair ι {∅} ∈ f) :=
      (Delta0Pred.bex_const hT hθM
        ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).and
          (((Delta0Pred.pair_mem_const hT hNe hfM 1 0).spec h1M).reindex
            (fun | 0 => 0 | n => n)))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD hTM
  have h1Ne0 : ({∅} : ZFSet.{u}) ≠ ∅ := fun h => by
    have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [h] at h0; exact ZFSet.notMem_empty ∅ h0
  have hGoodOf1 : ∀ ι ∈ θ, ZFSet.pair ι {∅} ∈ f → Good ι (restrict f ι) := by
    intro ι hι h1
    have hApp : apply f ι = {∅} := apply_eq_of_mem (isFunction_of_isFunc hfFunc) h1
    rcases hfStep ι hι with ⟨hG, _⟩ | ⟨_, h0⟩
    · exact hG
    · exact (h1Ne0 (hApp.symm.trans h0)).elim
  refine ⟨A', hA'M, fun a ha => ?_, ZFSet.sep_subset, fun s₁ hs₁ s₂ hs₂ hne hsub => ?_,
    fun u hu => ?_⟩
  · obtain ⟨ι, hιθ, hιa⟩ := hWSurj a (hASub ha)
    have hG : Good ι (restrict f ι) := ⟨a, hASub ha, hιa, Or.inl ha⟩
    have hApp : apply f ι = {∅} := by
      rcases hfStep ι hιθ with ⟨_, h1⟩ | ⟨hnG, _⟩
      · exact h1
      · exact (hnG hG).elim
    exact ZFSet.mem_sep.mpr ⟨hASub ha, ι, hιθ, hιa,
      hApp ▸ pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιθ)⟩
  · obtain ⟨hs₁T, ι₁, hι₁θ, hW1, hf1⟩ := ZFSet.mem_sep.mp hs₁
    obtain ⟨hs₂T, ι₂, hι₂θ, hW2, hf2⟩ := ZFSet.mem_sep.mp hs₂
    obtain ⟨u₁, _, hWu1, hC1⟩ := hGoodOf1 ι₁ hι₁θ hf1
    obtain ⟨u₂, _, hWu2, hC2⟩ := hGoodOf1 ι₂ hι₂θ hf2
    have he1 : u₁ = s₁ := (isFunction_of_isFunc hWFunc).2 ι₁ u₁ s₁ hWu1 hW1
    have he2 : u₂ = s₂ := (isFunction_of_isFunc hWFunc).2 ι₂ u₂ s₂ hWu2 hW2
    rw [he1] at hC1; rw [he2] at hC2
    rcases hC1 with hs1A | ⟨hNoA1, hPrev1⟩
    · rcases hC2 with hs2A | ⟨hNoA2, _⟩
      · exact hAAnti s₁ hs1A s₂ hs2A hne hsub
      · exact (hNoA2 s₁ hs1A).2 hsub
    · rcases hC2 with hs2A | ⟨_, hPrev2⟩
      · exact (hNoA1 s₂ hs2A).1 hsub
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι₁θ) (hθOrd.mem hι₂θ) with
          hlt | rfl | hgt
        · exact (hPrev2 ι₁ hlt (pair_mem_restrict.mpr ⟨hf1, hlt⟩) s₁ hs₁T hW1).2 hsub
        · exact hne ((isFunction_of_isFunc hWFunc).2 ι₁ s₁ s₂ hW1 hW2)
        · exact (hPrev1 ι₂ hgt (pair_mem_restrict.mpr ⟨hf2, hgt⟩) s₂ hs₂T hW2).1 hsub
  · obtain ⟨ι, hιθ, hιu⟩ := hWSurj u hu
    by_cases hG : Good ι (restrict f ι)
    · have hApp : apply f ι = {∅} := by
        rcases hfStep ι hιθ with ⟨_, h1⟩ | ⟨hnG, _⟩
        · exact h1
        · exact (hnG hG).elim
      exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, ι, hιθ, hιu, hApp ▸ pair_apply_mem
        (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιθ)⟩, Or.inl fun _ h => h⟩
    · have hNot : ¬ (u ∈ A ∨ ((∀ a ∈ A, ¬ u ⊆ a ∧ ¬ a ⊆ u) ∧
          ∀ η ∈ ι, ZFSet.pair η {∅} ∈ restrict f ι →
            ∀ v ∈ T, ZFSet.pair η v ∈ W → ¬ u ⊆ v ∧ ¬ v ⊆ u)) :=
        fun h => hG ⟨u, hu, hιu, h⟩
      push Not at hNot
      rcases Classical.em (∃ a ∈ A, u ⊆ a ∨ a ⊆ u) with ⟨a, haA, hcomp⟩ | hNoA
      · obtain ⟨ιa, hιaθ, hιaa⟩ := hWSurj a (hASub haA)
        have hGa : Good ιa (restrict f ιa) := ⟨a, hASub haA, hιaa, Or.inl haA⟩
        have hAppa : apply f ιa = {∅} := by
          rcases hfStep ιa hιaθ with ⟨_, h1⟩ | ⟨hnG, _⟩
          · exact h1
          · exact (hnG hGa).elim
        exact ⟨a, ZFSet.mem_sep.mpr ⟨hASub haA, ιa, hιaθ, hιaa, hAppa ▸ pair_apply_mem
          (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hιaθ)⟩, hcomp⟩
      · push Not at hNoA
        have hEx := hNot.2 hNoA
        obtain ⟨η, hηι, hηf, v, hvT, hηv, hcomp⟩ := hEx
        have hηθ : η ∈ θ := hθOrd.isTransitive _ hιθ hηι
        refine ⟨v, ZFSet.mem_sep.mpr ⟨hvT, η, hηθ, hηv, (pair_mem_restrict.mp hηf).1⟩, ?_⟩
        by_contra hnc; push Not at hnc; exact hnc.2 (hcomp hnc.1)

/-- Bookkeeping function `π : κ → κ × κ` inside `M` hitting every `(η, ι) ∈ κ × κ` at some
`ξ ∈ κ` with `η ∈ ξ`. -/
lemma exists_bookkeeping_kappa {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    ∃ π ∈ M, ZFSet.IsFunc κ (ZFSet.prod κ κ) π ∧
      ∀ η ∈ κ, ∀ ι ∈ κ, ∃ ξ ∈ κ, η ∈ ξ ∧ apply π ξ = ZFSet.pair η ι := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hKKM : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  have hKKKM : ZFSet.prod (ZFSet.prod κ κ) κ ∈ M := TransitiveModel.prod_mem hKKM hκM
  have hInj3 : HasInjectionIn M (ZFSet.prod (ZFSet.prod κ κ) κ) κ :=
    hasInjectionIn_trans hKKKM hKKM hκM
      (hasInjectionIn_prod_map hKKM hκM hκM hκM
        (hasInjectionIn_card_prod_self hκM hκCard hWκ) (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCard hWκ)
  obtain ⟨e, heM, heInj⟩ := hInj3
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have h00M : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  let π := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair ξ pr ∧
        ((∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e) ∨
         (pr = ZFSet.pair ∅ ∅ ∧ ∀ pr' ∈ ZFSet.prod κ κ, ∀ γ ∈ κ,
           ZFSet.pair (ZFSet.pair pr' γ) ξ ∉ e))) (ZFSet.prod κ (ZFSet.prod κ κ))
  have hπM : π ∈ M := by
    have hPairIn : Delta0Pred M (fun ρ => ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) (ρ 2) ∈ e) :=
      (Delta0Pred.bex_const hT hKKKM
        ((Delta0Pred.isPair hT hNe 2 1 0).and
          (Delta0Pred.pair_mem_const hT hNe heM 0 3))).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨w, _, hw, hwe⟩ => hw ▸ hwe, fun h =>
          ⟨ZFSet.pair (ρ 1) (ρ 0), (ZFSet.pair_mem_prod.mp (heInj.1.1 h)).1, rfl, h⟩⟩
    have hD : Definable1 M (fun z =>
        ∃ ξ ∈ κ, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair ξ pr ∧
          ((∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e) ∨
           (pr = ZFSet.pair ∅ ∅ ∧ ∀ pr' ∈ ZFSet.prod κ κ, ∀ γ ∈ κ,
             ZFSet.pair (ZFSet.pair pr' γ) ξ ∉ e))) :=
      (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hKKM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          ((Delta0Pred.bex_const hT hκM hPairIn).or
           ((((Delta0Pred.eq hNe 1 0).spec h00M).reindex (fun | 0 => 0 | n => n)).and
             (Delta0Pred.ball_const hT hKKM (Delta0Pred.ball_const hT hκM
               (hPairIn.reindex (fun | 0 => 0 | 1 => 1 | 2 => 3 | n => n)).not))))))
        ).toDefinable.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM hKKM)
  have hπFunc : ZFSet.IsFunc κ (ZFSet.prod κ κ) π := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hex : ∃ pr ∈ ZFSet.prod κ κ, ∃ γ ∈ κ, ZFSet.pair (ZFSet.pair pr γ) ξ ∈ e
    · obtain ⟨pr, hpr, γ, hγ, hemem⟩ := hex
      refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hpr⟩,
        ξ, hξ, pr, hpr, rfl, Or.inl ⟨γ, hγ, hemem⟩⟩, fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'K, hp', hc⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨γ', hγ', hemem'⟩ | ⟨_, hno⟩
      · exact (ZFSet.pair_inj.mp (heInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hpr'K, hγ'⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨hpr, hγ⟩) ξ hξ hemem' hemem)).1
      · exact (hno pr hpr γ hγ hemem).elim
    · push Not at hex
      refine ⟨ZFSet.pair ∅ ∅, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, h0κ⟩⟩,
         ξ, hξ, ZFSet.pair ∅ ∅, ZFSet.pair_mem_prod.mpr ⟨h0κ, h0κ⟩, rfl, Or.inr ⟨rfl, hex⟩⟩,
        fun pr' hpr' => ?_⟩
      obtain ⟨_, _, _, _, hpr'K, hp', hc⟩ := ZFSet.mem_sep.mp hpr'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      rcases hc with ⟨γ', hγ', hemem'⟩ | ⟨rfl, _⟩
      · exact (hex pr' hpr'K γ' hγ' hemem').elim
      · rfl
  refine ⟨π, hπM, hπFunc, fun η hη ι hι => ?_⟩
  by_contra hNone
  push Not at hNone
  -- Every `γ ∈ κ` then maps via `e(((η, ι), γ))` into `zfSucc η ∈ κ`, contradicting `IsCardinalIn`.
  have hsηκ : zfSucc η ∈ κ := zfSucc_mem_of_isCard hκM hκCard hWκ hη
  have hsηM : zfSucc η ∈ M := hT hκM hsηκ
  have hprM : ZFSet.pair η ι ∈ M := TransitiveModel.pair_mem (hT hκM hη) (hT hκM hι)
  let g := ZFSet.sep (fun z => ∃ γ ∈ κ, ∃ ξ ∈ zfSucc η, z = ZFSet.pair γ ξ ∧
      ZFSet.pair (ZFSet.pair (ZFSet.pair η ι) γ) ξ ∈ e) (ZFSet.prod κ (zfSucc η))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z => ∃ γ ∈ κ, ∃ ξ ∈ zfSucc η, z = ZFSet.pair γ ξ ∧
        ∃ w ∈ ZFSet.prod (ZFSet.prod κ κ) κ, w = ZFSet.pair (ZFSet.pair η ι) γ ∧
          ZFSet.pair w ξ ∈ e) :=
      (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hsηM
        ((Delta0Pred.isPair hT hNe 1 0 2).and
          (Delta0Pred.bex_const hT hKKKM
            ((((Delta0Pred.isPair hT hNe 0 2 1).spec hprM).reindex
              (fun | 0 => 0 | 1 => 2 | n => n)).and
              (Delta0Pred.pair_mem_const hT hNe heM 0 1)))))).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hκM hsηM)
    refine exists_congr fun γ => and_congr_right fun hγ =>
      exists_congr fun ξ => and_congr_right fun _ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, hw, hwe⟩ => hw ▸ hwe, fun h =>
      ⟨ZFSet.pair (ZFSet.pair η ι) γ,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ⟩, rfl, h⟩⟩
  have hgInj : IsInjection κ (zfSucc η) g := by
    refine ⟨⟨ZFSet.sep_subset, fun γ hγ => ?_⟩, fun γ₁ hγ₁ γ₂ hγ₂ ξ hξ h1 h2 => ?_⟩
    · obtain ⟨ξ, hemem, huniq⟩ := heInj.1.2 (ZFSet.pair (ZFSet.pair η ι) γ)
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ⟩)
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hemem)).2
      have hApp : apply π ξ = ZFSet.pair η ι :=
        apply_eq_of_mem (isFunction_of_isFunc hπFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩⟩,
            ξ, hξκ, ZFSet.pair η ι, ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, rfl,
            Or.inl ⟨γ, hγ, hemem⟩⟩)
      have hξIn : ξ ∈ zfSucc η := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hκCard.1.mem hη) (hκCard.1.mem hξκ) with
          hlt | rfl | hgt
        · exact (hNone ξ hξκ hlt hApp).elim
        · exact mem_zfSucc_self η
        · exact mem_zfSucc.mpr (Or.inr hgt)
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξIn⟩,
        γ, hγ, ξ, hξIn, rfl, hemem⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', hemem'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact huniq ξ' hemem'
    · obtain ⟨_, _, _, _, _, hp1, h1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, h2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (heInj.2 _
        (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ₁⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hι⟩, hγ₂⟩)
        ξ (hκCard.1.isTransitive _ hsηκ hξ) h1' h2')).2
  exact hκCard.2 (zfSucc η) hsηκ ⟨g, hgM, hgInj⟩

/-- A uniform function `E ∈ M` assigning to every condition `p = (α, t) ∈ P` a surjection
`apply E p : κ ↠ t` (as a member of `funsIn M κ (binSeqsLtIn M κ⁺)`). -/
lemma exists_cond_tree_enum {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) :
    let poset := higherSouslinPoset M hκM hκCard hWκ
    let Bin := binSeqsLtIn M (cardSuccIn M κ)
    ∃ E ∈ M, ZFSet.IsFunc poset.P (TransitiveModel.funsIn M κ Bin) E ∧
      ∀ p ∈ poset.P, ∀ α t, p = ZFSet.pair α t → ran (apply E p) = t := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let poset := higherSouslinPoset M hκM hκCard hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  let Bin := binSeqsLtIn M κp
  have hBinM : Bin ∈ M := binSeqsLtIn_mem hκpM
  let FκB := TransitiveModel.funsIn M κ Bin
  have hFκBM : FκB ∈ M := TransitiveModel.funsIn_mem hκM hBinM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hFκBM
  have hMatchDef : Definable2 M (fun p f =>
      ∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
        (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
        (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) :=
    (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT (TransitiveModel.powersetIn_mem hBinM)
      ((Delta0Pred.isPair hT hNe 1 0 2).and
        ((Delta0Pred.ball hT 0
          (Delta0Pred.bex_const hT hκM (Delta0Pred.pair_mem hT hNe 0 1 5))).and
         (Delta0Pred.ball_const hT hκM (Delta0Pred.ball_const hT hBinM
           ((Delta0Pred.pair_mem hT hNe 1 0 5).imp
             (Delta0Pred.mem hNe 0 2)))))))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hMatchIff : ∀ p ∈ poset.P, ∀ f ∈ FκB,
      (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
        (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
        (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ↔
      (∃ α t, p = ZFSet.pair α t ∧ ran f = t) := by
    intro p hp f hf
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hκM hBinM).mp hf
    constructor
    · rintro ⟨α, _, t, _, rfl, h1, h2⟩
      refine ⟨α, t, rfl, ?_⟩
      ext u; rw [mem_ran]
      exact ⟨fun ⟨ξ, hξu⟩ => h2 ξ (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1 u
        (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).2 hξu,
        fun hu => let ⟨ξ, _, hξu⟩ := h1 u hu; ⟨ξ, hξu⟩⟩
    · rintro ⟨α, t, rfl, hRan⟩
      obtain ⟨_, _, hpEq, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      have htIn : t ∈ TransitiveModel.powersetIn M Bin :=
        (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hC.2.1, hC.2.2.1⟩
      refine ⟨α, hC.1, t, htIn, rfl, fun u hu => ?_, fun ξ _ u _ hξu => hRan ▸ mem_ran.mpr ⟨ξ, hξu⟩⟩
      obtain ⟨ξ, hξu⟩ := mem_ran.mp (hRan.symm ▸ hu)
      exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hfFunc.1 hξu)).1, hξu⟩
  have hHasSurj : ∀ p ∈ poset.P, ∃ f ∈ FκB, ∃ α t, p = ZFSet.pair α t ∧ ran f = t := by
    intro p hp
    obtain ⟨α, t, rfl, hC⟩ := (mem_higherSouslinPoset_iff hκM hκCard hWκ).mp hp
    obtain ⟨e, heM, heInj⟩ := hC.2.2.2.2.1
    have htM : t ∈ M := hC.2.1
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    let f := ZFSet.sep (fun z => ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
        (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) (ZFSet.prod κ t)
    have hfM : f ∈ M := by
      have hD : Definable1 M (fun z => ∃ ξ ∈ κ, ∃ u ∈ t, z = ZFSet.pair ξ u ∧
          (ZFSet.pair u ξ ∈ e ∨ (u = ∅ ∧ ∀ u' ∈ t, ZFSet.pair u' ξ ∉ e))) :=
        (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT htM
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
             (((Delta0Pred.eq hNe 1 0).spec h0M).and
               (Delta0Pred.ball_const hT htM
                 (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM htM)
    have hfFunc : ZFSet.IsFunc κ Bin f := by
      refine ⟨fun z hz => by
        obtain ⟨ξ, hξ, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, hC.2.2.1 hu⟩, fun ξ hξ => ?_⟩
      by_cases hex : ∃ u ∈ t, ZFSet.pair u ξ ∈ e
      · obtain ⟨u, hut, hue⟩ := hex
        refine ⟨u, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hut⟩,
          ξ, hξ, u, hut, rfl, Or.inl hue⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, hu't, hp', hc⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with hu'e | ⟨_, hno⟩
        · exact heInj.2 u' hu't u hut ξ hξ hu'e hue
        · exact (hno u hut hue).elim
      · push Not at hex
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hC.2.2.2.2.2.1⟩,
          ξ, hξ, ∅, hC.2.2.2.2.2.1, rfl, Or.inr ⟨rfl, hex⟩⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, hu't, hp', hc⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with hu'e | ⟨rfl, _⟩
        · exact (hex u' hu't hu'e).elim
        · rfl
    refine ⟨f, (TransitiveModel.mem_funsIn hκM hBinM).mpr ⟨hfM, hfFunc⟩, α, t, rfl, ?_⟩
    ext u; rw [mem_ran]
    constructor
    · rintro ⟨ξ, hξu⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξu)).2
    · intro hut
      obtain ⟨ξ, huξ, _⟩ := heInj.1.2 u hut
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 huξ)).2
      exact ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hut⟩,
        ξ, hξκ, u, hut, rfl, Or.inl huξ⟩⟩
  let E := ZFSet.sep (fun z => ∃ p ∈ poset.P, ∃ f ∈ FκB, z = ZFSet.pair p f ∧
      ∃ ι ∈ θ, ZFSet.pair ι f ∈ W ∧ (∃ α t, p = ZFSet.pair α t ∧ ran f = t) ∧
        ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
          ¬ (∃ α t, p = ZFSet.pair α t ∧ ran f' = t)) (ZFSet.prod poset.P FκB)
  have hEM : E ∈ M := by
    have hD1 : Definable1 M (fun z => ∃ p ∈ poset.P, ∃ f ∈ FκB, z = ZFSet.pair p f ∧
        ∃ ι ∈ θ, ZFSet.pair ι f ∈ W ∧
          (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
            (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f) ∧
            (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f → u ∈ t)) ∧
          ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
            ¬ (∃ α ∈ κp, ∃ t ∈ TransitiveModel.powersetIn M Bin, p = ZFSet.pair α t ∧
              (∀ u ∈ t, ∃ ξ ∈ κ, ZFSet.pair ξ u ∈ f') ∧
              (∀ ξ ∈ κ, ∀ u ∈ Bin, ZFSet.pair ξ u ∈ f' → u ∈ t))) :=
      (DefinablePred.bex_const hT poset.P_mem (DefinablePred.bex_const hT hFκBM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT hθM
            ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
              ((hMatchDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hFκBM
                  ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                    (hMatchDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem poset.P_mem hFκBM)
    refine exists_congr fun p => and_congr_right fun hp =>
      exists_congr fun f => and_congr_right fun hf => and_congr_right fun _ =>
        exists_congr fun ι => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (hMatchIff p hp f hf) ?_
    exact forall_congr' fun ι' => imp_congr_right fun _ =>
      forall_congr' fun f' => imp_congr_right fun hf' => imp_congr_right fun _ =>
        not_congr (hMatchIff p hp f' hf')
  have hEFunc : ZFSet.IsFunc poset.P FκB E := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    obtain ⟨f₀, hf₀, hM₀⟩ := hHasSurj p hp
    obtain ⟨ι₀, hι₀θ, hι₀f₀⟩ := hWSurj f₀ hf₀
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ f ∈ FκB, ZFSet.pair ι f ∈ W ∧
      ∃ α t, p = ZFSet.pair α t ∧ ran f = t}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, f₀, hf₀, hι₀f₀, hM₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, f, hfF, hιf, hMf⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ f' ∈ FκB, ZFSet.pair ι' f' ∈ W →
        ¬ (∃ α t, p = ZFSet.pair α t ∧ ran f' = t) := fun ι' hι' f' hf' hW' hM' =>
      ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', f', hf', hW', hM'⟩ hι'
    refine ⟨f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hfF⟩,
      p, hp, f, hfF, rfl, ι, hιθ, hιf, hMf, hMin⟩, fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, hf'F, hp', ι', hι'θ, hι'f', hMf', hMin'⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with hlt | heq | hgt
      · exact (hMin ι' hlt f' hf'F hι'f' hMf').elim
      · exact heq
      · exact (hMin' ι hgt f hfF hιf hMf).elim
    exact (isFunction_of_isFunc hWFunc).2 ι f' f (hιEq ▸ hι'f') hιf
  refine ⟨E, hEM, hEFunc, fun p hp α t hpEq => ?_⟩
  have hMem : ZFSet.pair p (apply E p) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hEFunc) ((dom_eq_of_isFunc hEFunc).symm ▸ hp)
  obtain ⟨_, _, _, _, _, hp', _, _, _, ⟨α', t', hpEq', hRan⟩, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq.symm.trans hpEq')
  exact hRan

end HigherSouslinPoset

end TopologyByExample.Forcing
