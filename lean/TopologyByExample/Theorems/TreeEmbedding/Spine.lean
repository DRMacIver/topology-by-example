/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Spines and cuts in semilinear orders

A maximal chain in a semilinear order is downward closed. Record each
point by the initial segment of spine points below it, tagging a spine
point before an off-spine piece at the same cut. This preserves exactly
the comparisons required for a decomposition along the spine.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeEmbedding

variable {T : Type} [PartialOrder T]

/-- An order tree here need only have linearly ordered predecessor sets.
There is no root or well-foundedness requirement. -/
def Semilinear (T : Type) [PartialOrder T] : Prop :=
  ∀ ⦃x y z : T⦄, x ≤ z → y ≤ z → x ≤ y ∨ y ≤ x

/-- A chain with every predecessor of every member on the chain. -/
structure Spine (T : Type) [PartialOrder T] where
  /-- Points of the chain. -/
  line : Set T
  /-- The points are totally ordered. -/
  chain : IsChain (· ≤ ·) line
  /-- No point outside the chain precedes a member. -/
  down : ∀ ⦃x y⦄, x ≤ y → y ∈ line → x ∈ line

/-- Extend a designated point to a downward closed chain. -/
theorem Semilinear.spine (h : Semilinear T) (a : T) : ∃ C : Spine T, a ∈ C.line := by
  obtain ⟨S, hs, ha⟩ := (show IsChain (· ≤ ·) {a} from IsChain.singleton).exists_maxChain
  refine ⟨⟨S, hs.1, ?_⟩, ha (mem_singleton _)⟩
  intro x y hxy hy
  have hi : IsChain (· ≤ ·) (insert x S) := by
    apply hs.1.insert
    intro z hz _
    rcases hs.1.total hz hy with hzy | hyz
    · exact h hxy hzy
    · exact .inl (hxy.trans hyz)
  exact (hs.2 hi (subset_insert _ _)).symm ▸ mem_insert _ _

namespace Spine

variable (C : Spine T) {x y : T}

/-- The initial segment determined by a point. -/
def cut (x : T) : Set T := C.line ∩ Iic x

/-- Cuts along a chain are nested. -/
theorem nested (x y : T) : C.cut x ⊆ C.cut y ∨ C.cut y ⊆ C.cut x := by
  by_cases h : C.cut x ⊆ C.cut y
  · exact .inl h
  obtain ⟨u, hu, hn⟩ := not_subset.mp h
  refine .inr fun v hv ↦ ⟨hv.1, ?_⟩
  rcases C.chain.total hv.1 hu.1 with hle | hle
  · exact hle.trans hu.2
  · exact (hn ⟨hu.1, hle.trans hv.2⟩).elim

open Classical in
/-- A spine point comes before off-spine points at its cut. -/
def pos (x : T) : Set T ×ₗ Bool :=
  toLex (C.cut x, if x ∈ C.line then false else true)

/-- The set of positions of any subset is a chain. -/
theorem chain_pos (A : Set T) : IsChain (· < ·) (C.pos '' A) := by
  classical
  rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
  have hcmp : C.pos x ≤ C.pos y ∨ C.pos y ≤ C.pos x := by
    unfold pos
    rw [Prod.Lex.toLex_le_toLex, Prod.Lex.toLex_le_toLex]
    rcases C.nested x y with h | h
    · rcases (show C.cut x ≤ C.cut y from h).eq_or_lt with he | hl
      · exact (le_total _ _).imp (fun h ↦ .inr ⟨he, h⟩) (fun h ↦ .inr ⟨he.symm, h⟩)
      · exact .inl (.inl hl)
    · rcases (show C.cut y ≤ C.cut x from h).eq_or_lt with he | hl
      · exact (le_total _ _).imp (fun h ↦ .inr ⟨he.symm, h⟩) (fun h ↦ .inr ⟨he, h⟩)
      · exact .inr (.inl hl)
  exact hcmp.imp (fun h ↦ h.lt_of_ne hne) (fun h ↦ h.lt_of_ne hne.symm)

/-- A spine point is below every point at the same or a later cut. -/
theorem le_of_mem (hx : x ∈ C.line) (he : C.pos x ≤ C.pos y) : x ≤ y := by
  have hs : C.cut x ⊆ C.cut y := Prod.Lex.monotone_fst _ _ he
  exact (hs ⟨hx, self_mem_Iic⟩).2

/-- An off-spine point and each of its successors have identical positions. -/
theorem pos_eq (h : Semilinear T) (hx : x ∉ C.line) (hxy : x ≤ y) : C.pos x = C.pos y := by
  have hy : y ∉ C.line := fun hy ↦ hx (C.down hxy hy)
  have he : C.cut x = C.cut y := by
    refine Subset.antisymm (fun _ hv ↦ ⟨hv.1, le_trans hv.2 hxy⟩) fun v hv ↦ ⟨hv.1, ?_⟩
    exact (h hv.2 hxy).resolve_right fun hle ↦ hx (C.down hle hv.1)
  simp only [pos, he, hx, hy, ↓reduceIte]

/-- A position containing a spine point contains no other point. -/
theorem eq_of_pos (hx : x ∈ C.line) (he : C.pos x = C.pos y) : x = y := by
  have hy : y ∈ C.line := by
    by_contra hn
    have ht := congrArg (fun p : Set T ×ₗ Bool ↦ (ofLex p).2) he
    simp [pos, hx, hn] at ht
  exact le_antisymm (C.le_of_mem hx he.le) (C.le_of_mem hy he.ge)

/-- Comparisons between distinct positions. -/
theorem cross (h : Semilinear T) (he : C.pos x < C.pos y) :
    (x ≤ y ↔ x ∈ C.line) ∧ ¬ y ≤ x := by
  refine ⟨⟨fun hxy ↦ by_contra fun hn ↦ he.ne (C.pos_eq h hn hxy),
    fun hx ↦ C.le_of_mem hx he.le⟩, fun hyx ↦ ?_⟩
  by_cases hy : y ∈ C.line
  · by_cases hx : x ∈ C.line
    · exact he.ne (congrArg C.pos (le_antisymm (C.le_of_mem hx he.le) hyx))
    have hrev : C.pos y ≤ C.pos x := by
      rw [pos, pos, Prod.Lex.toLex_le_toLex']
      exact ⟨fun _ hv ↦ ⟨hv.1, le_trans hv.2 hyx⟩, fun _ ↦ by simp [hy, hx]⟩
    exact he.not_ge hrev
  · exact he.ne' (C.pos_eq h hy hyx)

end Spine

end TopologyByExample.TreeEmbedding
