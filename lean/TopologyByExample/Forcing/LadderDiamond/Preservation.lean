/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Elementary.DiamondTable
public import TopologyByExample.Forcing.NoNewReals.Masters
import TopologyByExample.Forcing.SouslinFree.Countable.Preserved
import TopologyByExample.Forcing.LadderDiamond.Meeting
import TopologyByExample.Forcing.LadderDiamond.Readings

/-!
# Preserving diamond by lower bounds at selected heights

Suppose that whenever a ground diamond sequence omits a bit at the height of
a countable elementary submodel, each directed family meeting all dense sets
of that submodel cofinally has a lower bound. Given a name for a subset of
`ω₁` and a club, predict their forcing data on such a submodel. A lower bound
for the family chosen on this row forces that the guess is correct below
the height and that the height belongs to the club.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderDiamond

open TransitiveModel NoNewReals PPointLimit

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {d b : ZFSet.{u}}

/-- A club on which the candidate sequence fails to guess the given subset. -/
private def Miss (w C A D I : ZFSet.{u}) : Prop :=
  IsClubInAt w C ∧ ∀ δ ∈ C, ∀ s ∈ I, ZFSet.pair δ s ∈ D → ¬ (∀ β ∈ δ, β ∈ s ↔ β ∈ A)

private theorem pure_miss : PureFormula fun (_ : Set ZFSet.{u}) ρ ↦
    Miss (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Miss (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) :=
    (pureDelta0_isClubInAt 0 1).and <| .ball 1 <| .ball 5 <|
      (PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 1
        ((PureDelta0.mem 0 1).iff (PureDelta0.mem 0 5))).not
  exact h.toPureFormula

/-- Proper forcing preserves diamond if it gives lower bounds for directed families
meeting the dense sets of each countable submodel containing a fixed parameter, except
possibly at heights where the original sequence guesses the whole ordinal. -/
theorem diamondIn (hd : DiamondTable M.carrier d b) (hP : IsProperIn M.carrier P)
    {c : ZFSet.{u}} (hc : c ∈ M.carrier)
    (lower : ∀ θ K, Model M.carrier θ K → c ∈ K →
      apply d (Model.height M.carrier K) ≠ Model.height M.carrier K →
      ∀ U, DirectedMeeting P K U → ∃ q, ∀ x ∈ U, P.Le q x)
    (hG : IsGeneric P G) : DiamondIn (M.extend P hG).carrier := by
  have ho := aleph1In_mem (M := M.carrier)
  have hi := powersetIn_mem ho
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 {H} (hH : IsGeneric P H) := proper_preserves_aleph1 M P hP hH
  obtain ⟨D, hD, hDf, hDs, hread⟩ := exists_guesses hd
  unfold DiamondIn IsStationaryIn
  rw [h1 hG]
  refine ⟨D, hsub hD, isFunc_mono_right hDf (fun _ h ↦ ?_), hDs, fun A hA ↦
    ⟨ZFSet.sep_subset, fun C hC hclub ↦ ?_⟩⟩
  · obtain ⟨hy, hs⟩ := (mem_powersetIn ho).mp h
    exact (mem_powersetIn (hsub ho)).mpr ⟨hsub hy, hs⟩
  by_contra! hno
  obtain ⟨σ, hσ, hσn, rfl⟩ := ((mem_powersetIn (hsub ho)).mp hA).1
  obtain ⟨τ, hτ, hτn, rfl⟩ := hC
  have hch (x) : IsName P.P (check P.one x) := isName_check P.one_mem_P x
  have hcm {x} (hx : x ∈ M.carrier) : check P.one x ∈ M.carrier := check_mem P.one_mem hx
  obtain ⟨p, hp, hf⟩ := RowHitting.exists_forces hG pure_miss
    (ρ := fun | 0 => check P.one (aleph1In M.carrier) | 1 => τ | 2 => σ
              | 3 => check P.one D | _ => check P.one (powersetIn M.carrier (aleph1In M.carrier)))
    (fun | 0 => hcm ho | 1 => hτ | 2 => hσ | 3 => hcm hD | _ + 4 => hcm hi)
    (fun | 0 => hch _ | 1 => hτn | 2 => hσn | 3 => hch _ | _ + 4 => hch _)
    (by
      simp only [Function.comp_apply, val_check hG.one_mem]
      refine ⟨hclub, fun δ hδ s _ hds he ↦ ?_⟩
      have hδo := hclub.1 hδ
      have hs := (pair_mem_iff_apply_eq hDf hδo).mp hds
      subst s
      refine hno δ (ZFSet.mem_sep.mpr ⟨hδo, ?_⟩) hδ
      ext β
      rw [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨(he _ (hDs _ hδo h)).mp h, hDs _ hδo h⟩, fun h ↦ (he _ h.2).mpr h.1⟩)
  obtain ⟨F, hF, hbit⟩ := exists_reading P hσ hσn
  have hpP := hG.subset hp
  obtain ⟨θ, K, X, e, hK, hs, hpk, hFk, he, hoff, hcorrect⟩ :=
    exists_correct P hd (trans P.P_mem hpP) hF
      [c, P.P, P.le, P.one, powersetIn M.carrier P.P, τ]
      (by simp [hc, P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem, hτ])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hs
  obtain ⟨hck, hPk, hlk, hok, hwk, hτk⟩ := hs
  obtain ⟨U, hU, hu, hrow⟩ := hread _ hK.height_mem
    (hcorrect.exists_meets hK he hPk hlk hpP hpk)
  obtain ⟨Y, hY, hpy, hy⟩ := hcorrect.decode hK he hpk hU hu
  obtain ⟨q, hq⟩ := lower θ K hK hck hoff Y hY
  obtain ⟨H, hH, hqH⟩ := exists_generic M P (hq _ hpy).mem_left
  have hYH (x) (hx : x ∈ Y) : x ∈ H :=
    hH.upward hqH (hq _ hx).mem_right (hq _ hx)
  have hmiss := hf H hH (hYH p hpy)
  simp only [Function.comp_apply, val_check hH.one_mem] at hmiss
  have hh := height_mem hK hPk hlk hok hwk hτk hτn hY hpy hq hH hqH (h1 hH) hmiss.1
  refine hmiss.2 _ hh _ (apply_mem_codomain hDf hK.height_mem)
    (pair_apply_mem_of_isFunc hDf hK.height_mem) fun β hβ ↦ ?_
  exact (hrow _ hβ).trans ((hy _ hβ).trans (hbit θ K hK hPk hlk hFk Y hY p hpy H hH hYH β hβ).symm)

end TopologyByExample.Forcing.LadderDiamond
