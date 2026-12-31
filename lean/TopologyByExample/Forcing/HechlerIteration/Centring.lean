/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Centred
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Centred relations

A relation on a set `O` is `σ`-centred if there are countably many sets which cover `O` and which
are directed for the relation. A poset whose order has this property is `σ`-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O R I W : ZFSet.{u}}

/-- The sections of `W` at the members of the countable set `I` cover `O`, are nonempty, and are
directed for `R`. -/
structure IsCentring (N : Set ZFSet.{u}) [TransitiveModel N] (O R I W : ZFSet.{u}) : Prop where
  index_mem : I ∈ N
  mem : W ∈ N
  countable : IsCountableIn N I
  total : ∀ ξ ∈ O, ∃ a ∈ I, ZFSet.pair a ξ ∈ W
  nonempty : ∀ a ∈ I, ∃ ξ ∈ O, ZFSet.pair a ξ ∈ W
  directed : ∀ a ∈ I, ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair a ξ ∈ W → ZFSet.pair a η ∈ W →
    ∃ ζ ∈ O, ZFSet.pair a ζ ∈ W ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R

namespace IsCentring

/-- A centring in a model is a centring in each larger model. -/
theorem up {N' : Set ZFSet.{u}} [TransitiveModel N'] (h : IsCentring N O R I W) (hs : N ⊆ N') :
    IsCentring N' O R I W where
  index_mem := hs h.index_mem
  mem := hs h.mem
  countable := let ⟨f, hf, h1⟩ := h.countable; ⟨f, hs hf, h1⟩
  total := h.total
  nonempty := h.nonempty
  directed := h.directed

/-- A poset with a centring is `σ`-centred. -/
theorem isSigmaCentredIn (h : IsCentring N O R I W) {P : ForcingPoset N} (hP : P.P = O)
    (hR : P.le = R) : IsSigmaCentredIn N P := by
  subst hP hR
  have hW := h.mem
  exact isSigmaCentredIn_of_directed_stems (R := fun a ξ ↦ ZFSet.pair a ξ ∈ W)
    h.index_mem h.countable (by zfdef) h.total h.directed

/-- The index set of a centring can be replaced by the natural numbers. -/
theorem exists_map (h : IsCentring N O R I W) (hO : O ∈ N) : ∃ c ∈ N,
    (∀ p ∈ O, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c) ∧
      ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ O, ∀ q ∈ O, ZFSet.pair n p ∈ c → ZFSet.pair n q ∈ c →
        ∃ r ∈ O, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R := by
  obtain ⟨f, hf, hff, hfi⟩ := h.countable
  have hI := h.index_mem
  have hW := h.mem
  refine ⟨ZFSet.pairSep (fun n p ↦ ∃ a ∈ I, ZFSet.pair a n ∈ f ∧ ZFSet.pair a p ∈ W) ZFSet.omega O,
    pairSep_mem (by zfdef) omega_mem hO, fun p hp ↦ ?_, fun n hn p hp q hq h1 h2 ↦ ?_⟩
  · obtain ⟨a, ha, h1⟩ := h.total p hp
    exact ⟨_, apply_mem_codomain hff ha, pair_mem_pairSep.mpr
      ⟨apply_mem_codomain hff ha, hp, a, ha, pair_apply_mem (isFunction_of_isFunc hff)
        ((dom_eq_of_isFunc hff).symm ▸ ha), h1⟩⟩
  · obtain ⟨-, -, a, ha, h3, h4⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, b, hb, h5, h6⟩ := pair_mem_pairSep.mp h2
    obtain rfl := hfi a ha b hb n hn h3 h5
    obtain ⟨r, hr, -, h7⟩ := h.directed a ha p hp q hq h4 h6
    exact ⟨r, hr, h7⟩

end IsCentring

end TopologyByExample.Forcing
