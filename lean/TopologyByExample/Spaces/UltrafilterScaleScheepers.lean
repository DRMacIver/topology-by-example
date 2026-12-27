/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleSelection

/-!
# The finite-union version of the Scheepers property

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open CoverGames SelectionPrinciples

/-- Finite unions selected from covers without finite subcovers form
an open ω-cover. -/
abbrev Scheepers (X : Type*) [TopologicalSpace X] :=
  UFinite (openCovers X) (omegaCovers X)

variable {X : Type*} [TopologicalSpace X]

/-- Intersecting the sets of successful rounds for finitely many points
gives a common round. -/
theorem Chooses.scheepers {U : Filter ℕ} [U.NeBot] (h : Chooses U X) : Scheepers X := by
  classical
  intro V hv hn
  have ho (n) : IsOpenCover (V n) := hv n
  obtain ⟨F, hF⟩ := h (fun n (i : V n) ↦ i.val) (fun n i ↦ (ho n).isOpen _ i.property)
    (fun n x ↦ (ho n).covers x |>.elim fun A ⟨hA, hx⟩ ↦ ⟨⟨A, hA⟩, hx⟩)
  let G n := (F n).image Subtype.val
  let W n := ⋃₀ (G n : Set (Set X))
  have hg (n) : (G n : Set (Set X)) ⊆ V n := by
    intro A ha
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp ha
    exact i.property
  have hw (x : X) : ∀ᶠ n in U, x ∈ W n := by
    filter_upwards [hF x] with n ⟨i, hi, hx⟩
    exact mem_sUnion.mpr ⟨_, Finset.mem_image_of_mem _ hi, hx⟩
  have hc : IsCover (range W) := by
    refine ⟨range_nonempty _, fun x ↦ ?_, ?_⟩
    · obtain ⟨n, hx⟩ := (hw x).exists
      exact ⟨_, mem_range_self n, hx⟩
    · rintro ⟨n, hn'⟩
      exact hn n _ (hg n) hn'
  refine ⟨G, hg, ⟨hc, ?_⟩, hc, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact isOpen_sUnion fun A ha ↦ (ho n).isOpen _ (hg n ha)
  intro s
  obtain ⟨n, h⟩ := ((eventually_all_finite s.finite_toSet).mpr fun x _ ↦ hw x).exists
  exact ⟨_, mem_range_self n, fun _ hx ↦ h _ hx⟩

end TopologyByExample.MichaelScale
