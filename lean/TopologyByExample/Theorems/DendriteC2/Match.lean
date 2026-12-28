/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.BranchPoints
public import TopologyByExample.Theorems.DendriteC2.Orient

/-!
# Matching closed branch sets and incident edges

The singleton embedding is closed, so recognition of the singleton
branch points also recovers a copy of their closure. The simplicial
components at those points give the edge correspondence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [ClosedEnds X] [ClosedEnds Y] [Nontrivial X] [Nontrivial Y]

/-- The image of a branch singleton is a branch singleton. -/
theorem map_branch (e : Member X ≃ₜ Member Y) {x : X} (hx : x ∈ branches X) :
    ∃ y ∈ branches Y, e (Member.single x) = Member.single y :=
  recognized_iff.mp ((branch_recognized hx).map e)

/-- Nonemptiness of the branch set is detected by the hyperspace. -/
theorem has_branch (e : Member X ≃ₜ Member Y) (h : (branches X).Nonempty) :
    (branches Y).Nonempty := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨y, hy, -⟩ := map_branch e hx
  exact ⟨y, hy⟩

private theorem image_branches (e : Member X ≃ₜ Member Y) :
    e '' (Member.single '' branches X) = Member.single '' branches Y := by
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    obtain ⟨y, hy, he⟩ := map_branch e hx
    exact ⟨y, hy, he.symm⟩
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, he⟩ := map_branch e.symm hy
    exact ⟨_, ⟨x, hx, he.symm⟩, e.apply_symm_apply _⟩

omit [Nontrivial X] in
private theorem singleton_closure :
    closure (Member.single '' branches X) = Member.single '' closure (branches X) :=
  Member.continuous_single.isClosedMap.closure_image_eq_of_continuous Member.continuous_single _

/-- The induced homeomorphism on closed branch sets. -/
theorem match_skeleton (e : Member X ≃ₜ Member Y) :
    ∃ a : Skeleton X ≃ₜ Skeleton Y,
      ∀ x, e (Member.single x.val) = Member.single (a x).val := by
  have he : e '' (Member.single '' closure (branches X)) =
      Member.single '' closure (branches Y) := by
    rw [← singleton_closure, ← singleton_closure, e.image_closure, image_branches]
  let hX := (Member.continuous_single.isClosedEmbedding Member.injective_single).isEmbedding
    |>.homeomorphImage (closure (branches X))
  let hY := (Member.continuous_single.isClosedEmbedding Member.injective_single).isEmbedding
    |>.homeomorphImage (closure (branches Y))
  let b := (hX.trans (e.image _)).trans (Homeomorph.setCongr he)
  refine ⟨b.trans hY.symm, fun x ↦ ?_⟩
  exact congrArg Subtype.val (hY.apply_symm_apply (b x)).symm

omit [Nontrivial X] in
private theorem diagonal_inj {d f : Edge X} (h : region d d = region f f) : d = f := by
  obtain ⟨K, hk⟩ := region_nonempty d d
  exact (region_labels hk (h ▸ hk)).elim And.left And.left

private theorem match_diagonal (e : Member X ≃ₜ Member Y) (h : (branches X).Nonempty)
    (d : Edge X) : ∃ f : Edge Y, e '' region d d = region f f := by
  obtain ⟨x, hx, hxd⟩ := d.incident h
  obtain ⟨y, -, he⟩ := map_branch e hx
  have hm := (diagonal_simplicial hxd).map e
  rw [he] at hm
  obtain ⟨f, hf, -⟩ := simplicial_diagonal hm
  exact ⟨f, hf⟩

/-- The edge correspondence obtained from diagonal regions. -/
theorem match_edges (e : Member X ≃ₜ Member Y) (h : (branches X).Nonempty) :
    ∃ σ : Edge X ≃ Edge Y, ∀ d, e '' region d d = region (σ d) (σ d) := by
  choose f hf using match_diagonal e h
  have hi : Injective f := by
    intro d d' hd
    have he := (hf d).trans ((congrArg (fun b ↦ region b b) hd).trans (hf d').symm)
    exact diagonal_inj (by simpa only [symm_image] using congrArg (fun C ↦ e.symm '' C) he)
  have hs : Surjective f := by
    intro b
    obtain ⟨d, hd⟩ := match_diagonal e.symm (has_branch e h) b
    refine ⟨d, diagonal_inj ?_⟩
    rw [← hf, ← hd, image_symm]
  exact ⟨Equiv.ofBijective f ⟨hi, hs⟩, hf⟩

/-- A simultaneous matching of edges and closed branch points preserving incidence. -/
theorem match_incidence (e : Member X ≃ₜ Member Y) (h : (branches X).Nonempty) :
    ∃ (a : Skeleton X ≃ₜ Skeleton Y) (σ : Edge X ≃ Edge Y),
      ∀ (x : Skeleton X) d, x.val ∈ closure d.val ↔ (a x).val ∈ closure (σ d).val := by
  obtain ⟨a, ha⟩ := match_skeleton e
  obtain ⟨σ, hs⟩ := match_edges e h
  refine ⟨a, σ, fun x d ↦ ?_⟩
  have he := in_image_closure e (z := Member.single x.val) (C := region d d)
  rw [hs, ha, single_closed, single_closed, and_self, and_self] at he
  exact he.symm

end TopologyByExample.DendriteC2
