/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
import all TopologyByExample.Theorems.FixedMore

/-!
# Common fixed points from biconnectedness

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

variable {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X]
  [BiconnectedSpace X] [T1Space X] [Nontrivial X]

omit [PreirreducibleSpace X] [BiconnectedSpace X] in
private theorem large {S : Set X} (hd : Dense S) : ¬ S.Subsingleton := by
  intro hs
  have he : S = univ := hs.isClosed.closure_eq.symm.trans hd.closure_eq
  exact not_subsingleton X (subsingleton_univ_iff.mp (he ▸ hs))

/-- A connected subset with at least two points must contain an open set.
Otherwise its complement would be dense, hence connected as well. -/
theorem connected_interior {S : Set X} (hs : IsPreconnected S) (hn : ¬ S.Subsingleton) :
    (interior S).Nonempty := by
  refine ne_empty_iff_nonempty.mp fun he ↦ ?_
  have hd : Dense Sᶜ := dense_iff_closure_eq.mpr (by rw [closure_compl, he, compl_empty])
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs
    (isPreconnected_of_dense_of_preirreducible hd) disjoint_compl_right).elim hn (large hd)

theorem dense_interior {S : Set X} (hd : Dense S) : Dense (interior S) :=
  isOpen_interior.dense (connected_interior (isPreconnected_of_dense_of_preirreducible hd)
    (large hd))

/-- The dense sets form an ultrafilter. -/
theorem dense_filter : ∃ u : Ultrafilter X, ∀ A : Set X, A ∈ u ↔ Dense A := by
  let d : Filter X :=
    { sets := {s | Dense s}
      univ_sets := dense_univ
      sets_of_superset := fun ha h ↦ Dense.mono h ha
      inter_sets := fun ha hb ↦
        ((dense_interior ha).inter_of_isOpen_left hb isOpen_interior).mono
          (inter_subset_inter_left _ interior_subset) }
  have dec (A : Set X) : Aᶜ ∉ d ↔ A ∈ d := by
    change ¬ Dense Aᶜ ↔ Dense A
    refine ⟨fun h ↦ ?_, fun h hc ↦ ?_⟩
    · have hi : (interior A).Nonempty := ne_empty_iff_nonempty.mp fun he ↦
        h (dense_iff_closure_eq.mpr (by rw [closure_compl, he, compl_empty]))
      exact (isOpen_interior.dense hi).mono interior_subset
    obtain ⟨x, hx, hx'⟩ := hc.inter_open_nonempty _ isOpen_interior (dense_interior h).nonempty
    exact hx' (interior_subset hx)
  exact ⟨Ultrafilter.ofComplNotMemIff d dec, fun _ ↦ Iff.rfl⟩

/-- Every nonconstant continuous self-map preserves the dense-set
ultrafilter under inverse images. -/
theorem pulls_dense {f : X → X} (hf : Continuous f) (hn : ¬ (range f).Subsingleton)
    {A : Set X} (ha : Dense A) : Dense (f ⁻¹' A) := by
  have hd : Dense (range f) :=
    (isOpen_interior.dense (connected_interior (isPreconnected_range hf) hn)).mono
      interior_subset
  obtain ⟨_, hx, x, rfl⟩ := hd.inter_open_nonempty _ isOpen_interior (dense_interior ha).nonempty
  exact ((isOpen_interior.preimage hf).dense ⟨x, hx⟩).mono (preimage_mono interior_subset)

theorem dense_fixed {f : X → X} (hf : Continuous f) (hn : ¬ (range f).Subsingleton) :
    Dense {x | f x = x} := by
  classical
  choose y hy using (fun x : X ↦ exists_ne x)
  let g (x : X) := if f x = x then y x else f x
  have hg (x : X) : g x ≠ x := by
    dsimp only [g]
    split <;> first | assumption | exact hy _
  obtain ⟨c, hc⟩ := UltrafilterTopology.exists_coloring hg
  obtain ⟨u, hu⟩ := dense_filter (X := X)
  obtain ⟨a, ha⟩ := (Ultrafilter.eventually_exists_iff (f := u)
    (P := fun a x ↦ c x = a)).mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)
  let A := {x | c x = a}
  have hA : Dense A := (hu A).mp ha
  have hB := (hu _).mpr (pulls_dense hf hn hA)
  refine (hu _).mp (mem_of_superset (inter_mem ((hu A).mpr hA) hB) ?_)
  rintro x ⟨hx, hx'⟩
  by_contra h
  apply hc x
  rw [show g x = f x from ite_eq_right h]
  exact Eq.trans hx' (Eq.symm hx)

/-- Every finite family of nonconstant continuous self-maps fixes a
common open dense set pointwise. -/
theorem common_fixed {ι : Type*} [Finite ι] {f : ι → X → X}
    (hf : ∀ i, Continuous (f i)) (hn : ∀ i, ¬ (range (f i)).Subsingleton) :
    Dense (interior {x | ∀ i, f i x = x}) := by
  obtain ⟨u, hu⟩ := dense_filter (X := X)
  apply dense_interior
  apply (hu _).mp
  rw [ofPred_forall]
  exact iInter_mem.mpr fun i ↦ (hu _).mpr (dense_fixed (hf i) (hn i))

omit [Nontrivial X] in
theorem biconnected_fixed [Nonempty X] : FixedPointProperty X := by
  constructor
  intro f hf
  obtain ⟨x⟩ := ‹Nonempty X›
  by_cases hn : (range f).Subsingleton
  · exact ⟨f x, hn (mem_range_self _) (mem_range_self _)⟩
  have : Nontrivial X := by
    by_contra! hs
    exact hn (fun _ _ _ _ ↦ Subsingleton.elim _ _)
  exact (dense_fixed hf hn).nonempty

end TopologyByExample.CantorUltrafilter
