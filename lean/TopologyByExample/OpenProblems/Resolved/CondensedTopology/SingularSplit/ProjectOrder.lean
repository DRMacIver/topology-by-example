/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectRank
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Products of compact-promise factors over two models

We compare the product of the factors over a model with the product over a larger model with more
labels and with more promises at each old label. Conditions, order and incompatibility of the
small product are the same in the large one. Two conditions of a factor are compatible precisely
if the points protected by one are not covered by the other.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project

open Forcing Forcing.TransitiveModel Forcing.OpenSplit SplitModel SplitModel.TraceFamily
open SplitModel.Factor (Keeps Valid)

section Single

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X a b D E : ZFSet.{u}}

/-- No point protected by the first list is covered by the second one. -/
def Apart (V : Set ZFSet.{u}) [TransitiveModel V] (X E b : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ x ∈ cantorRealsIn V, Keeps X E i x → ¬ Covered b i x

/-- Compatibility of two conditions of a factor. -/
theorem factor_compat (hX : X ∈ V) (hp : ZFSet.pair a E ∈ Factor.conditions V X)
    (hq : ZFSet.pair b D ∈ Factor.conditions V X) :
    (Factor.poset hX).Compat (ZFSet.pair a E) (ZFSet.pair b D) ↔
      Apart V X E b ∧ Apart V X D a := by
  have hcov {c d i x : ZFSet.{u}} (h : c ⊆ d) (hc : Covered c i x) : Covered d i x :=
    let ⟨s, hs, h1, h2⟩ := hc
    ⟨s, hs, h h1, h2⟩
  constructor
  · rintro ⟨r, hr, h1, h2⟩
    obtain ⟨c, -, F, -, rfl, hv⟩ := ZFSet.mem_pairSep.1 hr
    obtain ⟨-, -, h3, h4⟩ := Factor.le_iff.1 h1
    obtain ⟨-, -, h5, h6⟩ := Factor.le_iff.1 h2
    exact ⟨fun i hi x hx hk hc ↦ hv i hi x hx (h4 i hi x hx hk) (hcov h5 hc),
      fun i hi x hx hk hc ↦ hv i hi x hx (h6 i hi x hx hk) (hcov h3 hc)⟩
  rintro ⟨h1, h2⟩
  obtain ⟨ha, hE, hv⟩ := Factor.mem_conditions.1 hp
  obtain ⟨hb, hD, hw⟩ := Factor.mem_conditions.1 hq
  have hr : ZFSet.pair (a ∪ b) (E ∪ D) ∈ Factor.conditions V X := by
    refine Factor.mem_conditions.2
      ⟨union_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem) ha hb,
      union_mem_finSubsetsIn (prod_mem omega_mem hX) hE hD, ?_⟩
    rintro i hi x hx ⟨K, hk, hK, hxK⟩ ⟨s, hs, hsa, hsx⟩
    rcases ZFSet.mem_union.1 hK with h | h <;> rcases ZFSet.mem_union.1 hsa with h' | h'
    · exact hv i hi x hx ⟨K, hk, h, hxK⟩ ⟨s, hs, h', hsx⟩
    · exact h1 i hi x hx ⟨K, hk, h, hxK⟩ ⟨s, hs, h', hsx⟩
    · exact h2 i hi x hx ⟨K, hk, h, hxK⟩ ⟨s, hs, h', hsx⟩
    exact hw i hi x hx ⟨K, hk, h, hxK⟩ ⟨s, hs, h', hsx⟩
  exact ⟨_, hr, Factor.le_of_subset hr hp (fun _ h ↦ ZFSet.mem_union.2 (Or.inl h))
    (fun _ h ↦ ZFSet.mem_union.2 (Or.inl h)),
    Factor.le_of_subset hr hq (fun _ h ↦ ZFSet.mem_union.2 (Or.inr h))
    (fun _ h ↦ ZFSet.mem_union.2 (Or.inr h))⟩

end Single

/-- The small system of promises consists of all countable closed sets of the small model whose
points in the set `X` of tested reals obey the coloring. The large one has more labels and more
promises, and the trace on `X` of each of its promises is bounded in the small model. -/
structure Inside (V₀ V : Set ZFSet.{u}) [TransitiveModel V₀] [TransitiveModel V]
    (X C I₀ T₀ I T : ZFSet.{u}) : Prop where
  model : V₀ ⊆ V
  test : X ∈ V₀
  color : C ∈ V₀
  labels : I₀ ⊆ I
  small : ∀ a ∈ I₀, apply T₀ a = family V₀ X (allowed V₀ X C a)
  up : ∀ a ∈ I₀, apply T₀ a ⊆ apply T a
  large : ∀ a ∈ I₀, ∀ K ∈ apply T a, (K ∈ V ∧ K ⊆ cantorRealsIn V) ∧ IsCountableIn V K ∧ Closed V K
  promises : ∀ a ∈ I₀, Factor.Promises V (apply T a)
  trace : ∀ a ∈ I₀, ∀ K ∈ apply T a, ∃ D ∈ allowed V₀ X C a, Covers X D K

/-- The lists of cylinders do not depend on the model. -/
theorem stems (V₀ V : Set ZFSet.{u}) [TransitiveModel V₀] [TransitiveModel V] :
    sepA V = sepA V₀ := by
  ext z
  rw [mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem),
    mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)]

namespace Inside

variable {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
  {X C I₀ T₀ I T Y₀ Y a b c D E i x p q : ZFSet.{u}} (h : Inside V₀ V X C I₀ T₀ I T)
include h

theorem reals : cantorRealsIn V₀ ⊆ cantorRealsIn V := fun _ hx ↦
  mem_cantorRealsIn.2 ⟨h.model (mem_cantorRealsIn.1 hx).1, (mem_cantorRealsIn.1 hx).2⟩

/-- Small promises only contain reals of the small model. -/
theorem old (ha : a ∈ I₀) (hE : E ∈ sepB V₀ (apply T₀ a)) (hT₀ : T₀ ∈ V₀)
    (hk : Keeps (apply T a) E i x) : Keeps (apply T₀ a) E i x ∧ x ∈ cantorRealsIn V₀ := by
  obtain ⟨F, -, hF, hx⟩ := hk
  have h1 := (ZFSet.pair_mem_prod.1 (subset_of_mem_finSubsetsIn
    (prod_mem omega_mem (Factor.entry_mem hT₀ a)) hE hF)).2
  refine ⟨⟨F, h1, hF, hx⟩, ?_⟩
  rw [h.small a ha] at h1
  exact (mem_family.1 h1).1.2 hx

theorem keeps (ha : a ∈ I₀) (hk : Keeps (apply T₀ a) E i x) : Keeps (apply T a) E i x :=
  let ⟨F, h1, h2, h3⟩ := hk
  ⟨F, h.up a ha h1, h2, h3⟩

theorem apart_iff (ha : a ∈ I₀) (hE : E ∈ sepB V₀ (apply T₀ a)) (hT₀ : T₀ ∈ V₀) :
    Apart V (apply T a) E b ↔ Apart V₀ (apply T₀ a) E b := by
  constructor
  · exact fun h' i hi x hx hk ↦ h' i hi x (h.reals hx) (h.keeps ha hk)
  intro h' i hi x _ hk
  obtain ⟨h1, h2⟩ := h.old ha hE hT₀ hk
  exact h' i hi x h2 h1

/-- Conditions of a small factor are conditions of the large one. -/
theorem condition (ha : a ∈ I₀) (hT₀ : T₀ ∈ V₀) (hT : T ∈ V)
    (hp : p ∈ Factor.conditions V₀ (apply T₀ a)) : p ∈ Factor.conditions V (apply T a) := by
  obtain ⟨b, hb, E, hE, rfl, hv⟩ := ZFSet.mem_pairSep.1 hp
  have hE' := (mem_finSubsetsIn_iff (prod_mem omega_mem (Factor.entry_mem hT₀ a))).1 hE
  refine Factor.mem_conditions.2 ⟨stems V₀ V ▸ hb, mem_finSubsetsIn_of_finite
    (prod_mem omega_mem (Factor.entry_mem hT a)) hE'.2 fun z hz ↦ ?_, (h.apart_iff ha hE hT₀).2 hv⟩
  obtain ⟨n, hn, F, hF, rfl⟩ := ZFSet.mem_prod.1 (hE'.1 hz)
  exact ZFSet.pair_mem_prod.2 ⟨hn, h.up a ha hF⟩

variable {hI₀ : I₀ ∈ V₀} {hT₀ : T₀ ∈ V₀} {hf₀ : ZFSet.IsFunc I₀ Y₀ T₀} {hI : I ∈ V} {hT : T ∈ V}
  {hf : ZFSet.IsFunc I Y T}

/-- Conditions of the small product are conditions of the large one. -/
theorem mem_product (hp : p ∈ (Factor.array hI₀ hT₀ hf₀).product.P) :
    p ∈ (Factor.array hI hT hf).product.P := by
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  have hc (i) (hi : i ∈ dom p) : i ∈ I ∧ apply p i ∈ Factor.conditions V (apply T i) := by
    obtain ⟨h1, h2⟩ := A.at_label hp hi
    exact ⟨h.labels h1, h.condition h1 hT₀ hT h2⟩
  refine B.mem_iff.2 ⟨(mem_finPartialFunsIn_iff B.memI B.memB).2 ⟨?_, A.isFunction hp⟩, hc⟩
  have h1 := (mem_finPartialFunsIn_iff A.memI A.memB).1 (A.mem_iff.1 hp).1
  refine mem_finSubsetsIn_of_finite (prod_mem B.memI B.memB)
    (finite_of_mem_finSubsetsIn (prod_mem A.memI A.memB) h1.1) fun z hz ↦ ?_
  obtain ⟨i, x, rfl⟩ := (A.isFunction hp).1 z hz
  have h2 := hc i (mem_dom.2 ⟨x, hz⟩)
  rw [apply_eq_of_mem (A.isFunction hp) hz] at h2
  exact ZFSet.pair_mem_prod.2 ⟨h2.1, B.bounded i h2.1 h2.2⟩

/-- The order of the small product is inherited. -/
theorem le_product (hpq : (Factor.array hI₀ hT₀ hf₀).product.Le p q) :
    (Factor.array hI hT hf).product.Le p q := by
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  obtain ⟨hp, hq, hs⟩ := A.le_iff.1 hpq
  refine B.le_iff.2 ⟨h.mem_product hp, h.mem_product hq, fun i hi ↦ ?_⟩
  obtain ⟨h1, h2, h3⟩ := hs i hi
  refine ⟨h1, h.labels h2, ?_⟩
  have h4 : apply p i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hp h1).2
  have h5 : apply q i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hq hi).2
  change (Factor.poset (Factor.entry_mem hT₀ i)).Le (apply p i) (apply q i) at h3
  change (Factor.poset (Factor.entry_mem hT i)).Le (apply p i) (apply q i)
  have h6 := h.condition h2 hT₀ hT h4
  have h7 := h.condition h2 hT₀ hT h5
  obtain ⟨a, _, E, _, he, _⟩ := ZFSet.mem_pairSep.1 h4
  obtain ⟨b, _, D, hD, he', _⟩ := ZFSet.mem_pairSep.1 h5
  rw [he, he'] at h3
  rw [he] at h6 ⊢
  rw [he'] at h7 ⊢
  obtain ⟨-, -, h8, h9⟩ := Factor.le_iff.1 h3
  refine Factor.le_iff.2 ⟨h6, h7, h8, fun n hn x _ hk ↦ ?_⟩
  obtain ⟨hk', hx⟩ := h.old h2 hD hT₀ hk
  exact h.keeps h2 (h9 n hn x hx hk')

/-- The order of the small product is the restriction of the large order. -/
theorem le_product_iff (hp : p ∈ (Factor.array hI₀ hT₀ hf₀).product.P)
    (hq : q ∈ (Factor.array hI₀ hT₀ hf₀).product.P) :
    (Factor.array hI hT hf).product.Le p q ↔ (Factor.array hI₀ hT₀ hf₀).product.Le p q := by
  refine ⟨fun hpq ↦ ?_, h.le_product⟩
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  refine A.le_iff.2 ⟨hp, hq, fun i hi ↦ ?_⟩
  obtain ⟨h1, -, h3⟩ := (B.le_iff.1 hpq).2.2 i hi
  have h2 := (A.at_label hq hi).1
  refine ⟨h1, h2, ?_⟩
  have h4 : apply p i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hp h1).2
  have h5 : apply q i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hq hi).2
  change (Factor.poset (Factor.entry_mem hT i)).Le (apply p i) (apply q i) at h3
  change (Factor.poset (Factor.entry_mem hT₀ i)).Le (apply p i) (apply q i)
  obtain ⟨a, _, E, hE, he, _⟩ := ZFSet.mem_pairSep.1 h4
  obtain ⟨b, _, D, _, he', _⟩ := ZFSet.mem_pairSep.1 h5
  rw [he, he'] at h3
  rw [he] at h4 ⊢
  rw [he'] at h5 ⊢
  obtain ⟨-, -, h8, h9⟩ := Factor.le_iff.1 h3
  refine Factor.le_iff.2 ⟨h4, h5, h8, fun n hn x hx hk ↦ ?_⟩
  exact (h.old h2 hE hT₀ (h9 n hn x (h.reals hx) (h.keeps h2 hk))).1

/-- Compatibility of small conditions does not change. -/
theorem compat_product (hp : p ∈ (Factor.array hI₀ hT₀ hf₀).product.P)
    (hq : q ∈ (Factor.array hI₀ hT₀ hf₀).product.P) :
    (Factor.array hI hT hf).product.Compat p q ↔
      (Factor.array hI₀ hT₀ hf₀).product.Compat p q := by
  let A := Factor.array hI₀ hT₀ hf₀
  let B := Factor.array hI hT hf
  refine (B.compat_iff (h.mem_product hp) (h.mem_product hq)).trans (Iff.trans ?_
    (A.compat_iff hp hq).symm)
  refine forall₂_congr fun i hi ↦ forall_congr' fun hi' ↦ ?_
  have ha := (A.at_label hp hi).1
  have h1 : apply p i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hp hi).2
  have h2 : apply q i ∈ Factor.conditions V₀ (apply T₀ i) := (A.at_label hq hi').2
  have h3 := h.condition ha hT₀ hT h1
  have h4 := h.condition ha hT₀ hT h2
  change (Factor.poset (Factor.entry_mem hT i)).Compat (apply p i) (apply q i) ↔
    (Factor.poset (Factor.entry_mem hT₀ i)).Compat (apply p i) (apply q i)
  obtain ⟨a, _, E, hE, he, _⟩ := ZFSet.mem_pairSep.1 h1
  obtain ⟨b, _, D, hD, he', _⟩ := ZFSet.mem_pairSep.1 h2
  rw [he] at h1 h3 ⊢
  rw [he'] at h2 h4 ⊢
  rw [factor_compat _ h3 h4, factor_compat _ h1 h2, h.apart_iff ha hE hT₀, h.apart_iff ha hD hT₀]

end Inside

assert_standard_axioms Inside.compat_product

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Project
