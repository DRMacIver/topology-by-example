/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianBranches
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
import all TopologyByExample.Theorems.ArtinianAttachmentDimension
import all TopologyByExample.Theorems.ArtinianAttachmentProduct
import Mathlib.Tactic.TypeStar

/-!
# Covering dimension and attached ultraconnected branches

In a finite open cover one colour suffices on each ultraconnected branch.
If the marked closures are pairwise disjoint and ultraconnected, a
shrinking on the original space needs only one colour at each mark.
Each joining point therefore needs at most two colours.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Branches

variable {X ι T : Type*} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- A dimension bound on the extension restricts to the original space. -/
theorem dimension_restrict {d : ℕ} (h : CoveringDimLe (Branches a T) d) :
    CoveringDimLe X d := by
  intro k U ho hc
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ project ⁻¹' U l)
    (fun l ↦ (ho l).preimage continuous_project)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨fun l ↦ old ⁻¹' V l, fun l ↦ (hv l).preimage old_closed.continuous,
    fun l _ ht ↦ hs l ht, ?_, fun x ↦ hb (old x)⟩
  rw [← preimage_iUnion, hu, preimage_univ]

private def extend (V : Set X) (p : ι → Prop) : Set (Branches a T) := {z | match z with
  | old x => x ∈ V
  | joint i => a i ∈ V ∨ p i
  | tip i _ => p i}

private theorem open_extend {V : Set X} (ho : IsOpen V) (p : ι → Prop) :
    IsOpen (extend (a := a) (T := T) V p) := by
  refine ⟨ho, fun i ↦ ?_, fun _ ↦ Or.inl, fun _ _ ↦ Or.inr⟩
  by_cases h : p i
  · rw [show tip i ⁻¹' extend (a := a) (T := T) V p = univ by ext; simp [extend, h]]
    exact isOpen_univ
  rw [show tip i ⁻¹' extend (a := a) (T := T) V p = ∅ by ext; simp [extend, h]]
  exact isOpen_empty

/-- Ultraconnected branches preserve every positive dimension bound when
the marked closures are pairwise disjoint and ultraconnected. -/
theorem dimension_iff [Finite ι] [Nonempty T] [UltraconnectedSpace T]
    (hd : Pairwise fun i j ↦ Disjoint (closure {a i}) (closure {a j}))
    (ht : ∀ i, UltraconnectedSpace (closure {a i})) {d : ℕ} (hdim : 1 ≤ d) :
    CoveringDimLe (Branches a T) d ↔ CoveringDimLe X d := by
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, hv, hs, hu, hb⟩ := h k (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  obtain ⟨W, c, hw, hsub, hcov, hmark⟩ := ChainAttachment.refine_marks hd ht V hv hu
  have aux (i : ι) : ∃ l, ∀ t, tip i t ∈ U l := UltraconnectedProduct.one_member
    (fun l ↦ tip i ⁻¹' U l) (fun l ↦ (ho l).2.1 _)
    (fun t ↦ mem_iUnion.mp (hc.symm ▸ mem_univ (tip i t)) : ∀ t, ∃ l, tip i t ∈ U l)
  choose b he using aux
  refine ⟨fun l ↦ extend (W l) (fun i ↦ b i = l), fun l ↦ open_extend (hw l) _, ?_, ?_, ?_⟩
  · rintro l (x | i | ⟨i, t⟩) hx
    · exact hs l (hsub l hx)
    · rcases hx with hx | rfl
      · exact (to_mark _).mem_open (ho l) (hs l (hsub l hx))
      exact (to_tip _ _).mem_open (ho _) (he i (Classical.arbitrary T))
    exact (show b i = l from hx) ▸ he i t
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z with
    | old x => change ∃ l, x ∈ W l; exact mem_iUnion.mp (hcov.symm ▸ mem_univ x)
    | joint i => exact ⟨b i, Or.inr rfl⟩
    | tip i t => exact ⟨b i, rfl⟩
  rintro (x | i | ⟨i, t⟩)
  · exact (ncard_le_ncard (fun l hl ↦ hsub l (show x ∈ W l from hl))).trans (hb x)
  · refine (ncard_le_ncard (t := ({b i, c i} : Set (Fin k))) ?_).trans ?_
    · rintro l (hx | he)
      · exact Or.inr (hmark _ _ hx).symm
      exact Or.inl he.symm
    exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact Nat.add_le_add_right hdim 1)
  refine (ncard_le_ncard (t := ({b i} : Set (Fin k))) ?_).trans ?_
  · intro l hl
    exact (show b i = l from hl).symm
  rw [ncard_singleton]
  exact Nat.le.step hdim

variable {F Y : Type*} [TopologicalSpace F] [TopologicalSpace Y]
open ChainAttachment (mark marks_disjoint marks_ultra)

private theorem ultra_of_dimension [Nonempty (closedPoints F)] [Nonempty T]
    {b : Y} (hb : ∀ y, b ⤳ y)
    (hd : DimAtMostOneSpace (Branches (mark (F := F) b) T)) : UltraconnectedSpace Y := by
  obtain ⟨i⟩ := ‹Nonempty (closedPoints F)›
  let E := Branches (mark (F := F) b) T
  let f : F × Y → E := old
  refine ⟨fun y z ↦ ?_⟩
  by_contra hn
  have hdis : Disjoint (closure {y}) (closure {z}) := disjoint_left.mpr
    fun t hy hz ↦ hn ⟨t, hy, hz⟩
  have hcl : IsClosedEmbedding f := old_closed
  have hsep (D : Set (F × Y)) : Disjoint (range (tip i : T → E)) (f '' D) := by
    rw [disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨p, _, he⟩
    cases he
  have hp (t : Y) : (joint i : E) ⤳ old (i.val, t) := (to_mark _).trans
    ((show mark b i ⤳ (i.val, t) from specializes_prod.mpr ⟨specializes_rfl, hb _⟩).map
      old_closed.continuous)
  exact ChainAttachment.three (tip_closed i).isClosed_range
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hsep _) (hsep _) (disjoint_image_of_injective hcl.injective (hdis.preimage Prod.snd))
    (joint i) ⟨_, mem_range_self (Classical.arbitrary T), to_tip _ _⟩
    ⟨_, mem_image_of_mem f (show (i.val, y) ∈ Prod.snd ⁻¹' closure {y}
      from subset_closure (mem_singleton _)), hp _⟩
    ⟨_, mem_image_of_mem f (show (i.val, z) ∈ Prod.snd ⁻¹' closure {z}
      from subset_closure (mem_singleton _)), hp _⟩ hd

/-- A second disjoint closed subset on a marked line would require a
third colour at its joining point. -/
theorem dimension_mark_iff [Nonempty (closedPoints F)] [Finite (closedPoints F)]
    [Nonempty T] [UltraconnectedSpace T] {b : Y} (hb : ∀ y, b ⤳ y) :
    DimAtMostOneSpace (Branches (mark (F := F) b) T) ↔
      DimAtMostOneSpace (F × Y) ∧ UltraconnectedSpace Y := by
  refine ⟨fun h ↦ ⟨⟨dimension_restrict h.out⟩, ultra_of_dimension hb h⟩, ?_⟩
  rintro ⟨h, h'⟩
  exact ⟨(dimension_iff (marks_disjoint hb) (marks_ultra hb) le_rfl).mpr h.out⟩

end TopologyByExample.Branches
