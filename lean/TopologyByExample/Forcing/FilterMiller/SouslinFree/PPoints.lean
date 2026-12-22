/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Reaping
public import TopologyByExample.Forcing.ProperModels.Assembly

/-!
# P-points along alternating iterations

Let all iterands of a countable support iteration be proper, and let each of them preserve all
P-points of the model over which it is used. Then the iteration preserves the P-points of the
ground model. Totally proper posets preserve P-points, since they add no sets of natural numbers.
So an iterand with these properties can be alternated with the poset which destroys all Souslin
trees, and over a model of the continuum hypothesis the last model has a reaping family of size at
most `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PPointLimit PartitionForcing RowHitting

/-- Each P-point of the ground model generates an ultrafilter in all generic extensions. -/
@[expose] def PreservesPPoints (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ U, IsPPointIn N.carrier U → ∀ H (hH : IsGeneric Q H), Generates (N.extend Q hH).carrier U

/-- Totally proper posets preserve P-points. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.TotallyProper.preservesPPoints {N : CTM.{u}}
    {Q : ForcingPoset N.carrier} (h : TotallyProper N.carrier Q) : PreservesPPoints N Q := by
  intro U hu H hH
  refine generates_of_decisions hu (fun D E hDE r hr ↦ ?_) hH
  obtain ⟨S, hS, hs⟩ := h.exists_settles hDE.yes.mem hr
  have hSm : S ∈ N.carrier := trans Q.P_mem hS.mem_left
  have hD := hDE.yes.mem
  let A := ZFSet.sep (fun i ↦ ZFSet.pair S i ∈ D) ZFSet.omega
  have hA : A ∈ N.carrier := sep_mem_of_definable
    (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N.carrier) [S, D]
      (by simp [hSm, hD])).of_iff fun _ _ ↦ Iff.rfl) omega_mem
  refine ⟨S, hS, ?_⟩
  rcases hu.dichotomy hA ZFSet.sep_subset with h | h
  · exact ⟨_, h, .inl fun i hi v hv ↦
      ⟨v, .refl hv.mem_left, hDE.yes.mono hv (ZFSet.mem_sep.mp hi).2⟩⟩
  · refine ⟨_, h, .inr fun i hi v hv ↦ ?_⟩
    obtain ⟨hi, hn⟩ := ZFSet.mem_sdiff.mp hi
    obtain ⟨w, hw, h' | h'⟩ := hDE.dense hv.mem_left hi
    · rcases hs i hi with ⟨a, -, hSa, ha⟩ | h
      · exact (hn (ZFSet.mem_sep.mpr ⟨hi, hDE.yes.mono hSa ha⟩)).elim
      · exact (h w hw.mem_left (hw.trans hv) h').elim
    · exact ⟨w, hw, h'⟩

/-- A poset with only one condition is totally proper. -/
theorem totallyProper_of_subsingleton {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    (h : ∀ p ∈ Q.P, ∀ q ∈ Q.P, p = q) : TotallyProper V Q := by
  intro θ _ _ _ _ N _ _ _ T hT hTN
  refine ⟨T, .refl hT, fun D _ hs hd ↦ ?_⟩
  obtain ⟨d, hdD, -⟩ := hd T hT
  obtain rfl := h d (hs hdD) T hT
  exact ⟨d, hdD, hTN, .refl hT⟩

variable {M : CTM.{u}}

/-- The iterand which destroys all Souslin trees is totally proper. -/
theorem supplies_treePoset_totallyProper {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (TreePoset.iterSpec M hκ ho) fun N Q ↦ TotallyProper N.carrier Q := by
  refine (supplies_treePoset hκ ho).mono fun N _ h ↦ ?_
  subst h
  by_cases hw : aleph1In M.carrier = aleph1In N.carrier
  · rw [hw, TreePoset.orderPoset_aleph1]
    exact totallyProper_treePoset
  · have key : ∀ p ∈ (TreePoset.orderPoset N.carrier (aleph1In M.carrier)).P,
        p = ZFSet.pair ∅ ∅ := fun p hp ↦ by
      rcases TreePoset.orderPoset_le_iff.mp (ForcingPoset.le_refl _ _ hp) with h | h
      exacts [(hw h.1).elim, h.2.1]
    exact totallyProper_of_subsingleton fun p hp q hq ↦ (key p hp).trans (key q hq).symm

/-- **P-points in iterations.** If all iterands of a countable support iteration are proper and
preserve P-points, then every P-point of the ground model generates an ultrafilter in the models of
all stages. -/
theorem csIter_generates {κ U : ZFSet.{u}} {S : CSIterSpec M κ} (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      PreservesPPoints (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hu : IsPPointIn M.carrier U) :
    ∀ β (hβ : β ∈ insert κ κ) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S hβ) G),
      Generates (M.extend _ hG).carrier U := by
  refine stage_induction (fun h _ hG ↦ csIter_pPoint_zero S hu h hG)
    (fun γ hγ h ih J hJ ↦ ?_) (fun β hβ hne hl ih G hG ↦ csIter_pPoint_limit S
      hprop hu hβ hne hl (fun k hk _ hK ↦ ih k hk _ _ hK) hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have hp := csIter_isProper_of_shelahIH S (ZFSet.mem_insert_of_mem _ hγ)
    (csIter_shelah_extension S hprop (ZFSet.mem_insert_of_mem _ hγ))
  have hk := hu.extend hp hK (ih K hK)
  exact (hk.extend (hprop γ hγ K hK) hH (hS γ hγ K hK _ hk H hH)).generates_of_generated

variable {A : CSIterSpec M (aleph2In M.carrier)}

/-- If the given iterand preserves P-points, then over a model of the continuum hypothesis the
alternating iteration has a reaping family of size at most `ℵ₁`. -/
theorem souslinFree_reaping (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAp : Supplies A PreservesPPoints)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MillerReapingIn (M.extend _ hG).carrier := by
  obtain ⟨U, hu⟩ := exists_pPoint_of_ch hCH
  have hprop := (allPic_souslinFree hA).proper
  refine hu.reaping hCH (csIter_isProper _ hprop) hG
    (csIter_generates hprop (fun γ hγ K hK ↦ ?_) hu _ _ G hG)
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem A.κ_mem) hAp hγ he hK
  · exact mix_of_notMem (evens_mem A.κ_mem)
      ((supplies_treePoset_totallyProper _ _).mono fun _ _ h ↦ h.preservesPPoints) hγ he hK

end TopologyByExample.Forcing.ProperIteration
