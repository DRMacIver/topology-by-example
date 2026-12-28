/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.MatveevStars
public import TopologyByExample.OpenProblems.Resolved.MatveevNormal
public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# Normal discretely star-Lindelöf spaces with uncountable extent

The boundary is closed discrete of cardinality continuum, and each
closed discrete subset meets each compact layer only finitely often.
Consequently the extent is attained at the boundary.

This answers Questions 4 and 6 in Bonanzinga and Matveev's chapter of
Open Problems in Topology II, including both parts of Question 4.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.Matveev

private theorem boundary_size : #(range top) = 𝔠 :=
  (mk_range_eq _ top_injective).trans mk_real

private theorem size_le {S : Set X} (hc : IsClosed S) (hd : IsDiscrete S) : #S ≤ 𝔠 := by
  let T := ⋃ n, (range (layer n) ∩ S)
  have ht : T.Countable := by
    refine countable_iUnion fun n ↦ ?_
    exact (((isCompact_range (continuous_layer n)).inter_right hc).finite
      (hd.mono inter_subset_right)).countable
  have hs : S ⊆ range top ∪ T := by
    intro x hx
    rcases cases x with ⟨d, rfl⟩ | ⟨n, k, rfl⟩
    · exact Or.inl (mem_range_self d)
    exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self k, hx⟩)
  exact (mk_le_mk_of_subset hs).trans ((mk_union_le _ _).trans
    (add_le_of_le aleph0_le_continuum boundary_size.le
      ((mk_le_aleph0_iff.mpr ht.to_subtype).trans aleph0_le_continuum)))

/-- The boundary attains the extent. -/
public theorem extent : topExtent X = 𝔠 := by
  let B := {κ : Cardinal | ∃ S : Set X, IsClosed S ∧ IsDiscrete S ∧ #S = κ}
  have hu : 𝔠 ∈ upperBounds B := by
    rintro _ ⟨S, hc, hd, rfl⟩
    exact size_le hc hd
  have hm : 𝔠 ∈ B :=
    ⟨range top, closed_discrete_top.1, closed_discrete_top.2, boundary_size⟩
  exact le_antisymm (csSup_le ⟨_, hm⟩ hu) (le_csSup ⟨_, hu⟩ hm)

private theorem star_lindelof : StarLindelofSpace X := by
  intro 𝒰 ho hc
  obtain ⟨C, h, -, -, hs⟩ := stars 𝒰 ho hc
  exact ⟨C, h, hs⟩

/-- A normal star-Lindelöf T₁ space of uncountable extent exists in ZFC. -/
public theorem op1374 :
    GeneralAndOrdered.BonanzingaMatveevNormalStarLindelofUncountableExtent :=
  ⟨X, inferInstance, inferInstance, inferInstance, star_lindelof,
    extent.symm ▸ aleph0_lt_continuum⟩

/-- The extent can be exactly continuum. -/
public theorem op1383 :
    Opit2Ch01To17.BonanzingaMatveevNormalStarLindelofExtentEqualsContinuum :=
  ⟨X, inferInstance, inferInstance, inferInstance, star_lindelof, extent⟩

/-- A closed discrete set of size continuum can occur. -/
public theorem op1819 :
    Opit2Ch01To17.BonanzingaMatveevNormalStarLindelofClosedDiscreteCardC :=
  ⟨X, inferInstance, inferInstance, inferInstance, star_lindelof, range top,
    closed_discrete_top.1, closed_discrete_top.2, boundary_size⟩

/-- Even closed discrete star kernels are compatible with uncountable extent. -/
public theorem op2670 :
    Opit2Ch01To17.BonanzingaMatveevNormalDiscretelyStarLindelofUncountableExtent :=
  ⟨X, inferInstance, inferInstance, inferInstance, stars, extent.symm ▸ aleph0_lt_continuum⟩

end TopologyByExample.OpenProblems.Resolved.Matveev
