/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchCellularity
public import TopologyByExample.Spaces.ThinBranchGames
public import TopologyByExample.Spaces.ThinBranchFactor
public import TopologyByExample.Spaces.ThinBranchFirst
public import TopologyByExample.Spaces.ThinBranchLeptin
public import TopologyByExample.Spaces.ThinBranchSeparation
public import TopologyByExample.Spaces.ThinBranchSpread
public import TopologyByExample.Spaces.ThinBranchWeight

/-!
# Cardinal and covering criteria for groups of initial chains

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open Cardinals RankedP

variable {I : Type} [Uncountable I] (B : Set (ℕ → I))

theorem path_profile :
    (∀ F : Set (Node I), F.Finite → F ∈ span (chains B)) ∧
      ∀ x : Space B, x.val.Countable ∧ (∀ n, {t ∈ x.val | t.1 = n}.Finite) ∧
        {a | path a ⊆ x.val}.Finite :=
  ⟨fun _ h ↦ finite_mem h, fun x ↦ ⟨countable_support x, finite_level x, finite_paths x⟩⟩

theorem traces :
    (Kurepa (path '' B) ↔ Thin B) ∧ (Kurepa (chains B) ↔ Thin B) ∧
      (Kurepa (span (chains B)) ↔ Thin B) :=
  ⟨path_kurepa_iff, chain_kurepa_iff, group_kurepa_iff⟩

theorem sizes :
    #(Space B) = max #I #B ∧ networkWeight (Space B) = max #I #B ∧
      density (Space B) = max #I #B ∧ spread (Space B) = max #I #B :=
  ⟨size B, network B, density_eq B, spread_eq B⟩

theorem local_sizes :
    #I ≤ width I ∧ (Thin B → #B ≤ width I) ∧ (#I = ℵ₁ → width I = ℵ₁) ∧
    (∀ x : Space B, localPiCharacter _ x = width I ∧ localCharacter _ x = width I) ∧
    weight (Space B) = max (width I) #B ∧ piWeight (Space B) = max (width I) #B :=
  ⟨width_lower I, Thin.le_width, width_first, local_values, weight_eq B⟩

theorem covers :
    (LindelofSpace (Row (chains B)) ↔ Thin B) ∧
      (LindelofSpace (Space B) ↔ Thin B) ∧ (WeaklyLindelofSpace (Space B) ↔ Thin B) :=
  ⟨chain_lindelof_iff, lindelof_iff, weak_iff⟩

theorem real_maps :
    (RFactorizableGroup (Space B) ↔ Thin B) ∧ (NarrowP.IsNarrow (Space B) ↔ Thin B) :=
  ⟨factor_iff, narrow_iff⟩

theorem closure_profile :
    (∀ (D : Set (Space B)) (x : Space B), x ∈ closure D →
       ∃ u : OmegaOne → Space B, (∀ a, u a ∈ D) ∧ Tendsto u atTop (𝓝 x)) ∧
    tightness (Space B) = ℵ₁ :=
  ⟨fun _ _ h ↦ convergence countable_support h, tightness_eq⟩

end TopologyByExample.ThinBranch
