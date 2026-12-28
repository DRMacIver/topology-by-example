/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SupportSeparation.Separation
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Unpredictability from independent bits

Choose the bit at each countable ordinal outside the support of the questions which
can arise there. Given a predictor and a club of correct predictions, take a point of
the stationary set closed under the predictor, the function defining the club, and
the two corresponding support bounds. Flipping the chosen bit at this point preserves
all answers while switching the required prediction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentNormality

namespace CoherentNormality

/-- Restricting to points closed under one further function preserves stationarity. -/
theorem Stationary.close {V : Set ZFSet.{u}} [TransitiveModel V] {W E f : ZFSet.{u}}
    (hst : Stationary V W E) (hW : W = aleph1In V) (hf : f ∈ V) (hff : ZFSet.IsFunc W W f) :
    Stationary V W (ZFSet.sep (ClosedUnder W f) E) := by
  subst W
  intro g hg hgf
  let R (a b : ZFSet.{u}) := apply f a ∈ b ∧ apply g a ∈ b
  obtain ⟨k, hk, hkf, h⟩ := exists_selector_of_definable (P := R)
    (aleph1In_mem (M := V)) aleph1In_mem (by unfold R; zfdef)
    fun _ ha ↦ exists_mem_aleph1In_above (apply_mem_codomain hff ha) (apply_mem_codomain hgf ha)
  obtain ⟨e, he, heE, hc⟩ := hst k hk hkf
  have hm {a} (ha : a ∈ e) : apply k a ∈ e :=
    hc.2 a ha _ (apply_mem_codomain hkf (mem_aleph1_trans ha he))
      (pair_apply_mem_of_isFunc hkf (mem_aleph1_trans ha he))
  refine ⟨e, he, ZFSet.mem_sep.mpr ⟨heE, hc.1, ?_⟩, hc.1, ?_⟩
  · intro a ha b _ hab
    rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hab]
    exact mem_aleph1In_trans he (h _ (mem_aleph1_trans ha he)).1 (hm ha)
  · intro a ha b _ hab
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hab]
    exact mem_aleph1In_trans he (h _ (mem_aleph1_trans ha he)).2 (hm ha)

end CoherentNormality

namespace IndependentBits

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {I : ZFSet.{u}} (B : IndependentBits P I)

local notation "W" => aleph1In M.carrier
local notation "w" => ZFSet.omega

/-- On a closure point of the support bound, the part of the graph below that
point is unchanged. If the function also preserves this initial segment, all its
values there are unchanged. -/
theorem closedBounds (hcc : HasCCC M.carrier P) {j c τ : ZFSet.{u}} (hj : j ∈ M.carrier)
    (hi : IsInjection W I j) (hc : c ∈ P.P) (hτ : τ ∈ M.carrier) (hn : IsName P.P τ) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc W W h ∧
      ∀ e ∈ W, ClosedUnder W h e → ∀ G H, IsGeneric P G → IsGeneric P H →
        (∀ q ∈ P.P, apply j e ∉ apply B.support q → (q ∈ G ↔ q ∈ H)) →
        (c ∈ G ↔ c ∈ H) ∧
        (ClosedUnder W (val G τ) e → ZFSet.IsFunc W W (val G τ) → ZFSet.IsFunc W W (val H τ) →
          ClosedUnder W (val H τ) e ∧ ∀ a ∈ e, ∀ i ∈ W,
            ZFSet.pair a i ∈ val G τ ↔ ZFSet.pair a i ∈ val H τ) := by
  obtain ⟨h, hh, hf, hb⟩ := B.bounds hcc hj hi hc hτ hn
  refine ⟨h, hh, hf, fun e he hcl G H hG hH hfix ↦ ?_⟩
  have hsame {b} (hbe : b ∈ e) := hb b (mem_aleph1_trans hbe he) e he
    (fun heh ↦ ZFSet.mem_irrefl e (mem_aleph1In_trans he heh
      (hcl.2 b hbe _ (apply_mem_codomain hf (mem_aleph1_trans hbe he))
        (pair_apply_mem_of_isFunc hf (mem_aleph1_trans hbe he))))) G H hG hH hfix
  obtain ⟨b, -, hbe⟩ := hcl.1
  refine ⟨(hsame hbe).1, fun ht hfG hfH ↦ ?_⟩
  have heq (a) (ha : a ∈ e) (i) (_ : i ∈ W) :
      ZFSet.pair a i ∈ val G τ ↔ ZFSet.pair a i ∈ val H τ := by
    have haw := mem_aleph1_trans ha he
    have hv := apply_mem_codomain hfG haw
    have hp := pair_apply_mem_of_isFunc hfG haw
    have hve := ht.2 a ha _ hv hp
    have hv' : ZFSet.pair a (apply (val G τ) a) ∈ val H τ := by
      rcases lt_trichotomy_aleph1 haw hv with h | h | h
      · exact ((hsame hve).2 _ (subset_initial _ h) _ (mem_initial _)).mp hp
      · exact ((hsame ha).2 _ (mem_initial _) _ (h ▸ mem_initial _)).mp hp
      · exact ((hsame ha).2 _ (mem_initial _) _ (subset_initial _ h)).mp hp
    rw [pair_mem_iff_apply_eq hfG haw, pair_mem_iff_apply_eq hfH haw,
      (pair_mem_iff_apply_eq hfH haw).mp hv']
  exact ⟨⟨ht.1, fun a ha i hi hp ↦ ht.2 a ha i hi ((heq a ha i hi).mpr hp)⟩, heq⟩

include B in
/-- A ccc forcing with uncountably many independent bits and countable supports
forces the unpredictability principle. -/
theorem unpredictabilityPrincipleIn (hcc : HasCCC M.carrier P)
    (hbig : ¬ IsCountableIn M.carrier I) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    UnpredictabilityPrincipleIn (M.extend _ hG).carrier := by
  rintro _ ⟨E, hE, hEn, rfl⟩ - hst _ ⟨Q, hQ, hQn, rfl⟩
  have hw' := ccc_aleph1In_eq M P hcc hG
  rw [hw'] at hst ⊢
  have hW : W ∈ M.carrier := aleph1In_mem
  have hw : w ∈ M.carrier := omega_mem
  obtain ⟨S, hS, hSf, hES⟩ := B.localSupport hcc hW initial (by unfold initial; zfdef)
    (fun _ h ↦ initial_countable h) hE hEn
  obtain ⟨T, hT, hTf, hQT⟩ := B.quadSupport hcc hQ hQn
  obtain ⟨U, hU, hUf, hST⟩ := exists_selector_of_definable hW (cntSubsetsIn_mem B.indices)
    (P := fun a u ↦ u = apply S a ∪ apply T a) (by zfdef) (by
      intro a ha
      obtain ⟨hs, hs', hsc⟩ := (mem_cntSubsetsIn B.indices).mp (apply_mem_codomain hSf ha)
      obtain ⟨ht, ht', htc⟩ := (mem_cntSubsetsIn B.indices).mp (apply_mem_codomain hTf ha)
      exact ⟨_, (mem_cntSubsetsIn B.indices).mpr ⟨union_mem hs ht, fun _ h ↦
        (ZFSet.mem_union.mp h).elim (fun h ↦ hs' h) (fun h ↦ ht' h),
        isCountableIn_union hs ht hsc htc⟩, rfl⟩)
  obtain ⟨j, hj, hi, hjU⟩ := exists_local_injection_avoiding B.indices hbig hU hUf
  obtain ⟨A, hA, hAn, ht⟩ := B.testSet hj hi.1
  refine ⟨_, ⟨A, hA, hAn, rfl⟩, fun _ h ↦ ((ht G hG _).mp h).1, ?_⟩
  rintro _ ⟨r, hr, hrn, rfl⟩ hrf _ ⟨h, hh, hhn, rfl⟩ hhf
  by_contra hno
  obtain ⟨c, hc, hforce⟩ := Unpredictable.exists_forcing_condition
    ((PureDelta0.isFunc 5 5 0).and ((PureDelta0.isFunc 5 5 1).and
      (failsBelow_def 5 6 2 3 4 0 1).not)) (names := [r, h, E, Q, A]) (consts := [W, w]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl)
      exacts [⟨hr, hrn⟩, ⟨hh, hhn⟩, ⟨hE, hEn⟩, ⟨hQ, hQn⟩, ⟨hA, hAn⟩]) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [hW, hw]) hG ⟨hrf, hhf, hno⟩
  obtain ⟨k, hk, hkf, hkr⟩ := B.closedBounds hcc hj hi (hG.subset hc) hr hrn
  obtain ⟨l, hl, hlf, hlh⟩ := B.closedBounds hcc hj hi (hG.subset hc) hh hhn
  have h₁ := hst.close hw'.symm (f := val G r) ⟨r, hr, hrn, rfl⟩ hrf
  have h₂ := h₁.close hw'.symm (f := val G h) ⟨h, hh, hhn, rfl⟩ hhf
  have h₃ := h₂.close hw'.symm (subset_genericExtension P hG.one_mem hk) hkf
  obtain ⟨e, he, he', hel⟩ := h₃ l (subset_genericExtension P hG.one_mem hl) hlf
  obtain ⟨he', hek⟩ := ZFSet.mem_sep.mp he'
  obtain ⟨he', heh⟩ := ZFSet.mem_sep.mp he'
  obtain ⟨heE, her⟩ := ZFSet.mem_sep.mp he'
  obtain ⟨H, hH, hfix, hflip⟩ := B.flip G hG _ (apply_mem_codomain hi.1 he)
  obtain ⟨hc', hr'⟩ := hkr e he hek G H hG hH hfix
  obtain ⟨hrf', hhf', hno'⟩ := hforce H hH (hc'.mp hc)
  change ¬ FailsBelow W w (val H E) (val H Q) (val H A) (val H r) (val H h) at hno'
  obtain ⟨-, hrr⟩ := hr' her hrf hrf'
  have heh' := ((hlh e he hel G H hG hH hfix).2 heh hhf hhf').1
  have hmiss := hjU e he
  rw [hST e he, ZFSet.mem_union, not_or] at hmiss
  have heE' := (hES e he _ hmiss.1 G H hG hH hfix e (mem_initial e)).mp heE
  have hQ' := hQT e he _ hmiss.2 G H hG hH hfix e (mem_initial e)
  have hev : e ∈ val G A ↔ e ∈ val H A :=
    mem_iff_of_predictions (fun hp ↦ hno ⟨e, he, heE, heh, hp⟩)
      (fun hp ↦ hno' ⟨e, he, heE', heh', hp⟩) hrr fun m hm a ha i hi hp ↦
        hQ' m (omega_subset_initial e hm) a (subset_initial e ha)
          i (subset_initial e (her.2 a ha i hi hp))
  rw [ht G hG e, ht H hH e, hflip _ (apply_mem_codomain hi.1 he)] at hev
  simp [he] at hev

end IndependentBits

end TopologyByExample.Forcing
