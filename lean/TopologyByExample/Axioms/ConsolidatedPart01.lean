/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Data.Int.Order.Basic
public import Mathlib.Order.PiLex
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Regular
public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.ConsolidatedPart06
public import TopologyByExample.Forcing.ConsolidatedPart02
public import TopologyByExample.Forcing.ConsolidatedPart07
public import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion
public import TopologyByExample.Forcing.ConsolidatedPart08
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RudinPart03
public import TopologyByExample.Theorems.CorsonCcc.Poset
public import TopologyByExample.Theorems.SquareSequence.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Axioms.ConsolidatedPart01`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Axioms.BinarySouslinTree
section _Consolidated_001

/-!
# A pure combinatorial binary Souslin-tree input

Nodes are binary sequences of countable ordinal length. The two letters are
represented by -1 and 1, and each sequence is extended by zero after its length.
Initial segments and both immediate successors belong to the tree. Normality
extends any node to every higher countable level. Every antichain is countable.
No topology or topological property occurs in this input.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.SuslinLine

/-- Initial-segment extension of coded nodes. -/
def IsPrefix {N : Set (Lex (OmegaOne → ℤ))} (height : N → OmegaOne) (s t : N) : Prop :=
  height s ≤ height t ∧ ∀ a < height s, s.val a = t.val a

/-- A normal binary Souslin tree, specified entirely in terms of sequences and order. -/
structure BinarySouslinTree where
  /-- The family of padded binary sequences. -/
  nodes : Set (Lex (OmegaOne → ℤ))
  /-- At least one node exists. -/
  nonempty : nodes.Nonempty
  /-- The countable ordinal length of a node. -/
  height : nodes → OmegaOne
  /-- Letters before the length are binary. -/
  binary : ∀ t a, a < height t → t.val a = -1 ∨ t.val a = 1
  /-- The padding after the length is zero. -/
  zero : ∀ t a, height t ≤ a → t.val a = 0
  /-- Initial segments belong to the tree. -/
  initial : ∀ t a, a ≤ height t → ∃ s, height s = a ∧ IsPrefix height s t
  /-- Every node has both binary immediate successors. -/
  split : ∀ t (e : ℤ), (e = -1 ∨ e = 1) →
    ∃ s, height s = Order.succ (height t) ∧ IsPrefix height t s ∧ s.val (height t) = e
  /-- Every node extends to every higher countable level. -/
  normal : ∀ t a, height t ≤ a → ∃ s, height s = a ∧ IsPrefix height t s
  /-- All families of pairwise incompatible nodes are countable. -/
  antichains : ∀ A : Set nodes,
    (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬IsPrefix height s t) → A.Countable

namespace BinarySouslinTree
variable (T : BinarySouslinTree)

/-- Nodes ordered lexicographically, with the terminating zero between the binary letters. -/
abbrev Node := T.nodes

instance : Nonempty T.Node := T.nonempty.to_subtype

/-- Initial-segment extension within the tree. -/
abbrev Prefix : T.Node → T.Node → Prop := IsPrefix T.height

theorem prefix_refl (t : T.Node) : T.Prefix t t := ⟨le_rfl, fun _ _ ↦ rfl⟩

theorem prefix_trans {s t u : T.Node} (hst : T.Prefix s t) (htu : T.Prefix t u) :
    T.Prefix s u := ⟨hst.1.trans htu.1,
  fun a ha ↦ (hst.2 a ha).trans (htu.2 a (ha.trans_le hst.1))⟩

theorem nonzero {t : T.Node} {a : OmegaOne} (ha : a < T.height t) : t.val a ≠ 0 := by
  rcases T.binary t a ha with h | h <;> simp [h]

/-- The negative immediate successor. -/
def left (t : T.Node) : T.Node := (T.split t (-1) (Or.inl rfl)).choose

/-- The positive immediate successor. -/
def right (t : T.Node) : T.Node := (T.split t 1 (Or.inr rfl)).choose

theorem prefix_left (t : T.Node) : T.Prefix t (T.left t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.1

theorem prefix_right (t : T.Node) : T.Prefix t (T.right t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.1

theorem left_value (t : T.Node) : (T.left t).val (T.height t) = -1 :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.2.2

theorem right_value (t : T.Node) : (T.right t).val (T.height t) = 1 :=
  (T.split t 1 (Or.inr rfl)).choose_spec.2.2

theorem height_left (t : T.Node) : T.height (T.left t) = Order.succ (T.height t) :=
  (T.split t (-1) (Or.inl rfl)).choose_spec.1

theorem height_right (t : T.Node) : T.height (T.right t) = Order.succ (T.height t) :=
  (T.split t 1 (Or.inr rfl)).choose_spec.1

/-- Every extension of the negative child is lexicographically below its parent. -/
theorem lt_of_prefix_left {t u : T.Node} (hu : T.Prefix (T.left t) u) : u < t := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact ((T.prefix_trans (T.prefix_left t) hu).2 a ha).symm
  · have hh : T.height t < T.height (T.left t) := by rw [height_left]; exact Order.lt_succ _
    rw [← hu.2 _ hh, T.left_value, T.zero t _ le_rfl]
    norm_num

/-- Every extension of the positive child is lexicographically above its parent. -/
theorem lt_of_prefix_right {t u : T.Node} (hu : T.Prefix (T.right t) u) : t < u := by
  refine ⟨T.height t, fun a ha ↦ ?_, ?_⟩
  · exact (T.prefix_trans (T.prefix_right t) hu).2 a ha
  · have hh : T.height t < T.height (T.right t) := by rw [height_right]; exact Order.lt_succ _
    rw [← hu.2 _ hh, T.right_value, T.zero t _ le_rfl]
    norm_num

theorem left_lt (t : T.Node) : T.left t < t := T.lt_of_prefix_left (T.prefix_refl _)

theorem lt_right (t : T.Node) : t < T.right t := T.lt_of_prefix_right (T.prefix_refl _)

instance : NoMinOrder T.Node := ⟨fun t ↦ ⟨T.left t, T.left_lt t⟩⟩
instance : NoMaxOrder T.Node := ⟨fun t ↦ ⟨T.right t, T.lt_right t⟩⟩
instance : Nontrivial T.Node :=
  ⟨⟨Classical.arbitrary T.Node, T.right (Classical.arbitrary T.Node), (T.lt_right _).ne⟩⟩

/-- Every lexicographic interval contains all extensions of one node. -/
theorem exists_prefix_cone_subset {s t : T.Node} (hst : s < t) :
    ∃ r : T.Node, ∀ u, T.Prefix r u → s < u ∧ u < t := by
  obtain ⟨a, he, ha⟩ := hst
  by_cases has : a < T.height s
  · refine ⟨T.right s, fun u hu ↦ ⟨T.lt_of_prefix_right hu, ?_⟩⟩
    have hsu := T.prefix_trans (T.prefix_right s) hu
    refine ⟨a, fun b hb ↦ (hsu.2 b (hb.trans has)).symm.trans (he b hb), ?_⟩
    rwa [← hsu.2 a has]
  · have haz : s.val a = 0 := T.zero s a (le_of_not_gt has)
    have hat : a < T.height t := by
      by_contra hn
      have htz := T.zero t a (le_of_not_gt hn)
      simp [haz, htz] at ha
    refine ⟨T.left t, fun u hu ↦ ⟨?_, T.lt_of_prefix_left hu⟩⟩
    have htu := T.prefix_trans (T.prefix_left t) hu
    refine ⟨a, fun b hb ↦ (he b hb).trans (htu.2 b (hb.trans hat)), ?_⟩
    rwa [← htu.2 a hat]

instance : DenselyOrdered T.Node := ⟨fun _ _ h ↦ by
  obtain ⟨r, hr⟩ := T.exists_prefix_cone_subset h
  exact ⟨r, hr r (T.prefix_refl r)⟩⟩

end BinarySouslinTree

/-- Existence of a normal binary Souslin tree, with no topological assumptions. -/
def ExistsBinarySouslinTree : Prop := Nonempty BinarySouslinTree

end TopologyByExample.SuslinLine

end

end _Consolidated_001

-- Source: TopologyByExample.Axioms.Diamond
section _Consolidated_002

/-!
# The diamond principle on the first uncountable ordinal

Diamond is stated as stationary guessing of arbitrary subsets by their initial
segments. Its bounded-set guessing consequence proves CH and supplies a delayed
enumeration of countable subsets, without any topological hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- A small type with the order of the first uncountable ordinal. -/
abbrev OmegaOne := RudinDowker.Index 0

/-- A standard diamond sequence: every subset is guessed on a stationary set of stages. -/
structure DiamondSequence where
  /-- The initial subset guessed at each stage. -/
  guess : OmegaOne → Set OmegaOne
  /-- A guess contains only earlier ordinals. -/
  below : ∀ a, guess a ⊆ Iio a
  /-- Correct initial-segment guesses occur stationarily often. -/
  stationary : ∀ A : Set OmegaOne, IsStationary {a | guess a = A ∩ Iio a}

/-- The diamond principle on the first uncountable ordinal. -/
def Diamond : Prop := Nonempty DiamondSequence

/-- Every countable subset has a strict bound below the first uncountable ordinal. -/
theorem exists_bound_of_countable {A : Set OmegaOne} (hA : A.Countable) :
    ∃ b, A ⊆ Iio b := by
  let := hA.to_subtype
  obtain ⟨b, hb⟩ := RudinDowker.exists_index_above (n := 0)
    (by simpa only [Nat.cast_zero, zero_add] using
      (Cardinal.mk_le_aleph0 (α := A)).trans_lt Cardinal.aleph0_lt_aleph_one)
    (fun a : A ↦ a.val)
  exact ⟨b, fun a ha ↦ hb ⟨a, ha⟩⟩

/-- A diamond sequence guesses every bounded set completely at some later stage. -/
theorem DiamondSequence.guess_bounded (d : DiamondSequence) {A : Set OmegaOne}
    {b : OmegaOne} (hA : A ⊆ Iio b) : ∃ a, b < a ∧ d.guess a = A := by
  obtain ⟨a, ha, hba⟩ := d.stationary A (isClub_Ioi b)
  change b < a at hba
  refine ⟨a, hba, ha.trans (inter_eq_left.2 ?_)⟩
  intro x hx
  change x < a
  exact (show x < b from hA hx).trans hba

/-- Diamond implies the continuum hypothesis. -/
theorem Diamond.continuum_hypothesis (h : Diamond) : Cardinal.continuum.{0} = ℵ₁ := by
  classical
  obtain ⟨d⟩ := h
  let : Infinite OmegaOne := Cardinal.aleph0_le_mk_iff.1 (by
    simpa only [RudinDowker.cardinal_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_le_aleph 1)
  let e : ℕ ↪ OmegaOne := Infinite.natEmbedding OmegaOne
  obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range e)
  have hex (A : Set ℕ) : ∃ a, d.guess a = e '' A := by
    obtain ⟨a, _, ha⟩ := d.guess_bounded ((image_subset_range e A).trans hb)
    exact ⟨a, ha⟩
  choose f hf using hex
  have hinj : Function.Injective f := by
    intro A B hAB
    apply Set.image_injective.mpr e.injective
    exact (hf A).symm.trans (hAB ▸ hf B)
  have hc := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_set_nat, RudinDowker.cardinal_index] at hc
  exact le_antisymm (by simpa only [Nat.cast_zero, zero_add] using hc)
    (Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum)

/-- The guess at a stage, retained only when it is bounded strictly below that stage. -/
def DiamondSequence.delayed (d : DiamondSequence) (a : OmegaOne) : Set OmegaOne := by
  classical
  exact if ∃ b < a, d.guess a ⊆ Iio b then d.guess a else ∅

/-- Every nonempty delayed guess is contained in a strict earlier initial segment. -/
theorem DiamondSequence.delayed_bounded (d : DiamondSequence) (a : OmegaOne) :
    d.delayed a = ∅ ∨ ∃ b < a, d.delayed a ⊆ Iio b := by
  classical
  by_cases h : ∃ b < a, d.guess a ⊆ Iio b
  · right
    simp [delayed, h]
  · exact Or.inl (by simp [delayed, h])

/-- The delayed guesses enumerate every countable subset of the first uncountable ordinal. -/
theorem DiamondSequence.exists_delayed (d : DiamondSequence) {A : Set OmegaOne}
    (hA : A.Countable) : ∃ a, d.delayed a = A := by
  classical
  obtain ⟨b, hb⟩ := exists_bound_of_countable hA
  obtain ⟨a, hba, ha⟩ := d.guess_bounded hb
  refine ⟨a, ?_⟩
  unfold delayed
  split_ifs with hh
  · exact ha
  · exact (hh ⟨b, hba, ha ▸ hb⟩).elim

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_002

-- Source: TopologyByExample.Axioms.Independence.CH
section _Consolidated_003

/-!
# The continuum hypothesis and cardinal arithmetic: faithfulness and independence

The forcing library expresses the continuum hypothesis by a first-order sentence `chSentence`,
equivalent in every transitive model `M` to the internal statement `CHIn M`, and it constructs
countable transitive models of ZFC in which `CHIn` holds and in which it fails. Elsewhere the
continuum hypothesis is the Lean proposition `Cardinal.continuum.{0} = Cardinal.aleph 1`.

This file proves that the two agree in the ambient universe: `CHIn (Set.univ : Set ZFSet.{0})`
holds iff `Cardinal.continuum.{0} = Cardinal.aleph 1` (`chIn_univ_iff`). With the library's
models this gives `chIndependentOfZFC`: the sentence `chSentence`, which says exactly
`Cardinal.continuum.{0} = Cardinal.aleph 1` when read in `ZFSet.{0}`, is independent of ZFC.

The same is done for the other cardinal-arithmetic statements that the library treats:
`𝔠 = ℵ₂`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠` and `2^ℵ₁ = 𝔠`, each against the Lean proposition
used for it elsewhere.

What these bundles certify is the independence of the set-theoretic sentences. They do not
certify the independence of any statement proved in Lean from one of these propositions: such a
proof is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `chIn_univ_iff`, `satisfies_chSentence_univ_iff`, `chIndependentOfZFC`.
* `continuumEqAleph2IndependentOfZFC`, `continuumGtAleph2IndependentOfZFC`,
  `continuumGeAlephOmegaIndependentOfZFC`, `powerContinuumGeAlephOmegaIndependentOfZFC`,
  `powerAleph1EqContinuumIndependentOfZFC`, with their faithfulness lemmas.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### The continuum hypothesis -/

/-- The continuum hypothesis computed in the universe `ZFSet.{0}` is
`Cardinal.continuum.{0} = Cardinal.aleph 1`. -/
theorem chIn_univ_iff :
    CHIn (Set.univ : Set ZFSet.{0}) ↔ Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  rw [CHIn, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_aleph1In_univ]
  exact ⟨fun h => le_antisymm h (Cardinal.aleph_one_le_iff.2 Cardinal.aleph0_lt_continuum),
    fun h => h.le⟩

theorem satisfies_chSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) chSentence ↔
      Cardinal.continuum.{0} = Cardinal.aleph 1 :=
  satisfies_chSentence_iff.trans chIn_univ_iff

/-- The sentence `chSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.continuum.{0} = Cardinal.aleph 1`, is independent of ZFC: it holds in a countable
transitive model (the collapse model) and fails in another (the Cohen model). -/
def chIndependentOfZFC : IndependentOfZFC (Cardinal.continuum.{0} = Cardinal.aleph 1) where
  sentence := chSentence
  isSentence := isSentence_chSentence
  faithful := satisfies_chSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_CH.{0}; ⟨M, satisfies_chSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_CH.{0}
    ⟨M, fun hs => h (satisfies_chSentence_iff.mp hs)⟩

/-! ### `𝔠 = ℵ₂` -/

theorem continuumEqAleph2In_univ_iff :
    ContinuumEqAleph2In (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.continuum.{0} = Cardinal.aleph 2 := by
  rw [ContinuumEqAleph2In, hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ,
    card_powerset_omega, card_aleph2In_univ]
  exact ⟨fun h => le_antisymm h.2 h.1, fun h => ⟨h.ge, h.le⟩⟩

theorem satisfies_continuumEqAleph2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumEqAleph2Sentence ↔
      Cardinal.continuum.{0} = Cardinal.aleph 2 :=
  satisfies_continuumEqAleph2Sentence_iff.trans continuumEqAleph2In_univ_iff

/-- The sentence `continuumEqAleph2Sentence`, which in the universe `ZFSet.{0}` says
`Cardinal.continuum.{0} = Cardinal.aleph 2`, is independent of ZFC. -/
def continuumEqAleph2IndependentOfZFC :
    IndependentOfZFC (Cardinal.continuum.{0} = Cardinal.aleph 2) where
  sentence := continuumEqAleph2Sentence
  isSentence := isSentence_continuumEqAleph2Sentence
  faithful := satisfies_continuumEqAleph2Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumEqAleph2.{0}
    ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumEqAleph2.{0}
    ⟨M, fun hs => h (satisfies_continuumEqAleph2Sentence_iff.mp hs)⟩

/-! ### `ℵ₂ < 𝔠` -/

theorem continuumGtAleph2In_univ_iff :
    ContinuumGtAleph2In (Set.univ : Set ZFSet.{0}) ↔
      (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum := by
  rw [ContinuumGtAleph2In, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
    card_aleph2In_univ, not_le]

theorem satisfies_continuumGtAleph2Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumGtAleph2Sentence ↔
      (Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum :=
  satisfies_continuumGtAleph2Sentence_iff.trans continuumGtAleph2In_univ_iff

/-- The sentence `continuumGtAleph2Sentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph 2 < Cardinal.continuum`, is independent of ZFC. -/
def continuumGtAleph2IndependentOfZFC :
    IndependentOfZFC ((Cardinal.aleph 2 : Cardinal.{0}) < Cardinal.continuum) where
  sentence := continuumGtAleph2Sentence
  isSentence := isSentence_continuumGtAleph2Sentence
  faithful := satisfies_continuumGtAleph2Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumGtAleph2.{0}
    ⟨M, satisfies_continuumGtAleph2Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumGtAleph2.{0}
    ⟨M, fun hs => h (satisfies_continuumGtAleph2Sentence_iff.mp hs)⟩

/-! ### `ℵ_ω ≤ 𝔠` -/

theorem continuumGeAlephOmegaIn_univ_iff :
    ContinuumGeAlephOmegaIn (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum := by
  rw [ContinuumGeAlephOmegaIn, hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega,
    card_alephOmegaIn_univ]

theorem satisfies_continuumGeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) continuumGeAlephOmegaSentence ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum :=
  satisfies_continuumGeAlephOmegaSentence_iff.trans continuumGeAlephOmegaIn_univ_iff

/-- The sentence `continuumGeAlephOmegaSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph ω ≤ Cardinal.continuum`, is independent of ZFC. -/
def continuumGeAlephOmegaIndependentOfZFC :
    IndependentOfZFC (Cardinal.aleph.{0} Ordinal.omega0 ≤ Cardinal.continuum) where
  sentence := continuumGeAlephOmegaSentence
  isSentence := isSentence_continuumGeAlephOmegaSentence
  faithful := satisfies_continuumGeAlephOmegaSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_continuumGeAlephOmega.{0}
    ⟨M, satisfies_continuumGeAlephOmegaSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_continuumGeAlephOmega.{0}
    ⟨M, fun hs => h (satisfies_continuumGeAlephOmegaSentence_iff.mp hs)⟩

/-! ### `ℵ_ω ≤ 2^𝔠` -/

theorem powerContinuumGeAlephOmegaIn_univ_iff :
    PowerContinuumGeAlephOmegaIn (Set.univ : Set ZFSet.{0}) ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum := by
  rw [PowerContinuumGeAlephOmegaIn, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    ZFSet.card_powerset, card_powerset_omega, card_alephOmegaIn_univ]

theorem satisfies_powerContinuumGeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerContinuumGeAlephOmegaSentence ↔
      Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum :=
  satisfies_powerContinuumGeAlephOmegaSentence_iff.trans powerContinuumGeAlephOmegaIn_univ_iff

/-- The sentence `powerContinuumGeAlephOmegaSentence`, which in the universe `ZFSet.{0}` says
`Cardinal.aleph ω ≤ 2 ^ Cardinal.continuum`, is independent of ZFC. -/
def powerContinuumGeAlephOmegaIndependentOfZFC :
    IndependentOfZFC (Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ Cardinal.continuum) where
  sentence := powerContinuumGeAlephOmegaSentence
  isSentence := isSentence_powerContinuumGeAlephOmegaSentence
  faithful := satisfies_powerContinuumGeAlephOmegaSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_powerContinuumGeAlephOmega.{0}
    ⟨M, satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_powerContinuumGeAlephOmega.{0}
    ⟨M, fun hs => h (satisfies_powerContinuumGeAlephOmegaSentence_iff.mp hs)⟩

/-! ### `2^ℵ₁ = 𝔠` -/

theorem powerAleph1EqContinuumIn_univ_iff :
    PowerAleph1EqContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum := by
  rw [PowerAleph1EqContinuumIn, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    ZFSet.card_powerset, card_aleph1In_univ, card_powerset_omega]
  refine ⟨fun h => le_antisymm h ?_, fun h => h.le⟩
  rw [← Cardinal.two_power_aleph0]
  exact Cardinal.power_le_power_left two_ne_zero (Cardinal.aleph0_le_aleph 1)

theorem satisfies_powerAleph1EqContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqContinuumSentence ↔
      2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum :=
  satisfies_powerAleph1EqContinuumSentence_iff.trans powerAleph1EqContinuumIn_univ_iff

/-- The sentence `powerAleph1EqContinuumSentence`, which in the universe `ZFSet.{0}` says
`2 ^ Cardinal.aleph 1 = Cardinal.continuum`, is independent of ZFC. -/
def powerAleph1EqContinuumIndependentOfZFC :
    IndependentOfZFC (2 ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) where
  sentence := powerAleph1EqContinuumSentence
  isSentence := isSentence_powerAleph1EqContinuumSentence
  faithful := satisfies_powerAleph1EqContinuumSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_powerAleph1EqContinuum.{0}
    ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_powerAleph1EqContinuum.{0}
    ⟨M, fun hs => h (satisfies_powerAleph1EqContinuumSentence_iff.mp hs)⟩

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Axioms.Independence.Club
section _Consolidated_004

/-!
# Clubs and stationary sets: the forcing library against Mathlib

The forcing library defines closed unbounded and stationary subsets of `ω₁` relative to a
transitive model (`IsClubIn`, `IsStationaryIn`), directly in terms of von Neumann ordinals. The
diamond and club-guessing principles used elsewhere are stated on the type
`OrdinalCombinatorics.OmegaOne` with Mathlib's `IsClub` (closed under suprema of nonempty
directed subsets, and cofinal) and `IsStationary` (meeting every club).

This file proves that, in the ambient universe `Set.univ : Set ZFSet.{0}`, the two notions agree
along the correspondence `setEquivSubset` between subsets of `OmegaOne` and `ZFSet` subsets of the
von Neumann `ω₁`. The library's closure clause (every nonzero `α < ω₁` below which `C` is cofinal
belongs to `C`) is closure under directed suprema in a linear order
(`dirSupClosed_iff_forall_isCofinal_Iio`).

## Main results

* `omegaOneOrd`: the ordinal whose `ToType` is `OrdinalCombinatorics.OmegaOne`, and
  `aleph1In_univ_eq_omegaOneOrd`: `ω₁` computed in the universe is its von Neumann ordinal.
* `isClubIn_univ_iff`: `IsClubIn Set.univ` agrees with `IsClub`.
* `isStationaryIn_univ_iff`: `IsStationaryIn Set.univ` agrees with `IsStationary`.
* `isStationaryIn_univ_sep_iff`: the same for a subset of `ω₁` given by separation.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- The ordinal `ω₁`, written so that its `ToType` is `OrdinalCombinatorics.OmegaOne` up to
unfolding of abbreviations. -/
abbrev omegaOneOrd : Ordinal.{0} := Ordinal.omega (((0 : ℕ) : Ordinal.{0}) + 1)

/-- `OrdinalCombinatorics.OmegaOne`, the type on which diamond and club-guessing-star are stated,
is `omegaOneOrd.ToType` by definition. (It is a different constant from `TopologyByExample.OmegaOne`
of `TopologyByExample.Spaces.OmegaOne`, which is not used here.) -/
theorem omegaOne_eq_toType_omegaOneOrd : OrdinalCombinatorics.OmegaOne = omegaOneOrd.ToType :=
  rfl

/-- `ω₁` computed in the universe `ZFSet.{0}` is the von Neumann ordinal of `omegaOneOrd`. -/
theorem aleph1In_univ_eq_omegaOneOrd :
    aleph1In (Set.univ : Set ZFSet.{0}) = omegaOneOrd.toZFSet := by
  rw [aleph1In_univ, omegaOneOrd, Nat.cast_zero, zero_add]

/-! ### Clubs -/

private theorem cofinal_iff {C : Set OrdinalCombinatorics.OmegaOne} :
    (∀ α ∈ omegaOneOrd.toZFSet, ∃ β ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0}), α ∈ β) ↔
      IsCofinal C := by
  constructor
  · intro h a
    obtain ⟨β, hβ, hαβ⟩ := h _ (toZFSetOrderIso omegaOneOrd a).property
    obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.1 hβ
    exact ⟨b, hb, (toZFSetOrderIso_mem_iff.1 hαβ).le⟩
  · intro h α hα
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    obtain ⟨a', ha'⟩ := exists_gt a
    obtain ⟨b, hb, hab⟩ := h a'
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 hb,
      toZFSetOrderIso_mem_iff.2 (ha'.trans_le hab)⟩

private theorem closed_iff {C : Set OrdinalCombinatorics.OmegaOne} :
    (∀ α ∈ omegaOneOrd.toZFSet, α ≠ ∅ →
        (∀ β ∈ α, ∃ γ ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0}), β ∈ γ ∧ γ ∈ α) →
          α ∈ (setEquivSubset omegaOneOrd C : ZFSet.{0})) ↔
      ∀ a, (∃ b, b < a) → (∀ b < a, ∃ c ∈ C, b < c ∧ c < a) → a ∈ C := by
  constructor
  · intro h a ⟨b₀, hb₀⟩ hcof
    refine toZFSetOrderIso_mem_setEquivSubset_iff.1 (h _ (toZFSetOrderIso omegaOneOrd a).property
      (fun he => (toZFSetOrderIso_eq_empty_iff.1 he).not_lt hb₀) fun β hβ => ?_)
    obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.1 hβ
    obtain ⟨c, hc, hbc, hca⟩ := hcof b hb
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 hc, toZFSetOrderIso_mem_iff.2 hbc,
      toZFSetOrderIso_mem_iff.2 hca⟩
  · intro h α hα hne hcof
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
    refine toZFSetOrderIso_mem_setEquivSubset_iff.2 (h a ?_ fun b hb => ?_)
    · by_contra hmin
      exact hne (toZFSetOrderIso_eq_empty_iff.2
        (isMin_iff_forall_not_lt.2 fun b hb => hmin ⟨b, hb⟩))
    · obtain ⟨γ, hγ, hbγ, hγa⟩ := hcof _ (toZFSetOrderIso_mem_iff.2 hb)
      obtain ⟨c, hc, rfl⟩ := mem_setEquivSubset.1 hγ
      exact ⟨c, hc, toZFSetOrderIso_mem_iff.1 hbγ, toZFSetOrderIso_mem_iff.1 hγa⟩

/-- A subset of `OrdinalCombinatorics.OmegaOne` is a club in Mathlib's sense iff the
corresponding subset of the von Neumann `ω₁` is a club in the sense of the forcing library,
computed in the universe. -/
theorem isClubIn_univ_iff {C : Set OrdinalCombinatorics.OmegaOne} :
    IsClubIn (Set.univ : Set ZFSet.{0}) (setEquivSubset omegaOneOrd C : ZFSet.{0}) ↔
      IsClub C := by
  rw [IsClubIn, aleph1In_univ_eq_omegaOneOrd, and_iff_right (setEquivSubset omegaOneOrd C).property,
    isClub_iff, dirSupClosed_iff_forall_isCofinal_Iio, cofinal_iff, closed_iff, and_comm]

/-- A `ZFSet` is a club of the universe iff it is a subset of the von Neumann `ω₁` whose
corresponding subset of `OrdinalCombinatorics.OmegaOne` is a club. -/
theorem isClubIn_univ_iff_exists {C : ZFSet.{0}} :
    IsClubIn (Set.univ : Set ZFSet.{0}) C ↔
      ∃ h : C ⊆ omegaOneOrd.toZFSet, IsClub ((setEquivSubset omegaOneOrd).symm ⟨C, h⟩) := by
  constructor
  · intro hC
    have h : C ⊆ omegaOneOrd.toZFSet := aleph1In_univ_eq_omegaOneOrd ▸ hC.1
    refine ⟨h, isClubIn_univ_iff.1 ?_⟩
    rwa [coe_setEquivSubset_symm]
  · rintro ⟨h, hC⟩
    have := isClubIn_univ_iff.2 hC
    rwa [coe_setEquivSubset_symm] at this

/-! ### Stationary sets -/

/-- A subset of `OrdinalCombinatorics.OmegaOne` is stationary in Mathlib's sense iff the
corresponding subset of the von Neumann `ω₁` is stationary in the sense of the forcing library,
computed in the universe. -/
theorem isStationaryIn_univ_iff {S : Set OrdinalCombinatorics.OmegaOne} :
    IsStationaryIn (Set.univ : Set ZFSet.{0}) (setEquivSubset omegaOneOrd S : ZFSet.{0}) ↔
      IsStationary S := by
  rw [IsStationaryIn, aleph1In_univ_eq_omegaOneOrd,
    and_iff_right (setEquivSubset omegaOneOrd S).property]
  constructor
  · intro h D hD
    obtain ⟨α, hαS, hαD⟩ := h _ (Set.mem_univ _) (isClubIn_univ_iff.2 hD)
    obtain ⟨a, ha, rfl⟩ := mem_setEquivSubset.1 hαS
    exact ⟨a, ha, toZFSetOrderIso_mem_setEquivSubset_iff.1 hαD⟩
  · intro h C _ hC
    obtain ⟨hsub, hD⟩ := isClubIn_univ_iff_exists.1 hC
    obtain ⟨a, haS, haD⟩ := h hD
    exact ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.2 haS, mem_setEquivSubset_symm.1 haD⟩

/-- A subset of the universe's `ω₁` given by separation is stationary in the universe iff the
corresponding subset of `OrdinalCombinatorics.OmegaOne` is stationary. -/
theorem isStationaryIn_univ_sep_iff (P : ZFSet.{0} → Prop) :
    IsStationaryIn (Set.univ : Set ZFSet.{0}) (ZFSet.sep P (aleph1In (Set.univ : Set ZFSet.{0}))) ↔
      IsStationary {a : OrdinalCombinatorics.OmegaOne | P (toZFSetOrderIso omegaOneOrd a)} := by
  rw [aleph1In_univ_eq_omegaOneOrd, sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff]

end TopologyByExample.Forcing

end

end _Consolidated_004

-- Source: TopologyByExample.Axioms.Independence.Diamond
section _Consolidated_005

/-!
# The diamond principle: faithfulness and independence

The forcing library expresses Jensen's diamond principle on `ω₁` by a first-order sentence
`diamondSentence`, equivalent in every transitive model `M` to the internal statement
`DiamondIn M`, and it constructs countable transitive models of ZFC in which `DiamondIn` holds
(the constructible model) and in which it fails (a Cohen model). Elsewhere diamond is the Lean
proposition `OrdinalCombinatorics.Diamond`: a sequence of guesses on
`OrdinalCombinatorics.OmegaOne` guessing every subset correctly on a stationary set, in Mathlib's
sense of stationarity.

This file proves that the two agree in the ambient universe: `DiamondIn (Set.univ : Set ZFSet.{0})`
holds iff `OrdinalCombinatorics.Diamond` (`diamondIn_univ_iff`). With the library's models this
gives `diamondIndependentOfZFC`: the sentence `diamondSentence`, which says exactly
`OrdinalCombinatorics.Diamond` when read in `ZFSet.{0}`, is independent of ZFC.

What this bundle certifies is the independence of the set-theoretic sentence. It does not certify
the independence of any statement proved in Lean from `OrdinalCombinatorics.Diamond`: such a proof
is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `diamondIn_univ_iff`, `satisfies_diamondSentence_univ_iff`, `diamondIndependentOfZFC`.
* `diamond_of_satisfies_axL_univ`: if the axiom of constructibility holds in the universe
  `ZFSet.{0}`, then `OrdinalCombinatorics.Diamond` holds, by specialising the library's proof of
  diamond in every transitive model of `V = L`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open OrdinalCombinatorics

/-- Diamond computed in the universe `ZFSet.{0}` is `OrdinalCombinatorics.Diamond`. -/
theorem diamondIn_univ_iff : DiamondIn (Set.univ : Set ZFSet.{0}) ↔ Diamond := by
  rw [DiamondIn, aleph1In_univ_eq_omegaOneOrd, powersetIn_univ]
  constructor
  · rintro ⟨D, -, -, hDsub, hDst⟩
    have hval (a : OrdinalCombinatorics.OmegaOne) :
        apply D (toZFSetOrderIso omegaOneOrd a) ⊆ omegaOneOrd.toZFSet :=
      (hDsub _ (toZFSetOrderIso omegaOneOrd a).property).trans (toZFSetOrderIso_subset a)
    let guess (a : OrdinalCombinatorics.OmegaOne) : Set OrdinalCombinatorics.OmegaOne :=
      (setEquivSubset omegaOneOrd).symm ⟨apply D (toZFSetOrderIso omegaOneOrd a), hval a⟩
    have hguess (a : OrdinalCombinatorics.OmegaOne) :
        (setEquivSubset omegaOneOrd (guess a) : ZFSet.{0}) =
        apply D (toZFSetOrderIso omegaOneOrd a) :=
      coe_setEquivSubset_symm _
    refine ⟨⟨guess, fun a b hb => ?_, fun A => ?_⟩⟩
    · exact toZFSetOrderIso_mem_iff.1
        (hDsub _ (toZFSetOrderIso omegaOneOrd a).property (mem_setEquivSubset_symm.1 hb))
    · have hst := hDst _ (ZFSet.mem_powerset.2 (setEquivSubset omegaOneOrd A).property)
      rw [sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff] at hst
      refine hst.mono fun a ha => ?_
      change apply D _ = _ at ha
      change guess a = A ∩ Set.Iio a
      rw [← coe_setEquivSubset_inj, setEquivSubset_inter_Iio, hguess, ha]
  · rintro ⟨d⟩
    let f : omegaOneOrd.toZFSet → ZFSet.{0} := fun x =>
      setEquivSubset omegaOneOrd (d.guess ((toZFSetOrderIso omegaOneOrd).symm x))
    have happ (a : OrdinalCombinatorics.OmegaOne) :
        apply (funGraph _ f) (toZFSetOrderIso omegaOneOrd a) =
        setEquivSubset omegaOneOrd (d.guess a) := by
      rw [apply_funGraph f (toZFSetOrderIso omegaOneOrd a).property]
      simp only [f, Subtype.coe_eta, OrderIso.symm_apply_apply]
    refine ⟨funGraph _ f, Set.mem_univ _,
      isFunc_funGraph fun _ => ZFSet.mem_powerset.2 (setEquivSubset _ _).property,
      fun α hα => ?_, fun A hA => ?_⟩
    · obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hα
      rw [happ]
      intro x hx
      obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.1 hx
      exact toZFSetOrderIso_mem_iff.2 (d.below a hb)
    · obtain ⟨A₀, rfl⟩ : ∃ A₀, (setEquivSubset omegaOneOrd A₀ : ZFSet.{0}) = A :=
        ⟨_, coe_setEquivSubset_symm ⟨A, ZFSet.mem_powerset.1 hA⟩⟩
      rw [sep_toZFSet_eq_setEquivSubset, isStationaryIn_univ_iff]
      refine (d.stationary A₀).mono fun a ha => ?_
      change apply _ _ = _
      rw [happ, ← setEquivSubset_inter_Iio, coe_setEquivSubset_inj]
      exact ha

/-- The sentence `diamondSentence`, read in the universe `ZFSet.{0}`, says
`OrdinalCombinatorics.Diamond`. -/
theorem satisfies_diamondSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) diamondSentence ↔ Diamond :=
  satisfies_diamondSentence_iff.trans diamondIn_univ_iff

/-- The sentence `diamondSentence`, which in the universe `ZFSet.{0}` says
`OrdinalCombinatorics.Diamond`, is independent of ZFC: it holds in a countable transitive model
(the constructible model) and fails in another (a Cohen model). -/
def diamondIndependentOfZFC : IndependentOfZFC Diamond where
  sentence := diamondSentence
  isSentence := isSentence_diamondSentence
  faithful := satisfies_diamondSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_diamond.{0}; ⟨M, satisfies_diamondSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_diamond.{0}
    ⟨M, fun hs => h (satisfies_diamondSentence_iff.mp hs)⟩

/-- If the axiom of constructibility holds in the universe `ZFSet.{0}`, then
`OrdinalCombinatorics.Diamond` holds. This specialises the library's proof of diamond in every
transitive model of `V = L` to the universe. -/
theorem diamond_of_satisfies_axL_univ (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0}) :
    Diamond :=
  diamondIn_univ_iff.1 (diamondIn_of_satisfies_axL hL)

end TopologyByExample.Forcing

end

end _Consolidated_005

-- Source: TopologyByExample.Axioms.Independence.SmallPowerAboveContinuum
section _Consolidated_006

/-!
# A cardinal below the continuum with more than continuum many subsets

The statement that some cardinal `κ < 𝔠` satisfies `𝔠 < 2 ^ κ` is independent of ZFC. Under the
continuum hypothesis every cardinal below `𝔠` is countable, so the statement fails; in a model
where `ℵ₁ < 𝔠 < 2 ^ ℵ₁` it holds with `κ = ℵ₁`.

Inside a transitive model `M` the statement is expressed without cardinals: there is a set `x`
such that `𝒫^M(ω)` does not inject into `x` and `𝒫^M(x)` does not inject into `𝒫^M(ω)`
(`SmallPowerAboveContinuumIn`). The sentence `smallPowerAboveContinuumSentence` says this in the
language of set theory, and in the universe `ZFSet.{0}` it is equivalent to the Lean proposition
`∃ κ : Cardinal.{0}, κ < 𝔠 ∧ 𝔠 < 2 ^ κ`.

As for every bundle of this kind, what is certified is the independence of the set-theoretic
sentence; see `TopologyByExample.Forcing.Bridge.Basic`.

## Main results

* `satisfies_smallPowerAboveContinuumSentence_iff`: the sentence expresses
  `SmallPowerAboveContinuumIn` in every transitive model.
* `not_smallPowerAboveContinuumIn_of_chIn`: the statement fails in a model of `CH`.
* `smallPowerAboveContinuumIndependentOfZFC`: the independence bundle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Inside `M`, some set has fewer than continuum many elements and more than continuum many
subsets: `𝒫^M(ω)` does not inject into it, and its power set does not inject into `𝒫^M(ω)`. -/
def SmallPowerAboveContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ x ∈ M, ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) x ∧
    ¬ HasInjectionIn M (TransitiveModel.powersetIn M x) (TransitiveModel.powersetIn M ZFSet.omega)

/-- Closed sentence for `SmallPowerAboveContinuumIn`: there are `ω`, its power set `P`, a set `x`
and its power set `Q` such that `P` does not inject into `x` and `Q` does not inject into `P`. -/
def smallPowerAboveContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.ex (.and (isPowersetF 1 0)
        (.and (.not (hasInjectionF 2 1)) (.not (hasInjectionF 0 2)))))))))

theorem isSentence_smallPowerAboveContinuumSentence :
    smallPowerAboveContinuumSentence.IsSentence := rfl

theorem satisfies_smallPowerAboveContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M smallPowerAboveContinuumSentence ↔ SmallPowerAboveContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies smallPowerAboveContinuumSentence SmallPowerAboveContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, x, hxM, Q, hQM, hQ, hno1, hno2⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isPowersetF (by simpa using hxM) hQM] at hQ
    simp only [envCons_zero, envCons_succ] at hQ; subst hQ
    refine ⟨x, hxM, fun h ↦ hno1 ?_, fun h ↦ hno2 ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hPW) (by simpa using hxM)).mpr h
    · exact (realize_hasInjectionF hT hQM (by simpa using hPW)).mpr h
  · rintro ⟨x, hxM, h1, h2⟩
    have hQ := TransitiveModel.powersetIn_mem hxM
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      x, hxM, TransitiveModel.powersetIn M x, hQ,
      (realize_isPowersetF (by simpa using hxM) hQ).mpr rfl, fun h ↦ h1 ?_, fun h ↦ h2 ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hPW) (by simpa using hxM)).mp h
    · exact (realize_hasInjectionF hT hQ (by simpa using hPW)).mp h

/-- In the universe `ZFSet.{0}` the statement says that some cardinal below the continuum has
more than continuum many subsets. -/
theorem smallPowerAboveContinuumIn_univ_iff :
    SmallPowerAboveContinuumIn (Set.univ : Set ZFSet.{0}) ↔
      ∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ := by
  unfold SmallPowerAboveContinuumIn
  simp only [Set.mem_univ, true_and, hasInjectionIn_univ_iff, powersetIn_univ,
    ZFSet.card_powerset, card_omega, Cardinal.two_power_aleph0, not_le]
  constructor
  · rintro ⟨x, h1, h2⟩
    exact ⟨x.card, h1, h2⟩
  · rintro ⟨κ, h1, h2⟩
    refine ⟨κ.ord.toZFSet, ?_, ?_⟩ <;> rwa [Ordinal.card_toZFSet, Cardinal.card_ord]

theorem satisfies_smallPowerAboveContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) smallPowerAboveContinuumSentence ↔
      ∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ :=
  satisfies_smallPowerAboveContinuumSentence_iff.trans smallPowerAboveContinuumIn_univ_iff

/-- Under `CH` in `M`, every set of `M` either receives an injection from `𝒫^M(ω)` or has its
power set inject into `𝒫^M(ω)`: a countable set has at most continuum many subsets, and an
uncountable set has at least `ℵ₁ = 𝔠` elements. -/
theorem not_smallPowerAboveContinuumIn_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) : ¬ SmallPowerAboveContinuumIn M := by
  rintro ⟨x, hxM, h1, h2⟩
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  by_cases hx : HasInjectionIn M x ZFSet.omega
  · exact h2 (hasInjectionIn_powersetIn_of_hasInjectionIn hxM hW hx)
  · exact h1 (hasInjectionIn_trans hPW aleph1In_mem hxM hCH
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hxM hW hx))

/-- A countable transitive model in which `ℵ₁` lies below the continuum and has more than
continuum many subsets. -/
theorem exists_ctm_smallPowerAboveContinuum :
    ∃ M : CTM.{u}, SmallPowerAboveContinuumIn M.carrier := by
  obtain ⟨M, -, -, -, -, hNotCH, hNotPow, -⟩ := exists_ctm_model7b_st_not_s1_large_2aleph1.{u}
  exact ⟨M, aleph1In M.carrier, aleph1In_mem, hNotCH, hNotPow⟩

/-- The sentence `smallPowerAboveContinuumSentence`, which in the universe `ZFSet.{0}` says that
some cardinal below the continuum has more than continuum many subsets, is independent of ZFC:
it fails in a countable transitive model of `CH` and holds in one where
`ℵ₁ < 𝔠 < 2 ^ ℵ₁`. -/
def smallPowerAboveContinuumIndependentOfZFC :
    IndependentOfZFC
      (∃ κ : Cardinal.{0}, κ < Cardinal.continuum ∧ Cardinal.continuum < 2 ^ κ) where
  sentence := smallPowerAboveContinuumSentence
  isSentence := isSentence_smallPowerAboveContinuumSentence
  faithful := satisfies_smallPowerAboveContinuumSentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_smallPowerAboveContinuum.{0}
    ⟨M, satisfies_smallPowerAboveContinuumSentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_CH.{0}
    ⟨M, fun hs ↦ not_smallPowerAboveContinuumIn_of_chIn h
      (satisfies_smallPowerAboveContinuumSentence_iff.mp hs)⟩

end TopologyByExample.Forcing

end

end _Consolidated_006

-- Source: TopologyByExample.Axioms.Independence.SmallPrecaliber
section _Consolidated_007

/-!
# The small precaliber principle in the universe, and its independence certificate

Read in the ambient universe `Set.univ : Set ZFSet.{0}`, the small precaliber principle fails
exactly when there is a ccc complex on an uncountable set (`not_smallPrecaliberIn_univ_iff`).
One direction codes the partial order of a precaliber counterexample as a forcing poset in the
universe (`univPosetOfPreorder`); the other reads a forcing poset in the universe as a Lean
preorder (`ForcingPoset.Conditions`).

The principle holds in the library's model of Martin's axiom at `ℵ₁`
(`exists_ctm_smallPrecaliber`) and fails in the constructible model, which has a Souslin tree
(`exists_ctm_not_smallPrecaliber`). This gives `existsCccComplexIndependentOfZFC`: the sentence
`.not smallPrecaliberSentence`, which says exactly `ExistsCccComplex` when read in `ZFSet.{0}`,
holds in one countable transitive model of ZFC and fails in another.

What the bundle certifies is the independence of the set-theoretic sentence; the Lean
proposition `ExistsCccComplex` is linked to it by the faithfulness clause, a theorem about
Lean's own universe of sets.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open CorsonCcc

/-! ### The small precaliber principle in the universe -/

/-- A ccc complex on an uncountable set refutes the small precaliber principle in the
universe. -/
theorem not_smallPrecaliberIn_univ_of_existsCccComplex (h : ExistsCccComplex) :
    ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0}) := by
  obtain ⟨P, _, bot, A, hcard, hA⟩ := exists_precaliberCounterexample_of_existsCccComplex h
  let : OrderBot P := { bot := bot, bot_le := hA.bot_le }
  intro hSPC
  have hCCC : HasCCC (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) :=
    hasCCC_univPosetOfPreorder hA.ccc
  have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P).P
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ, univPosetOfPreorder_P,
      card_preorderConditions]
    exact hcard
  have hMeet : ∀ p ∈ (univPosetOfPreorder P).P, ∀ q ∈ (univPosetOfPreorder P).P,
      (univPosetOfPreorder P).Compat p q →
      ∃ r ∈ (univPosetOfPreorder P).P, (univPosetOfPreorder P).Le r p ∧
        (univPosetOfPreorder P).Le r q ∧ ∀ s ∈ (univPosetOfPreorder P).P,
          (univPosetOfPreorder P).Le s p → (univPosetOfPreorder P).Le s q →
            (univPosetOfPreorder P).Le s r := by
    intro p hp q hq hpq
    obtain ⟨a, rfl⟩ := mem_preorderConditions.mp hp
    obtain ⟨b, rfl⟩ := mem_preorderConditions.mp hq
    obtain ⟨m, ham, hbm, hmin⟩ := hA.exists_weakest a b (univPosetOfPreorder_compat_iff.mp hpq)
    refine ⟨preorderCode m, preorderCode_mem_preorderConditions m,
      univPosetOfPreorder_le_iff.mpr ham, univPosetOfPreorder_le_iff.mpr hbm,
      fun s hs hsa hsb => ?_⟩
    obtain ⟨c, rfl⟩ := mem_preorderConditions.mp hs
    exact univPosetOfPreorder_le_iff.mpr
      (hmin c (univPosetOfPreorder_le_iff.mp hsa) (univPosetOfPreorder_le_iff.mp hsb))
  have hcodeSub : codeSet A ⊆ (univPosetOfPreorder P).P := fun x hx => by
    obtain ⟨a, -, rfl⟩ := mem_codeSet.mp hx
    exact preorderCode_mem_preorderConditions a
  have hAb : ∀ p ∈ (univPosetOfPreorder P).P, ∀ Z ∈ (Set.univ : Set ZFSet.{0}),
      Z ⊆ codeSet A → IsCountableIn (Set.univ : Set ZFSet.{0}) Z →
      ∃ a ∈ codeSet A, a ∉ Z ∧ (univPosetOfPreorder P).Compat a p := by
    intro p hp Z _ hZA hZc
    obtain ⟨b, rfl⟩ := mem_preorderConditions.mp hp
    have hZ'c : {a : P | preorderCode a ∈ Z}.Countable := by
      rw [← Cardinal.le_aleph0_iff_set_countable,
        ← card_eq_mk_preorderCode_preimage fun x hx => hcodeSub (hZA hx)]
      exact isCountableIn_univ_iff.mp hZc
    obtain ⟨a, haA, haZ, hcomp⟩ := hA.exists_compatible b {a : P | preorderCode a ∈ Z}
      (fun a (ha : preorderCode a ∈ Z) => preorderCode_mem_codeSet_iff.mp (hZA ha)) hZ'c
    exact ⟨preorderCode a, preorderCode_mem_codeSet_iff.mpr haA, haZ,
      univPosetOfPreorder_compat_iff.mpr hcomp⟩
  obtain ⟨H, -, hHsub, hHone, hHup, hHdir, Z, -, hZA, hZH, hZnc⟩ :=
    hSPC (univPosetOfPreorder P) hCCC hInj hMeet (codeSet A) (Set.mem_univ _) hcodeSub hAb
  have hZ'c : {a : P | preorderCode a ∈ Z}.Countable := by
    refine hA.countable_of_filter {a : P | preorderCode a ∈ H} hHone (fun a b hba ha => ?_)
      (fun a ha b hb => ?_) _
      (fun a (ha : preorderCode a ∈ Z) => preorderCode_mem_codeSet_iff.mp (hZA ha))
      (fun a (ha : preorderCode a ∈ Z) => (hZH ha : preorderCode a ∈ H))
    · exact hHup (preorderCode a) ha (preorderCode b) (preorderCode_mem_preorderConditions b)
        (univPosetOfPreorder_le_iff.mpr hba)
    · obtain ⟨r, hr, hra, hrb⟩ := hHdir (preorderCode a) ha (preorderCode b) hb
      obtain ⟨c, rfl⟩ := mem_preorderConditions.mp (hHsub hr)
      exact ⟨c, hr, univPosetOfPreorder_le_iff.mp hra, univPosetOfPreorder_le_iff.mp hrb⟩
  apply hZnc
  rw [isCountableIn_univ_iff, card_eq_mk_preorderCode_preimage fun x hx => hcodeSub (hZA hx)]
  exact Cardinal.le_aleph0_iff_set_countable.mpr hZ'c

/-- If the small precaliber principle fails in the universe, there is a ccc complex on an
uncountable set. -/
theorem existsCccComplex_of_not_smallPrecaliberIn_univ
    (h : ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0})) : ExistsCccComplex := by
  by_contra hno
  apply h
  intro poset hCCC _ hMeet A _ hAP hAb
  by_contra hfil
  apply hno
  have hPC : IsPrecaliberCounterexample (P := poset.Conditions) ⟨poset.one, poset.one_mem_P⟩
      {a : poset.Conditions | a.val ∈ A} := by
    refine ⟨fun p => poset.le_one p.val p.property,
      fun S hS => ForcingPoset.countable_of_hasCCC_univ hCCC S hS, ?_, ?_, ?_⟩
    · rintro p q ⟨r, hpr, hqr⟩
      obtain ⟨m, hm, hmp, hmq, hmin⟩ :=
        hMeet p.val p.property q.val q.property ⟨r.val, r.property, hpr, hqr⟩
      exact ⟨⟨m, hm⟩, hmp, hmq, fun s hsp hsq => hmin s.val s.property hsp hsq⟩
    · intro p Z hZA hZc
      obtain ⟨a, haA, haZ, r, hr, hra, hrp⟩ := hAb p.val p.property (poset.valSet Z)
        (Set.mem_univ _)
        (fun x hx => by
          obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
          exact hZA ha)
        (isCountableIn_univ_iff.mpr (ForcingPoset.card_valSet_le_aleph0_iff.mpr hZc))
      exact ⟨⟨a, hAP haA⟩, haA,
        fun hmem => haZ (ForcingPoset.val_mem_valSet_iff.mpr hmem), ⟨r, hr⟩, hra, hrp⟩
    · intro H hbot hlow hdir Z hZA hZH
      by_contra hZnc
      refine hfil ⟨poset.valSet H, Set.mem_univ _, ForcingPoset.valSet_subset H,
        ForcingPoset.val_mem_valSet_iff.mpr hbot, fun p hp q hq hpq => ?_, fun p hp q hq => ?_,
        poset.valSet Z, Set.mem_univ _, fun x hx => ?_, fun x hx => ?_, fun hc => hZnc
          (ForcingPoset.card_valSet_le_aleph0_iff.mp (isCountableIn_univ_iff.mp hc))⟩
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hp
        exact ForcingPoset.val_mem_valSet_iff.mpr (hlow (a := a) (b := ⟨q, hq⟩) hpq ha)
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hp
        obtain ⟨b, hb, rfl⟩ := ForcingPoset.mem_valSet.mp hq
        obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
        exact ⟨c.val, ForcingPoset.val_mem_valSet_iff.mpr hc, hac, hbc⟩
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
        exact hZA ha
      · obtain ⟨a, ha, rfl⟩ := ForcingPoset.mem_valSet.mp hx
        exact ForcingPoset.val_mem_valSet_iff.mpr (hZH ha)
  exact hPC.existsCccComplex

/-- In the universe, the small precaliber principle fails iff there is a ccc complex on an
uncountable set. -/
theorem not_smallPrecaliberIn_univ_iff :
    ¬ SmallPrecaliberIn (Set.univ : Set ZFSet.{0}) ↔ ExistsCccComplex :=
  ⟨existsCccComplex_of_not_smallPrecaliberIn_univ, not_smallPrecaliberIn_univ_of_existsCccComplex⟩

/-! ### The certificate -/

/-- The small precaliber principle fails in a countable transitive model of ZFC (the
constructible model, which has a Souslin tree). -/
theorem exists_ctm_not_smallPrecaliber : ∃ M : CTM.{0}, ¬ SmallPrecaliberIn M.carrier :=
  let ⟨M, hM⟩ := exists_ctm_binarySouslinTree.{0}
  ⟨M, not_smallPrecaliberIn_of_existsBinarySouslinTreeIn hM⟩

/-- The small precaliber principle holds in a countable transitive model of ZFC (the library's
model of Martin's axiom at `ℵ₁`). -/
theorem exists_ctm_smallPrecaliber : ∃ M : CTM.{0}, SmallPrecaliberIn M.carrier :=
  let ⟨M, hM⟩ := exists_ctm_martinAxiomAleph1.{0}
  ⟨M, smallPrecaliberIn_of_martinAxiomAleph1In hM⟩

/-- Independence certificate for the sentence `.not smallPrecaliberSentence`: it holds in one
countable transitive model of ZFC (the constructible model) and fails in another (the library's
model of Martin's axiom at `ℵ₁`). Read in the universe `ZFSet.{0}`, the sentence is equivalent
to the existence of a ccc complex on an uncountable set. -/
def existsCccComplexIndependentOfZFC : IndependentOfZFC ExistsCccComplex where
  sentence := .not smallPrecaliberSentence
  isSentence := isSentence_smallPrecaliberSentence
  faithful := (not_congr satisfies_smallPrecaliberSentence_iff).trans not_smallPrecaliberIn_univ_iff
  model :=
    let ⟨M, hM⟩ := exists_ctm_not_smallPrecaliber
    ⟨M, fun hs => hM (satisfies_smallPrecaliberSentence_iff.mp hs)⟩
  model_not :=
    let ⟨M, hM⟩ := exists_ctm_smallPrecaliber
    ⟨M, fun hn => hn (satisfies_smallPrecaliberSentence_iff.mpr hM)⟩

end TopologyByExample.Forcing

end

end _Consolidated_007

-- Source: TopologyByExample.Axioms.Independence.SquareOmegaOne
section _Consolidated_008

/-!
# The closure-free square principle on `ω₂`: faithfulness and consistency

The forcing library states the closure-free square principle on `ω₂` by a closed first-order
sentence `squareOmegaOneSentence`, equivalent in every transitive model `M` to the internal
statement `SquareOmegaOneIn M`. Elsewhere the principle is the Lean proposition
`TopologyByExample.SquareSequence.SquareOmegaOne`: a sequence of subsets of
`Omega2` with cofinal members, countable proper initial segments, coherent at accumulation points.

This file proves that the two agree in the ambient universe `ZFSet.{0}`:
`SquareOmegaOneIn (Set.univ : Set ZFSet.{0}) ↔ SquareOmegaOne` (`squareOmegaOneIn_univ_iff`).
Together with a countable transitive model of the principle (obtained by forcing with the poset of
initial segments, see `Forcing/Examples/SquareOmegaOne/`) this gives the certificate
`squareOmegaOneConsistentWithZFC : ConsistentWithZFC SquareOmegaOne`.

The principle is a closure-free variant of Jensen's `□_{ω₁}`: the sets `C β` need not be closed,
and are defined at every `β`, successors included.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open TopologyByExample.SquareSequence TopologyByExample.DowkerAlephTwo

/-- The ordinal `ω₂` as the order type of `Omega2`. -/
abbrev omegaTwoOrd : Ordinal.{0} := (Order.succ ℵ₁ : Cardinal.{0}).ord

theorem aleph2In_univ_eq_omegaTwoOrd :
    aleph2In (Set.univ : Set ZFSet.{0}) = omegaTwoOrd.toZFSet := by
  rw [aleph2In_univ]
  congr 1
  have h : (Order.succ ℵ₁ : Cardinal.{0}) = Cardinal.aleph 2 := by
    rw [show (ℵ₁ : Cardinal.{0}) = Cardinal.aleph 1 from rfl, Cardinal.succ_aleph,
      one_add_one_eq_two]
  change Ordinal.omega 2 =(Order.succ ℵ₁ : Cardinal.{0}).ord
  rw [h, Cardinal.ord_aleph]

private theorem mem_omegaTwo_of_mem {x : ZFSet.{0}} (hx : x ∈ omegaTwoOrd.toZFSet)
    {y : ZFSet.{0}} (hy : y ∈ x) : y ∈ omegaTwoOrd.toZFSet :=
  (ZFSet.isOrdinal_toZFSet omegaTwoOrd).subset_of_mem hx hy

/-- The closure-free square principle computed in the universe `ZFSet.{0}` is
`SquareOmegaOne`. -/
theorem squareOmegaOneIn_univ_iff :
    SquareOmegaOneIn (Set.univ : Set ZFSet.{0}) ↔ SquareOmegaOne := by
  rw [SquareOmegaOneIn, aleph2In_univ_eq_omegaTwoOrd, powersetIn_univ]
  constructor
  · rintro ⟨C, -, hF, hAll⟩
    have hFun := isFunction_of_isFunc hF
    have hval (a : Omega2) : apply C (toZFSetOrderIso omegaTwoOrd a) ⊆ omegaTwoOrd.toZFSet := by
      have h := pair_apply_mem hFun (by
        rw [dom_eq_of_isFunc hF]; exact (toZFSetOrderIso omegaTwoOrd a).property)
      exact ZFSet.mem_powerset.mp (ZFSet.pair_mem_prod.mp (hF.1 h)).2
    let C' (a : Omega2) : Set Omega2 :=
      (setEquivSubset omegaTwoOrd).symm ⟨apply C (toZFSetOrderIso omegaTwoOrd a), hval a⟩
    have hC' (a : Omega2) : (setEquivSubset omegaTwoOrd (C' a) : ZFSet.{0}) =
        apply C (toZFSetOrderIso omegaTwoOrd a) :=
      congrArg Subtype.val ((setEquivSubset omegaTwoOrd).apply_symm_apply _)
    have hmem (a b : Omega2) : b ∈ C' a ↔
        (toZFSetOrderIso omegaTwoOrd b : ZFSet.{0}) ∈ apply C (toZFSetOrderIso omegaTwoOrd a) := by
      rw [← hC' a, toZFSetOrderIso_mem_setEquivSubset_iff]
    have hcl (a : Omega2) := hAll _ (toZFSetOrderIso omegaTwoOrd a).property
    refine ⟨C', ?_, ?_, ?_, ?_⟩
    · intro β b hb
      exact toZFSetOrderIso_mem_iff.mp ((hcl β).1 ((hmem β b).mp hb))
    · intro ξ β hξβ
      obtain ⟨c, hc, hξc⟩ := (hcl β).2.1 _ (toZFSetOrderIso_mem_iff.mpr hξβ)
      obtain ⟨c0, rfl⟩ := exists_toZFSetOrderIso_eq (hval β hc)
      exact ⟨c0, (hmem β c0).mpr hc, toZFSetOrderIso_subset_iff.mp hξc⟩
    · intro β c hc
      have h1 := (hcl β).2.2.1 _ ((hmem β c).mp hc)
      rw [isCountableIn_univ_iff, ← hC' β, ← setEquivSubset_inter_Iio,
        card_setEquivSubset] at h1
      exact Cardinal.le_aleph0_iff_set_countable.mp h1
    · intro β μ hμβ hacc
      have h1 : IsAccIn (apply C (toZFSetOrderIso omegaTwoOrd β))
          (toZFSetOrderIso omegaTwoOrd μ) := by
        intro ν hν
        obtain ⟨ν0, rfl⟩ := exists_toZFSetOrderIso_eq
          (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd μ).property hν)
        obtain ⟨c0, hc0, hνc, hcμ⟩ := hacc ν0 (toZFSetOrderIso_mem_iff.mp hν)
        exact ⟨_, (hmem β c0).mp hc0, toZFSetOrderIso_mem_iff.mpr hνc,
          toZFSetOrderIso_mem_iff.mpr hcμ⟩
      have h2 := (hcl β).2.2.2 _ (toZFSetOrderIso_mem_iff.mpr hμβ) h1
      apply (setEquivSubset omegaTwoOrd).injective
      refine Subtype.ext ?_
      rw [hC', setEquivSubset_inter_Iio, hC', h2]
  · rintro ⟨C', hC'⟩
    let f : omegaTwoOrd.toZFSet → ZFSet.{0} := fun x =>
      setEquivSubset omegaTwoOrd (C' ((toZFSetOrderIso omegaTwoOrd).symm x))
    have happ (a : Omega2) : apply (funGraph _ f) (toZFSetOrderIso omegaTwoOrd a) =
        setEquivSubset omegaTwoOrd (C' a) := by
      rw [apply_funGraph f (toZFSetOrderIso omegaTwoOrd a).property]
      simp only [f, Subtype.coe_eta, OrderIso.symm_apply_apply]
    have hmem (a b : Omega2) : (toZFSetOrderIso omegaTwoOrd b : ZFSet.{0}) ∈
        apply (funGraph _ f) (toZFSetOrderIso omegaTwoOrd a) ↔ b ∈ C' a := by
      rw [happ, toZFSetOrderIso_mem_setEquivSubset_iff]
    refine ⟨funGraph _ f, Set.mem_univ _,
      isFunc_funGraph fun _ => ZFSet.mem_powerset.2 (setEquivSubset _ _).property, ?_⟩
    intro β hβ
    obtain ⟨a, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.mp (happ a ▸ hx)
      exact toZFSetOrderIso_mem_iff.mpr (hC'.subset a hb)
    · intro ξ hξ
      obtain ⟨ξ0, rfl⟩ := exists_toZFSetOrderIso_eq
        (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd a).property hξ)
      obtain ⟨c, hc, hξc⟩ := hC'.cofinal ξ0 a (toZFSetOrderIso_mem_iff.mp hξ)
      exact ⟨_, (hmem a c).mpr hc, toZFSetOrderIso_subset_iff.mpr hξc⟩
    · intro c hc
      rw [happ] at hc
      obtain ⟨c0, hc0, rfl⟩ := mem_setEquivSubset.mp hc
      rw [happ, isCountableIn_univ_iff, ← setEquivSubset_inter_Iio, card_setEquivSubset]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hC'.countable a c0 hc0)
    · intro μ hμ hacc
      obtain ⟨m, rfl⟩ := exists_toZFSetOrderIso_eq
        (mem_omegaTwo_of_mem (toZFSetOrderIso omegaTwoOrd a).property hμ)
      have hma : m < a := toZFSetOrderIso_mem_iff.mp hμ
      have hAcc : IsAcc (C' a) m := by
        intro ν0 hν0
        obtain ⟨c, hc, hνc, hcm⟩ := hacc (toZFSetOrderIso omegaTwoOrd ν0)
          (toZFSetOrderIso_mem_iff.mpr hν0)
        rw [happ] at hc
        obtain ⟨c0, hc0, rfl⟩ := mem_setEquivSubset.mp hc
        exact ⟨c0, hc0, toZFSetOrderIso_mem_iff.mp hνc, toZFSetOrderIso_mem_iff.mp hcm⟩
      rw [happ, happ, hC'.coherent a m hma hAcc, setEquivSubset_inter_Iio]

/-- The closure-free square principle on `ω₂` is consistent with ZFC: it holds in the extension of
a countable transitive model by the poset of initial segments of such a sequence. -/
def squareOmegaOneConsistentWithZFC : ConsistentWithZFC SquareOmegaOne where
  sentence := squareOmegaOneSentence
  isSentence := isSentence_squareOmegaOneSentence
  faithful := satisfies_squareOmegaOneSentence_iff.trans squareOmegaOneIn_univ_iff
  model :=
    let ⟨M, h⟩ := exists_ctm_squareOmegaOne
    ⟨M, satisfies_squareOmegaOneSentence_iff.mpr h⟩

end TopologyByExample.Forcing

end

end _Consolidated_008

-- Source: TopologyByExample.Axioms.TowerNumber
section _Consolidated_009

/-!
# The tower number `𝔱`

The *tower number* `𝔱` is the least length of a tower (see `TopologyByExample.IsTower`): the
least ordinal indexing a strictly almost decreasing family of infinite subsets of `ℕ` with no
infinite pseudo-intersection. We define the ordinal `towerLength` as this least ordinal and the
cardinal `towerNumber` as its cardinality, and show that `towerNumber.ord = towerLength`, so either
can be used.

The axiom `𝔱 = ℵ₁` is stated as `TopologyByExample.towerNumber = Cardinal.aleph 1`. It follows
from the continuum hypothesis, and is independent of ZFC.

## Main definitions

* `TopologyByExample.towerLength`: the least ordinal that indexes a tower.
* `TopologyByExample.towerNumber`: its cardinality, the tower number `𝔱` (notation `𝔱`, scoped in
  `TopologyByExample`).
* `TopologyByExample.tower`: a fixed tower indexed by `towerLength.ToType`.

## Main statements

* `TopologyByExample.isLeast_towerNumber`: `𝔱` is the least cardinality of a tower indexed by a
  well order.
* `TopologyByExample.ord_towerNumber`: `𝔱.ord = towerLength`.
* `TopologyByExample.aleph_one_le_towerNumber`: `ℵ₁ ≤ 𝔱`.
* `TopologyByExample.towerNumber_le_continuum`: `𝔱 ≤ 𝔠`.
* `TopologyByExample.isRegular_towerNumber`: `𝔱` is regular.
* `TopologyByExample.towerNumber_eq_aleph_one_of_continuum_eq`: the continuum hypothesis implies
  `𝔱 = ℵ₁`.
* `TopologyByExample.towerNumber_eq_aleph_one_iff_forall_countable_Iio`: `𝔱 = ℵ₁` if and only if
  every proper initial segment of `towerLength.ToType` is countable.

## References

* E. K. van Douwen, *The integers and topology*, in *Handbook of Set-Theoretic Topology*
  (K. Kunen, J. E. Vaughan, eds.), North-Holland, 1984, sections 3 and 5.

## Tags

tower number, tower, pseudo-intersection, cardinal characteristic of the continuum

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Ordinal Order

namespace TopologyByExample

/-- The least ordinal that indexes a tower. Its cardinality is the tower number
`TopologyByExample.towerNumber`, and it equals `towerNumber.ord` (`ord_towerNumber`). -/
noncomputable def towerLength : Ordinal.{0} :=
  sInf {o : Ordinal.{0} | ∃ T : o.ToType → Set ℕ, IsTower T}

/-- The *tower number* `𝔱`: the least length of a tower, as a cardinal. -/
noncomputable def towerNumber : Cardinal.{0} :=
  towerLength.card

@[inherit_doc] scoped notation "𝔱" => towerNumber

/-- Some tower has length `towerLength`. -/
theorem exists_isTower_towerLength : ∃ T : towerLength.ToType → Set ℕ, IsTower T := by
  have hne : {o : Ordinal.{0} | ∃ T : o.ToType → Set ℕ, IsTower T}.Nonempty := by
    obtain ⟨o, h⟩ := exists_isTower_toType
    exact ⟨o, by simpa using h⟩
  have : towerLength ∈ {o : Ordinal.{0} | ∃ T : o.ToType → Set ℕ, IsTower T} := csInf_mem hne
  simpa using this

/-- A fixed tower of length `towerLength`, i.e. of the least length `𝔱`. -/
noncomputable def tower : towerLength.ToType → Set ℕ :=
  exists_isTower_towerLength.choose

/-- `tower` is a tower. -/
theorem isTower_tower : IsTower tower :=
  exists_isTower_towerLength.choose_spec

/-- The well-ordered type `(typeLT ι).ToType` is order isomorphic to `ι`. -/
noncomputable def _root_.Ordinal.toTypeTypeLTOrderIso (ι : Type*) [LinearOrder ι]
    [WellFoundedLT ι] : (typeLT ι).ToType ≃o ι :=
  .ofRelIsoLT (type_eq.1 (type_toType (typeLT ι))).some

/-- Every tower indexed by a well order has length at least `towerLength`. -/
theorem towerLength_le_type {ι : Type} [LinearOrder ι] [WellFoundedLT ι] {T : ι → Set ℕ}
    (hT : IsTower T) : towerLength ≤ typeLT ι := by
  refine csInf_le' ?_
  simpa using ⟨_, hT.comp_orderIso (toTypeTypeLTOrderIso ι)⟩

/-- Every tower indexed by a well order has at least `𝔱` members. -/
theorem towerNumber_le_mk {ι : Type} [LinearOrder ι] [WellFoundedLT ι] {T : ι → Set ℕ}
    (hT : IsTower T) : 𝔱 ≤ #ι := by
  simpa [towerNumber] using card_le_card (towerLength_le_type hT)

/-- `𝔱` is the least cardinality of a tower indexed by a well order. -/
theorem isLeast_towerNumber : IsLeast {κ | ∃ (ι : Type) (_ : LinearOrder ι) (_ : WellFoundedLT ι)
    (T : ι → Set ℕ), IsTower T ∧ #ι = κ} 𝔱 := by
  refine ⟨?_, fun κ hκ ↦ ?_⟩
  · rw [mem_ofPred_eq]
    exact ⟨towerLength.ToType, inferInstance, inferInstance, tower, isTower_tower, mk_toType _⟩
  · rw [mem_ofPred_eq] at hκ
    obtain ⟨ι, _, _, T, hT, rfl⟩ := hκ
    exact towerNumber_le_mk hT

/-- The least length of a tower is a regular ordinal: it equals the initial ordinal of its
cofinality. A cofinal subfamily of a tower is a tower, and a well order has a cofinal subset of
order type its cofinality. -/
theorem ord_cof_towerLength : towerLength.cof.ord = towerLength := by
  refine (ord_cof_le _).antisymm ?_
  obtain ⟨s, hs, hst⟩ := exists_ord_cof_eq towerLength.ToType
  rw [cof_toType] at hst
  rw [← hst]
  exact towerLength_le_type (isTower_tower.comp_subtype hs)

/-- `𝔱` is the cofinality of `towerLength`. -/
theorem towerNumber_eq_cof : 𝔱 = towerLength.cof := by
  rw [towerNumber, ← ord_cof_towerLength, card_ord, ord_cof_towerLength]

/-- `towerLength` is the initial ordinal of `𝔱`. -/
@[simp]
theorem ord_towerNumber : Cardinal.ord 𝔱 = towerLength := by
  rw [towerNumber_eq_cof, ord_cof_towerLength]

/-- The index type `towerLength.ToType` has cardinality `𝔱`. -/
theorem mk_toType_towerLength : #towerLength.ToType = 𝔱 :=
  mk_toType _

/-- **`ℵ₁ ≤ 𝔱`**: towers are uncountable, by the diagonal lemma. -/
theorem aleph_one_le_towerNumber : ℵ₁ ≤ 𝔱 := by
  have := isTower_tower.uncountable
  rw [← aleph0_lt_mk_iff, mk_toType_towerLength] at this
  rw [← succ_aleph0]
  exact succ_le_of_lt this

/-- `𝔱` is uncountable. -/
theorem aleph0_lt_towerNumber : ℵ₀ < 𝔱 :=
  aleph0_lt_aleph_one.trans_le aleph_one_le_towerNumber

/-- `ω₁ ≤ towerLength`. -/
theorem omega_one_le_towerLength : ω₁ ≤ towerLength := by
  rw [← ord_towerNumber, ← ord_aleph]
  exact ord_le_ord.2 aleph_one_le_towerNumber

/-- **`𝔱 ≤ 𝔠`**: the members of a tower are distinct subsets of `ℕ`. -/
theorem towerNumber_le_continuum : 𝔱 ≤ 𝔠 := by
  rw [← mk_toType_towerLength]
  exact isTower_tower.mk_le_continuum

/-- **`𝔱` is regular.** -/
theorem isRegular_towerNumber : Cardinal.IsRegular 𝔱 where
  aleph0_le := aleph0_lt_towerNumber.le
  le_cof_ord := by rw [ord_towerNumber, ← towerNumber_eq_cof]

/-- **CH implies `𝔱 = ℵ₁`.** -/
theorem towerNumber_eq_aleph_one_of_continuum_eq (h : Cardinal.continuum.{0} = ℵ₁) : 𝔱 = ℵ₁ :=
  (towerNumber_le_continuum.trans h.le).antisymm aleph_one_le_towerNumber

/-- `𝔱 = ℵ₁` in its ordinal form. -/
theorem towerNumber_eq_aleph_one_iff_towerLength_eq : 𝔱 = ℵ₁ ↔ towerLength = ω₁ := by
  rw [← ord_towerNumber, ← ord_aleph, ord_inj]

/-! ### The index type `towerLength.ToType` -/

/-- A tower of length `𝔱` has no last index. -/
instance : NoMaxOrder towerLength.ToType :=
  isTower_tower.noMaxOrder

/-- A tower of length `𝔱` has uncountably many indices. -/
instance : Uncountable towerLength.ToType :=
  isTower_tower.uncountable

/-- In a tower of length `𝔱`, every countable set of indices is strictly bounded above. -/
theorem exists_forall_lt_of_countable_towerLength {s : Set towerLength.ToType}
    (hs : s.Countable) : ∃ i, ∀ j ∈ s, j < i :=
  isTower_tower.exists_forall_lt_of_countable hs

/-- The ordinal `< towerLength` that an index `i : towerLength.ToType` represents. -/
noncomputable def towerOrd (i : towerLength.ToType) : Ordinal.{0} :=
  (ToType.mk.symm i : Ordinal.{0})

/-- `towerOrd i` is an ordinal below `towerLength`. -/
theorem towerOrd_lt_towerLength (i : towerLength.ToType) : towerOrd i < towerLength :=
  (ToType.mk.symm i).property

/-- `towerOrd` inverts `Ordinal.ToType.mk`. -/
@[simp]
theorem towerOrd_mk (o : Iio towerLength) : towerOrd (ToType.mk o) = o := by
  simp [towerOrd]

/-- `towerOrd` is strictly monotone. -/
theorem towerOrd_strictMono : StrictMono towerOrd := fun _ _ h ↦ ToType.mk.symm.strictMono h

/-- `towerOrd` reflects and preserves `<`. -/
@[simp]
theorem towerOrd_lt_towerOrd {i j : towerLength.ToType} : towerOrd i < towerOrd j ↔ i < j :=
  towerOrd_strictMono.lt_iff_lt

/-- `towerOrd` reflects and preserves `≤`. -/
@[simp]
theorem towerOrd_le_towerOrd {i j : towerLength.ToType} : towerOrd i ≤ towerOrd j ↔ i ≤ j :=
  towerOrd_strictMono.le_iff_le

/-- `towerOrd` is injective. -/
theorem towerOrd_injective : Function.Injective towerOrd :=
  towerOrd_strictMono.injective

/-- If `𝔱 = ℵ₁`, every proper initial segment of `towerLength.ToType` is countable. -/
theorem countable_Iio_of_towerNumber_eq (h : 𝔱 = ℵ₁) (i : towerLength.ToType) :
    (Iio i).Countable := by
  have hi : towerOrd i < ω₁ :=
    (towerNumber_eq_aleph_one_iff_towerLength_eq.1 h) ▸ towerOrd_lt_towerLength i
  exact ((countable_Iio_of_lt_omega_one hi).preimage towerOrd_injective).mono
    fun j hj ↦ towerOrd_lt_towerOrd.2 hj

/-- If `𝔱 ≠ ℵ₁`, the index `ω₁` occurs in `towerLength.ToType`, and its initial segment is
uncountable. -/
theorem exists_not_countable_Iio_of_towerNumber_ne (h : 𝔱 ≠ ℵ₁) :
    ∃ i : towerLength.ToType, towerOrd i = ω₁ ∧ ¬(Iio i).Countable := by
  have hlt : ω₁ < towerLength := omega_one_le_towerLength.lt_of_ne fun h' ↦
    h (towerNumber_eq_aleph_one_iff_towerLength_eq.2 h'.symm)
  refine ⟨ToType.mk ⟨ω₁, hlt⟩, by simp, fun hc ↦ ?_⟩
  refine (not_le.2 aleph0_lt_aleph_one.{1}) ?_
  have hsub : Iio (ω₁ : Ordinal.{0}) ⊆ towerOrd '' Iio (ToType.mk ⟨ω₁, hlt⟩) := by
    intro b hb
    refine ⟨ToType.mk ⟨b, (mem_Iio.1 hb).trans hlt⟩, ?_, by simp⟩
    exact ToType.mk.strictMono (show (⟨b, _⟩ : Iio towerLength) < ⟨ω₁, hlt⟩ from hb)
  have := le_aleph0_iff_set_countable.2 ((hc.image towerOrd).mono hsub)
  simp [card_omega] at this

/-- **`𝔱 = ℵ₁` if and only if every proper initial segment of the index set of a tower of length
`𝔱` is countable.** -/
theorem towerNumber_eq_aleph_one_iff_forall_countable_Iio :
    𝔱 = ℵ₁ ↔ ∀ i : towerLength.ToType, (Iio i).Countable := by
  refine ⟨countable_Iio_of_towerNumber_eq, fun h ↦ ?_⟩
  by_contra hne
  obtain ⟨i, -, hi⟩ := exists_not_countable_Iio_of_towerNumber_ne hne
  exact hi (h i)

end TopologyByExample

end

end _Consolidated_009
