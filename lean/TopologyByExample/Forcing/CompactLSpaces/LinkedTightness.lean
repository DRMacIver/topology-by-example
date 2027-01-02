/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.ApproximationMeets
public import TopologyByExample.Forcing.TrivialGluing.Linked
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Tight approximation systems and σ-linked forcing

For each linked piece of the forcing, take the objects that can be put in the named family
by a condition in that piece. One countable ordinal is good for all these ground-model sets.
When a condition puts an object that passes through a label at this ordinal, a condition
in the same piece puts an approximating object. A common strengthening puts both objects.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.Approximation

open TransitiveModel PPointLimit Runs SubOstaszewski TopologyByExample.TrivialGluing

/-- Every `σ`-linked poset preserves tight approximation systems. -/
theorem keepsTight_of_sigmaLinked {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hP : SigmaLinkedIn M.carrier P) : KeepsTight M P := by
  intro J O C L R h hf G hG
  refine isTight_extend h hG (proper_preserves_aleph1 M P hP.isProperIn hG) ?_
  obtain ⟨K, hK, hcover, hlinked⟩ := hP
  intro D hD p hp
  have hDm := hD.mem
  have hPm := P.P_mem
  have hJ := h.label_mem
  have hO := h.obj_mem
  have hL := definable_tr h.left_mem
  have hR := definable_tr h.right_mem
  let Puts (n o : ZFSet.{u}) : Prop :=
    ∃ r ∈ P.P, ZFSet.pair r n ∈ K ∧ ZFSet.pair r o ∈ D
  have hPuts : Definable2 M.carrier Puts := by unfold Puts; zfdef
  let Good (n β : ZFSet.{u}) : Prop := ∀ t ∈ J,
    (∃ o ∈ O, Puts n o ∧ Tr R o β t) → ∃ o ∈ O, Puts n o ∧ Tr L o β t
  have hGood : Definable2 M.carrier Good := by unfold Good; zfdef [hPuts, hL, hR]
  have hg (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) :
      ∃ β ∈ aleph1In M.carrier, Good n β := by
    have hnM := trans (omega_mem (M := M.carrier)) hn
    let E := ZFSet.sep (Puts n) O
    have hE : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hPuts]) hO
    obtain ⟨β, hβ, hb⟩ := hf E hE ZFSet.sep_subset
    refine ⟨β, hβ, fun t ht ⟨o, ho, hon, hor⟩ ↦ ?_⟩
    obtain ⟨o', ho', hol⟩ := hb t ht ⟨o, ZFSet.mem_sep.mpr ⟨ho, hon⟩, hor⟩
    exact ⟨o', (ZFSet.mem_sep.mp ho').1, (ZFSet.mem_sep.mp ho').2, hol⟩
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound omega_mem isCountableIn_omega hGood hg
  refine ⟨p, P.le_refl p hp, β, hβ, fun t ht r hr ↦ ?_⟩
  by_cases hpass : ∃ s, P.Le s r ∧ ∃ o ∈ O, Tr R o β t ∧ ZFSet.pair s o ∈ D
  · obtain ⟨s, hs, o, ho, hor, hso⟩ := hpass
    obtain ⟨n, hn, hsn⟩ := hcover s hs.mem_left
    obtain ⟨α, hα, ha⟩ := hb n hn
    obtain ⟨t', ht', hright, hleft⟩ := h.restrict β hβ α hα t ht
    obtain ⟨o', ho', ⟨a, haP, han, hao⟩, hol⟩ :=
      ha t' ht' ⟨o, ho, ⟨s, hs.mem_left, hsn, hso⟩, hright o ho hor⟩
    obtain ⟨q, _, hqs, hqa⟩ := hlinked n hn s hs.mem_left a haP hsn han
    exact ⟨q, P.le_trans hqs hs, .inl ⟨o', ho', hleft o' ho' hol, hD.down hao hqa⟩⟩
  · exact ⟨r, P.le_refl r hr.mem_left, .inr
      fun s hs o ho hor hso ↦ hpass ⟨s, hs, o, ho, hor, hso⟩⟩

assert_standard_axioms keepsTight_of_sigmaLinked

end TopologyByExample.Forcing.Approximation
