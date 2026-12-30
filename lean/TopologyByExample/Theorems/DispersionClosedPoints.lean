/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Covering closed points in the presence of a countable dispersion set

In a limit point compact space each countable open cover has a finite
subfamily covering the closed points. When a countable exceptional set and
the closed points suffice to test a cover, Lindelöfness then yields a
Markov strategy in the Menger game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.DispersionCovers

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- Every countable open cover of a limit point compact space has a finite
subfamily covering all the points whose singleton is closed. -/
theorem finite_closed_points (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))
    (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ n : ℕ, ∀ x : X, IsClosed ({x} : Set X) → ∃ i ≤ n, x ∈ U i := by
  by_contra! hn
  choose f hf hm using hn
  have finite_inter (i : ℕ) : (range f ∩ U i).Finite := by
    refine ((finite_Iio i).image f).subset ?_
    rintro x ⟨⟨j, rfl⟩, hx⟩
    exact ⟨j, lt_of_not_ge fun hij ↦ hm j i hij hx, rfl⟩
  have hinf : (range f).Infinite := by
    intro hfin
    obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U ho ((subset_univ _).trans hc)
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (ht (mem_range_self (t.sup id)))
    exact hm _ i (Finset.le_sup (f := id) hi) hx
  obtain ⟨x, hx⟩ := hl _ hinf
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
  let S := (range f ∩ U i) \ {x}
  have hs : IsClosed S := by
    have he : S = ⋃ y ∈ S, ({y} : Set X) := by simp
    rw [he]
    refine ((finite_inter i).sdiff (t := {x})).isClosed_biUnion fun y hy ↦ ?_
    obtain ⟨j, rfl⟩ := hy.1.1
    exact hf j
  obtain ⟨y, ⟨⟨hy, hys⟩, hyf⟩, hne⟩ :=
    accPt_iff_nhds.mp hx _ (((ho i).sdiff hs).mem_nhds ⟨hi, fun h ↦ h.2 rfl⟩)
  exact hys ⟨⟨hyf, hy⟩, hne⟩

/-- The closed points of a Lindelöf limit point compact space can be
covered by finitely many members of any open cover of the whole space. -/
theorem bounded_closed_points [LindelofSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))
    (U : Set (Set X)) (hu : Legal .point U) :
    ∃ V ⊆ U, V.Finite ∧ ∀ x : X, IsClosed ({x} : Set X) → x ∈ ⋃₀ V := by
  have : Nonempty U := hu.1.to_subtype
  have hc : univ ⊆ ⋃ u : U, u.val := by
    intro x _
    obtain ⟨u, h, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨⟨u, h⟩, hx rfl⟩
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover
    (fun u : U ↦ u.val) (fun u ↦ hu.2.1 _ u.property) hc
  obtain ⟨n, hn⟩ := finite_closed_points hl (fun i ↦ (f i).val)
    (fun i ↦ hu.2.1 _ (f i).property) hf
  refine ⟨_, image_subset_iff.mpr (fun i _ ↦ (f i).property),
    (finite_Iic n).image (fun i ↦ (f i).val), fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := hn x hx
  exact mem_sUnion.mpr ⟨_, ⟨i, hi, rfl⟩, hxi⟩

/-- A countable set of extra points suffices for a Markov strategy if
every point specialises to a closed point or one of the extra points. -/
theorem sigmaRelative_of_exceptions [LindelofSpace X] {D : Set X} (hd : D.Countable)
    (hc : ∀ x : X, ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ D)
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : SigmaRelative X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact sigmaRelative_of_sigmaCompact
  | inr h =>
    obtain ⟨a⟩ := h
    obtain ⟨f, hf⟩ := (hd.insert a).exists_eq_range (insert_nonempty _ _)
    let A (n : ℕ) := {x : X | ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y = f n}
    refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun n U hu ↦ ?_⟩
    · obtain ⟨y, hy, h | h⟩ := hc x
      · exact mem_iUnion.mpr ⟨0, y, hy, Or.inl h⟩
      obtain ⟨n, rfl⟩ := hf.subset (mem_insert_of_mem a h)
      exact mem_iUnion.mpr ⟨n, _, hy, Or.inr rfl⟩
    obtain ⟨V, hv, hvf, hvx⟩ := bounded_closed_points hl U hu
    obtain ⟨u, huw, hun⟩ := hu.2.2.2 {f n} ⟨f n, rfl⟩
    refine ⟨insert u V, insert_subset huw hv, hvf.insert _, ?_⟩
    rintro x ⟨y, hy, he⟩
    have hmem : y ∈ ⋃₀ insert u V := by
      rw [sUnion_insert]
      exact he.elim (fun h ↦ Or.inr (hvx y h)) (fun h ↦ Or.inl (hun h))
    exact (specializes_iff_mem_closure.mpr hy).mem_open
      (isOpen_sUnion fun v h ↦ hu.2.1 v (insert_subset huw hv h)) hmem

/-- A point closure missing a dispersion set must be a singleton. -/
theorem test {D : Set X} (h : IsTotallyDisconnected Dᶜ) (x : X) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ D := by
  by_cases hd : (closure ({x} : Set X) ∩ D).Nonempty
  · obtain ⟨y, hy, hyd⟩ := hd
    exact ⟨y, hy, Or.inr hyd⟩
  have hs : closure ({x} : Set X) ⊆ Dᶜ := fun y hy hy' ↦ hd ⟨y, hy, hy'⟩
  have hx := subset_closure (mem_singleton x)
  exact ⟨x, hx, Or.inl (isClosed_of_closure_subset fun _ hy ↦
    h _ hs isPreconnected_singleton.closure hy hx)⟩

/-- Countable extent and a countable dispersion set give Lindelöfness
under the point-countable refinement hypothesis. -/
theorem lindelof [HasCountableDispersionSet X] [MetaLindelofSpace X]
    (he : ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact lindelof_of_meta_countableExtent_closedPoints hd (test ht) he

/-- A Lindelöf limit point compact space with a countable dispersion set
is σ-relatively compact. -/
theorem sigmaRelative [HasCountableDispersionSet X] [LindelofSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : SigmaRelative X := by
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact sigmaRelative_of_exceptions hd (test ht) hl

end TopologyByExample.DispersionCovers
