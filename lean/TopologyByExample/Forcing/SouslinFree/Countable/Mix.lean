/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitMixture
public import TopologyByExample.Forcing.SouslinFree.Countable.GuardStage
public import TopologyByExample.Forcing.SouslinFree.Countable.Iteration
import TopologyByExample.Forcing.Iteration.Mix

/-!
# Mixing master conditions that preserve hitting

Choose one master condition for each label. The labels belong to the
countable elementary submodel, so the mixed tails have countable support.
Predensity on the mixing antichain preserves the hitting requirement.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit TransitiveModel
open LaverHitting (Reads reads_later name_later)

variable {M : CTM.{u}} {J κ k l β θ τ X N E A c f q : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

private theorem guard_map (ih : ExtendsAt J M S E c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hE : Rows J S hk N E)
    (hh : HitAt J M (P S hk) N E τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (hf : f ∈ M.carrier)
    (hF : ZFSet.IsFunc A (P S hβ).P f) (hlabel : ∀ a ∈ A, apply f a ∈ N) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc A (P S hl).P g ∧ IsCountableIn M.carrier (ran g) ∧
      ∀ a ∈ A, Master (P S hl) N k q (restrict (apply f a) l) (apply g a) ∧
        Guard J (P S hl) N E X (apply g a) := by
  obtain ⟨hP, hL, hPow⟩ :=
    csIter_reflect_stage S hm.mem hm.regular hβ hp hm.elem hpn hln hl hlb hln'
  have hd := def_master (P S hl) hm.elem.1 (hm.trans hkn)
    (M.model.trans (P S hk).P_mem hq.1) (hm.trans hln')
  have hd' : Definable2 M.carrier (fun s e ↦
      Master (P S hl) N k q (restrict s l) e ∧ Guard J (P S hl) N E X e) :=
    hd.and ((definable_guard (P S hl) (hm.trans hE.index) hm.elem.1 (hm.trans hE.mem) hx).reindex
      (fun _ ↦ 1))
  have hs : ran f ⊆ N := by
    intro s h
    obtain ⟨a, ha⟩ := mem_ran.mp h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hF) ha]
    exact hlabel _ (ZFSet.pair_mem_prod.mp (hF.1 ha)).1
  have hc := isCountableIn_of_subset (ran_mem hf) hm.elem.1 hs hm.elem.2.1
  obtain ⟨w, hw, hW, hmaster⟩ := exists_selector_of_definable (ran_mem hf) (P S hl).P_mem hd'
    fun s hsr ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hsr
      obtain ⟨e, he, hit⟩ := ih hm.mem hm.regular hm.large hPow hm.elem hP hL hcN hk hkl
        hkn hE hq.1 hq ht hn hh (hm.restrict_mem (hs hsr) hln')
        (res_mem hl (show s ∈ (P S hβ).P from (ZFSet.pair_mem_prod.mp (hF.1 ha)).2))
      exact ⟨e, he.2.1.1, he, hit.guard hm hP rfl (hm.trans hE.index) (hm.trans hE.mem) hread⟩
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

/-- Advance from k to l using an antichain of prefixes carrying labels in N. -/
theorem mix_guard (ih : ExtendsAt J M S E c τ hl)
    (hm : Model M.carrier θ N)
    (hp : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ)
    (hpn : (P S hβ).P ∈ N) (hln : (P S hβ).le ∈ N) (hcN : c ∈ N)
    (hkl : k ⊆ l) (hlb : l ⊆ β) (hkn : k ∈ N) (hln' : l ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (ht : τ ∈ M.carrier)
    (hn : IsName (P S hk).P τ) (hE : Rows J S hk N E)
    (hh : HitAt J M (P S hk) N E τ q)
    (hx : X ∈ M.carrier) (hread : Reads (P S hl) X τ)
    (hA : A ∈ M.carrier) (ha : (P S hk).IsAntichain A) (hd : IsPredenseBelow (P S hk) A q)
    (hlow : ∀ a ∈ A, (P S hk).Le a q)
    (hf : f ∈ M.carrier) (hF : ZFSet.IsFunc A (P S hβ).P f)
    (hlabel : ∀ a ∈ A, apply f a ∈ N) (hres : ∀ a ∈ A, (P S hβ).Le a (restrict (apply f a) k)) :
    ∃ q', IsNGenericIn M.carrier (P S hl) N q' ∧ Guard J (P S hl) N E X q' ∧ restrict q' k = q ∧
      ∀ v, (P S hl).Le v q' → ∀ a ∈ A, (P S hl).Le v a →
        (P S hl).Le v (restrict (apply f a) l) := by
  obtain ⟨g, hg, hG, hc, hmaster⟩ := guard_map ih hm hp hpn hln hcN hkl hlb hkn hln'
    hq ht hn hE hh hx hread hA hf hF hlabel
  obtain ⟨q', hq', he, hbranch⟩ := csIter_mix S hk hl hkl hq.1 hA ha hd hlow
    hg hG hc (fun _ h ↦ (hmaster _ h).1.1)
  have hcase (v) (hv : (P S hl).Le v q') :
      ∃ w, (P S hl).Le w v ∧ ∃ a ∈ A, (P S hl).Le w (apply g a) := by
    have hvq := csIter_le_restrict S hk hl hv
    rw [he] at hvq
    obtain ⟨w, hwv, a, ha', hwa⟩ := splice_predense hkl hd hv.mem_left hvq
    exact ⟨w, hwv, a, ha', hbranch w (hwv.trans hv) a ha' hwa⟩
  refine ⟨q', ⟨hq', ?_⟩, ?_, he, ?_⟩
  · intro D hdn hds hdd v hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨d, hd', u, hu, huw, hud⟩ := (hmaster a ha').1.2.1.2 D hdn hds hdd w hwe
    exact ⟨d, hd', u, hu, huw.trans hwv, hud⟩
  · intro D hdn hu v _ hv
    obtain ⟨w, hwv, a, ha', hwe⟩ := hcase v hv
    obtain ⟨u, hu', huw, hj⟩ := (hmaster a ha').2 D hdn hu w hwv.mem_left hwe
    exact ⟨u, hu', huw.trans hwv, hj⟩
  intro v hv a ha' hva
  have hvk := proj_le hk hva (ha.1 ha')
  have has := (csIter_le_iff_of_mem S hk hβ (fun _ h ↦ hlb (hkl h)) (ha.1 ha')
    (res_mem hk (show apply f a ∈ (P S hβ).P from apply_mem_codomain hF ha'))).mp (hres a ha')
  apply (hmaster a ha').1.2.2 v hv.mem_left (hbranch v hv a ha' hvk)
  rw [restrict_restrict_of_subset hkl]
  exact hva.trans (lift_le hl hkl has)

end TopologyByExample.Forcing.IndexedRows
