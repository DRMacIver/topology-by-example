/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitCompare
public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitDense

/-!
# Reflecting solutions in an iteration to a submodel

Consider a definable relation between a condition `r` of a countable support iteration, a member `y`
of a set of the ground model, and some parameters. We show that countable elementary submodels `N`
containing a suitable parameter have the following property. If `k` is a stage in `N`, if `G` is a
generic filter at stage `k` containing an `N`-generic condition, and if there are `r` and `y` which
satisfy the relation such that the restriction of `r` to `k` is in `G`, then there are such `r` and
`y` in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {β Y : ZFSet.{u}}

/-- If in the extension at stage `k` there are a condition `r` of the iteration, with projection in
the generic filter, and a member `y` of `Y` which satisfy `R` for parameters from `N`, then there
are such `r` and `y` in `N`. -/
@[expose] def Reflects (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (N Y : ZFSet.{u})
    (domains : List ZFSet.{u}) (R : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∀ k (hk : k ∈ insert κ κ), k ∈ N → k ∈ β → ∀ G, IsGeneric (P S hk) G →
    ∀ q ∈ G, IsNGenericIn M.carrier (P S hk) N q →
    ∀ xs : List ZFSet.{u}, List.Forall₂ (fun x B ↦ x ∈ N ∧ x ∈ B) xs domains →
    (∃ r ∈ (P S hβ).P, restrict r k ∈ G ∧ ∃ y ∈ Y, R (envCons r (envCons y (envOfList xs)))) →
    ∃ r ∈ N, r ∈ (P S hβ).P ∧ restrict r k ∈ G ∧ ∃ y ∈ N, y ∈ Y ∧
      R (envCons r (envCons y (envOfList xs)))

/-- A single parameter makes a definable relation reflect to all submodels containing it. -/
theorem exists_reflects (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hY : Y ∈ M.carrier)
    {domains : List ZFSet.{u}} (hds : ∀ B ∈ domains, B ∈ M.carrier)
    {R : (ℕ → ZFSet.{u}) → Prop} (hR : DefinablePred M.carrier R) :
    ∃ T ∈ M.carrier, ∀ θ N, Model M.carrier θ N → T ∈ N → Reflects S hβ N Y domains R := by
  have hP := (P S hβ).P_mem
  have hle := definable_le (P S hβ)
  have hβM := csIter_mem_M S hβ
  -- `t` is below the projection of a solution
  let E (ν : ℕ → ZFSet.{u}) := ∃ r ∈ (P S hβ).P, ∃ y ∈ Y, (P S hβ).Le (ν 0) (restrict r (ν 1)) ∧
    R (envCons r (envCons y fun i ↦ ν (i + 2)))
  have hE : DefinablePred M.carrier E := by
    refine (DefinablePred.bex_const trans hP (DefinablePred.bex_const trans hY
      (DefinablePred.and (by zfdef [hle] : DefinablePred M.carrier fun ν ↦
        (P S hβ).Le (ν 2) (restrict (ν 1) (ν 3)))
        (hR.reindex (fun | 0 => 1 | 1 => 0 | i + 2 => i + 4))))).of_iff fun ν _ ↦ ?_
    refine exists_congr fun r ↦ and_congr_right fun _ ↦ exists_congr fun y ↦
      and_congr_right fun _ ↦ and_congr Iff.rfl (iff_of_eq (congrArg R ?_))
    funext i
    rcases i with _ | _ | i <;> rfl
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := M.carrier) (domains := β :: domains) hP
    (by simpa [hβM] using hds) (R := fun ν ↦ ν 0 = restrict (ν 0) (ν 1) ∧ (E ν ∨
      ∀ u ∈ (P S hβ).P, u = restrict u (ν 1) → (P S hβ).Le u (ν 0) →
        ¬ E (envCons u fun i ↦ ν (i + 1))))
    ((by zfdef : DefinablePred M.carrier fun ν ↦ ν 0 = restrict (ν 0) (ν 1)).and (hE.or
      ((DefinablePred.ball_const trans hP ((by zfdef : DefinablePred M.carrier fun ν ↦
        ν 0 = restrict (ν 0) (ν 2)).imp ((by zfdef [hle] : DefinablePred M.carrier fun ν ↦
          (P S hβ).Le (ν 0) (ν 1)).imp
            (hE.reindex fun | 0 => 0 | n + 1 => n + 2).not))))))
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := M.carrier)
    (domains := (P S hβ).P :: β :: domains) (prod_mem hP hY) (by simpa [hβM, hP] using hds)
    (R := fun ν ↦ ∃ r ∈ (P S hβ).P, ∃ y ∈ Y, ν 0 = ZFSet.pair r y ∧
      (P S hβ).Le (ν 1) (restrict r (ν 2)) ∧ R (envCons r (envCons y fun i ↦ ν (i + 3))))
    (by
      refine (DefinablePred.bex_const trans hP (DefinablePred.bex_const trans hY
        ((by zfdef : DefinablePred M.carrier fun ν ↦ ν 2 = ZFSet.pair (ν 1) (ν 0)).and
        ((by zfdef [hle] : DefinablePred M.carrier fun ν ↦
          (P S hβ).Le (ν 3) (restrict (ν 1) (ν 4))).and
          (hR.reindex (fun | 0 => 1 | 1 => 0 | i + 2 => i + 5)))))).of_iff fun ν _ ↦ ?_
      refine exists_congr fun r ↦ and_congr_right fun _ ↦ exists_congr fun y ↦
        and_congr_right fun _ ↦ and_congr Iff.rfl (and_congr Iff.rfl (iff_of_eq (congrArg R ?_)))
      funext i
      rcases i with _ | _ | i <;> rfl)
  refine ⟨_, TransitiveModel.pair_mem h₁ h₂, fun θ N hm hN k hk hkN hkβ G hG q hqG hq xs hxs
    ⟨r, hr, hrG, y, hy, hh⟩ ↦ ?_⟩
  obtain ⟨n₁, n₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hN
  have hkb : k ⊆ β := (csIter_isOrdinal S hβ).isTransitive _ hkβ
  have hpre {t} := prefix_iff (S := S) (hβ := hβ) (t := t) hk hkb
  have hF := hT₁ θ N hm n₁ (k :: xs) (.cons ⟨hkN, hkβ⟩ hxs)
  obtain ⟨t, htG, ht⟩ := generic_meets_dense_inter_submodel _ hm.elem.1 (hm.trans hF) hF
    (fun t ht ↦ hpre.mpr ⟨(ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2.1⟩) (fun v hv ↦ by
      by_cases h : ∃ t, (P S hk).Le t v ∧ E (envCons t (envCons k (envOfList xs)))
      · obtain ⟨t, ht, h⟩ := h
        have h' := hpre.mp ht.mem_left
        exact ⟨t, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inl h⟩, ht⟩
      · have h' := hpre.mp hv
        refine ⟨v, ZFSet.mem_sep.mpr ⟨h'.1, h'.2, .inr fun t ht htk htv hf ↦ h ⟨t, ?_, hf⟩⟩,
          .refl hv⟩
        exact (csIter_le_iff_of_mem S hk hβ hkb (hpre.mpr ⟨ht, htk⟩) hv).mp htv) hq hG hqG
  obtain ⟨ht, htN⟩ := ZFSet.mem_inter.mp ht
  obtain ⟨htP, htk, ht⟩ := ZFSet.mem_sep.mp ht
  have htE : E (envCons t (envCons k (envOfList xs))) := ht.resolve_right fun h ↦ by
    obtain ⟨v, hv, hvt, hvr⟩ := hG.directed htG hrG
    have h' := hpre.mp (hG.subset hv)
    exact h v h'.1 h'.2 (lift_le hβ hkb hvt) ⟨r, hr, y, hy, lift_le hβ hkb hvr, hh⟩
  obtain ⟨z, hzN, hz⟩ := hm.pick (hT₂ θ N hm n₂ (t :: k :: xs)
    (.cons ⟨htN, htP⟩ (.cons ⟨hkN, hkβ⟩ hxs))) (by
      obtain ⟨r, hr, y, hy, h⟩ := htE
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hy⟩, r, hr, y, hy, rfl, h⟩⟩)
  obtain ⟨-, r, hr, y, hy, rfl, htr, h⟩ := ZFSet.mem_sep.mp hz
  obtain ⟨hrN, hyN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hzN
  exact ⟨r, hrN, hr, hG.upward htG (res_mem hk hr) ((csIter_le_iff_of_mem S hk hβ hkb
    (hG.subset htG) (res_mem hk hr)).mp htr), y, hyN, hy, h⟩

end TopologyByExample.Forcing.ProperPreservation.Covering
