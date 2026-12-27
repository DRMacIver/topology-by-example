/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Centred relations

A relation on a set `O` is `σ`-centred if there are countably many sets which cover `O` and which
are directed for the relation. A poset whose order has this property is `σ`-centred.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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
  have hO := P.P_mem
  have hQ := powersetIn_mem hO
  have hI := h.index_mem
  have hW := h.mem
  have hD : Definable2 N (fun a X ↦ ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair a ξ ∈ W) := by zfdef
  let 𝒞 := ZFSet.sep (fun X ↦ ∃ a ∈ I, ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair a ξ ∈ W) (powersetIn N P.P)
  have h𝒞 : 𝒞 ∈ N := sep_mem_of_definable (by zfdef [hD]) hQ
  refine ⟨𝒞, h𝒞, isCountableIn_of_injective h𝒞 hI h.countable hD
    (fun X hX ↦ (ZFSet.mem_sep.mp hX).2) (fun a _ X hX Y hY h1 h2 ↦ ?_), fun X hX ↦ ?_,
      fun ξ hξ ↦ ?_⟩
  · have hs {X : ZFSet.{u}} (hX : X ∈ 𝒞) := ((mem_powersetIn hO).mp (ZFSet.mem_sep.mp hX).1).2
    ext ξ
    exact ⟨fun h ↦ (h2 ξ (hs hX h)).mpr ((h1 ξ (hs hX h)).mp h),
      fun h ↦ (h1 ξ (hs hY h)).mpr ((h2 ξ (hs hY h)).mp h)⟩
  · obtain ⟨hX, a, ha, hXa⟩ := ZFSet.mem_sep.mp hX
    have hXs := ((mem_powersetIn hO).mp hX).2
    refine ⟨hXs, fun A _ hA hf ↦ ?_⟩
    suffices ∀ S : Set ZFSet.{u}, S.Finite → S ⊆ {x | x ∈ X} →
        ∃ q ∈ X, ∀ p ∈ S, ZFSet.pair q p ∈ P.le by
      obtain ⟨q, hq, h1⟩ := this _ (IsFiniteIn.finite hf) fun _ h ↦ hA h
      exact ⟨q, hXs hq, h1⟩
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty =>
      intro _
      obtain ⟨ξ, hξ, h1⟩ := h.nonempty a ha
      exact ⟨ξ, (hXa ξ hξ).mpr h1, fun p hp ↦ hp.elim⟩
    | @insert p S _ _ ih =>
      intro hs
      obtain ⟨q, hq, h1⟩ := ih fun x hx ↦ hs (.inr hx)
      have hp : p ∈ X := hs (.inl rfl)
      obtain ⟨r, hr, h2, h3, h4⟩ := h.directed a ha q (hXs hq) p (hXs hp)
        ((hXa q (hXs hq)).mp hq) ((hXa p (hXs hp)).mp hp)
      refine ⟨r, (hXa r hr).mpr h2, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact h4
      · exact P.le_trans h3 (h1 x hx)
  · obtain ⟨a, ha, h1⟩ := h.total ξ hξ
    refine ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair a ξ ∈ W) P.P, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hO).mpr ⟨?_, ZFSet.sep_subset⟩, a, ha, fun η hη ↦
        ZFSet.mem_sep.trans (and_iff_right hη)⟩, ZFSet.mem_sep.mpr ⟨hξ, h1⟩⟩
    have ha' := trans hI ha
    exact sep_mem_of_definable (by zfdef) hO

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
