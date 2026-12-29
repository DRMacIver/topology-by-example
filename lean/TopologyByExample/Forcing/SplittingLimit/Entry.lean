/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Single
public import TopologyByExample.Forcing.SplittingLimit.Read

/-!
# The graph of the next coordinate

After forcing with an initial segment, the extended submodel contains the graph sending
a condition whose restriction belongs to the generic filter to the value of its final
coordinate. The graph can be defined by bounded separation using the valuation map on
names from the canonical name of the iterand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel CSIter PPointLimit NoNewReals TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {G : Set ZFSet.{u}}
  {K C θ c o g t : ZFSet.{u}}

private theorem entry_formula : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    ∃ t ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair t y ∧ dom t ⊆ ρ 7 ∧
      (∃ s ∈ ρ 3, s = restrict t (ρ 4)) ∧
      ∃ σ y', ZFSet.pair σ y' ∈ ρ 5 ∧
        (ZFSet.pair (ρ 4) σ ∈ t ∨ (ρ 4 ∉ dom t ∧ σ = ρ 6)) ∧ y' = y :=
  .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and ((pureDelta0_dom_subset 1 9).and
    ((PureDelta0.bex 5 (pureDelta0_isRestrict 0 2 7)).and (.bex_pair_mem 7
      (((PureDelta0.pair_mem 8 1 3).or ((PureDelta0.mem_dom 8 3).not.and
        (PureDelta0.eq 1 10))).and (PureDelta0.eq 0 2)))))))

theorem entry_graph (htop : TopName S o) (hc : c ∈ κ) (hK : Params S o θ K) (hcK : c ∈ K)
    (hC : IsConds S hc C) (hn : IsName (before S hc).P C)
    (hB : Base (before S hc) C θ K) (hG : IsGeneric (before S hc) G)
    (hv : val G C = ((csIterStageQ M S hc).eval hG).P)
    (hm : Model (M.extend _ hG).carrier θ (genericSubmodel (before S hc) K G)) :
    ∃ E ∈ genericSubmodel (before S hc) K G, ∀ t ∈ (full S).P, ∀ y,
      ZFSet.pair t y ∈ E ↔ dom t ⊆ insert c c ∧ restrict t c ∈ G ∧
        y = val G (entryAt o c t) := by
  let P := before S hc
  let Q := (csIterStageQ M S hc).eval hG
  let N := genericSubmodel P K G
  have hk := hK.model
  have hoc := elemSubmodel_apply_mem hk.mem hk.regular hk.elem.2.2 hK.top hcK
    htop.func (htop.dom_subset hc)
  have hs := elemSubmodel_insert_mem hk.mem hk.regular hk.omega hk.elem.2.2 hcK hcK
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hk hB.one_mem (model_dom_mem hk hB.name_mem)
    fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (hn.of_pair_mem hy).1
  have hg : genericSet P G ∈ N :=
    (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨_, gDot_mem_model hk hB.one_mem hB.P_mem,
      isName_gDot P.one_mem_P, val_gDot hG.toIsFilter⟩
  have hq : Q.P ∈ N := (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨C, hB.name_mem, hn, hv⟩
  have he : val G E ∈ N := (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨E, hE, hEn, rfl⟩
  let F (z : ZFSet.{u}) := ∃ t ∈ (full S).P, ∃ y ∈ Q.P, z = ZFSet.pair t y ∧
    dom t ⊆ insert c c ∧ (∃ s ∈ genericSet P G, s = restrict t c) ∧
    ∃ σ y', ZFSet.pair σ y' ∈ val G E ∧
      (ZFSet.pair c σ ∈ t ∨ (c ∉ dom t ∧ σ = apply o c)) ∧ y' = y
  have hf := hm.sep (hm.prod_mem (hB.sub hG hK.P_mem) hq) (P := F) entry_formula
    [(full S).P, Q.P, genericSet P G, c, val G E, apply o c, insert c c] (by
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨hB.sub hG hK.P_mem, hq, hg, hB.sub hG hcK, he, hB.sub hG hoc, hB.sub hG hs⟩)
    fun _ _ ↦ Iff.rfl
  refine ⟨_, hf, ?_⟩
  intro t ht y
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, t', -, y', -, hh, hd, ⟨s, hsg, hsc⟩, σ, z, hz, hσ, hy⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hh
    obtain ⟨σ', -, he⟩ := (hEv G hG _).mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hd, hsc ▸ (mem_genericSet hG.subset).mp hsg,
      by rw [entryAt_of htop hc ht hσ]; exact hy.symm⟩
  · rintro ⟨hd, htg, rfl⟩
    have hy := val_entryAt_mem htop hc ht hG htg
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hy⟩, t, ht, _, hy, rfl, hd,
      ⟨_, (mem_genericSet hG.subset).mpr htg, rfl⟩, _, _, (hEv G hG _).mpr
        ⟨_, mem_dom.mpr ⟨_, pair_mem_conds_name htop hc hC ht⟩, rfl⟩, entryAt_eq htop hc ht, rfl⟩

/-- The prefix filter agrees with its trace on restrictions of conditions from the model. -/
theorem restrict_mem_trace (hc : c ∈ insert κ κ) (hK : Params S o θ K) (hcK : c ∈ K)
    (hG : IsGeneric (csIterPoset M S hc) G) (hg : Filt S K c g) (hs : ∀ t ∈ g, t ∈ G)
    (ht : t ∈ K) (htg : restrict t c ∈ G) : restrict t c ∈ g := by
  refine hg.mem_of hK.model hK.P_mem hK.le_mem hcK (hK.model.restrict_mem ht hcK)
    dom_restrict_subset fun s hs' ↦ ?_
  obtain ⟨w, hw, hws, hwt⟩ := hG.directed (hs s hs') htg
  have hd := ((mem_stage hc).mp (hG.subset hw)).2
  exact ⟨w, hd, (le_stage hc hd (hg.sub s hs').2.2).mp hws,
    (le_stage hc hd dom_restrict_subset).mp hwt⟩

end TopologyByExample.Forcing.SplittingLimit
