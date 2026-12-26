/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactCellColumns
public import TopologyByExample.Theorems.CountableRemainders
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.PointGames
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Sequences

/-!
# Properties inherited from the cells

The cells and the convergent columns test sequential closedness. The cells
alone suffice to test whether compact sets containing the tip are closed.
In the strong Choquet game the second player can move into a single cell
as soon as the first player designates any point other than the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactCellColumns

open Space CoverGames

variable {Z : Type} [TopologicalSpace Z] {e : Label → Z}

instance [SequentialSpace Z] : SequentialSpace (Space e) where
  isClosed_of_seq C hc := by
    refine isOpen_compl_iff.mp ⟨fun s ↦ ?_, fun hp g ↦ ?_⟩
    · exact (hc.preimage (continuous_pt s).seqContinuous).isClosed.isOpen_compl
    rw [eventually_atTop]
    by_contra! h
    choose f hf hf' using h
    exact hp (hc (x := mark e g ∘ f) (fun n ↦ not_not.mp (hf' n))
      ((tendsto_tip g).comp (tendsto_atTop_mono hf tendsto_id)))

instance [CompactSpace Z] : SigmaCompactSpace (Space e) := by
  have he : (univ : Set (Space e)) = ⋃ s : Slot, insert tip (range (pt s)) := by
    refine eq_univ_iff_forall.mpr ?_ |>.symm
    rintro (_ | ⟨s, z⟩)
    · exact mem_iUnion.mpr ⟨⟨0, 0⟩, mem_insert _ _⟩
    exact mem_iUnion.mpr ⟨s, mem_insert_of_mem _ (mem_range_self z)⟩
  apply isSigmaCompact_univ_iff.mp
  rw [he]
  exact isSigmaCompact_iUnion_of_isCompact _ fun s ↦ (isCompact_range (continuous_pt s)).insert _

/-- Without the tip a compact set meets only finitely many levels. -/
theorem compact_without_tip {K : Set (Space e)} (hk : IsCompact K) (hp : tip ∉ K) :
    ∃ n, K ⊆ first e n := by
  have ho (n : ℕ) : IsOpen (first e n) :=
    isOpen_biUnion fun _ _ ↦ isOpen_iUnion fun _ ↦ (isOpenEmbedding_pt _).isOpen_range
  refine hk.elim_directed_cover _ ho (fun x hx ↦ ?_)
    (directed_of_isDirected_le fun _ _ h ↦ biUnion_subset_biUnion_left (Iio_subset_Iio h))
  cases x with
  | tip => exact (hp hx).elim
  | pt s z => exact mem_iUnion.mpr ⟨s.1 + 1, mem_first.mpr s.1.lt_succ_self⟩

instance [KCSpace Z] : KCSpace (Space e) where
  isClosed_of_isCompact K hk := by
    refine isOpen_compl_iff.mp ⟨fun s ↦ ?_, fun hp g ↦ ?_⟩
    · exact (KCSpace.isClosed_of_isCompact _
        ((isClosedEmbedding_pt s).isCompact_preimage hk)).isOpen_compl
    obtain ⟨m, hm⟩ := compact_without_tip hk hp
    filter_upwards [eventually_ge_atTop m] with n hn
    exact fun h ↦ hn.not_gt (mem_first.mp (hm h))

/-- A countable family of cells and one extra point suffice for single
selections from ω-covers when each cell has two stages of countable remainders. -/
theorem omegaRothberger (h : TwoRemainders (univ : Set Z)) :
    Wins .omega .one .sequence (Space e) := by
  let A : Option Slot → Set (Space e)
    | none => {tip}
    | some s => range (pt s)
  refine omegaRothberger_of_twoRemainders A ?_ ?_
  · rintro (_ | s)
    · exact twoRemainders_singleton _
    simpa only [A, image_univ] using h.image (continuous_pt (e := e) s)
  · rintro (_ | ⟨s, z⟩)
    · exact ⟨none, rfl⟩
    exact ⟨some s, mem_range_self z⟩

/-- Stay in the same cell once the first player designates one of its points. -/
theorem stronglyChoquet
    (h : ∀ V : ℕ → Set Z, (∀ n, IsOpen (V n) ∧ (V n).Nonempty) → ∃ z, ∀ n, z ∈ V n) :
    StronglyChoquetSpace (Space e) := by
  refine StronglyChoquetSpace.tactic (fun _ x _ W ↦ ∀ s z, x = pt s z → W ⊆ range (pt s))
    (fun _ x U hu ↦ ?_) fun x U hu hanti hr ↦ ?_
  · cases x with
    | tip => exact ⟨U, hu, Subset.rfl, fun _ _ he ↦ nomatch he⟩
    | pt s z =>
      have hs := (isOpenEmbedding_pt (e := e) s).isOpen_range.mem_nhds (mem_range_self z)
      refine ⟨_, inter_mem hu hs, inter_subset_left, ?_⟩
      rintro t w he
      obtain rfl : s = t := (pt.inj he).1
      exact inter_subset_right
  by_cases hp : ∀ n, x n = tip
  · exact ⟨tip, fun n ↦ hp n ▸ mem_of_mem_nhds (hu n)⟩
  push Not at hp
  obtain ⟨k, hk⟩ := hp
  obtain ⟨s, z, he⟩ : ∃ s z, x k = pt s z := by
    cases ha : x k with
    | tip => exact (hk ha).elim
    | pt s z => exact ⟨s, z, rfl⟩
  obtain ⟨W, _, _, hw, hs⟩ := hr k
  let V (n : ℕ) := interior (pt s ⁻¹' U (k + 1 + n))
  have hv (n : ℕ) : (V n).Nonempty := by
    have hsub := (hanti (Nat.le_add_right (k + 1) n)).trans (hs.trans (hw s z he))
    obtain ⟨w, hw'⟩ := hsub (mem_of_mem_nhds (hu _))
    exact ⟨w, mem_interior_iff_mem_nhds.mpr
      ((continuous_pt s).continuousAt (hw'.symm ▸ hu _))⟩
  obtain ⟨w, hw'⟩ := h V fun n ↦ ⟨isOpen_interior, hv n⟩
  refine ⟨pt s w, fun n ↦ ?_⟩
  have hm : w ∈ pt s ⁻¹' U (k + 1 + n) := interior_subset (hw' n)
  exact hanti (Nat.le_add_left n (k + 1)) hm

end TopologyByExample.CompactCellColumns
