/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Ultra
public import TopologyByExample.Forcing.CompactPoints.DescendStage
import TopologyByExample.Forcing.Tracked.Descend.Generic
import TopologyByExample.Forcing.Tracked.Descend.Density
import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic
import TopologyByExample.Forcing.FarRelationRows.InfStage

/-!
# Joint closure after the preparatory forcing

The generic filter meets the dense alternative for each fibre. Every
member of the filter has a witness to simultaneous adherence at the
missing ultrafilter, so the alternative yields a vertical section. It
contains a high level, since the levels form a base for the filter.
Taking the closure of countably many such sections finishes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {M : CTM.{u}} {T : Space.{u}} {G : Set ZFSet.{u}} {R k z I : ZFSet.{u}}

namespace Descend

theorem joint (S : PointList M.carrier R k) (hz : z ∈ M.carrier)
    (hzu : IsUltra M.carrier (· ∈ z)) (hF : NoFree M.carrier R)
    (hG : IsGeneric (descend S hz hzu) G) (hT : T.Good M.carrier)
    (hT' : T.Good (M.extend _ hG).carrier) (hc' : T.Close (M.extend _ hG).carrier)
    (hRU : ReachesUltra (M.extend _ hG).carrier T R k z)
    (hI : PointSetting (M.extend _ hG).carrier R k I)
    (hbase : ∀ b ∈ G, ∃ γ ∈ aleph1In M.carrier, ∀ ξ, At I ξ γ → Adh M.carrier R k b (In k ξ)) :
    Joint (M.extend _ hG).carrier T R k I := by
  intro p hp E hE hs he
  have hP := descend_isCountablyClosed S hz hzu hF
  have h1 := countablyClosed_aleph1In_eq M _ hP hG
  have hw : realsIn (M.extend _ hG).carrier = realsIn M.carrier :=
    countablyClosed_powersetIn_omega_eq M _ hP hG
  have hpV := trans hT.r_mem hp
  have hX := prod_mem hT.x_mem aleph1In_mem
  obtain ⟨D, hD, hDm, hDE⟩ := exists_monotone_relation M _ hG hX hE
  have hgood (r) (hr : r ∈ G) : Extendible M.carrier T R k z p D r := by
    obtain ⟨d, hd, hdE, hdc, b, hb, he⟩ :=
      generic_witness S hz hzu hF hG hT' hRU hI hbase hp hE hs he hr
    have hdX : d ⊆ ZFSet.prod T.X (aleph1In M.carrier) := fun _ h ↦ h1 ▸ hs (hdE h)
    have hdm := (CapturePatterns.old_countable hP hG hX hd hdX hdc).1
    obtain ⟨t, ht, htD⟩ := decides_countable hP hG hD hDm hd hdc
      fun u hu ↦ (hDE u (hdX hu)).mp (hdE hu)
    obtain ⟨s, hsg, hsr, hst⟩ := hG.directed hr ht
    exact ⟨s, hG.subset hsg, ((descend_le S hz hzu).mp hsr).2.2, b, hb,
      d, (mem_powersetIn hX).mpr ⟨hdm, hdX⟩, fun u hu ↦ hDm _ _ _ (htD u hu) hst, he⟩
  refine high_product hI hT' hc' hp hE ?_
  intro a ha
  have ha' : a ∈ aleph1In M.carrier := h1 ▸ ha
  have hd : Definable1 M.carrier fun s ↦ ¬ Extendible M.carrier T R k z p D s ∨
      Section M.carrier T R k p a D s :=
    .or (.not (definable_extendible hT.toInternal S hz hpV hD))
      (definable_section hT.toInternal S hpV (trans aleph1In_mem ha') hD)
  obtain ⟨s, hsg, htest, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun _ hq _ ↦
    dense hT S hz hzu hF hp ha' hD hDm hq
  obtain ⟨x, hx, hat, B, hB, hd, hh⟩ := htest.resolve_left (not_not.mpr (hgood s hsg))
  obtain ⟨b, hb, hbs⟩ := hbase s hsg
  have hBE : B ⊆ E := fun u hu ↦ (hDE u (((mem_powersetIn hX).mp hB).2 hu)).mpr
    ⟨s, hsg, hd u hu⟩
  have hss := ((mem_closers aleph1In_mem).mp (hG.subset hsg)).2.1
  refine ⟨x, hx, hat, b, h1.symm ▸ hb, fun ξ _ hξ ↦ ?_⟩
  have had := (jointAdh_of_adh S hss hh (hbs ξ hξ)).mono hBE
  unfold JointAdh Inside at had ⊢
  rwa [hw, h1]

end Descend

/-- The first step produces levels that also work jointly with the fibres
of the compactification. -/
theorem exists_joint (hCH : CHIn M.carrier) (S : PointList M.carrier R k)
    (hz : z ∈ M.carrier) (hzu : IsUltra M.carrier (· ∈ z))
    (haway : ∀ ξ ∈ aleph1In M.carrier, ∃ A ∈ realsIn M.carrier, In k ξ A ∧
      ∃ a ∈ realsIn M.carrier, a ∈ z ∧ Far R A a) (hF : NoFree M.carrier R)
    (hG : IsGeneric (descend S hz hzu) G) (hT : T.Good M.carrier)
    (hT' : T.Good (M.extend _ hG).carrier) (hc' : T.Close (M.extend _ hG).carrier)
    (hF' : NoFree (M.extend _ hG).carrier R)
    (hRU : ReachesUltra (M.extend _ hG).carrier T R k z) :
    ∃ I, Prepared (M.extend _ hG).carrier R k I ∧ Joint (M.extend _ hG).carrier T R k I := by
  obtain ⟨I, L, hL, hI, hc, hC, hp, hu, hbase⟩ :=
    exists_closed_pointSetting_base hCH S hz hzu haway hF hG
  exact ⟨I, ⟨hI, L, hL, hc, hF', hC, hp, hu⟩,
    Descend.joint S hz hzu hF hG hT hT' hc' hRU hI hbase⟩

end TopologyByExample.Forcing.Tracked
