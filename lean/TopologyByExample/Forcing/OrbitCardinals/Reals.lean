/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitChoice.Basic
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.TowerQSet.Splitting

/-!
# Reals obtained from one factor

In any larger model containing the projected generic filter we can read
a dominating and a Cohen real from the Hechler factor, or an infinite set
not split by any earlier set from the Laver–Prikry factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitCardinals

open TransitiveModel Hechler OrbitChoice

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {x R H : ZFSet.{u}}

private theorem meets (hg : IsGenericSet V (aleph1In V) R H) :
    ∀ D ∈ V, (∀ ξ ∈ aleph1In V, ∃ η ∈ D, η ∈ aleph1In V ∧ ZFSet.pair η ξ ∈ R) →
      ∃ ξ ∈ H, ξ ∈ D :=
  fun D hd h ↦ hg.meets D hd fun ξ hξ ↦
    let ⟨η, hη, _, he⟩ := h ξ hξ
    ⟨η, hη, he⟩

/-- The Hechler factor supplies both reals over the intermediate model. -/
theorem reals (h : Kind V ∅ x R) (hs : V ⊆ W) (hh : H ∈ W)
    (hg : IsGenericSet V (aleph1In V) R H) :
    (∃ g ∈ omegaFunsIn W, ∀ f ∈ omegaFunsIn V, EventuallyLe f g) ∧
    ∃ c ∈ cantorRealsIn W, ∀ T ∈ V, IsNowhereDenseTree T → ¬ InTreeBody c T := by
  obtain ⟨e, he, hc⟩ := h.hechler
  obtain ⟨S, hS, ht⟩ := exists_stems hc h.1 aleph1In_mem he hs hh hg.sub hg.dir (meets hg)
  have ho : IsInfiniteSubOmega ZFSet.omega.{u} :=
    ⟨fun _ hn ↦ hn, fun _ hn ↦ ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩⟩
  obtain ⟨E, hE, -, hi, hj⟩ := exists_split_of_isInfiniteSubOmega (M := V) omega_mem ho
  have hu : Often (· ∈ E) := fun n hn ↦
    let ⟨m, hm, hnm⟩ := hi.2 n hn
    ⟨m, hi.1 hm, hnm, hm⟩
  have hv : Often (· ∉ E) := fun n hn ↦
    let ⟨m, hm, hnm⟩ := hj.2 n hn
    ⟨m, hj.1 hm, hnm, (ZFSet.mem_sdiff.mp hm).2⟩
  exact ⟨⟨_, mem_omegaFunsIn.mpr ⟨sUnion_mem hS, ht.isFunc hu hv⟩, fun _ ↦ ht.dominates hu hv⟩,
    ht.exists_cohen ((mem_powersetIn omega_mem).mp hE).1 hu hv hs hS⟩

/-- The range of the generic function is almost contained in each member
of the ultrafilter base, hence unsplit over the intermediate model. -/
theorem unsplit (h : Kind V (zfNat 1) x R) (hs : V ⊆ W) (hh : H ∈ W)
    (hg : IsGenericSet V (aleph1In V) R H) :
    ∃ X ∈ powersetIn W ZFSet.omega, IsInfiniteSubOmega X ∧
      ∀ Y ∈ V, ¬ (IsInfiniteSubOmega (X ∩ Y) ∧ IsInfiniteSubOmega (X \ Y)) := by
  obtain ⟨U, hu, ht, e, he, hc⟩ := h.prikry
  have hm := Avoid.values_mem (hs (Tower.dual_mem hu)) (hs he) hh
  have hi := Tower.often_values hc hu ht aleph1In_mem he (meets hg)
  refine ⟨_, (mem_powersetIn omega_mem).mpr ⟨hm, ZFSet.sep_subset⟩,
    ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun Y hy hY ↦ ?_⟩
  · obtain ⟨m, -, hnm, hm⟩ := hi n hn
    exact ⟨m, hm, hnm⟩
  obtain ⟨D, hd, hD⟩ := ht.decides Y hy
  obtain ⟨c, hc', hb⟩ := Tower.values_almost_subset hc hu ht aleph1In_mem he
    hg.sub hg.dir (meets hg) hd
  rcases hD with hD | hD
  · obtain ⟨m, hm, hcm⟩ := hY.2.2 c hc'
    obtain ⟨hm, hm'⟩ := ZFSet.mem_sdiff.mp hm
    exact ZFSet.mem_asymm hcm (hb m hm fun h ↦ hm' (hD m h))
  obtain ⟨m, hm, hcm⟩ := hY.1.2 c hc'
  obtain ⟨hm, hm'⟩ := ZFSet.mem_inter.mp hm
  exact ZFSet.mem_asymm hcm (hb m hm fun h ↦ hD m h hm')

end TopologyByExample.Forcing.OrbitCardinals
