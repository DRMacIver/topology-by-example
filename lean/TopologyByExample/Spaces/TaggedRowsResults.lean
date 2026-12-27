/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsFamily
public import TopologyByExample.Spaces.TaggedRowsNetwork

/-!
# First stable cardinals and the obstruction at the next one

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

open PLotsSpace Cardinals

/-- Stability with respect to continuous homomorphic images. -/
def GroupStable (G : Type) [Group G] [TopologicalSpace G] (κ : Cardinal.{0}) : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (φ : G →* H), Continuous φ → Function.Surjective φ → Light H κ → networkWeight H ≤ κ

theorem first_two {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [PSpace G] (hr : RFactorizableGroup G) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (ht : κ ≤ ℵ₁) : GroupStable G κ :=
  fun _ _ _ _ _ _ hp hs ↦ Factor.small hr hp hs hk ht

theorem contrast (h : Principle) :
    ∃ D : Type, ∃ A : Data OmegaTwo D, T2Space A.Space ∧ PSpace A.Space ∧
      IsTopologicalGroup A.Space ∧ RFactorizableGroup A.Space ∧
      GroupStable A.Space ℵ₁ ∧ ¬ GroupStable A.Space (aleph 2) := by
  obtain ⟨D, A, hr, hl, hn⟩ := example_obstruction h
  refine ⟨D, A, inferInstance, inferInstance, inferInstance, hr,
    first_two hr aleph0_lt_aleph_one.le le_rfl, ?_⟩
  have he : #OmegaTwo = aleph 2 := by
    rw [OrdinalTail.second_size, succ_aleph, one_add_one_eq_two]
  rw [← he]
  exact fun hs ↦ hn.not_ge (hs _ (MonoidHom.id _) continuous_id Function.surjective_id hl)

theorem Data.row_values {D : Type} (A : Data OmegaTwo D) (x : A.Space) :
    (A.tags x).Finite ∧
      ∀ d, ∀ᶠ i in atTop, i ∈ A.row d → (Sum.inl i ∈ x.val ↔ d ∈ A.tags x) :=
  ⟨A.tags_finite x, A.along x⟩

end TopologyByExample.TaggedRows
