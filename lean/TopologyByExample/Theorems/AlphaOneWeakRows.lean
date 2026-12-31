/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakFirst
public import TopologyByExample.Theorems.AlphaOneExactSeparation
public import TopologyByExample.Theorems.NodecSequences
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.Compactness

/-!
# Hemicompactness and convergence at infinity

A convergent row at infinity meets each closed compact set of the
ordinary subspace in finitely many points. If it meets every compact
set there in finitely many points, hemicompactness suffices to give
every α-selection at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha

variable {X : Type*} [TopologicalSpace X]

/-- The condition that convergence at infinity forces finite intersections with all ordinary
compact sets, including those that need not be closed. -/
@[expose] def AvoidsCompacts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (S : Set (OnePoint X)), S.Countable → Converges ∞ S →
    ∀ K : Set X, IsCompact K → (S ∩ ((↑) : X → OnePoint X) '' K).Finite

/-- Trim each row by a set that meets it in finitely many points.
If every compact set is eventually contained in the trimming sets,
the remaining points together converge to infinity. -/
theorem alpha_of_rows
    (hr : ∀ s : ℕ → Set (OnePoint X),
      (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges ∞ (s n)) →
      ∃ E : ℕ → Set X, (∀ n, (s n ∩ ((↑) : X → OnePoint X) '' E n).Finite) ∧
        ∀ K : Set X, IsCompact K → ∀ᶠ n in atTop, K ⊆ E n)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_infty ?_ ha
  intro s hs _
  obtain ⟨E, he, hc⟩ := hr s hs
  let j : X → OnePoint X := (↑)
  let A := ⋃ n, s n \ j '' E n
  have hsub : A ⊆ ⋃ n, s n := iUnion_mono fun _ ↦ sdiff_subset
  have hf (n : ℕ) : (s n \ A).Finite := by
    refine (he n).subset fun x hx ↦ ⟨hx.1, ?_⟩
    exact by_contra fun hn ↦ hx.2 (mem_iUnion.mpr ⟨n, hx.1, hn⟩)
  refine ⟨A, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub,
    (Alpha.large_inter (hs 0).2.1 (hf 0)).mono inter_subset_right, ?_,
    Alpha.capture_almost (fun n ↦ (hs n).2.1) hf⟩
  intro U hu
  obtain ⟨L, hL, hl⟩ := hasBasis_nhds_infty.mem_iff.mp hu
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hc _ hL.2)
  refine ((finite_Iio N).biUnion (t := fun n ↦ s n \ U) fun n _ ↦
    (hs n).2.2 U hu).subset fun x hx ↦ ?_
  obtain ⟨i, hi, hy⟩ := mem_iUnion.mp hx.1
  refine mem_iUnion₂.mpr ⟨i, show i < N from lt_of_not_ge fun h ↦ hx.2 (hl ?_), hi, hx.2⟩
  cases x with
  | infty => exact Or.inr rfl
  | coe y =>
    exact Or.inl ⟨y, fun hL ↦ hy ⟨y, hn i h hL, rfl⟩, rfl⟩

/-- Use finite unions from a countable cofinal list of compact sets. -/
theorem alpha_of_avoids [h : Hemicompact X] (he : AvoidsCompacts X)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_rows ?_ ha
  intro s hs
  obtain ⟨K, hk, hc⟩ := h.out
  refine ⟨fun n ↦ ⋃ i ≤ n, K i, fun n ↦ he _ (hs n).1 (hs n).2.2 _
    ((finite_Iic n).isCompact_biUnion fun i _ ↦ hk i), fun L hL ↦ ?_⟩
  obtain ⟨N, hn⟩ := hc _ hL
  exact (eventually_ge_atTop N).mono fun _ hi _ hx ↦ mem_iUnion₂.mpr ⟨N, hi, hn hx⟩

/-- A closed compact superset immediately controls each row. -/
theorem avoids_of_closure (h : ∀ K : Set X, IsCompact K → IsCompact (closure K)) :
    AvoidsCompacts X := by
  intro S _ hs K hk
  have hc := isOpen_compl_image_coe.mpr ⟨isClosed_closure, h _ hk⟩
  exact (hs _ (hc.mem_nhds infty_notMem_image_coe)).subset fun _ hx ↦
    ⟨hx.1, fun hn ↦ hn (image_mono subset_closure hx.2)⟩

variable [UniqueSequentialLimitsSpace (OnePoint X)]

/-- A row at infinity avoids any sequentially compact subset of ordinary points. -/
theorem finite_inter_of_seqCompact {S H : Set (OnePoint X)} (hs : Converges ∞ S)
    (hh : IsSeqCompact H) (hi : ∞ ∉ H) : (S ∩ H).Finite := by
  by_contra hn
  have ht : Converges ∞ (S ∩ H) := fun U hu ↦
    (hs U hu).subset (sdiff_subset_sdiff_left inter_subset_left)
  obtain ⟨u, -, hu, hu'⟩ := Alpha.tendsto_of_infinite ht hn
  obtain ⟨y, hy, φ, hφ, ht'⟩ := hh (x := u) fun n ↦ (hu n).2
  exact hi (UniqueSequentialLimitsSpace.eq_of_tendsto ht' (hu'.comp hφ.tendsto_atTop) ▸ hy)

/-- To apply the test to a countable row, compactness of the intersections suffices. -/
theorem avoids_of_inter
    (hc : ∀ (S : Set (OnePoint X)), S.Countable → Converges ∞ S →
      ∀ K : Set X, IsCompact K → IsCompact (S ∩ ((↑) : X → OnePoint X) '' K)) :
    AvoidsCompacts X := by
  intro S hS hs K hk
  let H := S ∩ ((↑) : X → OnePoint X) '' K
  have : Countable H := (hS.mono inter_subset_left).to_subtype
  have : CompactSpace H := isCompact_iff_compactSpace.mp (hc S hS hs K hk)
  have hh : IsSeqCompact H :=
    isSeqCompact_iff_seqCompactSpace.mpr seqCompactSpace_of_compactSpace_of_countable
  exact (finite_inter_of_seqCompact hs hh fun h ↦ infty_notMem_image_coe h.2).subset
    fun _ hx ↦ ⟨hx.1, hx⟩

/-- Sequential compactness of each ordinary compact set suffices. -/
theorem avoids_of_seqCompact (h : ∀ K : Set X, IsCompact K → IsSeqCompact K) :
    AvoidsCompacts X := by
  intro S _ hs K hk
  exact finite_inter_of_seqCompact hs
    ((h K hk).image OnePoint.continuous_coe.seqContinuous)
    infty_notMem_image_coe

/-- In a nodec space compact sets are sequentially compact. -/
theorem avoids_nodec (h : NodecSpace X) : AvoidsCompacts X :=
  avoids_of_seqCompact fun _ hk ↦ h.isSeqCompact hk.isCountablyCompact

end TopologyByExample.OnePointTests
