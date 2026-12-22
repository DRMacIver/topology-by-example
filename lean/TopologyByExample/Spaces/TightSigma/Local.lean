/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TightSigma.Base
public import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.Separable

/-!
# Local connectedness of the sigma product with one possible exceptional coordinate

In a basic cylinder with interval sides take a point which avoids all cuts.
Its connected component contains all points obtained by finitely many
coordinate changes which still avoid the cuts. Indeed one can vary one
coordinate through an interval at a time. That coordinate is the only
possible exception while it is being varied. The component is dense in
the cylinder, so the whole cylinder is connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.TightSigma

private def band (V : ℝ → Set ℝ) : Set (ℝ → ℝ) :=
  {f | (support f).Countable ∧ {i | f i ∈ cuts}.Subsingleton ∧ ∀ i, f i ∈ V i}

private def avoids (V : ℝ → Set ℝ) (f : ℝ → ℝ) : Prop :=
  ∀ i, f i ∈ V i ∧ f i ∉ cuts

variable {V : ℝ → Set ℝ} {f g : ℝ → ℝ}

private theorem avoids.mem_band (hf : avoids V f) (hs : (support f).Countable) :
    f ∈ band V :=
  ⟨hs, fun {i} hi ↦ ((hf i).2 hi).elim, fun i ↦ (hf i).1⟩

private theorem change (hf : avoids V f) (hs : (support f).Countable) (i : ℝ)
    (hc : IsPreconnected (V i)) {t : ℝ} (ht : t ∈ V i) :
    update f i t ∈ connectedComponentIn (band V) f := by
  have sub : update f i '' V i ⊆ band V := by
    rintro _ ⟨s, h, rfl⟩
    refine ⟨(hs.insert i).mono ?_, ?_, ?_⟩
    · intro j hj
      by_cases e : j = i
      · exact Or.inl e
      · exact Or.inr (fun hz ↦ hj ((update_of_ne e _ _).trans hz))
    · have hsub : {j | update f i s j ∈ cuts} ⊆ {i} := by
        intro j hj
        by_contra hne
        exact (hf j).2 ((update_of_ne hne s f) ▸ (show update f i s j ∈ cuts from hj))
      exact subsingleton_singleton.anti hsub
    · intro j
      by_cases e : j = i
      · rw [e, update_self]
        exact h
      · rw [update_of_ne e]
        exact (hf j).1
  have hi : IsPreconnected (update f i '' V i) :=
    hc.image _ (Continuous.update (A := fun _ : ℝ ↦ ℝ) (f := fun _ : ℝ ↦ f)
      continuous_const i continuous_id).continuousOn
  exact hi.subset_connectedComponentIn ⟨_, (hf i).1, update_eq_self _ _⟩ sub
    (mem_image_of_mem _ ht)

private theorem finite_changes (hf : avoids V f) (hs : (support f).Countable)
    (hg : avoids V g) (hc : ∀ i, IsPreconnected (V i)) (I : Finset ℝ) :
    I.piecewise g f ∈ connectedComponentIn (band V) f := by
  induction I using Finset.induction_on with
  | empty =>
    rw [Finset.piecewise_empty]
    exact mem_connectedComponentIn (hf.mem_band hs)
  | insert i I _ ih =>
    have h : avoids V (I.piecewise g f) := by
      intro j
      by_cases hj : j ∈ I
      · rw [Finset.piecewise_eq_of_mem _ _ _ hj]
        exact hg j
      · rw [Finset.piecewise_eq_of_notMem _ _ _ hj]
        exact hf j
    have hcount : (support (I.piecewise g f)).Countable :=
      (connectedComponentIn_subset _ _ ih).1
    rw [Finset.piecewise_insert, connectedComponentIn_eq ih]
    exact change h hcount i (hc i) (hg i).1

private theorem band_connected (hf : avoids V f) (hs : (support f).Countable)
    (ho : ∀ i, IsOpen (V i)) (hc : ∀ i, IsPreconnected (V i)) :
    IsPreconnected (band V) := by
  apply isPreconnected_connectedComponentIn.subset_closure
    (connectedComponentIn_subset (band V) f)
  intro x hx
  rw [mem_closure_iff]
  intro U hu hxu
  obtain ⟨I, A, ha, hsub⟩ := isOpen_pi_iff.mp hu x hxu
  have h (i : ℝ) : ∃ t ∈ V i, t ∉ cuts ∧ (i ∈ I → t ∈ A i) := by
    by_cases hi : i ∈ I
    · obtain ⟨t, ht, hv, hu'⟩ := (countable_cuts.dense_compl ℝ).exists_mem_open
        ((ho i).inter (ha i hi).1) ⟨x i, hx.2.2 i, (ha i hi).2⟩
      exact ⟨t, hv, ht, fun _ ↦ hu'⟩
    · exact ⟨f i, (hf i).1, (hf i).2, fun h ↦ (hi h).elim⟩
  choose g hg hcut hmem using h
  refine ⟨I.piecewise g f, hsub ?_, finite_changes hf hs (fun i ↦ ⟨hg i, hcut i⟩) hc I⟩
  intro i hi
  rw [Finset.piecewise_eq_of_mem _ _ _ hi]
  exact hmem i hi

private theorem cylinder_connected (I : Finset ℝ) (ho : ∀ i, IsOpen (V i))
    (hc : ∀ i, IsPreconnected (V i)) (hn : ∀ i, (V i).Nonempty)
    (hout : ∀ i ∉ I, V i = univ) :
    IsPreconnected {x : Space | ∀ i, x.val i ∈ V i} := by
  choose g hg hmem using fun i ↦ (countable_cuts.dense_compl ℝ).exists_mem_open (ho i) (hn i)
  let f (i : ℝ) := if i ∈ I then g i else 0
  have hf : avoids V f := by
    intro i
    dsimp only [f]
    split
    · exact ⟨hmem i, hg i⟩
    · rw [hout i ‹_›]
      exact ⟨trivial, zero_notMem_cuts⟩
  have hs : (support f).Countable :=
    I.countable_toSet.mono fun i hi ↦ by
      by_contra hn
      exact hi (ite_eq_right hn)
  have hemb : IsInducing (Subtype.val : Space → ℝ → ℝ) := ⟨rfl⟩
  apply hemb.isPreconnected_image.mp
  have he : Subtype.val '' {x : Space | ∀ i, x.val i ∈ V i} = band V := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact ⟨y.property.1, y.property.2, hy⟩
    · rintro ⟨hs, hcuts, h⟩
      exact ⟨⟨x, hs, hcuts⟩, h, rfl⟩
  rw [he]
  exact band_connected hf hs ho hc

/-- Basic cylinders with interval sides have connected traces on the subspace. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr ?_
  intro x U hu
  obtain ⟨G, hsub, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨I, B, hb, hba⟩ := isOpen_pi_iff.mp ha x.val hx
  have h (i : ℝ) : ∃ V : Set ℝ, IsOpen V ∧ IsPreconnected V ∧ x.val i ∈ V ∧
      (i ∈ I → V ⊆ B i) ∧ (i ∉ I → V = univ) := by
    by_cases hi : i ∈ I
    · obtain ⟨V, hv, hc, hx', hs⟩ :=
        exists_isOpen_ordConnected_mem_subset (hb i hi).1 (hb i hi).2
      exact ⟨V, hv, hc.isPreconnected, hx', fun _ ↦ hs, fun hn ↦ (hn hi).elim⟩
    · exact ⟨univ, isOpen_univ, isPreconnected_univ, trivial, fun h ↦ (hi h).elim,
        fun _ ↦ rfl⟩
  choose V hv hc hm hs hout using h
  refine ⟨_, ?_, cylinder_connected I hv hc (fun i ↦ ⟨_, hm i⟩) hout, ?_⟩
  · have hn : (Subtype.val : Space → (ℝ → ℝ)) ⁻¹' ((I : Set ℝ).pi V) ∈ 𝓝 x :=
      ((isOpen_set_pi I.finite_toSet (fun i _ ↦ hv i)).preimage continuous_subtypeVal).mem_nhds
        (fun i _ ↦ hm i)
    refine Filter.mem_of_superset hn fun y hy i ↦ ?_
    by_cases hi : i ∈ I
    · exact hy i hi
    · rw [hout i hi]
      trivial
  · exact fun y hy ↦ hsub (hba fun i hi ↦ hs i hi (hy i))

end TopologyByExample.TightSigma
