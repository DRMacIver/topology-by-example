/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCell
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Sequences

/-!
# Geometry of the Bernstein cell

Each nonempty open set contains all but countably many leaves and contains a marker.
The first property makes the cell hyperconnected even after deleting countably many points.
The second lifts countable dense sets from the interval. The vertex lies in the closure
of the leaves, although no sequence of leaves converges to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCell

/-- The cell has the cardinality of its label set. -/
theorem cardinal_space : #Space = 𝔠 := by
  have hd : #D = 𝔠 := mk_unitInterval
  refine le_antisymm ?_ (hd ▸ mk_le_of_injective leaf_injective)
  let f : D ⊕ D ⊕ D → Space := Sum.elim (fun _ ↦ top) (Sum.elim leaf mark)
  have hf : Function.Surjective f := by
    rintro (_ | d | y)
    · exact ⟨.inl 0, rfl⟩
    · exact ⟨.inr (.inl d), rfl⟩
    · exact ⟨.inr (.inr y), rfl⟩
  refine (mk_le_of_surjective hf).trans_eq ?_
  rw [← add_def, ← add_def, hd, continuum_add_self, continuum_add_self]

private theorem uncountable_labels : ¬ (univ : Set D).Countable := by
  rw [not_countable_univ_iff, ← aleph0_lt_mk_iff, show #D = 𝔠 from mk_unitInterval]
  exact aleph0_lt_continuum

/-- Every nonempty open set contains a leaf with label outside a given countable set. -/
theorem exists_leaf_of_isOpen {U : Set Space} (hu : IsOpen U) (hne : U.Nonempty)
    {E : Set D} (he : E.Countable) : ∃ d ∉ E, leaf d ∈ U := by
  by_contra! h
  exact uncountable_labels ((he.union (open_leaf hu hne)).mono fun d _ ↦
    or_iff_not_imp_left.mpr (h d))

/-- Deleting countably many points leaves a hyperconnected subspace. -/
theorem isPreirreducible_compl_of_countable {S : Set Space} (hs : S.Countable) :
    IsPreirreducible Sᶜ := by
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨d, hd, hu'⟩ := exists_leaf_of_isOpen hu ⟨x, hx⟩
    ((hs.preimage leaf_injective).union (open_leaf hv ⟨y, hy⟩))
  exact ⟨leaf d, fun h ↦ hd (Or.inl h), hu', not_not.mp fun h ↦ hd (Or.inr h)⟩

instance : PreirreducibleSpace Space where
  isPreirreducible_univ := by
    simpa using isPreirreducible_compl_of_countable countable_empty

/-- No deletion of countably many points leaves a totally disconnected subspace. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  intro h
  obtain ⟨S, hs, ht⟩ := h.exists_set
  have hsub := ht _ subset_rfl (isPreirreducible_compl_of_countable hs).isPreconnected
  have hc : (univ : Set Space).Countable := by simpa using hs.union hsub.countable
  exact uncountable_labels (by simpa using hc.preimage leaf_injective)

/-- Every nonempty open set contains a marker. -/
theorem exists_mark_of_isOpen {U : Set Space} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ y, mark y ∈ U := by
  obtain ⟨d, _, hd⟩ := exists_leaf_of_isOpen hu hne countable_empty
  by_contra! h
  exact exists_tags.choose_spec _ uncountable_labels d
    ((hu.2.1 d hd).subset fun y hy ↦ ⟨hy.2, h y⟩)

/-- The leaves with labels in a dense set are dense in the cell. -/
theorem dense_leaf_image {E : Set D} (he : Dense E) : Dense (leaf '' E) := by
  refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
  obtain ⟨y, hy⟩ := exists_mark_of_isOpen hu hne
  obtain ⟨V, hv, hyv, hsub⟩ := mem_nhdsWithin.mp (hu.2.2 y hy)
  have hn : (V ∩ {y}ᶜ).Nonempty := by
    rw [inter_comm]
    exact Filter.nonempty_of_mem (inter_mem_nhdsWithin _ (hv.mem_nhds hyv))
  obtain ⟨d, hd, hde⟩ := dense_iff_inter_open.mp he _
    (hv.inter isClosed_singleton.isOpen_compl) hn
  exact ⟨leaf d, hsub hd, d, hde, rfl⟩

instance : SeparableSpace Space where
  exists_countable_dense := by
    obtain ⟨E, he, hd⟩ := exists_countable_dense D
    exact ⟨leaf '' E, he.image leaf, dense_leaf_image hd⟩

/-- The vertex cannot be the limit of a sequence of leaves. A convergent subsequence
of labels would force convergence to the marker at the limiting label. -/
theorem top_notMem_seqClosure_range_leaf : top ∉ seqClosure (range leaf) := by
  rintro ⟨u, hu, ht⟩
  choose a ha using hu
  have he : leaf ∘ a = u := funext ha
  subst u
  obtain ⟨y, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq a
  have htop := ht.comp hφ.tendsto_atTop
  have hpunct : Tendsto (a ∘ φ) atTop (𝓝[≠] y) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨hlim, ?_⟩
    have hn : ({leaf y} : Set Space)ᶜ ∈ 𝓝 top :=
      isClosed_singleton.isOpen_compl.mem_nhds (by simp)
    exact (htop.eventually hn).mono fun n h he ↦ h (congrArg leaf he)
  have hm : Tendsto ((leaf ∘ a) ∘ φ) atTop (𝓝 (mark y)) :=
    tendsto_nhds.mpr fun U hu hy ↦ hpunct (hu.2.2 y hy)
  have : UniqueSequentialLimitsSpace Space := uniqueSequentialLimitsSpace_of_kcSpace
  cases UniqueSequentialLimitsSpace.eq_of_tendsto htop hm

/-- The leaves witness the failure of the Fréchet–Urysohn property. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace Space := by
  intro h
  have hd : Dense (range leaf) := by
    simpa using dense_leaf_image (dense_univ : Dense (univ : Set D))
  exact top_notMem_seqClosure_range_leaf (h.closure_subset_seqClosure _ (hd top))

/-- Every point of the cell is an accumulation point. -/
theorem preperfect_univ : Preperfect (univ : Set Space) := by
  refine preperfect_iff_subset_derivedSet.mpr fun x _ ↦ accPt_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hsub, hv, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨d, hd, hdv⟩ := exists_leaf_of_isOpen hv ⟨x, hx⟩
    ((countable_singleton x).preimage leaf_injective)
  exact ⟨leaf d, ⟨hsub hdv, trivial⟩, hd⟩

/-- The cell itself is a nonempty preperfect set. -/
theorem not_scatteredSpace : ¬ ScatteredSpace Space := by
  intro h
  exact (show (univ : Set Space).Nonempty from ⟨top, trivial⟩).ne_empty
    (h.eq_empty_of_preperfect _ preperfect_univ)

/-- Nonempty regular open sets fill the whole cell, so cannot form a basis. -/
theorem not_semiregularSpace : ¬ SemiregularSpace Space := by
  intro h
  obtain ⟨V, hv, hx, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show leaf 0 ∈ ({top} : Set Space)ᶜ from by simp) isClosed_singleton.isOpen_compl
  have hd := ((h.isTopologicalBasis.isOpen hv).dense ⟨_, hx⟩).closure_eq
  change interior (closure V) = V at hv
  rw [hd, interior_univ] at hv
  exact hsub (hv ▸ mem_univ top) rfl

end TopologyByExample.BernsteinCell
