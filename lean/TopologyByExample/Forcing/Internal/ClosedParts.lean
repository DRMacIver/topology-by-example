/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Hereditary
public import TopologyByExample.Forcing.Internal.PerfectLocal

/-!
# Tests on closed subspaces

Normality and closed Gδ tests use traces of old open sets. The countable
base construction needs no choice of representatives of traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {x y U V A B : ZFSet.{u}}

namespace Space.Part

variable (D : S.Part)

theorem lift_part (ha : A ∈ powersetIn M D.val) : A ∈ powersetIn M S.carrier :=
  let h := (mem_powersetIn D.mem).mp ha
  (mem_powersetIn S.carrier_mem).mpr ⟨h.1, fun _ hx ↦ D.subset (h.2 hx)⟩

theorem closed_in (h : S.carrier \ A ∈ S.opens) :
    D.val \ A ∈ D.traces := by
  refine D.mem_traces.mpr ⟨_, h, ?_⟩
  ext x
  simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
  exact ⟨fun h ↦ ⟨⟨D.subset h.1, h.2⟩, h.1⟩, fun h ↦ ⟨h.2, h.1.2⟩⟩

theorem lift_closed (hd : D.IsClosed) (ha : A ∈ powersetIn M D.val) (h : D.val \ A ∈ D.traces) :
    S.carrier \ A ∈ S.opens := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn D.mem).mp ha
  obtain ⟨U, hu, he⟩ := D.mem_traces.mp h
  refine S.open_of_nhds (sdiff_mem S.carrier_mem hm) fun x hx ↦ ?_
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  by_cases hD : x ∈ D.val
  · have hxU : x ∈ U ∩ D.val := he ▸ ZFSet.mem_sdiff.mpr ⟨hD, hn⟩
    refine ⟨U, hu, (ZFSet.mem_inter.mp hxU).1, fun _ hy ↦
      ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hy, fun ha ↦ ?_⟩⟩
    exact (ZFSet.mem_sdiff.mp (he.symm ▸ ZFSet.mem_inter.mpr ⟨hy, hs ha⟩)).2 ha
  refine ⟨Dᶜ.val, hd, ZFSet.mem_sdiff.mpr ⟨hx, hD⟩, fun y hy ↦ ?_⟩
  obtain ⟨hy, hn⟩ := ZFSet.mem_sdiff.mp hy
  exact ZFSet.mem_sdiff.mpr ⟨hy, fun h ↦ hn (hs h)⟩

theorem countable_traces (hb : B ∈ powersetIn M S.opens) (hc : IsCountableIn M B) :
    ∃ F ∈ powersetIn M D.traces, IsCountableIn M F ∧ ∀ V, V ∈ F ↔ ∃ U ∈ B, V = U ∩ D.val := by
  obtain ⟨hm, hs⟩ := (mem_powersetIn S.opens_mem).mp hb
  exact Map.countable_image hm hc D.traces_mem (· ∩ D.val) fun _ hu ↦ D.trace_open (hs hu)

end Space.Part

theorem FirstCountable.subspace (h : FirstCountable M S.carrier S.opens) (D : S.Part) :
    FirstCountable M D.val D.traces := by
  intro x hx
  obtain ⟨B, hb, hc, hn, he⟩ := h x (D.subset hx)
  obtain ⟨F, hf, hfc, hF⟩ := D.countable_traces hb hc
  refine ⟨F, hf, hfc, fun V hv ↦ ?_, fun V hv hxv ↦ ?_⟩
  · obtain ⟨U, hu, rfl⟩ := (hF _).mp hv
    exact ZFSet.mem_inter.mpr ⟨hn _ hu, hx⟩
  obtain ⟨U, hu, rfl⟩ := D.mem_traces.mp hv
  obtain ⟨W, hw, hs⟩ := he _ hu (ZFSet.mem_inter.mp hxv).1
  exact ⟨_, (hF _).mpr ⟨W, hw, rfl⟩, fun _ hy ↦ ZFSet.mem_inter.mpr
    ⟨hs (ZFSet.mem_inter.mp hy).1, (ZFSet.mem_inter.mp hy).2⟩⟩

theorem Normal.closed_subspace (h : Normal M S.carrier S.opens) {D : S.Part} (hd : D.IsClosed) :
    Normal M D.val D.traces := by
  intro A ha B hb hA hB hAB
  obtain ⟨U, hu, V, hv, hs, ht, he⟩ := h _ (D.lift_part ha) _ (D.lift_part hb)
    (D.lift_closed hd ha hA) (D.lift_closed hd hb hB) hAB
  exact ⟨_, D.trace_open hu, _, D.trace_open hv,
    fun _ hx ↦ ZFSet.mem_inter.mpr ⟨hs hx, ((mem_powersetIn D.mem).mp ha).2 hx⟩,
    fun _ hx ↦ ZFSet.mem_inter.mpr ⟨ht hx, ((mem_powersetIn D.mem).mp hb).2 hx⟩,
    fun _ hx hy ↦ he _ (ZFSet.mem_inter.mp hx).1 (ZFSet.mem_inter.mp hy).1⟩

theorem PerfectlyNormal.closed_subspace (h : PerfectlyNormal M S.carrier S.opens)
    {D : S.Part} (hd : D.IsClosed) : PerfectlyNormal M D.val D.traces := by
  refine ⟨h.1.closed_subspace hd, fun A ha hA ↦ ?_⟩
  obtain ⟨B, hb, hc, he⟩ := h.2 _ (D.lift_part ha) (D.lift_closed hd ha hA)
  obtain ⟨F, hf, hfc, hF⟩ := D.countable_traces hb hc
  refine ⟨F, hf, hfc, fun x hx ↦ (he x (D.subset hx)).trans ⟨?_, ?_⟩⟩
  · intro h V hv
    obtain ⟨U, hu, rfl⟩ := (hF _).mp hv
    exact ZFSet.mem_inter.mpr ⟨h U hu, hx⟩
  · exact fun h U hu ↦ (ZFSet.mem_inter.mp (h _ ((hF _).mpr ⟨U, hu, rfl⟩))).1

theorem DiscreteIn.subspace {D : S.Part} (h : DiscreteIn S.opens A) (hs : A ⊆ D.val) :
    DiscreteIn D.traces A := by
  intro x hx
  obtain ⟨U, hu, hxU, hi⟩ := h x hx
  exact ⟨_, D.trace_open hu, ZFSet.mem_inter.mpr ⟨hxU, hs hx⟩,
    fun _ hy h' ↦ hi _ hy (ZFSet.mem_inter.mp h').1⟩


end TopologyByExample.Forcing.Internal
