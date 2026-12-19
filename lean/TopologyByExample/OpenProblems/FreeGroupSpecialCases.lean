/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.Theorems.FreeGroupCovering

/-!
# Free groups over spaces with Lindelöf finite powers

Special cases of TBE-OP-1133, TBE-OP-1510 and TBE-OP-1511. We work directly
with the universal properties for arbitrary presentations. The additional
hypothesis of Lindelöf finite powers yields both paracompactness and normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

variable {X G : Type} [TopologicalSpace X] [TopologicalSpace G]

/-- Only the generated subgroup and the group itself are needed as targets. -/
private theorem covering_of_extensions [Group G] [IsTopologicalGroup G] [T2Space G]
    {ι : X → G} (hi : Continuous ι)
    (hsub : ∀ f : X → Subgroup.closure (range ι), Continuous f →
      ∃! φ : G →* Subgroup.closure (range ι), Continuous φ ∧ ∀ x, φ (ι x) = f x)
    (hself : ∃! ψ : G →* G, Continuous ψ ∧ ∀ x, ψ (ι x) = ι x)
    (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) : ParacompactSpace G ∧ NormalSpace G := by
  refine MarkovFree.paracompact_normal_of_lindelof_fin
    (MarkovFree.generates_of_unique_extension ?_ ?_) hi h
  · let f : X → Subgroup.closure (range ι) := fun x ↦ ⟨ι x, Subgroup.subset_closure ⟨x, rfl⟩⟩
    obtain ⟨φ, hc, he⟩ := (hsub f (hi.subtype_mk _)).exists
    exact ⟨φ, hc, fun x ↦ congrArg Subtype.val (he x)⟩
  · exact fun ψ hc he ↦ hself.unique ⟨hc, he⟩ ⟨continuous_id, fun _ ↦ rfl⟩

/-- TBE-OP-1511 and TBE-OP-1133 for Markov groups on spaces with Lindelöf finite powers. -/
theorem IsMarkovFreeTopGroup.paracompact_normal_of_lindelof_fin [Group G] {ι : X → G}
    (hg : IsMarkovFreeTopGroup X G ι) (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) :
    ParacompactSpace G ∧ NormalSpace G := by
  obtain ⟨ht, h₂, he, hu⟩ := hg
  exact covering_of_extensions he.continuous (hu _ inferInstance inferInstance)
    (hu G ht h₂ ι he.continuous) h

/-- In particular TBE-OP-1510 holds for free abelian groups on spaces with
Lindelöf finite powers. -/
theorem IsFreeAbelianTopGroup.paracompact_normal_of_lindelof_fin [CommGroup G] {ι : X → G}
    (hg : IsFreeAbelianTopGroup X G ι) (h : ∀ n : ℕ, LindelofSpace (Fin n → X)) :
    ParacompactSpace G ∧ NormalSpace G := by
  obtain ⟨ht, h₂, he, hu⟩ := hg
  exact covering_of_extensions he.continuous (hu _ inferInstance inferInstance)
    (hu G ht h₂ ι he.continuous) h

end TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
