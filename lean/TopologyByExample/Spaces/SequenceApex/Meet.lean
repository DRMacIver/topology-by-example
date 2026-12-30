/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequenceApex.Projection
public import TopologyByExample.Spaces.SequenceApex.Requests
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Hitting large projections with a graph

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ

theorem fresh {S : Set Strip} (hs : 𝔠 ≤ #(Prod.fst '' S))
    {B : Set Label} (hb : #B < 𝔠) :
    ∃ z ∈ S, z.1 ∉ omitted ∧ z.1 ∉ B := by
  have ho : #omitted < 𝔠 := (countable_range _).le_aleph0.trans_lt aleph0_lt_continuum
  have hm : #(omitted ∪ B : Set Label) < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum ho hb)
  have hn : ¬ Prod.fst '' S ⊆ omitted ∪ B := fun h ↦ hm.not_ge (hs.trans
    (mk_le_mk_of_subset h))
  obtain ⟨_, ⟨z, hz, rfl⟩, h⟩ := not_subset.mp hn
  exact ⟨z, hz, fun he ↦ h (Or.inl he), fun he ↦ h (Or.inr he)⟩

/-- The graph meets every Gδ with large projection in at least
continuum many points. -/
theorem many {S : Set Strip} (hg : IsGδ S) (hs : 𝔠 ≤ #(Prod.fst '' S)) :
    ∃ i : ℝ → Index, Injective i ∧ ∀ r, (entry (i r)).point ∈ S := by
  obtain ⟨U, hu, rfl⟩ := hg.eq_iInter_nat
  let R (r : ℝ) : Request := .inr (.inl (fun n ↦ ⟨U n, hu n⟩, r))
  have hr (r) : Large Entry.label (options (R r)) := by
    intro B hb
    obtain ⟨z, hz, hn, hm⟩ := fresh hs hb
    obtain ⟨s, ht, h⟩ := approach isOpen_univ (subset_closure (mem_univ (e z)))
    let a : Entry := ⟨z, hn, fun _ ↦ s, fun _ ↦ ht, fun _ n ↦ (h n).2⟩
    exact ⟨(a, z.1), fun n ↦ mem_iInter.mp hz n, hm, hm⟩
  let i (r : ℝ) : Index := ⟨R r, hr r⟩
  refine ⟨i, fun r t h ↦ ?_, fun r ↦ mem_iInter.mpr (satisfies (i r))⟩
  exact congrArg Prod.snd (Sum.inl.inj (Sum.inr.inj (congrArg Subtype.val h)))

/-- The graph is dense along each horizontal line of the ordinary strip. -/
theorem horizontal {U : Set Label} (hu : IsOpen U) (hn : U.Nonempty) (t : ℝ) :
    ∃ i : ℝ → Index, Injective i ∧ ∀ r, label (i r) ∈ U ∧ (entry (i r)).point.2 = t := by
  have : PolishSpace Label := {}
  let S := U ×ˢ ({t} : Set ℝ)
  have hg : IsGδ S := (hu.isGδ.preimage continuous_fst).inter
    (isClosed_singleton.isGδ.preimage continuous_snd)
  have hs : U ⊆ Prod.fst '' S := fun q hq ↦ ⟨(q, t), ⟨hq, rfl⟩, rfl⟩
  exact many hg ((open_large hu hn).trans (mk_le_mk_of_subset hs))

theorem strip_dense : DenseRange fun i ↦ (entry i).point := by
  rintro ⟨q, t⟩
  refine mem_closure_iff.mpr fun O ho hm ↦ ?_
  have hU : IsOpen ((fun p : Label ↦ (p, t)) ⁻¹' O) :=
    ho.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨i, _, h⟩ := horizontal hU ⟨q, hm⟩ t
  exact ⟨(_, _), (h 0).1, i 0, Prod.ext rfl (h 0).2⟩

end TopologyByExample.SequenceApex
