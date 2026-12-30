/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Meet
import Mathlib.Topology.Order.IntermediateValue

/-!
# Witnesses at a common boundary on the same vertical line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ

/-- If the two closures cover the compactified strip, meeting both
sets on the line forces a common boundary point there. -/
theorem vertical {U V : Set Ambient}
    (hc : ∀ z, z ∈ closure U ∪ closure V) {q : Label}
    (hq : q ∈ patch U ∩ patch V) :
    q ∈ Prod.fst '' (e ⁻¹' (closure U ∩ closure V)) := by
  let l (r : ℝ) := e (q, r)
  have cl : Continuous l := e_open.continuous.comp (continuous_const.prodMk continuous_id)
  have line {O : Set Ambient} (h : q ∈ patch O) :
      (univ ∩ l ⁻¹' closure O).Nonempty := by
    obtain ⟨⟨q', r⟩, hr, he⟩ := h
    change q' = q at he
    subst q'
    exact ⟨r, mem_univ _, subset_closure hr⟩
  obtain ⟨r, _, hr, hr'⟩ := isPreconnected_closed_iff.mp isPreconnected_univ
    (l ⁻¹' closure U) (l ⁻¹' closure V) (isClosed_closure.preimage cl)
    (isClosed_closure.preimage cl) (fun t _ ↦ hc (l t)) (line hq.1) (line hq.2)
  exact ⟨(q, r), ⟨hr, hr'⟩, rfl⟩

/-- Every such pair with overlapping projections is represented by an
entry that approaches from both sides. -/
theorem boundary {U V : Set Ambient} (hu : IsOpen U) (hv : IsOpen V)
    (hc : ∀ z, z ∈ closure U ∪ closure V) (hn : (patch U ∩ patch V).Nonempty) :
    ∃ i, ∀ n, (entry i).seq true n ∈ U ∧ (entry i).seq false n ∈ V := by
  have : PolishSpace Label := {}
  let S := e ⁻¹' (closure U ∩ closure V)
  have hs : 𝔠 ≤ #(Prod.fst '' S) :=
    (open_large ((open_patch hu).inter (open_patch hv)) hn).trans
      (mk_le_mk_of_subset fun _ h ↦ vertical hc h)
  let r : Request := .inl (⟨U, hu⟩, ⟨V, hv⟩)
  have hr : Large Entry.label (options r) := by
    intro B hb
    obtain ⟨z, hz, hn, hm⟩ := fresh hs hb
    obtain ⟨f, hf, hf'⟩ := approach hu hz.1
    obtain ⟨g, hg, hg'⟩ := approach hv hz.2
    let a : Entry := {
      point := z
      fresh := hn
      seq := fun b ↦ if b then f else g
      tends := by
        rintro (_ | _)
        exacts [hg, hf]
      marked := by
        rintro (_ | _) n
        exacts [(hg' n).2, (hf' n).2] }
    exact ⟨(a, z.1), fun n ↦ ⟨(hf' n).1, (hg' n).1⟩, hm, hm⟩
  exact ⟨⟨r, hr⟩, satisfies ⟨r, hr⟩⟩

end TopologyByExample.SequenceApex
