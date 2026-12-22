/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MixedPowersJoinTransfer

/-!
# A family of joins indexed by sets of coordinates

Read the eventual letter of a sequence in a direct product on a chosen set of
coordinates. The resulting Hausdorff group topologies form an order copy of
the power set, with joins corresponding to unions. The empty set corresponds
to the common first-countable topology of finite term observations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open TopologyByExample.Cardinals

namespace TopologyByExample.MixedPowers
open FrechetJoin OpenProblems.Solutions.OkunevProduct

variable {I : Type} (Y : I → Type) [∀ i, AddCommGroup (Y i)]

/-- Restrict a letter to a chosen set of coordinates. -/
def read (S : Set I) : ((i : I) → Y i) →+ ((i : S) → Y i) :=
  AddMonoidHom.pi fun i ↦ Pi.evalAddMonoidHom Y i.val

/-- Insert zeros outside the chosen coordinates. -/
theorem read_onto (S : Set I) : Surjective (read Y S) := by
  classical
  intro y
  exact ⟨fun i ↦ if h : i ∈ S then y ⟨i, h⟩ else 0,
    funext fun i ↦ dite_eq_left i.property⟩

variable [∀ i, TopologicalSpace (Y i)]

/-- Test exactly the chosen coordinates of the eventual letter. -/
abbrev joined (S : Set I) : TopologicalSpace (Egrp ((i : I) → Y i)) := tested (read Y S)

/-- The topology for a smaller set of tests is coarser. -/
theorem joined_le {S T : Set I} (h : T ⊆ S) : joined Y S ≤ joined Y T := by
  let := joined Y S
  obtain ⟨hf, hs, _⟩ := tested_continuous (read Y S)
  have ht : Continuous (value (read Y T)) :=
    continuous_pi fun i ↦ (continuous_apply (⟨i, h i.property⟩ : S)).comp hf
  exact (ht.prodMk hs).le_induced

/-- A missing coordinate cannot be controlled even with all the other tests. -/
theorem joined_le_iff [∀ i, T1Space (Y i)] [∀ i, Nontrivial (Y i)] {S T : Set I} :
    joined Y S ≤ joined Y T ↔ T ⊆ S := by
  classical
  refine ⟨fun h i hi ↦ ?_, joined_le Y⟩
  by_contra hn
  obtain ⟨b, hb⟩ := exists_ne (0 : Y i)
  let D := (j : I) → Y j
  let O : Set (Egrp D) := {x | x.val.1 i ≠ b}
  have ho : IsOpen[joined Y T] O := by
    let := joined Y T
    have hc := (continuous_apply (⟨i, hi⟩ : T)).comp (tested_continuous (read Y T)).1
    exact (isClosed_singleton (x := b)).isOpen_compl.preimage hc
  obtain ⟨V, hv, he⟩ := tested_local (read Y S) (h _ ho) (x := 0) hb.symm
  let d : D := Pi.single i b
  have hd : read Y S d = value (read Y S) 0 := by
    rw [map_zero]
    exact funext fun j ↦ Pi.single_eq_of_ne (fun h : j.val = i ↦ hn (h ▸ j.property)) _
  obtain ⟨x, hx, hx'⟩ := he d (hd.symm ▸ mem_of_mem_nhds hv)
  exact hx ((congrFun hx' i).trans (Pi.single_eq_same _ _))

/-- With no additional tests one recovers the common first-countable topology. -/
theorem joined_empty : joined Y ∅ = coarse ((i : I) → Y i) := by
  refine le_antisymm (tested_continuous (read Y ∅)).2.2 ?_
  let := coarse ((i : I) → Y i)
  have h : Continuous (value (read Y ∅)) := continuous_pi fun i ↦ i.property.elim
  have ht : Continuous (terms (L := (i : I) → Y i)) := continuous_induced_dom
  exact (h.prodMk ht).le_induced

/-- Any nonempty union of sets of tests corresponds to their topological join.
The order on topologies is reverse inclusion of open sets. -/
theorem joined_union {J : Type} [Nonempty J] (S : J → Set I) :
    joined Y (⋃ j, S j) = ⨅ j, joined Y (S j) := by
  refine le_antisymm (le_iInf fun j ↦ joined_le Y (subset_iUnion S j)) ?_
  let := ⨅ j, joined Y (S j)
  have hc (j : J) : Continuous (value (read Y (S j))) :=
    continuous_iff_le_induced.mpr ((iInf_le (fun j ↦ joined Y (S j)) j).trans
      (tested_continuous (read Y (S j))).1.le_induced)
  have hf : Continuous (value (read Y (⋃ j, S j))) := by
    refine continuous_pi fun i ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.mp i.property
    exact (continuous_apply (⟨i.val, hj⟩ : S j)).comp (hc j)
  let j := Classical.arbitrary J
  have ht : Continuous (terms (L := (i : I) → Y i)) :=
    continuous_iff_le_induced.mpr ((iInf_le (fun j ↦ joined Y (S j)) j).trans
      (tested_continuous (read Y (S j))).2.2)
  exact (hf.prodMk ht).le_induced

/-- These are all Hausdorff topological group structures on one additive group. -/
theorem joined_properties [∀ i, IsTopologicalAddGroup (Y i)] [∀ i, T2Space (Y i)]
    (S : Set I) :
    letI := joined Y S
    IsTopologicalAddGroup (Egrp ((i : I) → Y i)) ∧ T2Space (Egrp ((i : I) → Y i)) := by
  let := joined Y S
  exact ⟨isTopologicalAddGroup_induced ((value (read Y S)).prod terms),
    (tested_embedding (read Y S)).t2Space⟩

end TopologyByExample.MixedPowers
