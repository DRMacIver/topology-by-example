/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Descend.Tests
public import TopologyByExample.Forcing.Tracked.Ultra
import TopologyByExample.Forcing.CompactPoints.ClosedTower
import TopologyByExample.Forcing.Definability.Choice

/-!
# Generic levels approaching the missing ultrafilter

The closure of a generic condition can be taken inside any prescribed
neighbourhood of the missing ultrafilter. Thus pairs reaching all the
levels still approach that ultrafilter when restricted by any one
member of the generic filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Descend

open TransitiveModel FarRelationRows CompactPoints

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T : Space.{u}} {G : Set ZFSet.{u}}
  {R k z p D E d W I r : ZFSet.{u}}

/-- A countable part of the interpretation of a monotone decision table
is decided positively by one condition in the generic filter. -/
theorem decides_countable (hP : IsCountablyClosedIn M.carrier P) (hG : IsGeneric P G)
    (hD : D ∈ M.carrier) (hDm : ∀ u q s, ZFSet.pair u q ∈ D → P.Le s q → ZFSet.pair u s ∈ D)
    (hd : d ∈ (M.extend _ hG).carrier) (hc : IsCountableIn (M.extend _ hG).carrier d)
    (h : ∀ u ∈ d, ∃ q ∈ G, ZFSet.pair u q ∈ D) :
    ∃ s ∈ G, ∀ u ∈ d, ZFSet.pair u s ∈ D := by
  rcases ZFSet.eq_empty_or_nonempty d with rfl | ⟨u, hu⟩
  · exact ⟨_, hG.one_mem, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hd omega_mem hu hc
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have := hs hD
  have hg : genericSet P G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable omega_mem (hs P.P_mem)
    (P := fun n q ↦ q ∈ genericSet P G ∧ ZFSet.pair (apply e n) q ∈ D) (by zfdef)
    fun n hn ↦ by
      obtain ⟨q, hq, hm⟩ := h _ (apply_mem_codomain hef hn)
      exact ⟨q, hG.subset hq, (mem_genericSet hG.subset).mpr hq, hm⟩
  obtain ⟨s, hs, hle⟩ := closed_exists_lower_generic hP hG omega_mem_aleph1In hf hff
    fun n hn ↦ (mem_genericSet hG.subset).mp (hh n hn).1
  refine ⟨s, hs, fun u hu ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hes u hu
  rw [← apply_eq_of_mem (isFunction_of_isFunc hef) he]
  exact hDm _ _ _ (hh n hn).2 (hle n hn)

variable (S : PointList M.carrier R k) (hz : z ∈ M.carrier)
  (hzu : IsUltra M.carrier (· ∈ z)) (hF : NoFree M.carrier R)
  (hG : IsGeneric (descend S hz hzu) G)

include hF hG in
theorem inside_generic (hW : W ∈ realsIn M.carrier) (ha : Around M.carrier R z W) :
    ∃ q ∈ G, ∀ ξ ∈ aleph1In M.carrier, Adh M.carrier R k q (In k ξ) → In k ξ W := by
  obtain ⟨A, hA, hAz, hf⟩ := ha
  obtain ⟨U, hU, hWU, hUA⟩ := S.between (co_mem hW) hA hf
  have hUV := (mem_reals.mp hU).1
  have := S.filt_mem
  have := (mem_reals.mp hW).1
  have := aleph1In_mem (M := M.carrier)
  have hd : Definable1 M.carrier fun q ↦ ∀ ξ ∈ aleph1In M.carrier,
      Adh M.carrier R k q (In k ξ) → ZFSet.pair ξ W ∈ k := by zfdef [S.definable_adh]
  obtain ⟨q, hq, hqW, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun b hb _ ↦ by
    obtain ⟨q, hq, hle, hqU⟩ := S.exists_below hF hz hzu hb (singleton_mem hUV)
      (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hU) (isCountableIn_singleton hUV)
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ⟨A, hA, hAz, hUA⟩
    exact ⟨q, hq, (descend_le S hz hzu).mpr ⟨hq, hb, hle⟩, fun ξ hξ hc ↦
      ((S.isUltra hξ).ultra hW).resolve_right (hqU ξ hξ hc U (ZFSet.mem_singleton.mpr rfl)
        _ (co_mem hW) hWU)⟩
  exact ⟨q, hq, hqW⟩

include hF in
/-- Restrict to a member of the generic filter before taking a countable
witness to simultaneous adherence. -/
theorem generic_witness (hT' : T.Good (M.extend _ hG).carrier)
    (hRU : ReachesUltra (M.extend _ hG).carrier T R k z)
    (hI : PointSetting (M.extend _ hG).carrier R k I)
    (hbase : ∀ b ∈ G, ∃ γ ∈ aleph1In M.carrier, ∀ ξ, At I ξ γ → Adh M.carrier R k b (In k ξ))
    (hp : p ∈ T.R) (hE : E ∈ (M.extend _ hG).carrier)
    (hs : E ⊆ ZFSet.prod T.X (aleph1In (M.extend _ hG).carrier))
    (he : ∀ a ∈ aleph1In (M.extend _ hG).carrier, ∃ x ∈ T.X, ∃ ξ ∈ aleph1In (M.extend _ hG).carrier,
      T.At p a x ∧ At I ξ a ∧ ZFSet.pair x ξ ∈ E)
    (hr : r ∈ G) :
    ∃ d ∈ (M.extend _ hG).carrier, d ⊆ E ∧ IsCountableIn (M.extend _ hG).carrier d ∧
      ∃ b ∈ aleph1In M.carrier, ∀ x ∈ T.X, T.At p b x → Approaches M.carrier T R k z d x r := by
  have hP := descend_isCountablyClosed S hz hzu hF
  have h1 := countablyClosed_aleph1In_eq M _ hP hG
  have hw : realsIn (M.extend _ hG).carrier = realsIn M.carrier :=
    countablyClosed_powersetIn_omega_eq M _ hP hG
  have S' := S.extend hP hG
  have hr' := trans (S.closers_mem hz) (hG.subset hr)
  have hrV := subset_genericExtension _ hG.one_mem hr'
  let F := ZFSet.sep (fun u ↦ Adh (M.extend _ hG).carrier R k r (In k (snd u))) E
  have hFm : F ∈ (M.extend _ hG).carrier := sep_mem_of_definable
    (P := fun u ↦ Adh (M.extend _ hG).carrier R k r (In k (snd u)))
    (S'.definable_adh.app (.const hrV) (defTerm_snd (.var 0))) hE
  have hnear : NearUltra (M.extend _ hG).carrier T R k z F p := by
    intro B hB hpB W hW ha
    obtain ⟨a, ha', hBa⟩ := hT'.small _ hp B hB hpB
    unfold Around at ha
    rw [hw] at hW ha
    obtain ⟨q, hq, hqW⟩ := inside_generic S hz hzu hF hG hW ha
    obtain ⟨s, hsG, hsr, hsq⟩ := hG.directed hr hq
    obtain ⟨b, hb, hbs⟩ := hbase s hsG
    obtain ⟨c, hc, hac, hbc⟩ := exists_mem_aleph1In_above ha' (h1.symm ▸ hb)
    obtain ⟨x, hx, ξ, hξ, hxc, hξc, hu⟩ := he c hc
    have had := hbs _ (hI.at_anti hbc hξc)
    have hss := ((mem_closers aleph1In_mem).mp (hG.subset hsG)).2.1
    refine ⟨x, hx, ξ, hξ, hBa _ hx (hT'.at_mono hac hxc),
      hqW _ (h1 ▸ hξ) (S.adh_trans hss ((descend_le S hz hzu).mp hsq).2.2 had),
      ZFSet.mem_sep.mpr ⟨hu, ?_⟩⟩
    rw [snd_pair]
    exact (CompactPoints.adh_iff hw).mpr (S.adh_trans hss ((descend_le S hz hzu).mp hsr).2.2 had)
  obtain ⟨d, hd, hds, hdc, b, hb, h⟩ := hRU F hFm
    (fun _ h ↦ hs (ZFSet.sep_subset h)) p hp hnear
  refine ⟨d, hd, fun _ h ↦ ZFSet.sep_subset (hds h), hdc, b, h1 ▸ hb, ?_⟩
  intro x hx hat B hB hxB W hW ha
  have ha' : Around (M.extend _ hG).carrier R z W := by
    unfold Around
    rw [hw]
    exact ha
  obtain ⟨y, hy, η, hη, hyB, hηW, hm⟩ := h x hx hat B hB hxB W (hw.symm ▸ hW) ha'
  have hh := (ZFSet.mem_sep.mp (hds hm)).2
  rw [snd_pair] at hh
  exact ⟨η, h1 ▸ hη, (CompactPoints.adh_iff hw).mp hh, hηW, y, hy, hyB, hm⟩

end TopologyByExample.Forcing.Tracked.Descend
