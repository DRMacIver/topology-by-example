/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchStability
public import TopologyByExample.Forcing.Examples.ThinBranchConsistency
public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Failures of stability for Lindelöf P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

open RecentProgress2 ThinBranch

private theorem stable_countable {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (h : Stable G ℵ₀) : IsTauStableGroup G ℵ₀ := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro H _ _ φ Y _ ψ _ _ hc hs hy hf hb hw
  have hn := h H φ hc hs ⟨Y, inferInstance, ψ, hy, hf, hb, max_le le_rfl hw⟩
  obtain ⟨N, hN, hsize⟩ := (Cardinals.networkWeight_le_iff le_rfl).mp hn
  exact ⟨N, hsize, fun U ho x ↦ hN x U ho⟩

private theorem unstable {G : Type} [Group G] [TopologicalSpace G]
    {κ : Cardinal} (hk : ℵ₀ ≤ κ) (hl : Light G κ)
    (hn : κ < Cardinals.networkWeight G) : ¬ IsTauStableGroup G κ := by
  rintro ⟨_, _, h⟩
  obtain ⟨Y, _, f, hy, hf, hb, hw⟩ := hl
  obtain ⟨N, hs, hN⟩ := h G (MonoidHom.id G) Y f inferInstance inferInstance continuous_id
    Function.surjective_id hy hf hb ((le_max_right _ _).trans hw)
  exact hn.not_ge ((Cardinals.networkWeight_le_iff hk).mpr
    ⟨N, fun x U ho ↦ hN U ho x, hs⟩)

/-- TBE-OP-3966. The branch group is stable at countable weight. -/
theorem thinBranch3966 : Principle → ¬ TkachenkoLindelofOmegaStableGroupIsStable := by
  intro h hall
  obtain ⟨I, _, B, hb, hl⟩ := large_thin h
  obtain ⟨_, _⟩ := group (B := B)
  obtain ⟨hc, ho, hw, hn⟩ := obstruction hb hl
  exact unstable (aleph0_le_mk I) hw hn (hall (Space B) inferInstance inferInstance hc
    (stable_countable ho) #I (aleph0_le_mk I))

/-- TBE-OP-3967. The same group is a Lindelöf P-group. -/
theorem thinBranch3967 : Principle → ¬ TkachenkoLindelofPGroupIsStable := by
  intro h hall
  obtain ⟨I, _, B, hb, hl⟩ := large_thin h
  obtain ⟨_, _⟩ := group (B := B)
  obtain ⟨hc, -, hw, hn⟩ := obstruction hb hl
  exact unstable (aleph0_le_mk I) hw hn (hall (Space B) inferInstance inferInstance hc
    (fun U ho ↦ PSpace.isOpen_iInter U ho) #I (aleph0_le_mk I))

end TopologyByExample.OpenProblems.Solutions
