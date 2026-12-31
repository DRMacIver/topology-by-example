/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersLayers
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Open expansions and covering dimension of the labelled cylinder space

For a closed discrete set partitioned into countably many layers, every sequence
of open supersets of the layers has a common point. Grouping neighbourhoods or
refinements by colour turns this into three covering and separation obstructions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι] {I : Type}

open Space

/-- The open set allowing a prescribed group of colours on the closed discrete set. -/
def allowed (ι : Type) [Infinite ι] (f : ℕ → I) (i : I) : Set (Space ι) :=
  {x | x ∈ fringe ι → f (colour x) = i}

/-- The complement is a subset of the closed discrete set. -/
theorem isOpen_allowed (f : ℕ → I) (i : I) : IsOpen (allowed ι f i) := by
  refine isClosed_compl_iff.mp (closed_of_fringe fun x hx ↦ ?_)
  exact not_not.mp fun hn ↦ hx fun h ↦ (hn h).elim

/-- The allowed sets cover the space. -/
theorem iUnion_allowed (f : ℕ → I) : (⋃ i, allowed ι f i) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨f (colour x), fun _ ↦ rfl⟩

/-- Every open shrinking still has a point common to all the groups of colours. -/
theorem shrinking_inter (f : ℕ → I) {V : I → Set (Space ι)} (ho : ∀ i, IsOpen (V i))
    (hs : ∀ i, V i ⊆ allowed ι f i) (hc : (⋃ i, V i) = univ) :
    ∃ x, ∀ n, x ∈ V (f n) := by
  have hl (n : ℕ) : layer ι n ⊆ V (f n) := by
    rintro x ⟨hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    exact (hs i hi hx).symm ▸ hi
  obtain ⟨d, hd⟩ := layers_inter (fun n ↦ V (f n)) (fun n ↦ ho _) hl
  exact ⟨ordinary d, hd⟩

/-- Every finite dimension bound fails on a cover with just two more members. -/
theorem not_finiteDimensionalSpace : ¬ FiniteDimensionalSpace (Space ι) := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  let f (k : ℕ) : Fin (n + 2) := ⟨k % (n + 2), Nat.mod_lt _ (Nat.succ_pos _)⟩
  obtain ⟨V, ho, hs, hc, hcard⟩ :=
    hn (n + 2) (allowed ι f) (isOpen_allowed f) (iUnion_allowed f)
  obtain ⟨x, hx⟩ := shrinking_inter f ho hs hc
  have he : {i | x ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    have hi : f i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    exact hi ▸ hx i.val
  have hb := hcard x
  rw [he, ncard_univ, Nat.card_fin] at hb
  exact Nat.not_succ_le_self _ hb

/-- A disjoint expansion of the closed discrete set would separate the layers. -/
theorem not_collectionwiseHausdorffSpace :
    ¬ CollectionwiseHausdorffSpace (Space ι) := by
  intro h
  obtain ⟨W, ho, hw, hd⟩ :=
    h.expand _ fringe_closed_discrete.1 fringe_closed_discrete.2
  let U (n : ℕ) := ⋃ i : fringe ι, ⋃ (_ : colour i.val = n), W i
  have hu (n) : IsOpen (U n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
  have hl (n) : layer ι n ⊆ U n := fun x hx ↦ mem_iUnion₂.mpr ⟨⟨x, hx.1⟩, hx.2, hw _⟩
  obtain ⟨d, hmem⟩ := layers_inter U hu hl
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (hmem 0)
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hmem 1)
  have hne : i ≠ j := by
    rintro rfl
    exact Nat.zero_ne_one (hi.symm.trans hj)
  exact disjoint_left.mp (hd hne) hi' hj'

/-- Even the countable cover by individual colours has no point-finite open refinement. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace (Space ι) := by
  intro h
  obtain ⟨W, ho, hc, hf, hs⟩ := h.pointFinite_refinement (range (allowed ι id))
    (countable_range _) (forall_mem_range.mpr (isOpen_allowed id))
    (by rw [sUnion_range, iUnion_allowed])
  have he (w : W) : ∃ n, w.val ⊆ allowed ι id n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hs _ w.property
    exact ⟨n, hn⟩
  choose j hj using he
  let V (n : ℕ) := ⋃ w : W, ⋃ (_ : j w = n), w.val
  have hv (n) : IsOpen (V n) := isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ ho _ w.property
  have hsub (n) : V n ⊆ allowed ι id n :=
    iUnion₂_subset fun w h ↦ h ▸ hj w
  have hcov : (⋃ n, V n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ W)
    exact mem_iUnion.mpr ⟨j ⟨w, hw⟩, mem_iUnion₂.mpr ⟨⟨w, hw⟩, rfl, hx⟩⟩
  obtain ⟨x, hx⟩ := shrinking_inter id hv hsub hcov
  apply infinite_univ (α := ℕ)
  refine ((hf x).image j).subset fun n _ ↦ ?_
  obtain ⟨w, hw, hw'⟩ := mem_iUnion₂.mp (hx n)
  exact ⟨w, hw', hw⟩

end TopologyByExample.LabelledCylinders
