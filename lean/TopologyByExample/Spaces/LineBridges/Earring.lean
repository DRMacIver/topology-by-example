/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Extension
public import TopologyByExample.Spaces.LineBridges.CirclePairs
public import TopologyByExample.Theorems.LeafBundle003

/-!
# The Hawaiian earring with one dense row of bridges

Away from the common origin, inversion identifies the earring with
a countable disjoint union of real lines. Use one dense row arranged to join each
unordered pair of lines at most once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- Coordinates on the earring minus its common point. -/
def coord (p : ℕ × ℝ) : HawaiianEarring := HomeoGroups.earringHomeomorph p

theorem coord_open : IsOpenEmbedding coord :=
  HomeoGroups.earringHomeomorph.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe

theorem coord_dense : DenseRange coord :=
  HomeoGroups.earringHomeomorph.surjective.denseRange.comp OnePoint.denseRange_coe
    HomeoGroups.earringHomeomorph.continuous

theorem line_open (m : ℕ) : IsOpenEmbedding (fun t : ℝ ↦ (m, t)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_const.prodMk continuous_id) (fun _ _ h ↦ congrArg Prod.snd h) ?_
  intro U hu
  have eq : (fun t : ℝ ↦ (m, t)) '' U = {m} ×ˢ U := by
    ext ⟨n, t⟩
    constructor
    · rintro ⟨u, hu, h⟩
      cases h
      exact ⟨rfl, hu⟩
    rintro ⟨hn, ht⟩
    exact ⟨t, ht, Prod.ext (show n = m from hn).symm rfl⟩
  rw [eq]
  exact (isOpen_discrete _).prod hu

/-- The chart of a punctured circle centred at the nth mark. -/
def chart (n : ℕ) (t : ℝ) : HawaiianEarring :=
  coord (circle n, (visit n).2 + t)

theorem chart_zero (n : ℕ) : chart n 0 = coord (visit n) := by
  rw [chart, add_zero]
  rfl

/-- The successive bridges follow the same enumeration through every circle. -/
def row : Rows HawaiianEarring Unit where
  chart b := chart b.2
  opened b := coord_open.comp ((line_open (circle b.2)).comp
    (Homeomorph.addLeft (visit b.2).2).isOpenEmbedding)
  distinct := by
    intro b c h
    change chart b.2 0 = chart c.2 0 at h
    rw [chart_zero, chart_zero] at h
    exact Prod.ext (Subsingleton.elim _ _)
      (visit_injective (coord_open.injective h))

theorem dense : row.DenseRow () := by
  have e : (fun n ↦ row.mark ((), n)) = coord ∘ visit :=
    funext chart_zero
  unfold Rows.DenseRow
  rw [e]
  exact coord_dense.comp visit_dense coord_open.continuous

/-- The enlarged space. -/
abbrev Space := row.Space

/-- The common point of the circles differs from the first bridge. -/
instance nontrivial : Nontrivial Space :=
  ⟨row.base HawaiianEarring.origin, row.joint ((), 0), row.apart _ _⟩

theorem rigid : RigidSpace Space := row.rigid dense

theorem strongly_connected : StronglyConnectedSpace Space := row.strongly_connected dense

end BridgedEarring

end TopologyByExample.LineBridges
