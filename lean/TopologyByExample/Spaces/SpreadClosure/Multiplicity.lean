/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.Seed
public import TopologyByExample.Theorems.SpreadClosure.Unbounded
public import TopologyByExample.Theorems.SpreadClosure.Closure

/-!
# Infinite dimension after countable modification of layers

The countably closed sets become closed. Each neighbourhood
of one has its closure determined by a closed set in the ground.
All these closures therefore contain the same point. Extremal
disconnectedness forces every finite intersection of the open
neighbourhoods to be nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- Open sets in an extremally disconnected space intersect whenever
their closures have a common point, for any finite family. -/
theorem open_meet {I : Type} [Finite I] {V : I → Set X} (ho : ∀ i, IsOpen (V i))
    {x : X} (hx : ∀ i, x ∈ closure (V i)) : ∃ y, ∀ i, y ∈ V i := by
  classical
  let := Fintype.ofFinite I
  have hi (F : Finset I) : x ∈ closure (⋂ i ∈ F, V i) := by
    induction F using Finset.induction_on with
    | empty => simp
    | insert i F _ ih =>
      refine mem_closure_iff.mpr fun W hw h ↦ ?_
      obtain ⟨y,⟨hy,he⟩,ht⟩ := mem_closure_iff.mp ih _
        (hw.inter (ExtremallyDisconnected.open_closure _ (ho i))) ⟨h,hx i⟩
      obtain ⟨z,⟨hz,hv⟩,hu⟩ := mem_closure_iff.mp he _
        (hw.inter (isOpen_biInter_finset fun j _ ↦ ho j)) ⟨hy,ht⟩
      refine ⟨z,hz,mem_iInter₂.mpr fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | h
      · exact hu
      exact mem_iInter₂.mp hv j h
  obtain ⟨y,-,hy⟩ := mem_closure_iff.mp (hi Finset.univ) _ isOpen_univ (mem_univ _)
  exact ⟨y,fun i ↦ mem_iInter₂.mp hy i (Finset.mem_univ _)⟩

variable {P : Type} [SemilatticeSup P] {ℓ : X → P} [Spread ℓ] [T1Space X]
  [RegularSpace X] [PerfectSpace X] [CountablePiWeight X]

/-- A common adherent point of disjoint countably closed sets in the
ground prevents finite covering dimension after the two refinements. -/
theorem dimension_of_rows (h : HasRows X) : ¬ FiniteDimensionalSpace (Modified ℓ) := by
  obtain ⟨H,hd,hc,x,hx⟩ := h
  let F (i : ℕ) := (tag ℓ).symm ⁻¹' H i
  have ho (i : ℕ) : IsClosed (F i) := by
    refine CountableModification.isClosed_iff.mpr fun S hs he z hz ↦ ?_
    have hm : Layered.base '' S ⊆ H i := image_subset_iff.mpr he
    exact hc i _ hm (hs.image _) (image_closure_subset_closure_image
      Layered.continuous_base (mem_image_of_mem _ hz))
  refine not_finiteDimensional F ho (fun _ _ he ↦ (hd he).preimage _) fun m V hv hs ↦ ?_
  have := extremallyDisconnected (ℓ := ℓ)
  refine open_meet hv (x := tag ℓ x) fun i ↦ ?_
  rw [closure_eq (hv i)]
  refine closure_minimal (fun y hy ↦ ?_) isClosed_closure (hx i.val)
  have he : tag ℓ y ∈ closure (V i) := subset_closure (hs i hy)
  rwa [closure_eq (hv i)] at he

end TopologyByExample.SpreadClosure
