/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScalePrefix
public import TopologyByExample.Spaces.MichaelCovers

/-!
# Lindelöfness of Michael spaces on increasing enumerations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.MichaelScale

open ScaleSets MichaelModification

/-- A collection of increasing enumerations, viewed through their range codes. -/
structure Family where
  /-- Sequences to be isolated. -/
  members : Set (ℕ → ℕ)
  /-- Each sequence enumerates a set without repetitions in increasing order. -/
  increasing : ∀ f ∈ members, StrictMono f

namespace Family

variable (A : Family)

/-- The additional points in Cantor space. -/
def codes := rangeCode '' A.members

/-- Isolate the range codes and retain the ordinary topology at finite subsets. -/
abbrev space := Space finiteSupport A.codes

/-- A range code from the family is never a finite set. -/
theorem disjoint : Disjoint A.codes finiteSupport := by
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨f, hf, rfl⟩
  exact rangeCode_notMem_finiteSupport (A.increasing f hf)

/-- Coding is injective on the given family. -/
theorem inj : InjOn rangeCode A.members :=
  fun _ hf _ hg ↦ rangeCode_injective_on_strictMono (A.increasing _ hf) (A.increasing _ hg)

/-- The Lindelöf criterion in terms of pointwise bounds on enumerations. -/
theorem lindelof_iff_bounds : LindelofSpace A.space ↔
    ∀ g : ℕ → ℕ, {f ∈ A.members | ∀ n, f n ≤ g n}.Countable := by
  rw [lindelof_iff countable_finiteSupport]
  constructor
  · intro h g
    let K := {x | Within g x}
    have hc : IsClosed K :=
      closed_within (f := fun _ ↦ g) (fun _ _ ↦ isOpen_const) continuous_id
    have hh := h Kᶜ hc.isOpen_compl (fun _ hx hu ↦ hu.infinite hx)
    refine MapsTo.countable_of_injOn (f := rangeCode) ?_
      (A.inj.mono fun _ hx ↦ hx.1) hh
    rintro f ⟨hf, hfg⟩
    exact ⟨⟨f, hf, rfl⟩, not_not.mpr (within_rangeCode (A.increasing f hf) hfg)⟩
  · intro h U ho hs
    obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport ho.isClosed_compl.isCompact
      (disjoint_left.mpr fun _ hx hy ↦ hx (hs hy))
    refine ((h g).image rangeCode).mono ?_
    rintro _ ⟨⟨f, hf, rfl⟩, hu⟩
    exact ⟨f, ⟨hf, hg f (A.increasing f hf) hu⟩, rfl⟩

end Family

end TopologyByExample.MichaelScale
