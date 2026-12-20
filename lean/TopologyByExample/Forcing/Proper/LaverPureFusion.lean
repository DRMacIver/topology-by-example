/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverDecision
import TopologyByExample.Forcing.Internal.PairSelector
import TopologyByExample.Forcing.Internal.Reachability
import TopologyByExample.Forcing.Proper.LaverStates
import all TopologyByExample.Forcing.Proper.Laver

/-!
# Simultaneous pure extensions along a Laver tree

Assume a definable property can be achieved by a pure extension below
any given condition. Choose one such condition for the stem, then
one for each child in the new condition, and so on. Definable choice
makes each transition deterministic. Taking the reachable states
inside the model allows the final pruning to be internal as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace LaverStates

variable {T s : ZFSet.{u}}

private def Step (M : Set ZFSet.{u}) [TransitiveModel M] (T U v V : ZFSet.{u}) : Prop :=
  (laverPoset M).Le V U ∧ ((laverPoset M).Le V T ∧ IsLaverStem V v) ∧
    ∃ u ∈ T, ((laverPoset M).Le U T ∧ IsLaverStem U u) ∧ ∃ k ∈ ZFSet.omega, v = snoc u k

private theorem definable_step (hT : IsLaverTree M T) : Definable3 M (Step M T) := by
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hs := definable2_laver_le_stem hT
  have hc := ((PureDelta0.bex 0 (pureDelta0_isSnoc.{u} 1 2 0 4)).toDefinablePred (M := M)).spec hw
  have hc' : DefinablePred M (fun ρ ↦ ∃ u ∈ T,
      ((laverPoset M).Le (ρ 0) T ∧ IsLaverStem (ρ 0) u) ∧
        ∃ k ∈ ZFSet.omega, ρ 1 = snoc u k) := by
    refine (DefinablePred.bex_const TransitiveModel.trans hT.1
      (hs.and hc)).of_iff fun ρ _ ↦ exists_congr fun u ↦ and_congr_right fun hu ↦ ?_
    refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
    exact isSnoc_iff_pureDelta0 (u := ρ 1) (k := k) (hT.2.1 hu)
  exact ((laverPoset M).delta0_le 2 0).toDefinable.and
    ((hs.reindex fun | 0 => 1 | _ => 2).and hc')

private theorem states (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    {P : ZFSet.{u} → Prop} (hp : Definable1 M P) (hpt : P T)
    (hd : ∀ U, (laverPoset M).Le U T → ∀ u, IsLaverStem U u →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V u ∧ P V) :
    ∃ R ∈ M, ∃ E, Family M R T s E ∧ (∀ U ∈ R, P U) ∧
      ∀ U ∈ R, ∀ u, IsLaverStem U u → ∀ k ∈ ZFSet.omega, snoc u k ∈ U →
        ∃ V ∈ R, IsLaverStem V (snoc u k) := by
  let L := laverPoset M
  let A := ZFSet.sep (fun U ↦ L.Le U T ∧ P U) L.P
  have ha : A ∈ M := TransitiveModel.sep_mem_of_definable
    (((((laverPoset M).delta0_le 1 0).spec hT.1).toDefinable.and hp).of_iff
      fun _ _ ↦ Iff.rfl) L.P_mem
  have hta : T ∈ A := ZFSet.mem_sep.mpr
    ⟨mem_laverP.mpr hT, L.le_refl T (mem_laverP.mpr hT), hpt⟩
  obtain ⟨D, hD, hstep, huniq, hsel⟩ :=
    exists_definable_pair_selector ha hT.1 ha (definable_step hT)
  let E (U V : ZFSet.{u}) := ∃ v ∈ T, D U v V
  have he : Definable2 M E := DefinablePred.bex_const TransitiveModel.trans hT.1
    (hD.reindex fun | 0 => 1 | 1 => 0 | _ => 2)
  obtain ⟨R, hr, hra, hreach⟩ := exists_reachable_mem ha hta he
  have hle {U} (hu : U ∈ R) : L.Le U T := (ZFSet.mem_sep.mp (hra hu)).2.1
  refine ⟨R, hr, E, ⟨(hreach _ hta).mpr (.inl rfl), hs, ?_, ?_, ?_, ?_⟩,
    fun _ hu ↦ (ZFSet.mem_sep.mp (hra hu)).2.2, ?_⟩
  · exact fun _ hu ↦ ⟨(laverPoset_le_iff.mp (hle hu)).1, (laverPoset_le_iff.mp (hle hu)).2.2⟩
  · exact fun _ hu ↦ (hreach _ (hra hu)).mp hu
  · rintro U hu V hv ⟨v, -, hdv⟩
    obtain ⟨hvu, ⟨-, hsv⟩, u, -, ⟨-, hsu⟩, hch⟩ := hstep U v V hdv
    refine ⟨(laverPoset_le_iff.mp hvu).2.2, fun a b ha hb ↦ ?_⟩
    rw [ha.unique (laverPoset_le_iff.mp (hle hu)).1.2.1 hsu,
      hb.unique (laverPoset_le_iff.mp (hle hv)).1.2.1 hsv]
    exact hch
  · rintro U V W u ⟨v, -, hv⟩ ⟨w, -, hw⟩ hsV hsW
    have hV := (hstep U v V hv).2.1
    have hW := (hstep U w W hw).2.1
    exact huniq U u V W (hV.2.unique (laverPoset_le_iff.mp hV.1).1.2.1 hsV ▸ hv)
      (hW.2.unique (laverPoset_le_iff.mp hW.1).1.2.1 hsW ▸ hw)
  intro U hu u hsu k hk hsk
  have hut := hle hu
  obtain ⟨hU, -, hsub⟩ := laverPoset_le_iff.mp hut
  obtain ⟨htree, hstem⟩ := isLaverTree_laverSubtree hU hsu hsk (subset_snoc u k)
  have htu := laverPoset_le_iff.mpr ⟨htree, hU, laverSubtree_subset _ _⟩
  obtain ⟨W, hwt, hws, hpw⟩ := hd _ (htu.trans hut) _ hstem
  have hwu := hwt.trans htu
  have hwa : W ∈ A := ZFSet.mem_sep.mpr ⟨hwu.mem_left, hwu.trans hut, hpw⟩
  obtain ⟨V, hv, hdv⟩ := hsel U (hra hu) _ (hsub hsk)
    ⟨W, hwa, hwu, ⟨hwu.trans hut, hws⟩, u, hsub hsu.1, ⟨hut, hsu⟩, k, hk, rfl⟩
  exact ⟨V, (hreach V hv).mpr (.inr ⟨U, hu, _, hsub hsk, hdv⟩), (hstep _ _ _ hdv).2.1.2⟩

end LaverStates

open LaverStates

/-- A definable property attainable by pure extension can be arranged
simultaneously along all subtrees above the stem. -/
theorem laver_pure_fusion {T s : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (P : ZFSet.{u} → Prop) (hp : Definable1 M P)
    (hd : ∀ U, (laverPoset M).Le U T → ∀ t, IsLaverStem U t →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ P V) :
    ∃ S, (laverPoset M).Le S T ∧ IsLaverStem S s ∧ ∀ t ∈ S, s ⊆ t →
      ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V t ∧ P V ∧ laverSubtree S t ⊆ V := by
  obtain ⟨W, hwt, hws, hw⟩ := hd _ ((laverPoset M).le_refl T (mem_laverP.mpr hT)) _ hs
  have hW := (laverPoset_le_iff.mp hwt).1
  obtain ⟨R, hr, E, hf, hpR, hch⟩ := states hW hws hp hw fun U hu ↦ hd U (hu.trans hwt)
  let Q (t : ZFSet.{u}) := ∃ U ∈ R, (laverPoset M).Le U W ∧ IsLaverStem U t
  have hq : Definable1 M Q := DefinablePred.bex_const TransitiveModel.trans hr
    ((definable2_laver_le_stem hW).reindex fun | 0 => 1 | _ => 0)
  have hqs : Q s := ⟨_, hf.root, (laverPoset M).le_refl W (mem_laverP.mpr hW), hws⟩
  have hsucc : ∀ t ∈ W, s ⊆ t → Q t → ∀ N ∈ ZFSet.omega,
      ∃ k ∈ ZFSet.omega, N ∈ k ∧ snoc t k ∈ W ∧ Q (snoc t k) := by
    rintro t _ _ ⟨U, hu, -, hsu⟩ N hN
    obtain ⟨k, hk, hnk, hsk⟩ := hsu.2.2 t hsu.1 (fun _ h ↦ h) N hN
    obtain ⟨V, hv, hsv⟩ := hch _ hu t hsu k hk hsk
    exact ⟨_, hk, hnk, (hf.trees _ hu).2 hsk, V, hv,
      laverPoset_le_iff.mpr ⟨(hf.trees _ hv).1, hW, (hf.trees _ hv).2⟩, hsv⟩
  obtain ⟨S, hsw, hss, hsq⟩ := laver_prune hW hws hq hqs hsucc
  refine ⟨S, hsw.trans hwt, hss, fun t ht hst ↦ ?_⟩
  obtain ⟨U, hu, hl, hsu⟩ := hsq _ ht hst
  refine ⟨U, hl.trans hwt, hsu, hpR _ hu, fun v hv ↦ ?_⟩
  obtain ⟨hv, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · exact (hf.trees _ hu).1.prefix_mem hsu.1 ((laverPoset_le_iff.mp hsw).1.2.1 hv) hvt
  obtain ⟨V, hv, -, hsv⟩ := hsq v hv (fun _ hx ↦ htv (hst hx))
  exact hf.nested hu hv hsu hsv htv hsv.1

end TopologyByExample.Forcing
