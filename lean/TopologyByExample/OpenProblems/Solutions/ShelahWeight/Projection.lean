/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Hull
public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Independent
public import TopologyByExample.Cardinals.Basic

/-!
# The upper and lower projections of a local pair of neighborhoods

At each stage of Shelah's §2.14, too few old regular opens are available to
form a basis. A nested pair at a point therefore leaves a gap between its
two projections to the old complete algebra.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.ScottBool
open TopologyByExample.Cardinals

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {B : Type*} [CompleteLattice B]

/-- Least old upper bound for an element of a complete subalgebra. -/
noncomputable def upper (A : Set B) (u : B) := sInf {x | x ∈ A ∧ u ≤ x}

/-- Greatest old lower bound for an element of a complete subalgebra. -/
noncomputable def lower (A : Set B) (v : B) := sSup {x | x ∈ A ∧ x ≤ v}

theorem le_upper (A : Set B) (u : B) : u ≤ upper A u :=
  le_sInf fun _ h ↦ h.2

theorem lower_le (A : Set B) (v : B) : lower A v ≤ v :=
  sSup_le fun _ h ↦ h.2

theorem upper_le_of_mem {A : Set B} {u x : B} (hx : x ∈ A) (hu : u ≤ x) :
    upper A u ≤ x := sInf_le ⟨hx, hu⟩

theorem le_lower_of_mem {A : Set B} {v x : B} (hx : x ∈ A) (hv : x ≤ v) :
    x ≤ lower A v := le_sSup ⟨hx, hv⟩

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

private theorem compact_regular_between {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ V : RegOpen X, x ∈ V.val ∧ closure V.val ⊆ U ∧ IsCompact (closure V.val) := by
  obtain ⟨O, hO, hxo, hcl, hK⟩ := exists_open_between_and_isCompact_closure
    isCompact_singleton ho (singleton_subset_iff.mpr hx)
  have hcl' : closure (RegOpen.reg O).val ⊆ closure O :=
    isClosed_closure.closure_subset_iff.mpr interior_subset
  exact ⟨RegOpen.reg O, RegOpen.subset_reg hO (singleton_subset_iff.mp hxo),
    hcl'.trans hcl, hK.of_isClosed_subset isClosed_closure hcl'⟩

/-- At every stage too small to be a base, there are two nested regular opens
whose projections leave a gap. The inner regular open has compact closure. -/
theorem exists_projection_gap (A : Set (RegOpen X)) (hsmall : max ℵ₀ #A < weight X)
    (hjoin : ∀ S ⊆ A, sSup S ∈ A) :
    ∃ u v : RegOpen X, IsCompact (closure u.val) ∧ closure u.val ⊆ v.val ∧
      ¬ upper A u ≤ lower A v := by
  classical
  by_contra! hn
  let basis := (fun V : RegOpen X ↦ V.val) '' A
  apply hsmall.not_ge
  apply (weight_le_of_isTopologicalBasis (B := basis) ?_).trans
  · exact max_le_max_left _ Cardinal.mk_image_le
  · apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨v, _, rfl⟩
      exact v.isOpen
    · intro x O hx hO
      obtain ⟨v, hxv, hvO, _⟩ := compact_regular_between hO hx
      obtain ⟨u, hxu, huv, hK⟩ := compact_regular_between v.isOpen hxv
      have hmem : lower A v ∈ A := hjoin _ fun _ h ↦ h.1
      refine ⟨(lower A v).val, ⟨_, hmem, rfl⟩, ?_, ?_⟩
      · exact (hn u v hK huv) (le_upper A u hxu)
      · exact fun _ hx ↦ hvO (subset_closure ((lower_le A v) hx))

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
