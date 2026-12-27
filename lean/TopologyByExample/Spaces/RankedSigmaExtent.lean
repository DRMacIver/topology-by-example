/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaFamily
public import TopologyByExample.Spaces.RankedPDisjoint

/-!
# Discrete traces and the exact extent

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

open OpenProblems

variable (A : Type) [Nonempty A] (q : Rule)

theorem large_discrete : ∃ D : Set (Model A q), IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨K, hk, he⟩ := pattern_set A q
  refine ⟨supported (sets A q) K, supported_closed _, supported_discrete hk.1, ?_⟩
  rw [← two_power_aleph0, ← he, ← mk_powerset]
  let f (S : 𝒫 K) : supported (sets A q) K :=
    ⟨smallPoint A q ⟨S.val, hk.1.mono S.property, S.property.trans hk.2⟩, S.property⟩
  exact mk_le_of_injective (f := f) (fun _ _ h ↦
    Subtype.ext (congrArg Row.val (congrArg Subtype.val h)))

theorem extent_eq : topExtent (Model A q) = 𝔠 := by
  let B := {κ : Cardinal | ∃ D : Set (Model A q), IsClosed D ∧ IsDiscrete D ∧ #D = κ}
  have hu : 𝔠 ∈ upperBounds B := by
    rintro _ ⟨D, hc, hd, rfl⟩
    exact discrete_le (fun x ↦ (bound x.mem).1) (fun _ ↦ hereditary) hc hd
  obtain ⟨D, hc, hd, h⟩ := large_discrete A q
  have hm : #D ∈ B := ⟨D, hc, hd, rfl⟩
  exact le_antisymm (csSup_le ⟨_, hm⟩ hu) (h.trans (le_csSup ⟨_, hu⟩ hm))

theorem fails_weak : ¬WeaklyLindelofSpace (Model A q) := by
  intro h
  obtain ⟨K, hk, he⟩ := pattern_set A q
  obtain ⟨C, hc, hd⟩ := WeaklyLindelofSpace.elim (fun x : Model A q ↦ box x K)
    (fun x ↦ (box_clopen x hk.1).isOpen) (fun x ↦ ⟨x, mem_box⟩)
  have hs : 𝒫 K ⊆ (fun x : Model A q ↦ x.val ∩ K) '' C := by
    intro S hm
    let y := smallPoint A q ⟨S, hk.1.mono hm, hm.trans hk.2⟩
    obtain ⟨x, hx, hu⟩ := mem_closure_iff.mp (hd y) _ (box_clopen _ hk.1).isOpen mem_box
    obtain ⟨z, hz, he⟩ := mem_iUnion₂.mp hu
    have hzy : Agree z.val S K := (Agree.symm he).trans hx
    refine ⟨z, hz, Set.ext ?_⟩
    exact fun i ↦ ⟨fun h ↦ (hzy i h.2).mp h.1, fun h ↦ ⟨(hzy i (hm h)).mpr h, hm h⟩⟩
  have hle := le_aleph0_iff_set_countable.mpr ((hc.image _).mono hs)
  rw [mk_powerset, he, two_power_aleph0] at hle
  exact aleph0_lt_continuum.not_ge hle

end TopologyByExample.RankedSigma
