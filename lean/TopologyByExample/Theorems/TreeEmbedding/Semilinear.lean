/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeEmbedding.Score
public import TopologyByExample.Theorems.TreeEmbedding.Spine

/-!
# Better quasi ordering of countable trees

Record a maximal chain through the prescribed point and group all other
points by their cuts along it. Each off-chain piece is a generated tree or
a recursive state. The resulting word gives the full path decomposition
required by the minimal pattern argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

open BetterQuasiOrder

variable {T : Type} [PartialOrder T] [Countable T]

/-- Every countable order with linearly ordered predecessors admits the
path decompositions needed for the minimal pattern argument. -/
theorem Semilinear.paths (h : Semilinear T) : SplitsAlongPaths T := by
  classical
  intro A a ha
  obtain ⟨C, hac⟩ := h.spine a
  let J := C.pos '' A
  have : Countable J := ((Set.to_countable A).image C.pos).to_subtype
  let : LinearOrder J := (C.chain_pos A).linearOrder
  let F (i : J) := {x ∈ A | C.pos x = i.val}
  let L (i : J) : Letter T :=
    if ∃ x ∈ F i, x ∈ C.line then .node
    else if Generated (F i) then .side (F i) else .recur
  let w : Pattern T := { carrier := J, label := L }
  have hnode (i : J) (x : T) (hx : x ∈ F i) : x ∈ C.line ↔ L i = .node := by
    constructor
    · intro hxc
      exact ite_eq_left (show ∃ y ∈ F i, y ∈ C.line from ⟨x, hx, hxc⟩)
    · intro hl
      unfold L at hl
      split at hl
      · next hn =>
          obtain ⟨y, hy, hyc⟩ := hn
          exact C.eq_of_pos hyc (hy.2.trans hx.2.symm) ▸ hyc
      · split at hl <;> contradiction
  have hw : Admissible w := by
    intro i B he
    change L i = .side B at he
    unfold L at he
    split at he
    · contradiction
    · split at he
      · next hg => cases he; exact hg
      · contradiction
  have hd : ∃ d : Realization A (Residual A) w, d.Through a := by
    suffices hh : ∃ d : Realization A (Residual A) w, ∀ i, d.piece i = F i by
      obtain ⟨d, hd⟩ := hh
      have he (x) (hx : x ∈ A) : x ∈ F ⟨C.pos x, mem_image_of_mem _ hx⟩ := ⟨hx, rfl⟩
      refine ⟨d, fun x hx ↦ ⟨⟨C.pos x, mem_image_of_mem _ hx⟩, ?_⟩,
        ⟨C.pos a, mem_image_of_mem _ ha⟩, ?_, (hnode _ _ (he a ha)).mp hac⟩
      · rw [hd]
        exact he x hx
      · rw [hd]
        exact he a ha
    refine ⟨⟨F, fun _ _ hx ↦ hx.1, ?_, ?_, ?_, ?_⟩, fun _ ↦ rfl⟩
    · intro i hi
      constructor
      · intro x hx y hy
        exact C.eq_of_pos ((hnode _ _ hx).mpr hi) (hx.2.trans hy.2.symm)
      · obtain ⟨x, hx, he⟩ := i.property
        exact ⟨x, hx, he⟩
    · intro i hi
      refine ⟨fun _ hx ↦ hx.1, fun hg ↦ ?_⟩
      change L i = .recur at hi
      unfold L at hi
      split at hi <;> contradiction
    · intro i B hi
      change L i = .side B at hi
      unfold L at hi
      split at hi
      · contradiction
      · split at hi
        · exact Letter.side.inj hi
        · contradiction
    · intro i j hij x hx y hy
      have hl : C.pos x < C.pos y := by
        rw [hx.2, hy.2]
        exact hij
      exact ⟨(C.cross h hl).1.trans (hnode _ _ hx), (C.cross h hl).2⟩
  exact ⟨w, hw, hd⟩

/-- The suborders of a countable semilinear order are better quasi ordered
by order embedding. -/
theorem Semilinear.isBQO (h : Semilinear T) : IsBQO (Embeds (T := T)) :=
  h.paths.isBQO

/-- In any sequence of subsets of a countable semilinear order, some
earlier subset order embeds into a later one. -/
theorem Semilinear.pair (h : Semilinear T) (f : ℕ → Set T) :
    ∃ i j, i < j ∧ Nonempty (f i ↪o f j) := by
  obtain ⟨i, j, hij, he⟩ := h.isBQO.wellQuasiOrdered f
  exact ⟨i, j, hij, Embeds.iff_orderEmbedding.mp he⟩

end TopologyByExample.TreeEmbedding
