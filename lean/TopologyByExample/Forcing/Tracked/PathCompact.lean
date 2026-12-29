/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Cylinders
import TopologyByExample.Forcing.Tracked.FilterPath

/-!
# Compactness of the space of paths

A path following the labels selected by an ultrafilter is a limit of it.
At the active node the labels determine the new tests. At other nodes
local constancy reduces the question to earlier tests. This argument
also handles a path that has stopped, even at a limit height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Splits

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H U a x A : ZFSet.{u}}

private theorem converges (h : Splits V H a) (ha : a ∈ V) (ho : ZFSet.IsOrdinal a)
    (hU : DecidesOn V (paths V) U) (hx : x ∈ paths V)
    (hp : ∀ b ∈ a, ∀ s ∈ nodes V b, restrict x b = s →
      ∀ i ∈ ZFSet.omega, apply x b = i ↔ test (paths V) H b s i ∈ U)
    (hA : A ∈ base V H a) (hm : x ∈ A) : A ∈ U := by
  induction a using ZFSet.inductionOn generalizing A with
  | _ a ih =>
    have hAV := trans (base_mem h.mem ha) hA
    have hAK := base_sub hA
    obtain ⟨d, hd, rfl⟩ := (mem_base h.mem ha).mp hA
    have hl := lits_mem h.mem ha
    refine hU.mem_of_finite (finite_of_mem_finSubsetsIn hl hd) ?_ hAV hAK
      fun _ hy hy' ↦ mem_meet.mpr ⟨hy, hy'⟩
    intro B hb
    have hxB := (mem_meet.mp hm).2 _ hb
    have hb' := subset_of_mem_finSubsetsIn hl hd hb
    obtain ⟨b, hba, s, hs, i, hi, hB⟩ := (mem_lits h.mem ha).mp hb'
    by_cases he : restrict x b = s
    · have hv := h.on_node b hba s hs x hx he
      have hc := hp b hba s hs he i hi
      rcases hB with rfl | rfl
      · exact hc.mp (hv.symm.trans (mem_test.mp hxB).2)
      · have ht := test_mem paths_mem h.mem (trans ha hba)
          (trans (nodes_mem (trans ha hba)) hs) (trans omega_mem hi)
        exact (hU.decides _ ht ZFSet.sep_subset).resolve_left fun hu ↦
          (ZFSet.mem_sdiff.mp hxB).2 (mem_test.mpr ⟨hx, hv.trans (hc.mpr hu)⟩)
    · obtain ⟨C, hC, hxC, hv⟩ := h.off_node b hba s hs x hx he
      have hs' := ho.isTransitive _ hba
      have hCU := ih b hba (h.sub hs') (trans ha hba) (ho.mem hba)
        (fun c hc ↦ hp c (hs' hc)) hC hxC
      refine hU.mem_of_finite (Set.finite_singleton C) (fun _ he ↦ he ▸ hCU)
        (trans hl hb') hB.sub ?_
      exact fun _ hy hy' ↦ hB.same hy hxB (hv _ (hy' _ rfl))

/-- Every centred family of closed sets of the model has a common point. -/
theorem compact (h : Splits V H (aleph1In V)) :
    ∀ F ∈ V, (∀ D ∈ F, (space V H).Closed D) →
      (∀ E ∈ V, E ⊆ F → IsFiniteIn V E → ∃ x ∈ paths V, ∀ D ∈ E, x ∈ D) →
      ∃ x ∈ paths V, ∀ D ∈ F, x ∈ D := by
  intro F hF hc hf
  obtain ⟨U, hU, hs⟩ := CentredOn.exists_decides hf paths_mem hF fun D hD ↦ (hc D hD).1
  obtain ⟨x, hx, hp⟩ := exists_filter_path h.mem hU
  refine ⟨x, hx, fun D hD ↦ (hc D hD).2 _ hx ?_⟩
  intro A hA hm
  have hAU := h.converges aleph1In_mem isOrdinal_aleph1In hU hx hp hA hm
  obtain ⟨y, _, hy⟩ := hU.centred.exists_common hU.mem
    ((Set.finite_singleton D).insert A) fun _ hz ↦ hz.elim (· ▸ hAU) (fun he ↦ he ▸ hs hD)
  exact ⟨y, hy D (.inr rfl), hy A (.inl rfl)⟩

end TopologyByExample.Forcing.Tracked.Splits
