/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Cardinals after forcing with trees

Let GCH hold in the ground model and let `κ` be regular and uncountable. The poset of trees
preserves all cardinals and GCH. For every `β` in `κ⁺` the conditions whose top level is at `β` or
above are dense.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

/-- `higherSouslinPoset M κ` preserves every cardinal of `M` (hence preserves `cardSuccIn`). -/
theorem higherSouslinPoset_preserves_cardinals (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam) :
    IsCardinalIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier lam := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hTMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  let κp := cardSuccIn M.carrier κ
  have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
  have hWκp : ZFSet.omega.{u} ⊆ κp := fun z hz =>
    hκpCard.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκReg.1.1) (hWκ hz)
  rcases ZFSet.IsOrdinal.mem_trichotomous hκpCard.1 hlamCard.1 with hlt | heq | hgt
  · exact small_poset_preserves_cardinals_gt M poset hκpM hκpCard hWκp
      (hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 hWκ) hG hlamM hlamCard hlt
  · -- `lam ≤ κp`: any `α ∈ lam` has `α ∈ κp`, so `α ↪ κ` in `M`, and a surjection `κ ↠ lam` in `MG`
    -- is in `M` by `(κ, ∞)`-distributivity!
    refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
    have hακp : α ∈ κp := heq ▸ hαlam
    have hαM : α ∈ M.carrier := hT hlamM hαlam
    obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn hκM hακp
    have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamCard.1 with hlt | h0 | hgt'
      · exact hlt
      · exact (ZFSet.notMem_empty α (h0.symm ▸ hαlam)).elim
      · exact (ZFSet.notMem_empty _ hgt').elim
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    -- Build `g : κ → lam` in `MG` sending `ξ ↦ x` if `∃ y ∈ α, (y, ξ) ∈ e ∧ (x, y) ∈ f`, else `∅`.
    let g := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ x ∈ lam, z = ZFSet.pair ξ x ∧
          ((∃ y ∈ α, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f) ∨
           (x = ∅ ∧ ∀ y ∈ α, ∀ x' ∈ lam, ¬ (ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x' y ∈ f))))
      (ZFSet.prod κ lam)
    have hgMG : g ∈ MG := by
      have hD : Definable1 MG (fun z =>
          ∃ ξ ∈ κ, ∃ x ∈ lam, z = ZFSet.pair ξ x ∧
            ((∃ y ∈ α, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f) ∨
             (x = ∅ ∧ ∀ y ∈ α, ∀ x' ∈ lam, ¬ (ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x' y ∈ f)))) :=
        (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub hlamM)
          ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
            ((Delta0Pred.bex_const hTMG (hSub hαM)
              ((Delta0Pred.pair_mem_const hTMG hNeMG (hSub heM) 0 2).and
                (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 1 0))).or
             (((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M)).and
               (Delta0Pred.ball_const hTMG (hSub hαM) (Delta0Pred.ball_const hTMG (hSub hlamM)
                 ((Delta0Pred.pair_mem_const hTMG hNeMG (hSub heM) 1 3).and
                   (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 0 1)).not))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD
        (TransitiveModel.prod_mem (hSub hκM) (hSub hlamM))
    have hgFunc : ZFSet.IsFunc κ lam g := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      by_cases hex : ∃ y ∈ α, ∃ x ∈ lam, ZFSet.pair y ξ ∈ e ∧ ZFSet.pair x y ∈ f
      · obtain ⟨y, hyα, x, hxlam, hye, hxf⟩ := hex
        refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxlam⟩,
          ξ, hξ, x, hxlam, rfl, Or.inl ⟨y, hyα, hye, hxf⟩⟩, fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'lam, hp', hc⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨y', hy'α, hy'e, hx'f⟩ | ⟨_, hno⟩
        · have hyEq : y' = y := heInj.2 y' hy'α y hyα ξ hξ hy'e hye
          exact hfInj.2 x' hx'lam x hxlam y hyα (hyEq ▸ hx'f) hxf
        · exact (hno y hyα x hxlam ⟨hye, hxf⟩).elim
      · push Not at hex
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0lam⟩,
          ξ, hξ, ∅, h0lam, rfl, Or.inr ⟨rfl, fun y hy x' hx' h => hex y hy x' hx' h.1 h.2⟩⟩,
          fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'lam, hp', hc⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨y', hy'α, hy'e, hx'f⟩ | ⟨rfl, _⟩
        · exact (hex y' hy'α x' hx'lam hy'e hx'f).elim
        · rfl
    have hgM : g ∈ M.carrier :=
      higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG hlamM hgMG hgFunc
    have hgSurj : HasSurjectionIn M.carrier κ lam := by
      refine ⟨g, hgM, hgFunc, fun x hx => ?_⟩
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x hx
      have hyα : y ∈ α := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨ξ, hyξ, _⟩ := heInj.1.2 y hyα
      have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyξ)).2
      exact ⟨ξ, hξκ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hx⟩,
        ξ, hξκ, x, hx, rfl, Or.inl ⟨y, hyα, hyξ, hxy⟩⟩⟩
    have hlamκ : HasInjectionIn M.carrier lam κ :=
      hasInjectionIn_of_hasSurjectionIn hlamM hκM hgSurj
    exact not_hasInjectionIn_cardSuccIn hκM
      (show HasInjectionIn M.carrier κp κ from heq.symm ▸ hlamκ)
  · -- `lam ∈ κp`: same proof (`α ∈ lam → α ∈ κp`)! Wait: `lam ⊆ κ` so even simpler: `f : lam → α`
    -- extends to `κ → α` which is in `M`!
    refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
    have hαM : α ∈ M.carrier := hT hlamM hαlam
    have hlamSub : lam ⊆ κ := by
      -- Since `lam ∈ κp = cardSuccIn M κ` is a cardinal, `lam ≤ κ`, i.e., `lam ⊆ κ`!
      rcases ZFSet.IsOrdinal.mem_trichotomous hlamCard.1 hκReg.1.1 with hlt | rfl | hgt'
      · exact hκReg.1.1.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hlamCard.2 κ hgt' (hasInjectionIn_of_mem_cardSuccIn hκM hgt)).elim
    have h0α : (∅ : ZFSet.{u}) ∈ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty (hlamCard.1.mem hαlam) with
        hlt | h0 | hgt'
      · exact hlt
      · exfalso
        have h0lam : (∅ : ZFSet.{u}) ∈ lam := by
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hlamCard.1 with h1 | h2 | h3
          · exact h1
          · exact (ZFSet.notMem_empty α (h2.symm ▸ hαlam)).elim
          · exact (ZFSet.notMem_empty _ h3).elim
        obtain ⟨y, hy, _⟩ := hfInj.1.2 ∅ h0lam
        exact ZFSet.notMem_empty y (h0 ▸ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hy)).2)
      · exact (ZFSet.notMem_empty _ hgt').elim
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    let g := ZFSet.sep (fun z =>
        ∃ ξ ∈ κ, ∃ y ∈ α, z = ZFSet.pair ξ y ∧
          ((ξ ∈ lam ∧ ZFSet.pair ξ y ∈ f) ∨ (ξ ∉ lam ∧ y = ∅))) (ZFSet.prod κ α)
    have hgMG : g ∈ MG := by
      have hD : Definable1 MG (fun z =>
          ∃ ξ ∈ κ, ∃ y ∈ α, z = ZFSet.pair ξ y ∧
            ((ξ ∈ lam ∧ ZFSet.pair ξ y ∈ f) ∨ (ξ ∉ lam ∧ y = ∅))) :=
        (Delta0Pred.bex_const hTMG (hSub hκM) (Delta0Pred.bex_const hTMG (hSub hαM)
          ((Delta0Pred.isPair hTMG hNeMG 1 0 2).and
            (((Delta0Pred.mem_const (hSub hlamM) 1).and
              (Delta0Pred.pair_mem_const hTMG hNeMG hfMG 1 0)).or
             (((Delta0Pred.mem_const (hSub hlamM) 1).not).and
               ((Delta0Pred.eq hNeMG 1 0).spec (hSub h0M))))))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem (hSub hκM) (hSub hαM))
    have hgFunc : ZFSet.IsFunc κ α g := by
      refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
      by_cases hξl : ξ ∈ lam
      · obtain ⟨y, hξy, huniq⟩ := hfInj.1.2 ξ hξl
        have hyα : y ∈ α := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hξy)).2
        refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hyα⟩,
          ξ, hξ, y, hyα, rfl, Or.inl ⟨hξl, hξy⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨_, hξy'⟩ | ⟨hn, _⟩
        · exact huniq y' hξy'
        · exact (hn hξl).elim
      · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0α⟩,
          ξ, hξ, ∅, h0α, rfl, Or.inr ⟨hξl, rfl⟩⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨hl, _⟩ | ⟨_, rfl⟩
        · exact (hξl hl).elim
        · rfl
    have hgM : g ∈ M.carrier :=
      higherSouslinPoset_no_new_funs_kappa M hGCH hκM hκReg hWκLt hG hαM hgMG hgFunc
    have hfEq : f = restrict g lam := by
      ext z; rw [mem_restrict]
      constructor
      · intro hz
        obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hz)
        exact ⟨ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hlamSub hξ, hy⟩,
          ξ, hlamSub hξ, y, hy, rfl, Or.inl ⟨hξ, hz⟩⟩, ξ, hξ, y, rfl⟩
      · rintro ⟨hzg, ξ, hξ, y, rfl⟩
        obtain ⟨_, _, _, _, _, hp', hc⟩ := ZFSet.mem_sep.mp hzg
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hc with ⟨_, hzf⟩ | ⟨hn, _⟩
        · exact hzf
        · exact (hn hξ).elim
    exact hlamCard.2 α hαlam ⟨f, hfEq ▸ restrict_mem hgM hlamM, hfInj⟩

/-- `higherSouslinPoset M κ` preserves `cardSuccIn` for every ordinal `α ∈ M`. -/
lemma higherSouslinPoset_preserves_cardSuccIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    {α : ZFSet.{u}} (hαM : α ∈ M.carrier) (hαOrd : ZFSet.IsOrdinal α) :
    cardSuccIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier α =
    cardSuccIn M.carrier α := by
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hSuccCard : IsCardinalIn MG (cardSuccIn M.carrier α) :=
    higherSouslinPoset_preserves_cardinals M hGCH hκM hκReg hWκLt hG
      (cardSuccIn_mem hαM) (isCardinalIn_cardSuccIn hαM)
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) (hSub hαM))
      (isOrdinal_cardSuccIn (M := M.carrier) hαM) with hlt | heq | hgt
  · obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_mem_cardSuccIn hαM hlt
    exact (not_hasInjectionIn_cardSuccIn (M := MG) (hSub hαM) ⟨f, hSub hfM, hfInj⟩).elim
  · exact heq
  · exact (hSuccCard.2 α (mem_cardSuccIn_of_isOrdinal hαM hαOrd)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) (hSub hαM) hgt)).elim

/-- `higherSouslinPoset M κ` preserves `alephNatIn` for every `n : ℕ`. -/
lemma higherSouslinPoset_preserves_alephNatIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
    (n : ℕ) :
    alephNatIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier n =
    alephNatIn M.carrier n := by
  have : TransitiveModel M.carrier := M.model
  induction n with
  | zero => rfl
  | succ k ih =>
    change cardSuccIn _ (alephNatIn _ k) = cardSuccIn M.carrier (alephNatIn M.carrier k)
    rw [ih]
    exact higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG
      (alephNatIn_mem k) (isOrdinal_alephNatIn k)

/-- `higherSouslinPoset M κ` preserves `GCHIn`. -/
theorem higherSouslinPoset_preserves_gchIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G) :
    GCHIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier := by
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M.carrier hκM hκReg.1 hWκ
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  intro lam hlamMG hlamCardMG hWlam
  have hlamM : lam ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hlamCardMG.1).mp hlamMG
  have hlamCardM : IsCardinalIn M.carrier lam :=
    ⟨hlamCardMG.1, fun α hα ⟨f, hfM, hfInj⟩ => hlamCardMG.2 α hα ⟨f, hSub hfM, hfInj⟩⟩
  have hSuccEq : cardSuccIn MG lam = cardSuccIn M.carrier lam :=
    higherSouslinPoset_preserves_cardSuccIn M hGCH hκM hκReg hWκLt hG hlamM hlamCardM.1
  rw [hSuccEq]
  rcases ZFSet.IsOrdinal.mem_trichotomous hlamCardM.1 hκReg.1.1 with hlt | hEq | hgt
  · rw [higherSouslinPoset_powersetIn_eq_of_subset M hGCH hκM hκReg hWκLt hG hlamM
      (hκReg.1.1.isTransitive _ hlt)]
    obtain ⟨f, hfM, hfInj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact ⟨f, hSub hfM, hfInj⟩
  · subst hEq
    rw [higherSouslinPoset_powersetIn_eq_of_subset M hGCH hκM hκReg hWκLt hG hlamM (fun _ h => h)]
    obtain ⟨f, hfM, hfInj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact ⟨f, hSub hfM, hfInj⟩
  · -- `κ ∈ lam` ⇒ `cardSuccIn M κ ⊆ lam` ⇒ `|P × lam| ≤ lam` in `M`!
    let κp := cardSuccIn M.carrier κ
    have hκpM : κp ∈ M.carrier := cardSuccIn_mem hκM
    have hκpCard : IsCardinalIn M.carrier κp := isCardinalIn_cardSuccIn hκM
    have hκpSub : κp ⊆ lam := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hκpCard.1 hlamCardM.1 with h1 | rfl | h2
      · exact hlamCardM.1.isTransitive _ h1
      · exact fun _ h => h
      · exact (hlamCardM.2 κ hgt (hasInjectionIn_of_mem_cardSuccIn hκM h2)).elim
    have hPlam : HasInjectionIn M.carrier poset.P lam :=
      hasInjectionIn_trans poset.P_mem hκpM hlamM
        (hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 hWκ)
        (hasInjectionIn_of_subset hκpM hκpSub)
    have hPProdLam : HasInjectionIn M.carrier (ZFSet.prod poset.P lam) lam :=
      hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hlamM)
        (TransitiveModel.prod_mem hlamM hlamM) hlamM
        (hasInjectionIn_prod_map poset.P_mem hlamM hlamM hlamM hPlam (hasInjectionIn_refl hlamM))
        (hasInjectionIn_card_prod_self hlamM hlamCardM hWlam)
    obtain ⟨e1, he1M, he1Inj⟩ := hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.prod_mem poset.P_mem hlamM) hlamM hPProdLam
    obtain ⟨e2, he2M, he2Inj⟩ := hGCH lam hlamM hlamCardM hWlam
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hlamM))
      (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hlamM)))
      (hSub (cardSuccIn_mem hlamM))
      (forcing_powersetIn_bound M poset hG hlamM)
      (hasInjectionIn_trans
        (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hlamM)))
        (hSub (TransitiveModel.powersetIn_mem hlamM))
        (hSub (cardSuccIn_mem hlamM))
        ⟨e1, hSub he1M, he1Inj⟩ ⟨e2, hSub he2M, he2Inj⟩)

/-- For every `β ∈ κ⁺` and every condition `r ∈ P`, there is an extension `q = (α, t) ≤ r`
with `β ⊆ α`. -/
lemma higherSouslinPoset_height_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∀ β ∈ cardSuccIn M κ, ∀ r ∈ poset.P,
      ∃ α t, ZFSet.pair α t ∈ poset.P ∧ poset.Le (ZFSet.pair α t) r ∧ β ⊆ α := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  dsimp only
  intro β
  induction hr : β.rank using WellFoundedLT.induction generalizing β with
  | ind rk ih =>
    intro hβκp r hrP
    have hβOrd : ZFSet.IsOrdinal β := hκpCard.1.mem hβκp
    by_cases hβ0 : β = ∅
    · obtain ⟨α, t, rfl, _⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hrP
      exact ⟨α, t, hrP, poset.le_refl _ hrP, fun z hz => (ZFSet.notMem_empty z (hβ0 ▸ hz)).elim⟩
    by_cases hSucc : ∃ γ ∈ β, β = zfSucc γ
    · obtain ⟨γ, hγβ, hβEq⟩ := hSucc
      have hγRank : γ.rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
      obtain ⟨α₁, t₁, hp₁P, hp₁r, hγα₁⟩ := ih γ.rank hγRank γ rfl
        (hκpCard.1.isTransitive _ hβκp hγβ) r hrP
      obtain ⟨_, _, hpEq, hC₁⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp₁P
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨t₂, _, hC₂, hLe21⟩ := exists_step_ext hκM hκReg.1 hWκ hC₁
      refine ⟨zfSucc α₁, t₂,
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨zfSucc α₁, t₂, rfl, hC₂⟩,
        poset.le_trans hLe21 hp₁r, fun z hz => ?_⟩
      rw [hβEq] at hz
      rcases mem_zfSucc.mp hz with rfl | hzγ
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hβOrd.mem hγβ) (hκpCard.1.mem hC₁.1) with
          hlt | rfl | hgt
        · exact mem_zfSucc.mpr (Or.inr hlt)
        · exact mem_zfSucc_self z
        · exact (ZFSet.mem_irrefl α₁ (hγα₁ hgt)).elim
      · exact mem_zfSucc.mpr (Or.inr (hγα₁ hzγ))
    · -- Limit ordinal `β ∈ κp`: since `β ↪ κ` and `β ≠ ∅`, pick a surjection `g : κ ↠ β` in `M`!
      have hβM : β ∈ M := hT hκpM hβκp
      have h0β : (∅ : ZFSet.{u}) ∈ β := by
        by_contra h0
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hβOrd with hlt | heq | hgt
        · exact h0 hlt
        · exact hβ0 heq.symm
        · exact ZFSet.notMem_empty _ hgt
      obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn hκM hβκp
      have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
      let g := ZFSet.sep (fun z =>
          ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
            (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) (ZFSet.prod κ β)
      have hgM : g ∈ M := by
        have hD : Definable1 M (fun z =>
            ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
              (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) :=
          (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hβM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
               (((Delta0Pred.eq hNe 1 0).spec h0M).and
                 (Delta0Pred.ball_const hT hβM
                   (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM hβM)
      have hgFunc : ZFSet.IsFunc κ β g := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        by_cases hex : ∃ γ ∈ β, ZFSet.pair γ ξ ∈ e
        · obtain ⟨γ, hγβ, hγe⟩ := hex
          refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hγβ⟩,
            ξ, hξ, γ, hγβ, rfl, Or.inl hγe⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨_, hno⟩
          · exact heInj.2 γ' hγ'β γ hγβ ξ hξ hγ'e hγe
          · exact (hno γ hγβ hγe).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0β⟩,
            ξ, hξ, ∅, h0β, rfl, Or.inr ⟨rfl, hex⟩⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨rfl, _⟩
          · exact (hex γ' hγ'β hγ'e).elim
          · rfl
      have hgSurj : ∀ γ ∈ β, ∃ ξ ∈ κ, apply g ξ = γ := by
        intro γ hγβ
        obtain ⟨ξ, hγξ, _⟩ := heInj.1.2 γ hγβ
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hγξ)).2
        refine ⟨ξ, hξκ, apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hγβ⟩, ξ, hξκ, γ, hγβ, rfl, Or.inl hγξ⟩)⟩
      -- Run `exists_strict_kappa_chain` requiring `apply g ξ ⊆ height(q)` at every `ξ ∈ κ`!
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ γ ∈ β, ZFSet.pair ξ γ ∈ g ∧ ∃ αq ∈ κp,
          ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            q = ZFSet.pair αq tq ∧ γ ⊆ αq
      have hGoodDef : Definable3 M Good :=
        (Delta0Pred.bex_const hT hβM
          ((Delta0Pred.pair_mem_const hT hNe hgM 1 0).and
            (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 5).and
                (Delta0Pred.ball hT 2 (Delta0Pred.mem hNe 0 2))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP _ _
        have hγβ : apply g ξ ∈ β := apply_mem_codomain hgFunc hξ
        have hγRank : (apply g ξ).rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
        obtain ⟨αq, tq, hqP, hqp, hγSub⟩ := ih (apply g ξ).rank hγRank (apply g ξ) rfl
          (hκpCard.1.isTransitive _ hβκp hγβ) p hpP
        obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
        exact ⟨ZFSet.pair αq tq, hqP, hqp, apply g ξ, hγβ,
          pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ),
          αq, hCq.1, tq, htqIn, rfl, hγSub⟩
      obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
        exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := exists_kappa_lower_bound hκM hκReg hWκ hcDec hcStrict
      obtain ⟨α, t, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      refine ⟨α, t, hqP, poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ), fun ζ hζβ => ?_⟩
      -- Since `β` is a limit ordinal, `zfSucc ζ ∈ β`!
      have hSuccζ : zfSucc ζ ∈ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (hβOrd.mem hζβ)) hβOrd with
          hlt | heq | hgt
        · exact hlt
        · exact (hSucc ⟨ζ, hζβ, heq.symm⟩).elim
        · exact (ZFSet.mem_irrefl β (by
            rcases mem_zfSucc.mp hgt with rfl | hIn
            · exact hζβ
            · exact hβOrd.isTransitive _ hζβ hIn)).elim
      obtain ⟨ξ, hξκ, hgξ⟩ := hgSurj (zfSucc ζ) hSuccζ
      obtain ⟨γ, _, hξγ, αq, _, tq, _, hEqc, hγSub⟩ := hcGood ξ hξκ
      have hγEq : γ = zfSucc ζ :=
        (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξγ).symm.trans hgξ
      have hLeq := hqLe ξ hξκ
      rw [hEqc, le_higherSouslinPoset_iff] at hLeq
      exact hLeq.2.2.1 (hγSub (hγEq ▸ mem_zfSucc_self ζ))

end HigherSouslinPoset

end TopologyByExample.Forcing
