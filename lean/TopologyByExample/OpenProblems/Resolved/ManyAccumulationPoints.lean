/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.Theorems.CompactClosedTree
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Separation.Connected
public import Mathlib.Topology.DiscreteSubset

/-!
# Accumulation points of countable discrete sets in compact spaces

Let `X` be an infinite compact Hausdorff space in which every countably infinite discrete set has
at least two accumulation points. Then `X` has no nontrivial convergent sequence. The set of
accumulation points of a countably infinite discrete set is compact and infinite, and so it has at
least `2 ^ ℵ₁` points, by the theorem of Čech and Pospíšil. This gives `2 ^ 𝔠` accumulation points
if the continuum hypothesis holds. On the other hand, if `𝔰 = ℵ₁` and `2 ^ ℵ₁ = 𝔠`, then the
space of V. V. Fedorčuk, *A compact space having the cardinality of the continuum with no
convergent sequences*, has only `𝔠` points. So TBE-OP-3764 is independent of ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ManyAccumulationPoints


/-- A space in which all countably infinite discrete sets have at least two accumulation points
has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {X : Type} [TopologicalSpace X] [T2Space X]
    (h : ∀ D : Set X, D.Countable → D.Infinite → IsDiscrete D → (closure D \ D).Nontrivial) :
    ¬ HasNontrivialConvergentSequence X := by
  rintro ⟨f, x, hf, hx⟩
  let D : Set X := range f \ {x}
  have hlim {y : X} (hy : y ≠ x) : ∃ U, IsOpen U ∧ y ∈ U ∧ {n | f n ∈ U}.Finite := by
    obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hy
    refine ⟨U, hU, hyU, ?_⟩
    have h1 : ∀ᶠ n in cofinite, f n ∈ V := by
      rw [Nat.cofinite_eq_atTop]
      exact hx (hV.mem_nhds hxV)
    exact (eventually_cofinite.1 h1).subset fun n hn hn' ↦ disjoint_left.1 hUV hn hn'
  have hsing {y : X} (hy : y ≠ x) : ∃ U, IsOpen U ∧ y ∈ U ∧ U ∩ D ⊆ {y} := by
    obtain ⟨U, hU, hyU, hfin⟩ := hlim hy
    have h1 : ((f '' {n | f n ∈ U}) \ {y}).Finite := (hfin.image f).sdiff
    refine ⟨U \ ((f '' {n | f n ∈ U}) \ {y}), hU.sdiff h1.isClosed, ⟨hyU, fun h ↦ h.2 rfl⟩, ?_⟩
    rintro _ ⟨⟨hzU, hz⟩, ⟨n, rfl⟩, -⟩
    by_contra hne
    exact hz ⟨⟨n, hzU, rfl⟩, hne⟩
  have hdisc : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦ by
    obtain ⟨U, hU, hyU, h1⟩ := hsing hy.2
    exact ⟨U, hU, h1.antisymm (singleton_subset_iff.2 ⟨hyU, hy⟩)⟩
  have hinf : D.Infinite := (infinite_range_of_injective hf).sdiff (finite_singleton x)
  have hacc : closure D \ D ⊆ {x} := by
    rintro y ⟨hy, hyD⟩
    by_contra hne
    obtain ⟨U, hU, hyU, h1⟩ := hsing hne
    obtain ⟨z, hzU, hz⟩ := mem_closure_iff.1 hy U hU hyU
    have h2 : z = y := h1 ⟨hzU, hz⟩
    exact hyD (h2 ▸ hz)
  exact not_nontrivial_singleton
    ((h D ((countable_range f).mono sdiff_subset) hinf hdisc).mono hacc)

theorem HasNontrivialConvergentSequence.of_subtype {X : Type} [TopologicalSpace X] {K : Set X}
    (h : HasNontrivialConvergentSequence K) : HasNontrivialConvergentSequence X := by
  obtain ⟨f, x, hf, hx⟩ := h.out
  exact ⟨⟨fun n ↦ f n, x, Subtype.val_injective.comp hf,
    (continuous_subtypeVal.tendsto x).comp hx⟩⟩

/-- An infinite compact subset of a space without nontrivial convergent sequences has at
least `2 ^ ℵ₁` points. -/
theorem two_pow_le_of_isCompact {X : Type} [TopologicalSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) {K : Set X} (hK : IsCompact K) (hinf : K.Infinite) :
    (2 : Cardinal.{0}) ^ aleph 1 ≤ #K := by
  have := isCompact_iff_compactSpace.1 hK
  have := hinf.to_subtype
  exact ClosedTree.two_pow_aleph_one_le fun hs ↦
    h (HasNontrivialConvergentSequence.of_subtype hs)

/-- TBE-OP-3764 holds if `2 ^ ℵ₁ = 2 ^ 𝔠`. -/
theorem op3764_of_two_pow_eq (hp : (2 : Cardinal.{0}) ^ aleph 1 = 2 ^ 𝔠) :
    CompactaAndHomogeneity.HartCountableDiscreteManyAccumulationPoints := by
  intro X _ _ _ _ hX
  have hconv := not_hasNontrivialConvergentSequence hX
  obtain ⟨S, hS, hSd⟩ := exists_infinite_discreteTopology X
  obtain ⟨D, hDS, hD, hDc⟩ : ∃ D ⊆ S, D.Infinite ∧ D.Countable :=
    ⟨range fun n ↦ (hS.natEmbedding S n : X),
      range_subset_iff.2 fun n ↦ (hS.natEmbedding S n).property,
      infinite_range_of_injective (Subtype.val_injective.comp (hS.natEmbedding S).injective),
      countable_range _⟩
  have hdisc : IsDiscrete D := (isDiscrete_iff_discreteTopology.2 hSd).mono hDS
  refine ⟨D, hDc, hdisc, ?_⟩
  have hclosed : IsClosed (closure D \ D) := by
    have h1 := hdisc.isLocallyClosed.isOpen_coborder
    rwa [coborder, isOpen_compl_iff] at h1
  have hc := two_pow_le_of_isCompact hconv isClosed_closure.isCompact (hD.mono subset_closure)
  rw [← hp]
  refine two_pow_le_of_isCompact hconv hclosed.isCompact fun hfin ↦ ?_
  have h2 : (closure D).Countable :=
    (hDc.union hfin.countable).mono fun x hx ↦ by
      by_cases h : x ∈ D
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩
  have h3 := hc.trans (le_aleph0_iff_set_countable.2 h2)
  exact absurd h3 (not_le.2 (aleph0_lt_aleph_one.trans (cantor _)))

/-- TBE-OP-3764 holds under the continuum hypothesis. -/
theorem op3764_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    CompactaAndHomogeneity.HartCountableDiscreteManyAccumulationPoints :=
  op3764_of_two_pow_eq (by rw [hCH])

/-- TBE-OP-3764 fails if `𝔰 = ℵ₁` and `2 ^ ℵ₁ = 𝔠`. -/
theorem not_op3764 (h : CardinalCharacteristics.splittingNumber = Cardinal.aleph 1 ∧
    (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum.{0}) :
    ¬ CompactaAndHomogeneity.HartCountableDiscreteManyAccumulationPoints := by
  intro hall
  have := Fedorchuk77Conn.nontrivial h.1 h.2
  have := Fedorchuk77Conn.preconnectedSpace h.1 h.2
  have hinf : Infinite (Fedorchuk77Conn.Space h.1 h.2) := PreconnectedSpace.infinite
  have hconv := Fedorchuk77Conn.not_hasNontrivialConvergentSequence h.1 h.2
  obtain ⟨D, -, -, hD⟩ := hall (Fedorchuk77Conn.Space h.1 h.2) inferInstance inferInstance hinf
    fun D hDc hD hdisc ↦ by
      by_contra hcon
      rw [not_nontrivial_iff] at hcon
      have hc := two_pow_le_of_isCompact hconv isClosed_closure.isCompact (hD.mono subset_closure)
      have h2 : (closure D).Countable :=
        (hDc.union hcon.countable).mono fun x hx ↦ by
          by_cases h : x ∈ D
          · exact Or.inl h
          · exact Or.inr ⟨hx, h⟩
      have h3 := hc.trans (le_aleph0_iff_set_countable.2 h2)
      exact absurd h3 (not_le.2 (aleph0_lt_aleph_one.trans (cantor _)))
  have h1 := (hD.trans (mk_set_le _)).trans
    (show #(Fedorchuk77Conn.Space h.1 h.2) ≤ 𝔠 by
      simpa [CardinalityAtMostContinuum] using
        Fedorchuk77Conn.cardinalityAtMostContinuum h.1 h.2)
  exact absurd h1 (not_le.2 (cantor _))

end TopologyByExample.OpenProblems.Resolved.ManyAccumulationPoints

end
