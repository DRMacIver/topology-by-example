/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Mixing names along an antichain

Suppose that densely many conditions below `q` have a name with a given definable property. Then
there are an antichain which is predense below `q` and one name which each member of the antichain
forces to be equal to a name with this property.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TwoStepProper

/-- Let `P` be a forcing poset, `q ∈ P.P`, `B ∈ M` a set of `P`-names and `Φ(r, σ)` a definable
predicate (`Definable2`) such that every `r ≤ q` has `r' ≤ r` and `σ ∈ B` with `Φ r' σ`. Then there
are a `P`-name `τ_mix ∈ M` and an antichain `A ⊆ P.P` below `q` and predense below `q` such that
every `a ∈ A` has some `σ ∈ B` with `Φ a σ` and `ForcesEq P a τ_mix σ`. -/
theorem mixName_exists (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {q B : ZFSet.{u}} (hqP : q ∈ poset.P) (hBM : B ∈ M.carrier)
    (hBNames : ∀ σ ∈ B, IsName poset.P σ)
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} (hΦDef : Definable2 M.carrier Φ)
    (hΦDense : ∀ r ∈ poset.P, poset.Le r q →
      ∃ r' ∈ poset.P, poset.Le r' r ∧ ∃ σ ∈ B, Φ r' σ) :
    ∃ (A : ZFSet.{u}) (τ_mix : ZFSet.{u}),
      A ∈ M.carrier ∧ poset.IsAntichain A ∧
      (∀ a ∈ A, poset.Le a q ∧ ∃ σ ∈ B, Φ a σ ∧ ForcesEq poset a τ_mix σ) ∧
      IsPredenseBelow poset A q ∧
      τ_mix ∈ M.carrier ∧ IsName poset.P τ_mix := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hqM : q ∈ M.carrier := hTrans poset.P_mem hqP
  -- `W = { r ∈ P | r ≤ q ∧ ∃ σ ∈ B, Φ r σ } ∈ M`.
  let W := ZFSet.sep (fun r => poset.Le r q ∧ ∃ σ ∈ B, Φ r σ) poset.P
  have hWM : W ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun r => poset.Le r q ∧ ∃ σ ∈ B, Φ r σ) :=
      ((((poset.delta0_le 1 0).spec hqM).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]).and
        ((DefinablePred.bex_const hTrans hBM
          (hΦDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ])).of_iff fun _ _ => Iff.rfl
    exact TransitiveModel.sep_mem_of_definable hP poset.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset poset hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn poset).mp hAIn
  have hAPred : IsPredenseBelow poset A q := fun r hrq => by
    obtain ⟨r', hr'P, hr'r, σ, hσB, hΦr'⟩ := hΦDense r hrq.mem_left hrq
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P, hr'r.trans hrq, σ, hσB, hΦr'⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- For each `a ∈ A`, pick the `e`-least `σ_a ∈ B` with `Φ a σ_a`!
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hBM
  let Pick (a σ : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ σ ∈ e ∧ σ ∈ B ∧ Φ a σ ∧
      ∀ η ∈ ξ, ∀ σ' ∈ B, ZFSet.pair η σ' ∈ e → ¬ Φ a σ'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hBM 2).toDefinable.and
          ((hΦDef.reindex (fun | 0 => 1 | _ => 2)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hBM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                  (hΦDef.reindex (fun | 0 => 3 | _ => 0)).not))))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  -- Ambient domain of names: `U = ⋃_{σ ∈ B} dom σ ∈ M`.
  let U := ZFSet.sep (fun π => ∃ σ ∈ B, π ∈ dom σ)
    (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion B)))
  have hUM : U ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ σ ∈ ρ 1, ρ 0 ∈ dom σ) :=
      PureDelta0.bex 1 (PureDelta0.mem_dom 1 0)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hBM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hBM)))
  have hDomSubU : ∀ σ ∈ B, dom σ ⊆ U := fun σ hσB π hπ => by
    obtain ⟨s, hπs⟩ := mem_dom.mp hπ
    refine ZFSet.mem_sep.mpr ⟨ZFSet.mem_sUnion.mpr ⟨{π}, ZFSet.mem_sUnion.mpr
      ⟨ZFSet.pair π s, ZFSet.mem_sUnion.mpr ⟨σ, hσB, hπs⟩,
        ZFSet.mem_pair.mpr (Or.inl rfl)⟩, ZFSet.mem_singleton.mpr rfl⟩, σ, hσB, hπ⟩
  -- Mix name: `τ_mix = { (π, w) ∈ U × P | ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s, (π, s) ∈ σ, w ≤ a,s }`.
  let τ_mix := ZFSet.sep (fun pr => ∃ π ∈ U, ∃ w ∈ poset.P, pr = ZFSet.pair π w ∧
      ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧
        poset.Le w a ∧ poset.Le w s) (ZFSet.prod U poset.P)
  have hτM : τ_mix ∈ M.carrier := by
    -- `0=pr` -> `bex U (π)` -> `bex P (w)` -> `bex A (a)` -> `bex B (σ)` -> `bex P (s)`:
    -- at `s`: `0=s, 1=σ, 2=a, 3=w, 4=π, 5=pr`
    have hP : Definable1 M.carrier (fun pr => ∃ π ∈ U, ∃ w ∈ poset.P, pr = ZFSet.pair π w ∧
        ∃ a ∈ A, ∃ σ ∈ B, Pick a σ ∧ ∃ s ∈ poset.P, ZFSet.pair π s ∈ σ ∧
          poset.Le w a ∧ poset.Le w s) :=
      (DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans poset.P_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hBM
            ((hPickDef.reindex (fun | 0 => 1 | _ => 0)).and
              (DefinablePred.bex_const hTrans poset.P_mem
                ((Delta0Pred.pair_mem hTrans hNe 4 0 1).toDefinable.and
                  ((poset.delta0_le 3 2).toDefinable.and
                    (poset.delta0_le 3 0).toDefinable))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hUM poset.P_mem)
  have hτName : IsName poset.P τ_mix := isName_iff.mpr fun z hz => by
    obtain ⟨_, π, _, w, hwP, rfl, _, _, σ, hσB, _, s, _, hπs, _, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨π, w, rfl, hwP, ((hBNames σ hσB).of_pair_mem hπs).1⟩
  refine ⟨A, τ_mix, hAM, hAAnti, fun a haA => ?_, hAPred, hτM, hτName⟩
  have haW : a ∈ W := hASubW haA
  obtain ⟨haP, haq, σ₁, hσ₁B, hΦa⟩ := ZFSet.mem_sep.mp haW
  obtain ⟨ξ₁, hξ₁γ, hξ₁σ₁⟩ := heSurj σ₁ hσ₁B
  let S : Set Ordinal.{u} :=
    { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ σ ∈ B, ZFSet.pair ξ σ ∈ e ∧ Φ a σ }
  obtain ⟨ξ₀, hξ₀γ, hξ₀rk, σ₀, hσ₀B, hξ₀σ₀, hΦ₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, σ₁, hσ₁B, hξ₁σ₁, hΦa⟩
  have hMin : ∀ η ∈ ξ₀, ∀ σ' ∈ B, ZFSet.pair η σ' ∈ e → ¬ Φ a σ' := fun η hη σ' hσ'B hησ' hΦ' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, σ', hσ'B, hησ', hΦ'⟩
      (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
  have hPick₀ : Pick a σ₀ := ⟨ξ₀, hξ₀γ, hξ₀σ₀, hσ₀B, hΦ₀, hMin⟩
  have hPickUniq : ∀ σ, Pick a σ → σ = σ₀ := by
    rintro σ ⟨ξ', hξ'γ, hξ'σ, hσB, hΦσ, hMin'⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin ξ' hlt σ hσB hξ'σ hΦσ).elim
      · exact heq
      · exact (hMin' ξ₀ hgt σ₀ hσ₀B hξ₀σ₀ hΦ₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ σ σ₀ (hξEq ▸ hξ'σ) hξ₀σ₀
  refine ⟨haq, σ₀, hσ₀B, hΦ₀, ?_⟩
  rw [forcesEq_iff_forall_generic M poset haP hτM (hTrans hBM hσ₀B) hτName (hBNames σ₀ hσ₀B)]
  intro G hG haG
  ext y
  rw [mem_val, mem_val]
  constructor
  · rintro ⟨π, w, hπw, hwG, rfl⟩
    obtain ⟨_, _, _, _, _, hp, a', ha'A, σ', _, hPick', s, _, hπs, hwa', hws⟩ :=
      ZFSet.mem_sep.mp hπw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have ha'G : a' ∈ G := hG.upward hwG (hAAnti.1 ha'A) hwa'
    have haEq : a' = a := by
      by_contra hne
      obtain ⟨v, hvG, hva', hva⟩ := hG.directed ha'G haG
      exact hAAnti.2 a' ha'A a haA hne ⟨v, hG.subset hvG, hva', hva⟩
    subst haEq
    have hσEq : σ' = σ₀ := hPickUniq σ' hPick'
    subst hσEq
    exact ⟨π, s, hπs, hG.upward hwG hws.mem_right hws, rfl⟩
  · rintro ⟨π, s, hπs, hsG, rfl⟩
    obtain ⟨w, hwG, hwa, hws⟩ := hG.directed haG hsG
    have hπU : π ∈ U := hDomSubU σ₀ hσ₀B (mem_dom.mpr ⟨s, hπs⟩)
    exact ⟨π, w, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hπU, hG.subset hwG⟩,
      π, hπU, w, hG.subset hwG, rfl, a, haA, σ₀, hσ₀B, hPick₀, s, hG.subset hsG, hπs,
      hwa, hws⟩, hwG, rfl⟩

end TwoStepProper

end TopologyByExample.Forcing
