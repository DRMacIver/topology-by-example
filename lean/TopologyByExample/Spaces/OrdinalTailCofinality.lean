/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailLevels
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Cofinality and the weak Lindelöf property

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- The alphabet has a countable cofinal subset. -/
def Short (I : Type) [LinearOrder I] : Prop :=
  ∃ S : Set I, S.Countable ∧ ∀ i : I, ∃ a ∈ S, i ≤ a

/-- Every set of at most ℵ₁ letters has a strict upper bound. -/
def Long (I : Type) [LinearOrder I] : Prop :=
  ∀ S : Set I, #S ≤ ℵ₁ → ∃ b, ∀ a ∈ S, a < b

variable {I : Type} [LinearOrder I]

theorem above_countable (h : ¬Short I) {S : Set I} (hs : S.Countable) :
    ∃ b, ∀ a ∈ S, a < b := by
  by_contra! hn
  exact h ⟨S, hs, hn⟩

theorem Long.not_short (h : Long I) : ¬Short I := by
  rintro ⟨S, hs, hc⟩
  obtain ⟨b, hb⟩ := h S (hs.le_aleph0.trans aleph0_lt_aleph_one.le)
  obtain ⟨a, ha, he⟩ := hc b
  exact (hb a ha).not_ge he

variable [Nonempty I]

theorem not_weak (h : ¬ Short I) : ¬WeaklyLindelofSpace (Space I) := by
  intro hw
  let U (i : I) := {x : Space I | ⊤ ∈ x.val}ᶜ ∪ {x | (i : WithTop I) ∈ x.val}
  have ho (i : I) : IsOpen (U i) :=
    (test_clopen _).isClosed.isOpen_compl.union (test_clopen _).isOpen
  have hc (x : Space I) : ∃ i, x ∈ U i := by
    obtain ⟨b, hb⟩ := settled x
    by_cases hx : ⊤ ∈ x.val
    · exact ⟨b, Or.inr ((hb b le_rfl).mpr hx)⟩
    exact ⟨b, Or.inl hx⟩
  obtain ⟨S, hs, hd⟩ := WeaklyLindelofSpace.elim U ho hc
  obtain ⟨b, hb⟩ := above_countable h hs
  let K := insert (⊤ : WithTop I) ((fun i : I ↦ (i : WithTop I)) '' S)
  have hk : K.Countable := (hs.image _).insert _
  obtain ⟨x, hx, ho⟩ := mem_closure_iff.mp (hd (point b)) _
    (box_clopen (point b) hk).isOpen mem_box
  obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp ho
  rcases hv with hy | hy
  · exact hy ((hx ⊤ (Or.inl rfl)).mpr (top_mem_tail _))
  exact (hb i hi).not_ge
    (mem_tail.mp ((hx _ (Or.inr (mem_image_of_mem _ hi))).mp hy))

variable [WellFoundedLT I]

theorem Short.lindelof (h : Short I) : LindelofSpace (Space I) := by
  obtain ⟨S, hs, hc⟩ := h
  have he : (⋃ b ∈ S, level b) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨a, ha⟩ := settled x
    obtain ⟨b, hb, hab⟩ := hc a
    exact mem_iUnion₂.mpr ⟨b, hb, (ha.mono hab).bounded⟩
  apply isLindelof_univ_iff.mp
  rw [← he]
  exact hs.isLindelof_biUnion fun b _ ↦ level_lindelof b

theorem covers (I : Type) [LinearOrder I] [Nonempty I] [WellFoundedLT I] :
    (LindelofSpace (Space I) ↔ Short I) ∧ (WeaklyLindelofSpace (Space I) ↔ Short I) := by
  have weak [LindelofSpace (Space I)] := WeaklyLindelofSpace.of_lindelof (X := Space I)
  exact ⟨⟨fun _ ↦ of_not_not fun h ↦ not_weak h weak, Short.lindelof⟩,
    ⟨fun hw ↦ of_not_not fun h ↦ not_weak h hw, fun h ↦ by have := h.lindelof; exact weak⟩⟩

end TopologyByExample.OrdinalTail
