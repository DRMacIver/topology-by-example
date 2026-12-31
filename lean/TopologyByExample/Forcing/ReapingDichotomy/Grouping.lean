/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Axiom
public import TopologyByExample.Forcing.Miller.Grouping
import TopologyByExample.Forcing.Miller.PPoint
import TopologyByExample.Forcing.ProperForcingAxiom.OpenColouring

/-!
# Grouping by a filter on Miller forcing

The dense sets require a tree whose late records lie in a prescribed
member of each family, and stems with arbitrarily large records. Take the
union of the record sets of the stems in a filter meeting those requirements.
No genericity of this filter is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerGrouping

variable {M : CTM.{u}} {T E n : ZFSet.{u}}

/-- A tree confining its later records to one member of a family. -/
private def Confines (E T : ZFSet.{u}) : Prop :=
  ∃ a ∈ E, ∃ k ∈ ZFSet.omega, ∀ t ∈ T, Good a k t

/-- A record value in a stem. -/
private def Recorded (T v : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, IsMillerStem T t ∧ ∃ i ∈ ZFSet.omega, Record t i v

private theorem confines_def (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V Confines := by
  have h : Definable3 V Good := good_def 0 1 2
  unfold Confines
  zfdef [h]

private theorem recorded_def (V : Set ZFSet.{u}) [TransitiveModel V] :
    Definable2 V Recorded := by
  have hs : Definable2 V IsMillerStem := DefinablePred.millerStem 0 1
  have hr : Definable3 V Record := record_def 0 1 2
  unfold Recorded
  zfdef [hs, hr]

private theorem confines_dense (he : E ∈ M.carrier)
    (h : ∀ f ∈ omegaFunsIn M.carrier, ∃ a ∈ E, Intervals f a)
    (ht : T ∈ (millerPoset M.carrier).P) :
    ∃ R, (millerPoset M.carrier).Le R T ∧ Confines E R := by
  have hT := mem_millerP.mp ht
  obtain ⟨f, hf, hb⟩ := bound_function hT
  obtain ⟨a, ha, hi⟩ := h f hf
  obtain ⟨t, ht, _, hsp⟩ := hT.exists_split hT.2.2.1
  obtain ⟨k, hk, htk⟩ := exists_millerBounded (hT.2.1 ht)
  have hr := pruned_tree hT (trans he ha) hk hf hb hi ht hsp (good_of_bounded htk)
  exact ⟨_, millerPoset_le_iff.mpr ⟨hr, hT, ZFSet.sep_subset⟩,
    a, ha, k, hk, fun _ hu ↦ good_prune hT hu⟩

private theorem recorded_dense (ht : T ∈ (millerPoset M.carrier).P)
    (hn : n ∈ ZFSet.omega) :
    ∃ R, (millerPoset M.carrier).Le R T ∧ ∃ v ∈ ZFSet.omega, n ∈ v ∧ Recorded R v := by
  obtain ⟨G, hG, htG⟩ := exists_generic M (millerPoset M.carrier) ht
  obtain ⟨v, hv, hnv⟩ := (records_infinite hG).2 n hn
  obtain ⟨hv, i, hi, hp, hr⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨S, hs, s, hst, hps⟩ := (mem_val_millerRealName hG).mp hp
  obtain ⟨R, hrG, hrt, hrs⟩ := hG.directed htG hs
  obtain ⟨hR, hS, hrs⟩ := millerPoset_le_iff.mp hrs
  obtain ⟨r, hr'⟩ := hR.exists_stem
  exact ⟨R, hrt, v, hv, hnv, r, hr'.1, hr', i, hi,
    hr'.subset_of_tree_subset hS.2.1 hrs hst hps,
    fun j hj w hw he ↦ hr j hj w hw (hr'.subset_real hG hrG he)⟩

/-- A filter meeting at most ℵ₁ dense sets of Miller forcing suffices for grouping. -/
theorem grouping_of_filters (h : HasFiltersIn M.carrier (millerPoset M.carrier)) :
    MillerGroupingIn M.carrier := by
  intro D hD hi hd
  obtain ⟨f, hf, hff, hinj⟩ := hi
  let P := millerPoset M.carrier
  let Q (γ T : ZFSet.{u}) := (∀ d ∈ D, ZFSet.pair d γ ∈ f → Confines d T) ∧
    (γ ∈ ZFSet.omega → ∃ v ∈ ZFSet.omega, γ ∈ v ∧ Recorded T v)
  have hQ : Definable2 M.carrier Q := by
    unfold Q
    zfdef [confines_def M.carrier, recorded_def M.carrier]
  have dense (γ) (hγ : γ ∈ aleph1In M.carrier) (T) (ht : T ∈ P.P) :
      ∃ R, P.Le R T ∧ Q γ R := by
    obtain ⟨S, hs, hc⟩ : ∃ S, P.Le S T ∧ ∀ d ∈ D, ZFSet.pair d γ ∈ f → Confines d S := by
      by_cases he : ∃ d ∈ D, ZFSet.pair d γ ∈ f
      · obtain ⟨d, hdD, he⟩ := he
        obtain ⟨S, hs, hc⟩ := confines_dense (M := M) (trans hD hdD) (hd d hdD).2 ht
        exact ⟨S, hs, fun e hE h ↦ (hinj d hdD e hE γ hγ he h) ▸ hc⟩
      exact ⟨T, P.le_refl _ ht, fun d hd h ↦ (he ⟨d, hd, h⟩).elim⟩
    by_cases hn : γ ∈ ZFSet.omega
    · obtain ⟨R, hr, hv⟩ := recorded_dense (M := M) hs.mem_left hn
      refine ⟨R, hr.trans hs, fun d hD h ↦ ?_, fun _ ↦ hv⟩
      obtain ⟨a, ha, k, hk, hg⟩ := hc d hD h
      exact ⟨a, ha, k, hk, fun t ht ↦ hg t ((millerPoset_le_iff.mp hr).2.2 ht)⟩
    exact ⟨S, hs, hc, fun h ↦ (hn h).elim⟩
  obtain ⟨H, hH, -, hdir, hm⟩ := h.exists_meeting hQ dense
  let B := ZFSet.sep (fun v ↦ ∃ T ∈ H, Recorded T v) ZFSet.omega
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef [recorded_def M.carrier]) omega_mem
  refine ⟨B, hB, ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun d hd ↦ ?_⟩
  · obtain ⟨T, ht, -, h⟩ := hm _ (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In hn)
    obtain ⟨v, hv, hn, hr⟩ := h hn
    exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, T, ht, hr⟩, hn⟩
  obtain ⟨T, ht, hc, -⟩ := hm _ (apply_mem_codomain hff hd)
  obtain ⟨a, ha, k, hk, hg⟩ := hc d hd
    (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hd))
  refine ⟨a, ha, k, hk, fun v hv hkv ↦ ?_⟩
  obtain ⟨hv, S, hs, s, hst, hs', i, hi, hr⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨R, -, hrt, hrs⟩ := hdir T ht S hs
  obtain ⟨hR, hS, hrs⟩ := millerPoset_le_iff.mp hrs
  obtain ⟨r, hr'⟩ := hR.exists_stem
  have hgr := hg r ((millerPoset_le_iff.mp hrt).2.2 hr'.1)
  exact hgr.prefix (hS.2.1 hst) (hR.2.1 hr'.1) (hr'.subset_of_tree_subset hS.2.1 hrs hs')
    i hi v hv hkv hr

end MillerGrouping

/-- Grouping follows from the proper forcing axiom preserving a P-point. -/
theorem ProperPPointAxiomIn.grouping {N : CTM.{u}} {W : ZFSet.{u}}
    (h : ProperPPointAxiomIn W N.carrier) : MillerGroupingIn N.carrier :=
  MillerGrouping.grouping_of_filters (h.hasFiltersIn _ millerPoset_isProper
    fun _ hH ↦ h.2.1.extend_miller hH)

end TopologyByExample.Forcing
