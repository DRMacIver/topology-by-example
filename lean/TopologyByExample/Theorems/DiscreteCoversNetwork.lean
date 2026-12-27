/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.CollectionwisePairs
public import TopologyByExample.Theorems.NetworkValues
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers from locally finite networks

In a T₁ space the points of a discrete set which can be isolated
by members of one locally finite family form a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- The singletons of each closed discrete layer form a locally finite family. -/
theorem SigmaClosedDiscreteSpace.network [SigmaClosedDiscreteSpace X] :
    SigmaLocallyFiniteNetwork X := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  exact sigmaLocallyFiniteNetwork_of_closed_discrete D (fun n ↦ (hd n).1)
    (fun n ↦ (hd n).2) (iUnion_eq_univ_iff.mp he)

/-- A locally finite family of singletons in a T₁ space has closed discrete union. -/
theorem closed_discrete_of_locallyFinite [T1Space X] {D : Set X}
    (h : LocallyFinite (fun x : D ↦ ({x.val} : Set X))) : IsClosed D ∧ IsDiscrete D := by
  refine isClosed_and_discrete_iff.mpr fun x ↦ ?_
  rw [disjoint_principal_right, mem_nhdsWithin_iff_exists_mem_nhds_inter]
  refine ⟨_, h.iInter_compl_mem_nhds (fun _ ↦ isClosed_singleton) x, ?_⟩
  rintro y ⟨hy, hy'⟩ hyd
  exact mem_iInter₂.mp hy ⟨y, hyd⟩ (Ne.symm hy') rfl

/-- A discrete subset of a T₁ space with a σ-locally finite network
is a countable union of closed discrete subsets. -/
theorem SigmaLocallyFiniteNetwork.closed_discrete_layers [T1Space X]
    [SigmaLocallyFiniteNetwork X] {D : Set X} (hd : IsDiscrete D) :
    ∃ F : ℕ → Set X, (⋃ n, F n) = D ∧ ∀ n, IsClosed (F n) ∧ IsDiscrete (F n) := by
  obtain ⟨B, hb, hl⟩ := out (X := X)
  let F (n : ℕ) := {x ∈ D | ∃ b : B n, b.val ∩ D = {x}}
  refine ⟨F, Subset.antisymm (iUnion_subset fun n _ hx ↦ hx.1) ?_, fun n ↦ ?_⟩
  · intro x hx
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    have hxu : x ∈ U := (show x ∈ U ∩ D by rw [he]; exact rfl).1
    obtain ⟨V, hv, hxv, hs⟩ := hb x _ hu hxu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact mem_iUnion.mpr ⟨n, hx, ⟨V, hn⟩, Subset.antisymm
      ((inter_subset_inter_left D hs).trans he.subset)
      (singleton_subset_iff.mpr ⟨hxv, hx⟩)⟩
  choose g hg using fun x : F n ↦ x.property.2
  have hi : Function.Injective g := by
    intro x y he
    apply Subtype.ext
    have he' := hg x
    rw [he, hg] at he'
    exact (singleton_injective he').symm
  refine closed_discrete_of_locallyFinite (((hl n).comp_injective hi).subset fun x ↦ ?_)
  exact (hg x).symm.subset.trans inter_subset_left

/-- Under T₁, a σ-locally finite network makes a σ-discrete cover refinable
by a σ-closed-discrete cover. -/
theorem SigmaDiscreteSpace.sigmaClosedDiscrete_of_network [T1Space X] [SigmaDiscreteSpace X]
    [SigmaLocallyFiniteNetwork X] : SigmaClosedDiscreteSpace X := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  choose F hf hc using fun n ↦ SigmaLocallyFiniteNetwork.closed_discrete_layers (hd n)
  refine ⟨fun n ↦ F n.unpair.1 n.unpair.2, ?_, fun _ ↦ hc _ _⟩
  rw [Set.iUnion_unpair]
  simpa only [hf] using he

end TopologyByExample
