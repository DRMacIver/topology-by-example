/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.VolterraSpaces
import TopologyByExample.Theorems.SparseTwin083

/-!
# Weak Volterra spaces with countable neighbourhoods

On a dense open union of disjoint countable open sets in a T₁ space,
the trace of every set is a Gδ. This gives an obstruction to resolvability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.LocallyCountableSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- On the union of disjoint open countable sets we can omit unwanted
points simultaneously, one countable list in each open set. -/
private theorem trace {M : Set (Set X)} (hm : ∀ V ∈ M, IsOpen V ∧ V.Countable)
    (hd : M.PairwiseDisjoint id) (A : Set X) : IsGδ (⋃₀ M ∩ A) := by
  have hg (V : M) : IsGδ (V.val ∩ A) := by
    obtain ⟨ho, hc⟩ := hm _ V.property
    rw [show V.val ∩ A = V.val ∩ ⋂ x ∈ V.val \ A, ({x} : Set X)ᶜ by
      ext; simp; grind]
    exact ho.isGδ.inter (IsGδ.biInter_of_isOpen (hc.mono sdiff_subset)
      fun _ _ ↦ isClosed_singleton.isOpen_compl)
  choose U ho he using fun V ↦ (hg V).eq_iInter_nat
  have eq : ⋃₀ M ∩ A = ⋂ n, ⋃ V : M, V.val ∩ U V n := by
    ext x
    constructor
    · rintro ⟨hx, ha⟩
      obtain ⟨V, hV, hv⟩ := mem_sUnion.mp hx
      let v : M := ⟨V, hV⟩
      have h : x ∈ ⋂ n, U v n := (he v).subset ⟨hv, ha⟩
      exact mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨v, hv, mem_iInter.mp h n⟩
    · intro hx
      obtain ⟨v, hv, _⟩ := mem_iUnion.mp (mem_iInter.mp hx 0)
      refine ⟨mem_sUnion.mpr ⟨v.val, v.property, hv⟩, ?_⟩
      suffices x ∈ ⋂ n, U v n from ((he v).symm.subset this).2
      refine mem_iInter.mpr fun n ↦ ?_
      obtain ⟨w, hw, hu⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
      have h : w = v := Subtype.ext (by
        by_contra hne
        exact Set.disjoint_left.mp (hd w.property v.property hne) hw hv)
      exact h ▸ hu
  rw [eq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun V ↦
    (hm _ V.property).1.inter (ho V n)

variable [LocallyCountableSpace X]

/-- On a suitable dense open set, every trace is a Gδ of the whole space. -/
theorem exists_dense_open_gdelta_traces :
    ∃ U : Set X, IsOpen U ∧ Dense U ∧ ∀ A : Set X, IsGδ (U ∩ A) := by
  let F := {V : Set X | IsOpen V ∧ V.Countable}
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  refine ⟨⋃₀ M, isOpen_sUnion fun _ h ↦ (hm h).1, ?_, trace (fun _ h ↦ hm h) hd⟩
  intro x
  by_contra hx
  obtain ⟨S, hs, hc⟩ := LocallyCountableSpace.out x
  let V := interior S \ closure (⋃₀ M)
  have hv : V ∈ F := ⟨isOpen_interior.sdiff isClosed_closure,
    hc.mono (sdiff_subset.trans interior_subset)⟩
  have hV := hmax V hv fun W hw ↦ disjoint_left.mpr fun _ hy hyw ↦
    hy.2 (subset_closure (mem_sUnion.mpr ⟨W, hw, hyw⟩))
  exact hx (subset_closure (mem_sUnion.mpr ⟨V, hV, mem_interior_iff_mem_nhds.mpr hs, hx⟩))

/-- Weakly Volterra locally countable T₁ spaces are irresolvable. -/
theorem not_resolvable_of_weaklyVolterra (h : WeaklyVolterraSpace X) :
    ¬ ResolvableSpace X := by
  rintro ⟨A, B, da, db, hd⟩
  obtain ⟨U, ho, du, hg⟩ := exists_dense_open_gdelta_traces (X := X)
  obtain ⟨x, hx, hy⟩ := h _ _ (du.inter_of_isOpen_left da ho) (hg A)
    (du.inter_of_isOpen_left db ho) (hg B)
  exact disjoint_left.mp hd hx.2 hy.2

end TopologyByExample.LocallyCountableSpace

end
