/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceMinimal
public import TopologyByExample.Spaces.EscapingTraceIsolated
public import TopologyByExample.Spaces.EscapingTraceFirst
public import TopologyByExample.Spaces.EscapingTraceCore
public import TopologyByExample.Spaces.EscapingTraceSeparation

/-!
# Minimality over the ordinary trace extension

In a dense subspace omitting a limit point, the integers from its
tail form an infinite closed discrete set of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] (M : Data X) {D : Set M.Space}

theorem contains_limits (hd : Dense D) (hp : PseudocompactSpace D) (a : Subtype M.Escapes) :
    limit a ∈ D := by
  by_contra ha
  let T : Set D := Subtype.val ⁻¹' M.tail a 0
  have hc : IsClosed T := (M.tail_closed a 0).preimage continuous_subtypeVal
  have hi : T.Infinite := by
    intro hf
    have he : (added (M := M) '' M.support a.val).Infinite :=
      a.property.1.image M.added_injective.injOn
    refine he ((hf.image Subtype.val).subset ?_)
    rintro _ ⟨n, hn, rfl⟩
    exact ⟨⟨added n, M.contained hd (mem_range_self n)⟩,
      added_tail.mpr ⟨hn, Nat.zero_le _⟩, rfl⟩
  refine not_pseudocompactSpace_of_isClosed_of_isOpen_singleton hi hc ?_ hp
  rintro ⟨x | n | b, hx⟩ hh
  · change old x ∈ M.tail a 0 at hh
    exact (old_tail hh).elim
  · have h := (M.singleton_open n).preimage (continuous_subtypeVal (p := (· ∈ D)))
    have he : (Subtype.val ⁻¹' {added n} : Set D) = {⟨added n, hx⟩} := by
      ext z
      simp [Subtype.ext_iff]
    rwa [he] at h
  change limit b ∈ M.tail a 0 at hh
  exact (ha ((limit_tail.mp hh) ▸ hx)).elim

theorem minimal_core (h : range M.includeCore ⊆ D) (hp : PseudocompactSpace D) :
    D = univ := by
  apply eq_univ_of_forall
  rintro (x | n | a)
  · exact h ⟨.old x, rfl⟩
  · exact h ⟨.added n, rfl⟩
  exact M.contains_limits ((show Dense _ from M.core_dense).mono h) hp a

theorem minimal_dense [T2Space X] [FirstCountableTopology X] (hd : Dense D)
    (hp : PseudocompactSpace D) : D = univ :=
  dense_minimal (by rw [M.isolated]; exact M.integers_dense) hd hp

end TopologyByExample.EscapingTraces.Data
