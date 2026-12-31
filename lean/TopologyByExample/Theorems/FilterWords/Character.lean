/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars

/-!
# Countable π-character on a filter tree

A countable set of labels meeting every filter member gives a
countable local π-base at every node. Conversely a local π-base
at just the root already supplies such labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- Every open neighbourhood contains a child different from the node. -/
theorem child_in_open [F.NeBot] {U : Set (Tree F)} (ho : IsOpen U)
    {s : Tree F} (hs : s ∈ U) : ∃ a, ext a s ∈ U := by
  obtain ⟨a,ha⟩ := (isOpen_iff.mp ho s hs).exists
  exact ⟨a,ha (self_mem_cone _)⟩

/-- A proper filter gives a space without isolated points. -/
theorem perfect [F.NeBot] : PerfectSpace (Tree F) := by
  refine perfectSpace_iff_forall_not_isolated.mpr fun s ↦ ?_
  by_contra hh
  rw [not_neBot, ← isOpen_singleton_iff_punctured_nhds] at hh
  obtain ⟨a,ha⟩ := child_in_open hh (mem_singleton s)
  exact Nat.succ_ne_self (List.length s)
    (congrArg (fun t : Tree F ↦ List.length t) (mem_singleton_iff.mp ha))

/-- A countable positive set of labels gives countable π-character. -/
theorem countable_pi_character {D : Set ι} (hc : D.Countable) (hp : ∃ᶠ a in F, a ∈ D) :
    CountablePiCharacter (Tree F) := by
  refine ⟨fun s ↦ ⟨_,⟨?_,?_⟩,hc.image (fun a ↦ cone (ext a s))⟩⟩
  · rintro _ ⟨a,-,rfl⟩
    exact ⟨isOpen_cone _,_,self_mem_cone _⟩
  intro U ho hs
  obtain ⟨a,ha,hU⟩ := (hp.and_eventually (isOpen_iff.mp ho s hs)).exists
  exact ⟨_,mem_image_of_mem _ ha,hU⟩

/-- For a proper filter this condition is necessary as well. -/
theorem countable_pi_character_iff [F.NeBot] :
    CountablePiCharacter (Tree F) ↔ ∃ D : Set ι, D.Countable ∧ ∃ᶠ a in F, a ∈ D := by
  refine ⟨fun h ↦ ?_,fun ⟨_,hc,hp⟩ ↦ countable_pi_character hc hp⟩
  let s : Tree F := []
  obtain ⟨B,⟨ho,hb⟩,hc⟩ := h.out s
  have h' (b : B) : ∃ a, (b.val ∩ cone (ext a s)).Nonempty := by
    obtain ⟨hu,x,hx⟩ := ho b b.property
    by_cases he : x = s
    · obtain ⟨a,ha⟩ := child_in_open hu (he ▸ hx : s ∈ b.val)
      exact ⟨a,_,ha,self_mem_cone _⟩
    have hm : x ∈ cone s := ⟨x,List.append_nil x⟩
    obtain ⟨a,ha⟩ := exists_ext hm he
    exact ⟨a,x,hx,ha⟩
  choose g hg using h'
  have := hc.to_subtype
  refine ⟨range g,countable_range _,fun hn ↦ ?_⟩
  obtain ⟨u,hu,hsub⟩ := hb _ (isOpen_star s hn) (centre _ _)
  let b : B := ⟨u,hu⟩
  obtain ⟨x,hx,ha⟩ := hg b
  rcases hsub hx with rfl | hm
  · exact self_notMem_cone_ext _ _ ha
  obtain ⟨a,han,hs⟩ := mem_iUnion₂.mp hm
  exact han ⟨b,eq_of_mem_cone_ext ha hs⟩

end TopologyByExample.FilterTree
