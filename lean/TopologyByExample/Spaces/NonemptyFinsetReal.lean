/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.Metacompactness

/-!
# Upper-set topology on nonempty finite subsets of the reals

The nonempty finite sets of reals ordered by inclusion with the upper-set topology form a
hyperconnected (preirreducible), metacompact space that is not Lindelöf (and hence not
σ-compact).

Extracted from `TopologyByExample.OpenProblems.Solutions.TbeOp10170` (written by Claude Opus 5.5
under the direction of Deklan Webster) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.NonemptyFinsetReal

/-- The nonempty finite sets of reals, ordered by inclusion. -/
abbrev Space : Type := {A : Finset ℝ // A.Nonempty}

/-- Upper-set topology on nonempty finite subsets of `ℝ`. -/
instance instTopologicalSpace : TopologicalSpace Space := Topology.upperSet _

instance instIsUpperSet : Topology.IsUpperSet Space := ⟨rfl⟩

/-- The space is hyperconnected (preirreducible). -/
instance instPreirreducibleSpace : PreirreducibleSpace Space where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    rw [IsUpperSet.isOpen_iff_isUpperSet] at hu hv
    exact ⟨⟨a.val ∪ b.val, a.property.mono Finset.subset_union_left⟩, trivial,
      hu Finset.subset_union_left ha, hv Finset.subset_union_right hb⟩

/-- The space is metacompact. -/
instance instMetacompactSpace : MetacompactSpace Space where
  pointFinite_refinement U hUo hU := by
    refine ⟨range Ici, ?_, ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici a)
    · exact eq_univ_of_forall fun a ↦ mem_sUnion.2 ⟨Ici a, mem_range_self a, self_mem_Ici⟩
    · have hfin : (Iic x).Finite :=
        (x.val.powerset.finite_toSet.preimage Subtype.val_injective.injOn).subset
          fun a ha ↦ Finset.mem_powerset.2 ha
      refine ((hfin.image Ici).preimage Subtype.val_injective.injOn).subset ?_
      rintro ⟨_, a, rfl⟩ hx
      exact ⟨a, hx, rfl⟩
    · rintro _ ⟨a, rfl⟩
      obtain ⟨u, hu, hau⟩ := mem_sUnion.1 (hU ▸ mem_univ a)
      exact ⟨u, hu, fun b hb ↦ IsUpperSet.isOpen_iff_isUpperSet.1 (hUo u hu) hb hau⟩

/-- The space is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace Space := by
  intro hL
  let S : ℝ → Space := fun s ↦ ⟨{s}, Finset.singleton_nonempty s⟩
  obtain ⟨r, hr, hcov⟩ := hL.isLindelof_univ.elim_countable_subcover (fun s ↦ Ici (S s))
    (fun s ↦ IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici _))
    fun A _ ↦ mem_iUnion.2
      ⟨A.property.choose, Finset.singleton_subset_iff.2 A.property.choose_spec⟩
  obtain ⟨t, ht⟩ : ∃ t, t ∉ r := by
    by_contra! h
    exact Cardinal.not_countable_real (eq_univ_of_forall h ▸ hr)
  obtain ⟨i, hi, hit⟩ := mem_iUnion₂.1 (hcov (mem_univ (S t)))
  exact ht (Finset.singleton_subset_singleton.1 hit ▸ hi)

/-- The space is nonempty. -/
instance instNonempty : Nonempty Space := ⟨⟨{0}, Finset.singleton_nonempty 0⟩⟩

end TopologyByExample.NonemptyFinsetReal
