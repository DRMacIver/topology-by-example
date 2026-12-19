/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FreeLindelofWords
public import TopologyByExample.Theorems.OmegaSelectionPowers
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger and Rothberger selection by tuples of signed words

A finite tuple of words has a list of signs for each coordinate. Holding
the lists fixed gives a continuous map from a finite power. These countably
many images cover the corresponding power of the generated group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {r : Size}

private theorem select_range {f : X → Y} (hf : Continuous f) (h : Wins .point r .sequence X)
    (U : ℕ → Set (Set Y)) (hu : ∀ n, Legal .point (U n)) :
    ∃ V : ℕ → Set (Set Y), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧
      ∀ x, ∃ n, ∃ v ∈ V n, f x ∈ v := by
  have hp (n : ℕ) : Legal .point (Set.preimage f '' U n) := by
    refine ⟨(hu n).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨u, hm, rfl⟩
      exact ((hu n).2.1 u hm).preimage hf
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hm, hs⟩ := (hu n).2.2.2 {f x} ⟨f x, rfl⟩
    exact ⟨_, mem_image_of_mem _ hm, singleton_subset_iff.mpr (hs rfl)⟩
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hsize, hcov⟩ := hF _ hp
  choose V hv ha he using fun n ↦ (hsize n).2.relate (fun w v ↦ f ⁻¹' v = w)
    (t := U n) (fun _ hm ↦ (hsize n).1 hm)
  refine ⟨V, fun n ↦ ⟨hv n, ha n⟩, fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := hcov {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  obtain ⟨v, hm, rfl⟩ := he n w hn
  exact ⟨n, v, hm, hx rfl⟩

/-- Menger and Rothberger selection pass to countable unions of continuous images. -/
theorem point_selection_of_iUnion_range {I : Type*} [Countable I] [Nonempty I]
    {A : I → Type*} [∀ i, TopologicalSpace (A i)] (f : ∀ i, A i → Y)
    (hf : ∀ i, Continuous (f i)) (he : ⋃ i, range (f i) = univ)
    (h : ∀ i, Wins .point r .sequence (A i)) : Wins .point r .sequence Y := by
  obtain ⟨e, he'⟩ := exists_surjective_nat I
  have aux (U : ℕ → Set (Set Y)) (hu : ∀ n, Legal .point (U n)) :
      ∃ V : ℕ → Set (Set Y), (∀ n, V n ⊆ U n ∧ r.allows (V n)) ∧
        Covers .point (⋃ n, V n) := by
    choose V hv hc using fun i ↦ select_range (hf (e i)) (h (e i))
      (fun n ↦ U (Nat.pair i n)) (fun _ ↦ hu _)
    refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ ?_, ?_⟩
    · simpa only [Nat.pair_unpair] using hv n.unpair.1 n.unpair.2
    rintro _ ⟨y, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ y))
    obtain ⟨j, rfl⟩ := he' i
    obtain ⟨x, rfl⟩ := hi
    obtain ⟨k, v, hm, hx⟩ := hc j x
    exact ⟨v, mem_iUnion.mpr ⟨Nat.pair j k, by rw [Nat.unpair_pair]; exact hm⟩,
      singleton_subset_iff.mpr hx⟩
  choose! V hv using aux
  exact ⟨V, fun U W n he ↦ congrArg (fun Z ↦ V Z n) (funext fun i ↦ he i trivial), hv⟩

end TopologyByExample.CoverGames

namespace TopologyByExample.MarkovFree

open CoverGames

variable {X G : Type*} [TopologicalSpace X] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] {ι : X → G} {r : Size}

/-- If all finite powers of a generating space are Menger or Rothberger,
the same holds for the group. -/
theorem point_selection_of_fin (hgen : Subgroup.closure (range ι) = ⊤)
    (hi : Continuous ι) (h : ∀ n : ℕ, Wins .point r .sequence (Fin n → X)) :
    Wins .point r .sequence G :=
  point_selection_of_iUnion_range (wordMap ι) (continuous_wordMap hi)
    (iUnion_range_wordMap hgen) (fun b ↦ h b.length)

/-- If all finite powers of a generating space are Menger or Rothberger,
then so are all finite powers of the group. -/
theorem point_selection_power_of_fin (hgen : Subgroup.closure (range ι) = ⊤)
    (hi : Continuous ι) (h : ∀ n : ℕ, Wins .point r .sequence (Fin n → X))
    (J : Type*) [Finite J] : Wins .point r .sequence (J → G) := by
  classical
  let I (b : J → List Bool) := Σ j, Fin (b j).length
  let f (b : J → List Bool) (v : I b → X) (j : J) :=
    wordMap ι (b j) (fun k ↦ v ⟨j, k⟩)
  refine point_selection_of_iUnion_range f ?_ ?_ ?_
  · intro b
    exact continuous_pi fun j ↦ (continuous_wordMap hi (b j)).comp
      (continuous_pi fun k ↦ continuous_apply (⟨j, k⟩ : I b))
  · refine eq_univ_of_forall fun y ↦ ?_
    have hy (j : J) : ∃ b, ∃ v, wordMap ι b v = y j :=
      mem_iUnion.mp ((iUnion_range_wordMap hgen).symm.subset (mem_univ (y j)))
    choose b v hv using hy
    exact mem_iUnion.mpr ⟨b, fun p ↦ v p.1 p.2, funext hv⟩
  intro b
  let := Fintype.ofFinite (I b)
  exact (wins_iff (Homeomorph.piCongrLeft (Y := fun _ ↦ X)
    (Fintype.equivFin (I b)))).mpr (h _)

/-- ω-Menger and ω-Rothberger pass from a generating space to the group. -/
theorem omega_selection_of_omega (hgen : Subgroup.closure (range ι) = ⊤)
    (hi : Continuous ι) (h : Wins .omega r .sequence X) : Wins .omega r .sequence G :=
  omega_selection_of_fin fun _ ↦ point_selection_power_of_fin hgen hi
    (omega_selection_iff_fin.mp h) _

end TopologyByExample.MarkovFree
