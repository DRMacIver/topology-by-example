/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ContactAction
public import TopologyByExample.Spaces.LargeRigidTree
public import TopologyByExample.Spaces.SparseTwin053
public import TopologyByExample.Spaces.TinyBundle016
public import TopologyByExample.Theorems.SmallClasses

/-!
# The root and its children in the continuum-sized rigid tree

The subspace topology is the single ultrafilter topology for the ultrafilter
at the root. Countable sets are closed and the root is nonisolated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology Cardinal

namespace TopologyByExample.RootLayer

open LargeRigidTree

/-- The root and the single-letter words. -/
inductive X
  | root
  | leaf (a : Letter ℝ)

open X

/-- The inclusion into the rigid tree. -/
def incl : X → Space ℝ
  | root => []
  | leaf a => [a]

instance : TopologicalSpace X := .induced incl inferInstance

private theorem emb : IsEmbedding incl := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (_ | a) (_ | b) h
  · rfl
  · cases h
  · cases h
  · exact congrArg leaf (List.cons.inj h).1

/-- The points are closed. -/
instance t1 : T1Space X := emb.t1Space

/-- Perfect normality passes to the root layer. -/
instance perfectlyNormal : PerfectlyNormalSpace X := emb.isInducing.perfectlyNormalSpace

/-- The root and a leaf are distinct. -/
instance : Nontrivial X := ⟨root, leaf (0, 0, 0), by simp⟩

/-- Sets containing the root are open precisely when they include a large set of leaves. -/
theorem open_iff {S : Set X} :
    IsOpen S ↔ (root ∈ S → leaf ⁻¹' S ∈ u ([] : Space ℝ)) := by
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨U, ho, rfl⟩ h
    exact (LargeRigidTree.isOpen_iff.mp ho) [] h
  · intro h
    let T : Set (Space ℝ) := {x | match x with
      | [] => root ∈ S
      | [a] => leaf a ∈ S
      | _ :: _ :: _ => True}
    refine ⟨T, LargeRigidTree.isOpen_iff.mpr ?_, ?_⟩
    · rintro (_ | ⟨a, x⟩) hx
      · exact h hx
      · exact Eventually.of_forall fun _ ↦ trivial
    · ext x
      cases x <;> rfl

private theorem root_limit : ¬ IsOpen ({root} : Set X) := by
  intro h
  have hm := open_iff.mp h rfl
  obtain ⟨a, ha⟩ := Ultrafilter.nonempty_of_mem hm
  cases (show leaf a = root from ha)

/-- Only the root is nonisolated. -/
instance almostDiscrete : AlmostDiscreteSpace X :=
  ⟨root, root_limit, fun _ hx ↦ open_iff.mpr fun h ↦ (hx (Eq.symm h)).elim⟩

/-- The ultrafilter decides which open sets accumulate at the root. -/
instance extremallyDisconnected : ExtremallyDisconnected X := by
  constructor
  intro U ho
  by_cases h : leaf ⁻¹' U ∈ u ([] : Space ℝ)
  · exact open_iff.mpr fun _ ↦ mem_of_superset h (preimage_mono subset_closure)
  · have hc : IsClosed U := isOpen_compl_iff.mp (open_iff.mpr fun _ ↦ by
      rwa [preimage_compl, Ultrafilter.compl_mem_iff_notMem])
    rwa [hc.closure_eq]

/-- Every countable set is closed but the leaves accumulate at the root. -/
theorem not_tight : ¬ CountablyTightSpace X := by
  intro h
  have hr : root ∈ closure ({root}ᶜ : Set X) := by
    by_contra hn
    apply root_limit
    have eq : (closure ({root}ᶜ : Set X))ᶜ = {root} :=
      Subset.antisymm (fun _ hx ↦ by_contra fun hn ↦ hx (subset_closure hn))
        (singleton_subset_iff.mpr hn)
    rw [← eq]
    exact isClosed_closure.isOpen_compl
  obtain ⟨C, hs, hc, hm⟩ := h.out _ _ hr
  have hcl := (LargeRigidTree.isClosed_of_countable (hc.image incl)).preimage emb.continuous
  rw [preimage_image_eq _ emb.injective] at hcl
  exact hs (hcl.closure_subset hm) rfl

/-- There are continuum many leaves. -/
theorem cardinality : #X = 𝔠 := by
  have hi : Function.Injective (fun t : ℝ ↦ leaf (t, t, 0)) := by
    intro a b h
    exact (Prod.mk.inj (leaf.inj h)).1
  refine le_antisymm ((mk_le_of_injective emb.injective).trans_eq ?_) ?_
  · rw [LargeRigidTree.cardinality, mk_real]
  · rw [← mk_real]
    exact mk_le_of_injective hi

end TopologyByExample.RootLayer
