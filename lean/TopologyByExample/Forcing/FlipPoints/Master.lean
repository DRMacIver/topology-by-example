/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Criterion
public import TopologyByExample.Forcing.NoNewReals.Transfer
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous decisions inside a given generic filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {K θ p q r : ZFSet.{u}}

/-- Below one member of the generic filter we have a common element
in every dense set of a prescribed countable family. -/
def Meets (P : ForcingPoset M.carrier) (K q : ZFSet.{u}) : Prop :=
  ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, P.Le q u

/-- A master for a larger model suffices for all members of the family. -/
theorem exists_meets (hp : HasMasters P) (hG : IsGeneric P G)
    (hk : K ∈ M.carrier) (hc : IsCountableIn M.carrier K) :
    ∃ q ∈ G, Meets P K q := by
  have hd : Definable1 M.carrier (Meets P K) := by
    have hd := P.P_mem
    have hl := P.le_mem
    unfold Meets ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun p hp' _ ↦ by
    obtain ⟨θ, N, hN, hK, r, hr, hm⟩ := hp p hp' [K] (by simpa using hk)
    exact ⟨r, hr.mem_left, hr, fun D hD ↦ hm D (hN.countable_subset (hK _ (by simp)) hc hD)⟩
  exact ⟨q, hq, h⟩

/-- Meeting the decision dense sets gives actual lower bounds, also when
the order is not separative. -/
theorem Meets.lower (h : Meets P K q) (hK : Model M.carrier θ K)
    (hP : P.P ∈ K) (hl : P.le ∈ K) (hp : p ∈ K) (hq : P.Compat q p) : P.Le q p := by
  let D := ZFSet.sep (fun u ↦ P.Le u p ∨ ¬ P.Compat u p) P.P
  have hd : D ∈ K := hK.sep hP ((PureDelta0.pair_mem 0 1 2).or
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    [p, P.le, P.P] (by simp [hp, hl, hP]) fun _ _ ↦ Iff.rfl
  obtain ⟨u, hu, hqu⟩ := h D hd ZFSet.sep_subset fun x hx ↦ by
    by_cases hxp : P.Compat x p
    · obtain ⟨y, hy, hyx, hyp⟩ := hxp
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, .inl hyp⟩, hyx⟩
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inr hxp⟩, .refl hx⟩
  obtain ⟨r, hr, hrq, hrp⟩ := hq
  exact hqu.trans ((ZFSet.mem_sep.mp hu).2.resolve_right
    (not_not_intro ⟨r, hr, hrq.trans hqu, hrp⟩))

/-- Every dense set in the model is met on a common condition by
any two filters through the master condition. -/
theorem Meets.common (h : Meets P K q) (hG : IsGeneric P G) (hH : IsGeneric P H)
    (hg : q ∈ G) (hh : q ∈ H) :
    ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ G ∧ u ∈ H := by
  intro D hD hs hd
  obtain ⟨u, hu, hqu⟩ := h D hD hs hd
  exact ⟨u, hu, hG.upward hg (hs hu) hqu, hH.upward hh (hs hu) hqu⟩

/-- One condition captures a countable trace of the generic filter
and the corresponding membership decisions. -/
theorem capture (hp : HasMasters P) (hG : IsGeneric P G) (hK : Model M.carrier θ K)
    (hP : P.P ∈ K) (hl : P.le ∈ K) (ho : P.one ∈ K)
    (hw : powersetIn M.carrier P.P ∈ K) :
    ∃ q ∈ G, (∀ p ∈ K, p ∈ G → P.Le q p) ∧
      ∀ H, IsGeneric P H → q ∈ H → ∀ τ ∈ K, IsName P.P τ →
        ∀ x ∈ K, x ∈ val H τ ↔ x ∈ val G τ := by
  obtain ⟨q, hq, hm⟩ := exists_meets hp hG hK.elem.1 hK.elem.2.1
  refine ⟨q, hq, fun p hk h ↦ hm.lower hK hP hl hk (hG.compat hq h), ?_⟩
  intro H hH hq' τ ht hn x hx
  have hd := hm.common hH hG hq' hq
  have h := transfer hK hP hl (hK.hered hw) hH hG hd (PureDelta0.mem 0 1)
    [check P.one x, τ] (by simp [hK.check_mem ho hx, ht])
    (by simp [isName_check P.one_mem_P, hn])
  simp only [List.map_cons, val_check hH.one_mem, val_check hG.one_mem] at h
  exact h

end TopologyByExample.Forcing.FlipPoints
