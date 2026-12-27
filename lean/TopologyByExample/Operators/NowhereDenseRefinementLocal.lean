/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.FeebleCompactness
import Mathlib.Tactic.TypeStar

/-!
# Locally finite families in the α-topology

The original interiors of a locally finite family in the refinement
form a locally finite family. This applies to feeble compactness and
σ-locally finite π-bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- Every refined open neighbourhood contains an original nonempty open set.
This also detects hyperconnectedness. -/
theorem hyperconnected_iff : PreirreducibleSpace (NowhereDenseRefinement X) ↔
    PreirreducibleSpace X := by
  rw [preirreducibleSpace_iff_open_dense, preirreducibleSpace_iff_open_dense]
  constructor
  · intro h V hv hn
    exact dense_iff.mp (h (hv.preimage continuous_forget) (hn.preimage forget.surjective))
  intro h V hv hn
  have hd := h isOpen_interior (interior_nonempty hv hn)
  refine (dense_iff.mpr hd).mono ?_
  exact fun _ hx ↦ interior_subset (s := forget.symm ⁻¹' V) hx

/-- Quasi-regularity is unchanged. -/
theorem quasiRegular_iff : QuasiRegularSpace (NowhereDenseRefinement X) ↔ QuasiRegularSpace X := by
  constructor
  · intro h V hv hn
    obtain ⟨W, hw, hm, hs⟩ :=
      h _ (hv.preimage continuous_forget) (hn.preimage forget.surjective)
    refine ⟨_, isOpen_interior, interior_nonempty hw hm, ?_⟩
    rw [codense.closure_eq hw] at hs
    exact (closure_mono interior_subset).trans (preimage_mono hs)
  intro h V hv hn
  obtain ⟨W, hw, hm, hs⟩ := h _ isOpen_interior (interior_nonempty hv hn)
  refine ⟨_, hw.preimage continuous_forget, hm.preimage forget.surjective, ?_⟩
  exact (continuous_forget.closure_preimage_subset W).trans
    (preimage_mono (hs.trans interior_subset))

/-- Interior in the original topology takes locally finite families to locally finite families. -/
theorem locallyFinite {ι : Type*} {F : ι → Set (NowhereDenseRefinement X)} (hl : LocallyFinite F) :
    LocallyFinite fun i ↦ interior (forget.symm ⁻¹' F i) := by
  intro x
  obtain ⟨W, hw, hf⟩ := hl (forget.symm x)
  obtain ⟨U, hu, hx, E, he, _, hs⟩ := IdealRefinement.mem_nhds_iff.mp hw
  refine ⟨U, hu.mem_nhds hx, hf.subset ?_⟩
  rintro i ⟨y, hy, hyu⟩
  obtain ⟨z, ⟨hz, hzu⟩, hze⟩ := codense E he _ (isOpen_interior.inter hu) ⟨y, hy, hyu⟩
  exact ⟨forget.symm z, interior_subset (s := forget.symm ⁻¹' F i) hz, hs ⟨hzu, hze⟩⟩

/-- Feeble compactness is unchanged. -/
theorem feeblyCompact_iff : FeeblyCompactSpace (NowhereDenseRefinement X) ↔
    FeeblyCompactSpace X := by
  refine ⟨fun h ↦ h.dense_image continuous_forget forget.surjective.denseRange, fun h ↦ ?_⟩
  refine FeeblyCompactSpace.iff_locallyFinite.mpr fun U hl ho ↦ ?_
  exact (h.finite_nonempty (locallyFinite hl) fun _ ↦ isOpen_interior).subset
    fun i ↦ interior_nonempty (ho i)

/-- Existence of a σ-locally finite π-base is unchanged. -/
theorem sigmaLocallyFinitePiBase_iff :
    SigmaLocallyFinitePiBase (NowhereDenseRefinement X) ↔ SigmaLocallyFinitePiBase X := by
  constructor
  · rintro ⟨B, hb, hl⟩
    refine SigmaLocallyFinitePiBase.of_indexed (fun _ _ ↦ isOpen_interior)
      (fun n ↦ locallyFinite (hl n)) ?_
    intro U hu hn
    obtain ⟨V, hv, hs⟩ := hb.2 _ (hu.preimage continuous_forget) (hn.preimage forget.surjective)
    obtain ⟨n, hi⟩ := mem_iUnion.mp hv
    exact ⟨n, ⟨V, hi⟩, interior_nonempty (hb.1 V hv).1 (hb.1 V hv).2,
      interior_subset.trans (preimage_mono hs)⟩
  rintro ⟨B, hb, hl⟩
  refine SigmaLocallyFinitePiBase.of_indexed
    (fun n i ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, i.property⟩)).1.preimage continuous_forget)
    (fun n ↦ (hl n).preimage_continuous continuous_forget) ?_
  intro U hu hn
  obtain ⟨V, hv, hs⟩ := hb.2 _ isOpen_interior (interior_nonempty hu hn)
  obtain ⟨n, hi⟩ := mem_iUnion.mp hv
  exact ⟨n, ⟨V, hi⟩, (hb.1 V hv).2.preimage forget.surjective,
    preimage_mono (hs.trans interior_subset)⟩

end TopologyByExample.NowhereDenseRefinement
