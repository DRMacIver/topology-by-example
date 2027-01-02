/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Relations
public import TopologyByExample.Forcing.Definability.DependentChoice
public import TopologyByExample.Forcing.Definability.RealChoice
public import TopologyByExample.Forcing.Cardinals.CountableUnions

/-!
# Which choice principles descend along an extension?

A chain or selection on a countable ground set, with values in a
ground set, was already present. For ascent one has to account for
new relations as well as old ones.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveZF M] [TransitiveZF N] {X Y : ZFSet.{u}}

theorem realChoiceIn_iff :
    RealChoiceIn M ↔ ChoiceOn M ZFSet.omega (powersetIn M ZFSet.omega) := by
  have hw := omega_mem (M := M)
  refine ⟨fun h ↦ h _ (powersetIn_mem hw) fun _ hx ↦ ((mem_powersetIn hw).mp hx).2,
    fun h X hx hs ↦ ?_⟩
  exact h.pullback hw hw hx (powersetIn_mem hw) (hasInjectionIn_refl hw)
    (hasInjectionIn_of_subset hx fun _ h ↦ (mem_powersetIn hw).mpr ⟨trans hx h, hs _ h⟩)

omit [TransitiveZF M] [TransitiveZF N] in
theorem WellOrderableIn.mono (h : WellOrderableIn M X) (hs : M ⊆ N) : WellOrderableIn N X := by
  obtain ⟨α, ha, ho, f, hf, hu, hh⟩ := h
  exact ⟨α, hs ha, ho, f, hs hf, hu, hh⟩

namespace Agreement

theorem Bounded.choiceDown {e : Agreement M N} (hx : e.Bounded X) (hy : Y ∈ M)
    (h : ChoiceOn N X Y) : ChoiceOn M X Y := by
  intro R hr ht
  obtain ⟨f, hf, hu, hs⟩ := h _ (e.subset hr) ht
  exact ⟨f, hx.graph hy hf hu, hu, hs⟩

theorem Bounded.choiceOn {e : Agreement M N} (hx : e.Bounded X) (hy : e.Bounded Y) :
    ChoiceOn N X Y ↔ ChoiceOn M X Y := by
  refine ⟨hx.choiceDown hy.mem, fun h R hr ht ↦ ?_⟩
  have hp := e.subset (prod_mem hx.mem hy.mem)
  have hm := hx.relation hy (inter_mem hr hp) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨f, hf, hu, hs⟩ := h _ hm fun x hxx ↦ by
    obtain ⟨y, hyy, hxy⟩ := ht _ hxx
    exact ⟨_, hyy, ZFSet.mem_inter.mpr ⟨hxy, ZFSet.pair_mem_prod.mpr ⟨hxx, hyy⟩⟩⟩
  exact ⟨f, e.subset hf, hu, fun x h ↦ (ZFSet.mem_inter.mp (hs x h)).1⟩

variable (e : Agreement M N)
include e

theorem dependentChoice (h : DependentChoiceIn N) : DependentChoiceIn M := by
  intro X hx R hr ht a ha
  obtain ⟨f, hf, hu, h⟩ := h X (e.subset hx) R (e.subset hr) ht a ha
  exact ⟨f, e.naturals.graph hx hf hu, hu, h⟩

theorem countableChoice (h : CountableChoiceIn N) : CountableChoiceIn M :=
  countableChoiceIn_iff_omega.mpr fun _ hx ↦
    e.naturals.choiceDown hx ((countableChoiceIn_iff_omega.mp h) _ (e.subset hx))

theorem countableUnions (h : CountableUnionsIn N) : CountableUnionsIn M := by
  intro F hf hc hs
  exact (e.countable (sUnion_mem hf)).mp
    (h _ (e.subset hf) ((e.countable hf).mpr hc)
      fun x hx ↦ (e.countable (trans hf hx)).mpr (hs x hx))

theorem realChoice (h : RealChoiceIn N) : RealChoiceIn M :=
  fun _ hx hs ↦ e.naturals.choiceDown hx (h _ (e.subset hx) hs)

theorem realChoice_iff (hr : e.Bounded (powersetIn M ZFSet.omega)) :
    RealChoiceIn N ↔ RealChoiceIn M := by
  rw [realChoiceIn_iff, realChoiceIn_iff, e.reals, e.naturals.choiceOn hr]

/-- No new reals and an old well-ordering of the reals suffice for countable
choice of reals, even if the extension contains new sets of reals. -/
theorem realChoice_of_wellOrderable (hw : WellOrderableIn M (powersetIn M ZFSet.omega)) :
    RealChoiceIn N := by
  rw [realChoiceIn_iff, e.reals]
  exact (hw.mono e.subset).choiceOn omega_mem (e.subset (powersetIn_mem omega_mem))

end Agreement

end TopologyByExample.Forcing
