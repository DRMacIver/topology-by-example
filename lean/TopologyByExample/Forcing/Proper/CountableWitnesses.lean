/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Proper.CountableGeneric

/-!
# Ground countable sets of witnesses for a proper generic filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The range of an internal function on a countable set is countable. -/
theorem countable_ran_of_isFunction {F : ZFSet.{u}} (hf : F ∈ M)
    (hfn : IsFunction F) (hc : IsCountableIn M (dom F)) : IsCountableIn M (ran F) := by
  refine isCountableIn_of_hasSurjectionIn (ran_mem hf) (dom_mem hf)
    ⟨F, hf, hfn.isFunc_dom_ran, ?_⟩ hc
  intro y hy
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  exact ⟨x, mem_dom.mpr ⟨_, hx⟩, hx⟩

/-- Suppose the generic contains a witness for each of countably many definable,
downward closed conditions. Under properness they have witnesses in a single
ground-model countable set. -/
theorem proper_countable_witnesses (P : ForcingPoset M) (hP : IsProperIn M P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {I : ZFSet.{u}} (hi : I ∈ M)
    (hic : IsCountableIn M I) {E : ZFSet.{u} → ZFSet.{u} → Prop} (he : Definable2 M E)
    (hm : ∀ i ∈ I, ∀ p q, P.Le q p → E i p → E i q)
    (hw : ∀ i ∈ I, ∃ p ∈ G, E i p) :
    ∃ N ∈ M, IsCountableIn M N ∧ ∀ i ∈ I, ∃ p ∈ N, p ∈ G ∧ E i p := by
  have ht := TransitiveModel.trans (M := M)
  let Q (i p : ZFSet.{u}) := E i p ∨ ¬ ∃ q ∈ P.P, P.Le q p ∧ E i q
  have hq : Definable2 M Q :=
    he.or (DefinablePred.bex_const ht P.P_mem ((P.delta0_le 0 2).toDefinable.and
      (he.reindex fun | 0 => 1 | _ => 0))).not
  let R (i D : ZFSet.{u}) := ∀ p ∈ P.P, p ∈ D ↔ Q i p
  have hr : Definable2 M R := DefinablePred.ball_const ht P.P_mem
    ((DefinablePred.mem TransitiveModel.nonempty 0 2).iff (hq.reindex fun | 0 => 1 | _ => 0))
  have hex : ∀ i ∈ I, ∃ D ∈ TransitiveModel.powersetIn M P.P, R i D := by
    intro i hii
    have hD : ZFSet.sep (Q i) P.P ∈ M :=
      TransitiveModel.sep_mem_of_definable (M := M) (P := Q i)
        ((hq.spec (ht hi hii)).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
    refine ⟨ZFSet.sep (Q i) P.P, (TransitiveModel.mem_powersetIn P.P_mem).mpr
      ⟨hD, ZFSet.sep_subset⟩, fun p hp ↦ ?_⟩
    exact ZFSet.mem_sep.trans (and_iff_right hp)
  obtain ⟨F, hf, hfn, hs⟩ :=
    exists_selector_of_definable hi (TransitiveModel.powersetIn_mem P.P_mem) hr hex
  have hff := isFunction_of_isFunc hfn
  have hfc := countable_ran_of_isFunction hf hff (by rwa [dom_eq_of_isFunc hfn])
  obtain ⟨N, hn, hsub, hnc, q, hqg, hgen⟩ := proper_generic_countable P hP hG (ran_mem hf) hfc
  refine ⟨N, hn, hnc, fun i hii ↦ ?_⟩
  have hD := (TransitiveModel.mem_powersetIn P.P_mem).mp (apply_mem_codomain hfn hii)
  have hdn : apply F i ∈ N := hsub (mem_ran.mpr ⟨i, pair_apply_mem hff
    ((dom_eq_of_isFunc hfn).symm ▸ hii)⟩)
  have hd : P.IsDense (apply F i) := by
    intro p hp
    by_cases h : ∃ q ∈ P.P, P.Le q p ∧ E i q
    · obtain ⟨r, hr, hrp, he⟩ := h
      exact ⟨r, (hs i hii r hr).mpr (.inl he), hrp⟩
    exact ⟨p, (hs i hii p hp).mpr (.inr h), P.le_refl p hp⟩
  obtain ⟨p, hg, hpn⟩ := generic_meets_dense_inter_submodel P hn hD.1 hdn hD.2 hd hgen hG hqg
  obtain ⟨hp, hpn⟩ := ZFSet.mem_inter.mp hpn
  refine ⟨p, hpn, hg, ((hs i hii p (hG.subset hg)).mp hp).resolve_right ?_⟩
  obtain ⟨v, hv, hev⟩ := hw i hii
  obtain ⟨r, hr, hrp, hrv⟩ := hG.directed hg hv
  exact fun h ↦ h ⟨r, hG.subset hr, hrp, hm i hii v r hrv hev⟩

end TopologyByExample.Forcing
