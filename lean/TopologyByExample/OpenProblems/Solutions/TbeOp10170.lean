/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A preirreducible metacompact space that is not Lindelöf

Give a preorder the topology whose open sets are its upper sets. If any two elements have a
common upper bound, any two nonempty open sets meet, so the space is preirreducible. If every
element has only finitely many elements below it, the smallest neighbourhoods `Ici a` form a
point-finite open refinement of every open cover, so the space is metacompact.

The nonempty finite sets of reals, ordered by inclusion, satisfy both conditions, and the
neighbourhoods of the singletons form an open cover with no countable subcover.

## Main results

* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.preirreducibleSpace_of_isUpperSet`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.metacompactSpace_of_isUpperSet`
* `TopologyByExample.OpenProblems.Solutions.TbeOp10170.curated100Frontier10170`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10170

open TopologyByExample.OpenProblems.FrontierMined

section UpperSet

variable {α : Type*} [Preorder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- An upper set topology in which any two elements have a common upper bound is
preirreducible. -/
theorem preirreducibleSpace_of_isUpperSet (h : ∀ a b : α, ∃ c, a ≤ c ∧ b ≤ c) :
    PreirreducibleSpace α where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    obtain ⟨c, hac, hbc⟩ := h a b
    rw [IsUpperSet.isOpen_iff_isUpperSet] at hu hv
    exact ⟨c, trivial, hu hac ha, hv hbc hb⟩

/-- An upper set topology in which every element has finitely many elements below it is
metacompact: the smallest neighbourhoods `Ici a` refine every open cover point-finitely. -/
theorem metacompactSpace_of_isUpperSet (hfin : ∀ b : α, (Iic b).Finite) :
    TopologyByExample.MetacompactSpace α where
  pointFinite_refinement U hUo hU := by
    refine ⟨range Ici, ?_, ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici a)
    · exact eq_univ_of_forall fun a ↦ mem_sUnion.2 ⟨Ici a, mem_range_self a, self_mem_Ici⟩
    · refine (((hfin x).image Ici).preimage Subtype.val_injective.injOn).subset ?_
      rintro ⟨_, a, rfl⟩ hx
      exact ⟨a, hx, rfl⟩
    · rintro _ ⟨a, rfl⟩
      obtain ⟨u, hu, hau⟩ := mem_sUnion.1 (hU ▸ mem_univ a)
      exact ⟨u, hu, fun b hb ↦ IsUpperSet.isOpen_iff_isUpperSet.1 (hUo u hu) hb hau⟩

end UpperSet

/-- The nonempty finite sets of reals, ordered by inclusion. -/
abbrev NonemptyFinsetReal : Type := {A : Finset ℝ // A.Nonempty}

/-- The upper set topology on the nonempty finite sets of reals is preirreducible and metacompact
but not Lindelöf. -/
theorem curated100Frontier10170 : Curated100Frontier10170 := by
  let : TopologicalSpace NonemptyFinsetReal := Topology.upperSet _
  refine ⟨NonemptyFinsetReal, inferInstance,
    preirreducibleSpace_of_isUpperSet fun a b ↦
      ⟨⟨a.val ∪ b.val, a.property.mono Finset.subset_union_left⟩, Finset.subset_union_left,
        Finset.subset_union_right⟩,
    metacompactSpace_of_isUpperSet fun b ↦ ?_, fun hL ↦ ?_⟩
  · exact (b.val.powerset.finite_toSet.preimage Subtype.val_injective.injOn).subset
      fun a ha ↦ Finset.mem_powerset.2 ha
  · let S : ℝ → NonemptyFinsetReal := fun s ↦ ⟨{s}, Finset.singleton_nonempty s⟩
    obtain ⟨r, hr, hcov⟩ := hL.isLindelof_univ.elim_countable_subcover (fun s ↦ Ici (S s))
      (fun s ↦ IsUpperSet.isOpen_iff_isUpperSet.2 (_root_.IsUpperSet.Ici _))
      fun A _ ↦ mem_iUnion.2
        ⟨A.property.choose, Finset.singleton_subset_iff.2 A.property.choose_spec⟩
    obtain ⟨t, ht⟩ : ∃ t, t ∉ r := by
      by_contra! h
      exact Cardinal.not_countable_real (eq_univ_of_forall h ▸ hr)
    obtain ⟨i, hi, hit⟩ := mem_iUnion₂.1 (hcov (mem_univ (S t)))
    exact ht (Finset.singleton_subset_singleton.1 hit ▸ hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp10170
