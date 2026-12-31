/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinRecursion
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Data.Nat.Nth

/-!
# An open subspace of βℕ from a Luzin family

Retain all principal ultrafilters and all those containing a trace of the
Luzin family with separated initial segments. Partitioners for countable
subfamilies put each countable closed set in a clopen Lindelöf subspace,
giving pseudonormality. Choosing a free ultrafilter on each trace exhibits
an uncountable closed discrete set. The resulting separable, locally compact,
extremally disconnected Hausdorff space is not collectionwise Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinUltrafilters

/-- The same almost disjoint family as for the Luzin Ψ-space. -/
noncomputable abbrev traces := LuzinTraces.exampleFamily.data

/-- The principal points and all ultrafilters containing a trace. -/
def domain : Set (Ultrafilter ℕ) :=
  range pure ∪ {p | ∃ i, traces.trace i ∈ p}

/-- The subspace of βℕ supported by the traces and the principals. -/
abbrev Space := ↥domain

/-- The principal point determined by a natural number. -/
def dot (n : ℕ) : Space := ⟨pure n, Or.inl (mem_range_self n)⟩

instance : Nontrivial Space :=
  ⟨dot 0, dot 1, fun h ↦ zero_ne_one (Ultrafilter.pure_injective (congrArg Subtype.val h))⟩

private theorem isOpen_pure (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  convert ultrafilter_isOpen_basic ({n} : Set ℕ) using 1
  ext p
  exact ⟨fun h ↦ by rw [mem_singleton_iff.mp h]; exact Ultrafilter.mem_pure.mpr rfl,
    fun h ↦ Ultrafilter.eq_of_le (Filter.le_pure_iff.mpr h)⟩

theorem isOpen_domain : IsOpen domain := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro p (⟨n, rfl⟩ | ⟨i, hi⟩)
  · exact ⟨_, singleton_subset_iff.mpr (Or.inl (mem_range_self n)), isOpen_pure n, rfl⟩
  exact ⟨_, fun _ h ↦ Or.inr ⟨i, h⟩, ultrafilter_isOpen_basic (traces.trace i), hi⟩

instance : LocallyCompactSpace Space := isOpen_domain.locallyCompactSpace

instance : ExtremallyDisconnected Space := by
  have := StoneCechNaturals.extremallyDisconnected
  exact ExtremallyDisconnected.of_isOpenEmbedding isOpen_domain.isOpenEmbedding_subtypeVal

theorem isOpen_dot (n : ℕ) : IsOpen ({dot n} : Set Space) := by
  convert (isOpen_pure n).preimage (continuous_subtypeVal (p := (· ∈ domain))) using 1
  ext p
  exact Subtype.ext_iff

theorem dense_dot : DenseRange dot := by
  intro p
  apply closure_subtype.mpr
  rw [← range_comp]
  exact denseRange_pure p.val

instance : SeparableSpace Space := dense_dot.separableSpace continuous_of_discreteTopology

theorem denseIsolatedPoints : DenseIsolatedPoints Space :=
  Dense.mono (range_subset_iff.mpr isOpen_dot) dense_dot

/-- A basic clopen set restricted to the subspace. -/
def piece (B : Set ℕ) : Set Space := {p | B ∈ p.val}

theorem isClopen_piece (B : Set ℕ) : IsClopen (piece B) :=
  (show IsClopen {p : Ultrafilter ℕ | B ∈ p} from
    ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩).preimage continuous_subtypeVal

/-- Enumerating a trace induces an embedding onto its entire clopen piece. -/
theorem trace_embedding (i : LuzinTraces.I) :
    ∃ g : Ultrafilter ℕ → Space, IsEmbedding g ∧ range g = piece (traces.trace i) := by
  let e := Nat.nth (· ∈ traces.trace i)
  have he : Function.Injective e := Nat.nth_injective (traces.infinite i)
  have hr : range e = traces.trace i := Nat.range_nth_of_infinite (traces.infinite i)
  have ht (p : Ultrafilter ℕ) : traces.trace i ∈ p.map e := by
    rw [← hr]
    exact Filter.range_mem_map
  let g (p : Ultrafilter ℕ) : Space := ⟨p.map e, Or.inr ⟨i, ht p⟩⟩
  have hc : Continuous (Ultrafilter.map e) := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨s, rfl⟩
    exact ultrafilter_isOpen_basic (e ⁻¹' s)
  have hi : Function.Injective g := fun _ _ h ↦ Ultrafilter.coe_injective
    (Filter.map_injective he (congrArg (fun p : Space ↦ (p.val : Filter ℕ)) h))
  have hg : Continuous g := hc.subtype_mk _
  refine ⟨g, (hg.isClosedEmbedding hi).isEmbedding,
    Subset.antisymm (range_subset_iff.mpr ht) fun p hp ↦ ?_⟩
  have hp' : range e ∈ p.val := hr.symm ▸ (show traces.trace i ∈ p.val from hp)
  exact ⟨p.val.comap he hp', Subtype.ext (Ultrafilter.coe_injective
    (Filter.map_comap_of_mem hp'))⟩

instance : ContainsBetaNat Space := by
  obtain ⟨g, hg, -⟩ := trace_embedding (Classical.arbitrary LuzinTraces.I)
  exact ⟨g, hg⟩

/-- Each trace brings its whole compact clopen piece into the subspace. -/
theorem isCompact_trace (i : LuzinTraces.I) : IsCompact (piece (traces.trace i)) := by
  obtain ⟨g, hg, he⟩ := trace_embedding i
  rw [← he]
  exact isCompact_range hg.continuous

private theorem contains_trace {p : Space} (hp : p ∉ range dot) :
    ∃ i, traces.trace i ∈ p.val := by
  rcases p.property with ⟨n, hn⟩ | h
  · exact (hp ⟨n, Subtype.ext hn⟩).elim
  exact h

private theorem avoids_finite {p : Space} (hp : p ∉ range dot)
    {A : Set ℕ} (ha : A.Finite) : A ∉ p.val := by
  intro h
  obtain ⟨n, -, hn⟩ := Ultrafilter.eq_pure_of_finite_mem ha h
  exact hp ⟨n, Subtype.ext hn.symm⟩

/-- A partitioner puts any countable set of free ultrafilters in a clopen set
covered by the principal points and countably many compact trace pieces. -/
theorem clopen_lindelof_of_free {R : Set Space} (hc : R.Countable)
    (hr : ∀ p ∈ R, p ∉ range dot) :
    ∃ B : Set ℕ, R ⊆ piece B ∧ IsLindelof (piece B) := by
  choose i hi using fun p : R ↦ contains_trace (hr p p.property)
  have := hc.to_subtype
  obtain ⟨B, hB, hB'⟩ := LuzinTraces.exampleFamily.countablySeparated _ (countable_range i)
  refine ⟨B, fun p hp ↦ ?_, ?_⟩
  · by_contra h
    let q : R := ⟨p, hp⟩
    exact avoids_finite (hr p hp) (hB _ (mem_range_self q))
      (inter_mem (hi q) (Ultrafilter.compl_mem_iff_notMem.mpr h))
  have hL : IsLindelof (⋃ j ∈ range i, piece (traces.trace j)) :=
    (countable_range i).isLindelof_biUnion fun j _ ↦ (isCompact_trace j).isLindelof
  apply ((countable_range dot).isLindelof.union hL).of_isClosed_subset (isClopen_piece B).1
  intro p hp
  by_cases h : p ∈ range dot
  · exact Or.inl h
  obtain ⟨j, hj⟩ := contains_trace h
  have he : j ∈ range i := by_contra fun hn ↦ avoids_finite h (hB' j hn) (inter_mem hj hp)
  exact Or.inr (mem_iUnion₂.mpr ⟨j, he, hj⟩)

/-- The closure of the principal part of a countable closed set is clopen
and still countable. Add it to the clopen neighbourhood of the remainder. -/
theorem clopen_lindelof_of_countable_closed {C : Set Space} (hc : C.Countable)
    (hC : IsClosed C) : ∃ H : Set Space, IsClopen H ∧ IsLindelof H ∧ C ⊆ H := by
  let L := closure (C ∩ range dot)
  have hl : L ⊆ C := closure_minimal inter_subset_left hC
  have ho : IsOpen (C ∩ range dot) := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro _ ⟨hp, n, rfl⟩
    exact ⟨_, singleton_subset_iff.mpr ⟨hp, mem_range_self n⟩, isOpen_dot n, rfl⟩
  have hL : IsClopen L := ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ ho⟩
  obtain ⟨B, hb, hB⟩ := clopen_lindelof_of_free (hc.mono (sdiff_subset (t := L)))
    (fun _ hp hd ↦ hp.2 (subset_closure ⟨hp.1, hd⟩))
  refine ⟨L ∪ piece B, hL.union (isClopen_piece B), (hc.mono hl).isLindelof.union hB, ?_⟩
  exact fun _ hp ↦ or_iff_not_imp_left.mpr fun hn ↦ hb ⟨hp, hn⟩

instance : PseudonormalSpace Space where
  out C D hc hC hD hd := by
    obtain ⟨H, hh, hl, hs⟩ := clopen_lindelof_of_countable_closed hc hC
    have : LindelofSpace H := isLindelof_iff_lindelofSpace.mp hl
    obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation
      (hC.preimage (continuous_subtypeVal (p := (· ∈ H)))) (hD.preimage continuous_subtypeVal)
      (hd.preimage _)
    refine ⟨Subtype.val '' U, Subtype.val '' V ∪ Hᶜ, hh.2.isOpenMap_subtypeVal _ hu,
      (hh.2.isOpenMap_subtypeVal _ hv).union hh.1.isOpen_compl,
      fun p hp ↦ ⟨⟨p, hs hp⟩, hU hp, rfl⟩, fun p hp ↦ ?_, disjoint_left.mpr ?_⟩
    · exact or_iff_not_imp_right.mpr fun hn ↦ ⟨⟨p, not_not.mp hn⟩, hV hp, rfl⟩
    rintro _ ⟨p, hp, rfl⟩ (⟨q, hq, he⟩ | hn)
    · exact disjoint_left.mp hd' hp (Subtype.ext he ▸ hq)
    exact hn p.property

private theorem exists_free (i : LuzinTraces.I) :
    ∃ p : Space, p ∉ range dot ∧ traces.trace i ∈ p.val := by
  have := (traces.infinite i).cofinite_inf_principal_neBot
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 (traces.trace i))
  have hu : traces.trace i ∈ u := Ultrafilter.of_le _ (mem_inf_of_right (mem_principal_self _))
  refine ⟨⟨u, Or.inr ⟨i, hu⟩⟩, ?_, hu⟩
  rintro ⟨n, hn⟩
  have he : (pure n : Ultrafilter ℕ) = u := congrArg Subtype.val hn
  have h : ({n} : Set ℕ)ᶜ ∈ u :=
    Ultrafilter.of_le _ (mem_inf_of_left (finite_singleton n).compl_mem_cofinite)
  rw [← he] at h
  exact (Ultrafilter.mem_pure.mp h) rfl

/-- One free ultrafilter on each trace gives an uncountable closed discrete set. -/
theorem exists_uncountable_closed_discrete :
    ∃ D : Set Space, ¬D.Countable ∧ IsClosed D ∧ IsDiscrete D := by
  choose t ht hm using exists_free
  have only (i j) (h : traces.trace j ∈ (t i).val) : i = j :=
    by_contra fun hn ↦ avoids_finite (ht i) (traces.finite hn) (inter_mem (hm i) h)
  have hinj : Function.Injective t := by
    intro i j h
    exact only i j (by rw [h]; exact hm j)
  refine ⟨range t, fun hc ↦ ?_, isClosed_and_isDiscrete_iff_forall_not_accPt.mpr ?_⟩
  · obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable (hc.preimage hinj)
    exact lt_irrefl i (hi (mem_range_self i))
  intro p hp
  by_cases h : p ∈ range dot
  · obtain ⟨n, rfl⟩ := h
    obtain ⟨_, ⟨he, -⟩, hne⟩ := accPt_iff_nhds.mp hp _ ((isOpen_dot n).mem_nhds rfl)
    exact hne he
  obtain ⟨i, hi⟩ := contains_trace h
  have hc : IsClosed ({t i} \ {p} : Set Space) :=
    ((finite_singleton (t i)).subset sdiff_subset).isClosed
  have ho := (isClopen_piece (traces.trace i)).2.inter hc.isOpen_compl
  obtain ⟨_, ⟨⟨hv, hn⟩, j, rfl⟩, he⟩ := accPt_iff_nhds.mp hp _
    (ho.mem_nhds ⟨hi, fun h' ↦ h'.2 rfl⟩)
  exact hn ⟨congrArg t (only j i hv), he⟩

theorem not_countableExtent :
    ¬ ∀ D : Set Space, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  intro h
  obtain ⟨D, hd, hD⟩ := exists_uncountable_closed_discrete
  obtain ⟨x, hx⟩ := h D hd
  exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp hD x hx

theorem not_collectionwiseHausdorff : ¬ CollectionwiseHausdorffSpace Space := by
  intro h
  exact not_countableExtent
    (countableExtent_of_collectionwiseHausdorff countableChainCondition_of_separableSpace)

end TopologyByExample.LuzinUltrafilters
