/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TreePiWeights.Tree

/-!
# Small ultrafilter bases forced by a tree π-base

At a node, take the immediate child sets supplied by members of a π-base through the node.
If these sets are not cofinal, use a witness to the failure as the rule for allowed children.
A π-basic open inside the resulting subtree consists entirely of nodes with cofinal traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.TreePiWeights

open Cardinal Kannan Cardinals Cardinals.Standard CardinalCharacteristics

variable {v : ℕ → Ultrafilter D} {κ : Cardinal.{0}}

private theorem rule (B : Set (Set Node)) (hb : #B ≤ κ)
    (ho : ∀ U ∈ B, @IsOpen Node (treeTopology v) U) (x : Node) :
    ∃ A ∈ children v x, ∀ U ∈ B, x ∈ U → {d | d :: x ∈ U} ⊆ A →
      SmallBase (children v x) κ := by
  classical
  by_cases h : SmallBase (children v x) κ
  · exact ⟨univ, univ_mem, fun _ _ _ _ ↦ h⟩
  by_contra! hn
  apply h
  let b (U : B) : Set D := if x ∈ U.val then {d | d :: x ∈ U.val} else univ
  refine ⟨range b, mk_range_le.trans hb, ?_, ?_⟩
  · rintro _ ⟨U, rfl⟩
    dsimp only [b]
    split
    · exact ho _ U.property x ‹_›
    exact univ_mem
  intro A hA
  obtain ⟨U, hu, hx, hs, _⟩ := hn A hA
  exact ⟨_, mem_range_self ⟨U, hu⟩, by simpa only [b, hx, ↓reduceIte] using hs⟩

/-- On some nonempty open set every node has an ultrafilter base as small as the π-weight. -/
theorem small_on_open (h : @piWeight Node (treeTopology v) ≤ κ) :
    ∃ U : Set Node, @IsOpen Node (treeTopology v) U ∧ U.Nonempty ∧
      ∀ x ∈ U, SmallBase (children v x) κ := by
  let : TopologicalSpace Node := treeTopology v
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := exists_piBase_mk_le_piWeight Node
  choose A ha hs using rule B (hb.trans h) (v := v) (fun _ hu ↦ (ho _ hu).1)
  obtain ⟨U, hu, hU⟩ := hr _ (path_open ha) ⟨[], trivial⟩
  refine ⟨U, (ho _ hu).1, (ho _ hu).2, fun x hx ↦ hs x U hu hx ?_⟩
  intro d hd
  exact (show path A (d :: x) from hU hd).1

/-- Immediate child sets detect a sequence of RK-incomparable small ultrafilters. -/
theorem small_incomparables (hv : RKIncomparable v)
    (h : @piWeight Node (treeTopology v) ≤ κ) : HasSmallIncomparables κ := by
  obtain ⟨U, ho, ⟨x, hx⟩, hs⟩ := small_on_open h
  choose y hy he using fun n : ℕ ↦ at_depth ho hx (Nat.le_add_right x.length n)
  let i (n : ℕ) := label (0, y n)
  have hi : Injective i := by
    intro n m h
    have e : y n = y m := congrArg Prod.snd (label.injective h)
    exact Nat.add_left_cancel ((he n).symm.trans (e ▸ he m))
  have hp : RKIncomparable (v ∘ i) := fun n m hnm ↦ hv _ _ (hi.ne hnm)
  let e := reindex D ℕ
  exact ⟨_, hp.encode (fun _ ↦ e) e.symm (fun _ ↦ e.left_inv),
    fun n ↦ (hs _ (hy n)).map e⟩

/-- Necessary assumptions for small π-weight. -/
theorem necessary (h : AdmitsTreePiWeight κ) :
    dominatingNumber ≤ κ ∧ HasSmallIncomparables κ := by
  obtain ⟨v, hv, hr, he⟩ := (admits_iff κ).mp h
  exact ⟨(piWeight_lower hv).trans_eq he, small_incomparables hr he.le⟩

end TopologyByExample.TreePiWeights
