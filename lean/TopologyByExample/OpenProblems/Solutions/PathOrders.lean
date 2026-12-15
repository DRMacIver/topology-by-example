/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ContractibleOrder
import TopologyByExample.Theorems.LocallyConnectedOrder
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.WeightConstructions

/-!
# Size bounds and local properties of linearly ordered spaces

In an order topology, a path joining two endpoints covers the interval
between them. Thus each bounded interval has cardinality at most continuum
and cannot contain uncountably many pairwise disjoint nonempty open sets.

If no family indexed by the reals is cofinal we can recursively choose a strictly
increasing sequence of continuum many disjoint open intervals and still
bound them all above. This contradicts the second observation. Applying the
same argument to the reversed order bounds the cardinality of the space,
and hence its weight.

The local compactness and first countability consequences use the existing
theorems on locally connected and path-connected orders.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.PathOrders

open FrontierMined

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

private theorem cofinal [PathPreconnectedSpace X] (a : X) :
    ∃ f : ℝ → X, ∀ x, ∃ i, x ≤ f i := by
  classical
  by_contra! h
  choose bound hb using h
  let next (x : X) := bound (fun _ ↦ x)
  have hn (x : X) : x < next x := hb (fun _ ↦ x) 0
  let step (i : ℝ) (F : ∀ j, WellOrderingRel j i → X) :=
    bound (fun j ↦ if hji : WellOrderingRel j i then next (next (F j hji)) else a)
  have wf : WellFounded (WellOrderingRel : ℝ → ℝ → Prop) := WellOrderingRel.isWellOrder.wf
  let f := wf.fix (C := fun _ ↦ X) step
  have hstart (i) : a < f i := by
    have hs := hb (fun j ↦ if _ : WellOrderingRel j i then next (next (f j)) else a) i
    rw [show f i = step i (fun j _ ↦ f j) from wf.fix_eq step i]
    simpa [step, wf.irrefl.irrefl i] using hs
  have hinc (i j) (hij : WellOrderingRel i j) : next (next (f i)) < f j := by
    have hs := hb (fun k ↦ if _ : WellOrderingRel k j then next (next (f k)) else a) i
    rw [show f j = step j (fun k _ ↦ f k) from wf.fix_eq step j]
    simpa [step, hij] using hs
  let b := bound (fun i ↦ next (next (f i)))
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  obtain ⟨D, hc, hd⟩ := exists_countable_dense I
  have hit (i) : ∃ t : D, p t ∈ Ioo (f i) (next (next (f i))) := by
    obtain ⟨t, ht⟩ := hp (show next (f i) ∈ Icc a b from
      ⟨((hstart i).trans (hn _)).le, ((hn _).trans (hb (fun k ↦ next (next (f k))) i)).le⟩)
    obtain ⟨s, hs, hsd⟩ := hd.inter_open_nonempty _
      ((isOpen_Ioo (a := f i) (b := next (next (f i)))).preimage p.continuous)
      ⟨t, by rw [mem_preimage, ht]; exact ⟨hn _, hn _⟩⟩
    exact ⟨⟨s, hsd⟩, hs⟩
  choose t ht using hit
  have hne (i j) (hij : WellOrderingRel i j) : t i ≠ t j :=
    fun h ↦ (((ht i).2.trans (hinc i j hij)).trans (ht j).1).ne (by rw [h])
  have hi : Function.Injective t := fun i j hij ↦
    Std.Trichotomous.trichotomous (r := WellOrderingRel) i j
      (fun h ↦ hne i j h hij) (fun h ↦ hne j i h hij.symm)
  have : Countable D := hc
  exact not_countable (Function.Injective.countable hi)

private theorem interval_size [PathPreconnectedSpace X] (a b : X) : #(Icc a b) ≤ 𝔠 := by
  obtain ⟨p⟩ := PathPreconnectedSpace.joined a b
  have hp : Icc a b ⊆ range p :=
    (isPreconnected_range p.continuous).Icc_subset ⟨0, p.source⟩ ⟨1, p.target⟩
  exact (mk_le_mk_of_subset hp).trans (mk_range_le.trans
    ((mk_subtype_le _).trans mk_real.le))

private theorem union_size {X : Type} (S : ℝ × ℝ → Set X) (hs : ∀ i, #(S i) ≤ 𝔠) :
    #(⋃ i, S i) ≤ 𝔠 := by
  have hr : #(ℝ × ℝ) = 𝔠 := by
    rw [mk_prod, mk_real, lift_id, mul_eq_self aleph0_le_continuum]
  refine (mk_iUnion_le S).trans ?_
  rw [hr]
  have hk : (⨆ i, #(S i)) ≤ 𝔠 := ciSup_le hs
  exact (mul_le_mul' le_rfl hk).trans (mul_eq_self aleph0_le_continuum).le

private theorem card [PathPreconnectedSpace X] : #X ≤ 𝔠 := by
  rcases isEmpty_or_nonempty X with h | ⟨⟨a⟩⟩
  · simp
  obtain ⟨f, hf⟩ := cofinal a
  have : PathPreconnectedSpace Xᵒᵈ := (inferInstance : PathPreconnectedSpace X)
  obtain ⟨g, hg⟩ := cofinal (OrderDual.toDual a)
  let S (p : ℝ × ℝ) := Icc (OrderDual.ofDual (g p.1)) (f p.2)
  have hc : (⋃ p, S p) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hg (OrderDual.toDual x)
    obtain ⟨j, hj⟩ := hf x
    exact mem_iUnion.mpr ⟨(i, j), hi, hj⟩
  rw [← mk_univ, ← hc]
  exact union_size S fun p ↦ interval_size (OrderDual.ofDual (g p.1)) (f p.2)

private theorem weight (h : #X ≤ 𝔠) : WeightAtMostContinuum X :=
  ⟨ClopenPatterns.WeightAtMost.order aleph0_le_continuum h⟩

public section

/-- Locally connected orders are locally compact Hausdorff and hence locally relatively compact. -/
theorem op7361 : ¬Curated100Frontier7361 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are locally compact. -/
theorem op7411 : ¬Curated100Frontier7411 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are Baire. -/
theorem op7504 : ¬Curated100Frontier7504 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Simply connected orders are first countable and hence sequential. -/
theorem op7700 : ¬Curated100Frontier7700 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  have : FirstCountableTopology Y := firstCountableTopology_of_pathPreconnected_orderTopology
  exact h inferInstance

/-- The fixed point property implies preconnectedness and hence the Baire property in orders. -/
theorem op7955 : ¬Curated100Frontier7955 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : PreconnectedSpace Y := PolishSpaces.fixedPointProperty_preconnected
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Locally connected orders are Baire. -/
theorem op8447 : ¬Curated100Frontier8447 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_locallyConnectedSpace_orderTopology
  exact h inferInstance

/-- Preconnected orders are Baire. -/
theorem op8470 : ¬Curated100Frontier8470 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  have : LocallyCompactSpace Y := locallyCompactSpace_of_preconnectedSpace_orderTopology
  exact h inferInstance

/-- Arc-connected orders have weight at most continuum. -/
theorem op9552 : ¬Curated100Frontier9552 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (weight card)

/-- Simply connected orders have cardinality at most continuum. -/
theorem op9630 : ¬Curated100Frontier9630 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (card.trans (cantor _).le)

/-- Arc-connected orders have cardinality at most continuum. -/
theorem op9673 : ¬Curated100Frontier9673 := by
  rintro ⟨Y, _, _, ⟨o, ho⟩, h⟩
  exact h (card.trans (cantor _).le)

/-- Orders of size continuum have weight at most continuum. -/
theorem op9786 : ¬Curated100Frontier9786 := by
  rintro ⟨Y, _, he, ⟨o, ho⟩, h⟩
  exact h (weight he.le)

/-- Simply connected orders have weight at most continuum. -/
theorem op10105 : ¬Curated100Frontier10105 := by
  rintro ⟨Y, _, ⟨o, ho⟩, _, h⟩
  have : PathPreconnectedSpace Y := ⟨PathConnectedSpace.joined⟩
  exact h (weight card)

end

end TopologyByExample.OpenProblems.Solutions.PathOrders
