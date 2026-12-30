/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTorus.Half
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# The punctured rational cofinite mapping torus

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

/-- Delete just the vertex over the fixed point of halving. -/
abbrev Punctured := ↥(({Space.vertex 0} : Set Rational)ᶜ)

instance : Nontrivial Punctured :=
  ⟨⟨⟨.edge 0 0, by simp⟩, ⟨.edge 0 1, by simp⟩, by simp⟩⟩

/-- Deleting the vertex at zero leaves all continuous real-valued maps constant. -/
theorem stronglyConnected_punctured : StronglyConnectedSpace Punctured :=
  (finite_deletions (finite_singleton _) (singleton_nonempty _)).1

/-- A puncture at zero does not create compact neighbourhoods. -/
theorem nowhere_punctured : NowhereLocallyCompactSpace Punctured :=
  (finite_deletions (finite_singleton _) (singleton_nonempty _)).2.1

/-- The puncture at zero destroys countable paracompactness. -/
theorem not_countablyParacompact_punctured : ¬CountablyParacompactSpace Punctured :=
  (finite_deletions (finite_singleton _) (singleton_nonempty _)).2.2

/-- The rational torus has no cut point. -/
theorem no_cut : ¬HasCutPoint Rational := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have := (finite_deletions (finite_singleton p) (singleton_nonempty p)).1
  exact hp (isPreconnected_iff_preconnectedSpace.mpr inferInstance)

/-- No finite deletion creates a cut point. -/
theorem no_cut_off_finite {K : Set Rational} (hk : K.Finite) :
    ¬HasCutPoint (Kᶜ : Set Rational) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have := (finite_deletions (hk.insert p.val) (insert_nonempty _ _)).1
  let i : ↥(insert p.val K)ᶜ → ↥Kᶜ :=
    Set.inclusion (compl_subset_compl.mpr (subset_insert _ _))
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have he : range i = {p}ᶜ := by
    ext q
    constructor
    · rintro ⟨x, rfl⟩ he
      exact x.property (Or.inl (congrArg Subtype.val (show i x = p from he)))
    · intro hq
      exact ⟨⟨q.val, fun ha ↦ ha.elim (fun h ↦ hq (Subtype.ext h)) q.property⟩, rfl⟩
  exact hp (he ▸ isPreconnected_range hi)

/-- In particular, the punctured torus has no cut point either. -/
theorem no_cut_punctured : ¬HasCutPoint Punctured := no_cut_off_finite (finite_singleton _)

end TopologyByExample.CofiniteTorus
