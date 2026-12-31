/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Regions
public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.HurewiczSelection
public import TopologyByExample.Theorems.ParacompactStrategy
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Open regions in Hurewicz spaces of second category

Suppose an open subspace of second category has a countable family
of nonempty opens refining closures of nonempty opens. Repeat one
cover per test open infinitely often. Eventual coverage at each point
yields an open region in the closures of all sufficiently late finite
selections. This rules out a system of covers each of whose finite
subunions fails to be dense on its assigned test open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples.Hurewicz

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- One nonempty open set has its closure inside the closure of a finite
subunion of each cover of the ambient space. -/
theorem finite_dense_region (h : Hurewicz X) {e : Y → X} (he : IsOpenEmbedding e)
    (hs : ¬ IsMeagre (univ : Set Y)) (hb : ChoquetSpread.Small (univ : Set Y)) :
    ∃ W : Set X, IsOpen W ∧ W.Nonempty ∧
      ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ closure W ⊆ closure (⋃₀ V) := by
  classical
  have hy : (univ : Set Y).Nonempty := by
    by_contra! ha
    exact hs (ha.symm ▸ isNowhereDense_empty.isMeagre)
  obtain ⟨B, hc, ho, hr⟩ := hb
  obtain ⟨A, ha, -⟩ := hr _ isOpen_univ hy (subset_refl _)
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨A, ha⟩
  by_contra! hn
  have bad (i : ℕ) :=
    hn (e '' b i) (he.isOpenMap _ (ho _ (mem_range_self i)).1)
      ((ho _ (mem_range_self i)).2.image e)
  choose U hu hd using bad
  let V (n : ℕ) := U n.unpair.1
  have hv (n : ℕ) : Legal .point (V n) := hu _
  have cov (n : ℕ) (x : X) : ∃ i : V n, x ∈ i.val := by
    obtain ⟨u, hm, hh⟩ := (hv n).2.2.2 {x} ⟨x, rfl⟩
    exact ⟨⟨u, hm⟩, hh rfl⟩
  obtain ⟨F, hf⟩ := h.select (fun n (i : V n) ↦ i.val)
    (fun n i ↦ (hv n).2.1 _ i.property) cov
  let R (n : ℕ) := Subtype.val '' (F n : Set (V n))
  let C (m : ℕ) := ⋂ n ≥ m, e ⁻¹' closure (⋃₀ R n)
  have hclosed (m : ℕ) : IsClosed (C m) :=
    isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure.preimage he.continuous
  apply hs
  have hnd (m : ℕ) : IsNowhereDense (C m) := by
    refine (hclosed m).isNowhereDense_iff.mpr (not_nonempty_iff_eq_empty.mp fun hne ↦ ?_)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hr _ isOpen_interior hne (subset_univ _)
    have hi' : b i ⊆ C m := hi.trans (closure_minimal interior_subset (hclosed m))
    let n := Nat.pair i m
    have hs' : R n ⊆ V n := image_subset_iff.mpr fun x _ ↦ x.property
    have he' : e '' b i ⊆ closure (⋃₀ R n) := image_subset_iff.mpr fun y hy ↦
      mem_iInter₂.mp (hi' hy) n (Nat.right_le_pair i m)
    have heq : V n = U i := by simp [V, n]
    exact hd i (R n) (hs'.trans heq.le) ((F n).finite_toSet.image _)
      (closure_minimal he' isClosed_closure)
  refine (isMeagre_iUnion fun m ↦ (hnd m).isMeagre).mono fun y _ ↦ ?_
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hf (e y))
  refine mem_iUnion.mpr ⟨m, mem_iInter₂.mpr fun n hn ↦ ?_⟩
  obtain ⟨i, hi, hy⟩ := hm n hn
  exact subset_closure (mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hy⟩)

/-- A compactness criterion for closed sets turns the region into
a compact neighbourhood. -/
theorem somewhere_of_small (h : Hurewicz X) {e : Y → X} (he : IsOpenEmbedding e)
    (hs : ¬ IsMeagre (univ : Set Y)) (hb : ChoquetSpread.Small (univ : Set Y))
    (compact : ∀ C : Set X, IsClosed C →
      (∀ U : Set (Set X), Legal .point U →
        ∃ V ⊆ U, V.Finite ∧ C ⊆ closure (⋃₀ V)) → IsCompact C) :
    ¬ NowhereLocallyCompactSpace X := by
  obtain ⟨U, ho, hn, hu⟩ := h.finite_dense_region he hs hb
  intro hc
  exact (hn.mono (interior_maximal subset_closure ho)).ne_empty
    (hc.out _ (compact (closure U) isClosed_closure hu))

private theorem small_of_pi [h : CountablePiWeight X] :
    ChoquetSpread.Small (univ : Set X) := by
  obtain ⟨D, ⟨ho, hr⟩, hc⟩ := h.out
  refine ⟨D, hc, ho, fun U hu hn _ ↦ ?_⟩
  obtain ⟨V, hv, hsub⟩ := hr U hu hn
  exact ⟨V, hv, hsub.trans subset_closure⟩

/-- Paracompactness and countable π-weight suffice. -/
theorem somewhere_pi [ParacompactSpace X] [CountablePiWeight X]
    (h : Hurewicz X) (hs : ¬ IsMeagre (univ : Set X)) :
    ¬ NowhereLocallyCompactSpace X :=
  h.somewhere_of_small IsOpenEmbedding.id hs small_of_pi
    (fun _ ↦ SatE.isCompact_of_finite_dense_of_paracompact)

/-- The collectionwise Hausdorff D-space version. -/
theorem somewhere_pi_dSpace [CollectionwiseHausdorffSpace X] [CountablePiWeight X]
    (h : Hurewicz X) (hs : ¬ IsMeagre (univ : Set X)) (hd : VanDouwenDSpace X) :
    ¬ NowhereLocallyCompactSpace X :=
  h.somewhere_of_small IsOpenEmbedding.id hs small_of_pi
    (fun _ ↦ compact_of_finite_dense hd)

end TopologyByExample.SelectionPrinciples.Hurewicz
