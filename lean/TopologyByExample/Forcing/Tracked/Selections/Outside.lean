/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Guard
public import TopologyByExample.Forcing.CompactChains.Splitting.Initial
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.Cardinals.CountablePowers

/-!
# Choosing the omitted point by thinning

Under CH the countable relations can be listed in length `ω₁`. Impose
one thinning requirement per stage of the tower that gives an ultrafilter
separated from the list of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells SymmetricSystems

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B R k : ZFSet.{u}}

private theorem ultraOn (S : PointList V R k) (ξ) (hξ : ξ ∈ aleph1In V) :
    IsUltraOn ZFSet.omega (realsIn V) (In k ξ) := by
  have h := S.isUltra hξ
  refine ⟨fun _ _ _ hB he hA ↦ h.up hA hB he, fun A hA B _ C hC he ha hb ↦ ?_,
    fun A hA B hB he ↦ ?_⟩
  · exact h.up (h.inter ha hb) hC fun n hn ↦
      (he n (sub_omega hA (ZFSet.mem_inter.mp hn).1)).mpr (ZFSet.mem_inter.mp hn)
  · refine ⟨fun hb ha ↦ ?_, fun hn ↦ h.up ((h.ultra hA).resolve_left hn) hB fun n hm ↦
      (he n (mem_co.mp hm).1).mpr (mem_co.mp hm).2⟩
    obtain ⟨n, hn⟩ := h.nonempty (h.inter ha hb)
    obtain ⟨ha, hb⟩ := ZFSet.mem_inter.mp hn
    exact (he n (sub_omega hA ha)).mp hb ha

/-- A splitting relation admitting thinning has an initial presentation
with a guarded omitted point. -/
theorem Thinnable.initial (h : Thinnable V B R) (hb : B ∈ V) (hCH : CHIn V)
    (S : FarRel V R) (hs : IsSplittingFarOn ZFSet.omega (realsIn V) R) (hn : NoFree V R) :
    ∃ k z, Initial V R k z ∧ Guard V B R k z := by
  obtain ⟨r, L⟩ := Splitting.exists_list hCH
  obtain ⟨k, K, hm⟩ := L.exists_points S hs
  have h1 := aleph1In_mem (M := V)
  have hp := prod_mem h1 h1
  have hi := hasInjectionIn_cntSubsetsIn h1 omega_subset_aleph1In
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) hp
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨f, hf, hff, hl⟩ := exists_cofinal_listing_of_isCardinalIn h1 isCardinalIn_aleph1In
    omega_subset_aleph1In (cntSubsetsIn_mem hp)
    ((mem_cntSubsetsIn hp).mpr ⟨empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      isCountableIn_empty⟩) hi
  let D (α a : ZFSet.{u}) := Refines V B R k (apply f α) a
  have hd : Definable2 V D := by
    have hk := K.filt_mem
    have hR := S.rel_mem
    have hr := realsIn_mem (V := V)
    have hw := omega_mem (M := V)
    unfold D Refines Covers In Far
    zfdef
  have hdense (α) (hα : α ∈ aleph1In V) (q) (hq : q ∈ infs V) :
      ∃ a ∈ infs V, a ⊆ q ∧ D α a := by
    obtain ⟨hd, hs, hc⟩ := (mem_cntSubsetsIn hp).mp (apply_mem_codomain hff hα)
    obtain ⟨a, ha, ht, hi, hh⟩ := h k K.filt_mem (ultraOn K) _ hd hs hc q (infs_sub hq)
      (mem_infs.mp hq).2.2
    exact ⟨a, mem_infs.mpr ⟨trans realsIn_mem ha, sub_omega ha, hi⟩, ht, hh⟩
  obtain ⟨z, hz, hu, hi, ho, hD⟩ := L.outside_of_dense hCH S hs hd hdense
  refine ⟨k, z, L.initial K hm hn hz hu ho, fun _ h ↦ ⟨hu.sub h, (hi _ h).2⟩, fun d hd hs hc ↦ ?_⟩
  obtain ⟨α, hα, -, he⟩ := hl d ((mem_cntSubsetsIn hp).mpr ⟨hd, hs, hc⟩) _ omega_mem_aleph1In
  exact he ▸ hD α hα

end TopologyByExample.Forcing.Tracked.Selections
