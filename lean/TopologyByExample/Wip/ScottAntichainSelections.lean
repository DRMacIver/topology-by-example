/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottDenseSelection
public import TopologyByExample.Wip.ScottAntichainLayers
public import TopologyByExample.Wip.ScottAvoidCones
import TopologyByExample.Theorems.SparseTwin051

/-!
# Countable intersections on compact antichains

Transfer the selection lemma to a bounded compact antichain in a
prescribed open set. As one application, in the absence of an upper
bound for a universal sequence, the antichain can have a countable
subset that is not a relative Gδ. Another application uses lower
sets defined by ordinal ranks.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Scott6120.Antichains
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.ScottDenseLower

variable {X : Type} [TopologicalSpace X] {V K S A : Set X} {D : X → Set X}

/-- A relative Gδ containing the selected points must contain a point
meeting all the requirements. -/
theorem Hits.relative (h : Hits D K S A) (ha : A ⊆ K) (T : Set X)
    (ht : IsGδ ((Subtype.val : K → X) ⁻¹' T)) (hs : A ⊆ T) :
    ∃ y ∈ K ∩ T, ∀ x ∈ S, y ∈ D x := by
  obtain ⟨U, hu, he⟩ := ht.eq_iInter_nat
  choose W hw hw' using fun i ↦ isOpen_induced_iff.mp (hu i)
  have hm (x) (hx : x ∈ K) : x ∈ T ↔ x ∈ ⋂ i, W i := by
    change (⟨x, hx⟩ : K) ∈ (Subtype.val : K → X) ⁻¹' T ↔ _
    rw [he, mem_iInter, mem_iInter]
    exact forall_congr' fun i ↦ by rw [← hw' i]; rfl
  obtain ⟨y, hy, h⟩ := h _ (IsGδ.iInter_of_isOpen hw)
    (fun x hx ↦ (hm x (ha hx)).mp (hs hx))
  exact ⟨y, ⟨hy.1, (hm _ hy.1).mpr hy.2⟩, h⟩

variable [DSpace X] [FirstCountableTopology X] [ScottTopologySpace X] [LocallyCompactSpace X]

/-- A bounded compact antichain supporting the selection lemma. The
upper bound can be required to meet any given countable list of tests. -/
theorem antichain (hl : ∀ i, ∀ x ∈ D i, ∀ z, SpecLE z x → z ∈ D i)
    (hd : ∀ T : Set X, T.Countable → Dense {x | ∀ i ∈ T, x ∈ D i})
    (ho : IsOpen V) (hne : V.Nonempty) {F : Set X} (hf : F.Countable) :
    ∃ y ∈ V, (∀ i ∈ F, y ∈ D i) ∧ ∃ K S : Set X, IsCompact K ∧
      K ⊆ V ∩ closure {y} ∧ IsAntichain SpecLE K ∧ Selection D K S := by
  have : T0Space X := DSpace.t0
  obtain ⟨L, Y, hk, hs, hY, hr⟩ := exists_refining hl hd ho hne
  obtain ⟨z, hz⟩ := hr.nonempty
  obtain ⟨y, hy, -, hy'⟩ := hr.step z hz F hf
  let K := mins L ∩ closure {y}
  have hK : IsCompact K := (compact_mins hk).inter_right isClosed_closure
  have cover : Covers Y y K := by
    intro w hw hwy
    obtain ⟨v, hv, hvw⟩ := min_below hk (interior_subset (hY hw))
    exact ⟨v, ⟨hv, hvw.trans hwy⟩, hvw⟩
  obtain ⟨S, h⟩ := select_dense hK hr hl hy cover
  exact ⟨y, hs (interior_subset (hY hy)), hy', K, S, hK,
    fun _ hx ↦ ⟨hs hx.1.1, hx.2⟩, fun _ hx _ hy ↦ anti _ hx.1 hy.1, h⟩

/-- A compact antichain with a countable subset that fails to be a Gδ
in its subspace topology. -/
@[expose] def NonGdeltaBelow (V : Set X) (y : X) : Prop :=
  ∃ K S : Set X, IsCompact K ∧ K ⊆ V ∩ closure {y} ∧ IsAntichain SpecLE K ∧
    S.Countable ∧ S ⊆ K ∧ ¬ IsGδ ((Subtype.val : K → X) ⁻¹' S)

/-- Apply selection to the complements of upper cones. -/
theorem open_nonGdelta [IrreducibleSpace X] (htop : ¬ ∃ y : X, ∀ x, SpecLE x y)
    (ho : IsOpen V) (hne : V.Nonempty) :
    ∃ W ⊆ V, IsOpen W ∧ W.Nonempty ∧ ∀ y ∈ W, NonGdeltaBelow V y := by
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  by_contra! h
  let B := {y | ¬ NonGdeltaBelow V y}
  have hb : Dense B := by
    rw [dense_iff_inter_open]
    intro U hu hn
    obtain ⟨x, hx, hx'⟩ := h _ inter_subset_right (hu.inter ho)
      (dense_iff_inter_open.mp (ho.dense hne) U hu hn)
    exact ⟨x, hx.1, hx'⟩
  have low (x) (hx : x ∈ B) (z) (hz : SpecLE z x) : z ∈ B := by
    rintro ⟨K, S, hk, hs, h⟩
    exact hx ⟨K, S, hk, fun a ha ↦ ⟨(hs ha).1, (show SpecLE a z from (hs ha).2).trans hz⟩, h⟩
  obtain ⟨O, hw, hn, hav⟩ := avoid_cones htop hb low
  let D (i : X) := {x ∈ B | i ∈ O → ¬ SpecLE i x}
  have hl (i x) (hx : x ∈ D i) (z) (hz : SpecLE z x) : z ∈ D i :=
    ⟨low x hx.1 z hz, fun hi h ↦ hx.2 hi (h.trans hz)⟩
  have hd (T : Set X) (ht : T.Countable) : Dense {x | ∀ i ∈ T, x ∈ D i} := by
    rw [dense_iff_inter_open]
    intro U hu hne
    obtain ⟨x, hx, h⟩ := hav (T ∩ O) (ht.mono inter_subset_left) inter_subset_right
      U hu hne
    exact ⟨x, hx.1, fun i hi ↦ ⟨hx.2, fun h' ↦ h i ⟨hi, h'⟩⟩⟩
  obtain ⟨a, ha⟩ := hn
  obtain ⟨y, -, hy, K, S, hk, hs, ha', hS, -, ht, he, -⟩ :=
    antichain hl hd (hw.inter ho) (dense_iff_inter_open.mp (ho.dense hne) O hw ⟨a, ha⟩)
      (countable_singleton a)
  refine (hy a (mem_singleton _)).1 ⟨K, S, hk, fun _ h ↦ ⟨(hs h).1.2, (hs h).2⟩,
    ha', hS, ht, ?_⟩
  intro hg
  obtain ⟨x, hx, hh⟩ := he.relative ht S hg Subset.rfl
  exact (hh x hx.2).2 (hs hx.1).1.1 (specLE_refl _)

/-- Each sufficiently late term of the unbounded sequence bounds a
compact antichain with a countable subset that is not a relative Gδ. -/
theorem eventually_nonGdelta (p : ℕ → X) (hp : ∀ x, Tendsto p atTop (𝓝 x))
    (hb : ¬ ∃ z, ∀ i, SpecLE (p i) z) (hv : IsOpen V) (hne : V.Nonempty) :
    ∀ᶠ i in atTop, NonGdeltaBelow V (p i) := by
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨p 0, trivial⟩, ?_⟩
    rintro U W hu hw ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨i, h⟩ := (((hp x).eventually (hu.mem_nhds hx)).and
      ((hp y).eventually (hw.mem_nhds hy))).exists
    exact ⟨p i, trivial, h⟩
  have : IrreducibleSpace X := { isPreirreducible_univ := hi.2, toNonempty := ⟨p 0⟩ }
  have htop : ¬ ∃ z : X, ∀ y, SpecLE y z := fun ⟨z, hz⟩ ↦ hb ⟨z, fun i ↦ hz (p i)⟩
  obtain ⟨W, -, hw, ⟨x, hx⟩, h⟩ := open_nonGdelta htop hv hne
  exact ((hp x).eventually (hw.mem_nhds hx)).mono fun _ hi ↦ h _ hi

end TopologyByExample.ScottDenseLower
