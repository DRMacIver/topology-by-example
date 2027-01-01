/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.CompactRepresentables
public import TopologyByExample.Theorems.Condensed.SingleCover
public import TopologyByExample.Theorems.Condensed.EpiDescent

/-!
# Quasicompactness and compact Hausdorff covers

A condensed set is quasicompact precisely when covered by one compact Hausdorff
representable. In particular a finite cover by quasicompact objects suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open CategoryTheory

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Quasicompactness is equivalent to admitting an epimorphism from a compact
Hausdorff representable. -/
theorem quasicompact_iff_exists_epi (X : CondensedSet.{u}) :
    Quasicompact X ↔ ∃ (K : CompHaus.{u}) (f : obj K ⟶ X), Epi f := by
  refine ⟨Quasicompact.exists_epi, ?_⟩
  rintro ⟨K, f, hf⟩
  exact (quasicompact_obj K).of_epi f

/-- A finite jointly epimorphic family of quasicompact objects has quasicompact target. -/
theorem Quasicompact.of_finite_cover {X : CondensedSet.{u}} {ι : Type (u + 1)} [Finite ι]
    {Y : ι → CondensedSet.{u}} {f : ∀ i, Y i ⟶ X} (hf : JointlyEpi f)
    (h : ∀ i, Quasicompact (Y i)) : Quasicompact X := by
  choose K g hg using fun i ↦ (h i).exists_epi
  apply (quasicompact_iff_exists_epi X).mpr
  apply exists_epi_of_finite K (fun i ↦ g i ≫ f i)
  intro Z a b hab
  apply hf
  intro i
  apply (cancel_epi (g i)).mp
  simpa only [Category.assoc] using hab i

end TopologyByExample.CondensedTopology.Ordinary
