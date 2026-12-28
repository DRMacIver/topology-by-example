/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# A countable range of conditional master conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N a b c : ZFSet.{u}}

/-- Substitution of an initial restriction for the first variable. -/
theorem def_res {R : (ℕ → ZFSet.{u}) → Prop} (hR : DefinablePred V R) (i j : ℕ) :
    DefinablePred V (fun ρ ↦ R (envCons (restrict (ρ i) (ρ j)) ρ)) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  refine (DefinablePred.ex
    ((Delta0Pred.isRestrict ht he (i+1) (j+1) 0).toDefinable.and hR)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, restrict_mem (hρ i) (hρ j), rfl, h⟩⟩

theorem def_master (Q : ForcingPoset V) (hn : N ∈ V) (ha : a ∈ V) (hb : b ∈ V) (hc : c ∈ V) :
    Definable2 V (fun s e ↦ Master Q N a b (restrict s c) e) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hg : Definable1 V (fun e ↦ IsNGenericIn V Q N e) :=
    (definable2_isNGenericIn Q).spec hn
  have heq : Definable1 V (fun e ↦ restrict e a = b) := by
    refine (((Delta0Pred.isRestrict ht he 2 0 1).spec ha).spec hb).toDefinable.of_iff
      fun _ _ ↦ eq_comm
  have hd : Definable2 V (Master Q N a b) :=
    (heq.reindex (fun _ ↦ 1)).and ((hg.reindex (fun _ ↦ 1)).and
      (DefinablePred.ball_const ht Q.P_mem ((Q.delta0_le 0 2).toDefinable.imp
        ((((definable_le_res Q).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec ha).imp
          (Q.delta0_le 0 1).toDefinable))))
  exact (def_res (hd.reindex (fun | 0 => 0 | _ => 3)) 1 0).spec hc

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ}
  {β k l r s t p q D E U B : ZFSet.{u}}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}
  {θ A f : ZFSet.{u}}

/-- For each of the countably many labels choose one master condition.
Composing with the label map keeps the range countable even if A is large. -/
theorem master_map (hproper : CSIterAllProper M S)
    (h : Model M.carrier θ N)
    (hp : TransitiveModel.powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hl : l ∈ insert κ κ)
    (hA : A ∈ M.carrier) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc A (P S hβ).P f) (hn : ∀ a ∈ A, apply f a ∈ N) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc A (P S hl).P g ∧ IsCountableIn M.carrier (ran g) ∧
      ∀ a ∈ A, Master (P S hl) N k q (restrict (apply f a) l) (apply g a) := by
  have ht := M.model.trans
  obtain ⟨hP, hL, hPow⟩ :=
    csIter_reflect_stage S h.mem h.regular hβ hp h.elem hpn hln hl hlb hln'
  have hd := def_master (P S hl) h.elem.1 (h.trans hkn)
    (ht (P S hk).P_mem hq.1) (h.trans hln')
  have hs : ran f ⊆ N := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) ha]
    exact hn _ (ZFSet.pair_mem_prod.mp (hF.1 ha)).1
  have hc := isCountableIn_of_subset (ran_mem hf) h.elem.1 hs h.elem.2.1
  obtain ⟨w, hw, hW, hmaster⟩ := exists_selector_of_definable (ran_mem hf) (P S hl).P_mem hd
    fun s hsr ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hsr
      exact exists_master hproper h hPow hP hL hkl hkn hq
        (res_mem hl (show s ∈ (P S hβ).P from (ZFSet.pair_mem_prod.mp (hF.1 ha)).2))
        (h.restrict_mem (hs hsr) hln')
  have hfn := isFunction_of_isFunc hF
  have hfr : ZFSet.IsFunc A (ran f) f := (dom_eq_of_isFunc hF) ▸ hfn.isFunc_dom_ran
  let g := compFunc A (ran f) (P S hl).P f w
  have hg : g ∈ M.carrier := compFunc_mem hA (ran_mem hf) (P S hl).P_mem hf hw
  have hG : ZFSet.IsFunc A (P S hl).P g := isFunc_compFunc hfr hW
  have hwr := countable_ran_of_isFunction hw (isFunction_of_isFunc hW)
    ((dom_eq_of_isFunc hW).symm ▸ hc)
  have hgr : ran g ⊆ ran w := by
    intro e he
    obtain ⟨a, ha⟩ := mem_ran.mp he
    obtain ⟨-, -, s, -, -, hw⟩ := pair_mem_compFunc.mp ha
    exact mem_ran.mpr ⟨s, hw⟩
  refine ⟨g, hg, hG, isCountableIn_of_subset (ran_mem hg) (ran_mem hw) hgr hwr,
    fun a ha ↦ ?_⟩
  have hav := apply_mem_codomain hfr ha
  have he : apply g a = apply w (apply f a) :=
    apply_eq_of_mem (isFunction_of_isFunc hG) (pair_mem_compFunc.mpr
      ⟨ha, apply_mem_codomain hW hav, _, hav,
        pair_apply_mem hfn ((dom_eq_of_isFunc hF).symm ▸ ha),
        pair_apply_mem (isFunction_of_isFunc hW) ((dom_eq_of_isFunc hW).symm ▸ hav)⟩)
  rw [he]
  exact hmaster _ hav

end TopologyByExample.Forcing.PPointLimit
