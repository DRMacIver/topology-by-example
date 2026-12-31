/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalGridFamilies

/-!
# Assigning almost disjoint sets to distinct columns

Each selected set is attached to its own column. This is possible
since the grid and the ordinals each have at most continuum many
countable subsets. Additional columns ensure that every ordinal is
used, and a chosen ordinal has countably many dedicated columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter Cardinal

namespace TopologyByExample.OrdinalGrid

noncomputable section

/-- Each tag receives its own column. -/
abbrev Tag :=
  ↥(family OrdinalBlock).sets ⊕ ↥(family GridBlock).sets ⊕ OmegaOne ⊕ ℕ

private theorem mk_family {X : Type} (P : Set X → Prop) (h : #X ≤ 𝔠)
    (hs : ∀ A, P A → A.Countable) : #↥(family P).sets ≤ 𝔠 := by
  calc
    _ ≤ #{s : Set X // #s ≤ ℵ₀} :=
      mk_subtype_le_of_subset fun A hA ↦
        mk_le_aleph0_iff.mpr (hs A ((family P).good _ hA)).to_subtype
    _ ≤ max #X ℵ₀ ^ ℵ₀ := Cardinal.mk_bounded_set_le X ℵ₀
    _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le h aleph0_le_continuum)
    _ = 𝔠 := continuum_power_aleph0

private theorem size_sum {X Y : Type} (hx : #X ≤ 𝔠) (hy : #Y ≤ 𝔠) : #(X ⊕ Y) ≤ 𝔠 := by
  rw [mk_sum, lift_id, lift_id]
  exact (add_le_add hx hy).trans_eq continuum_add_self

/-- The set of tags has size at most the continuum. -/
theorem tags_le : #Tag ≤ #Label := by
  have hL : #Label = 𝔠 := by simp [Label]
  rw [hL]
  have hg : #Grid ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, hL, mk_nat]
    exact (mul_le_mul' aleph0_le_continuum le_rfl).trans_eq continuum_mul_self
  exact size_sum (mk_family _ mk_ordinals fun _ h ↦ h.1)
    (size_sum (mk_family _ hg fun _ h ↦ h.1)
      (size_sum mk_ordinals (mk_nat.le.trans aleph0_le_continuum)))


/-- Distinct tags receive distinct columns. -/
def code : Tag ↪ Label := Classical.choice ((Cardinal.le_def _ _).mp tags_le)

/-- Distinguished ordinal used at all the extra columns. -/
def root : OmegaOne := ⊥

/-- Ordinals assigned to a tag. -/
def ordTag : Tag → Set OmegaOne
  | .inl A => A.val
  | .inr (.inl _) => ∅
  | .inr (.inr (.inl a)) => {a}
  | .inr (.inr (.inr _)) => {root}

/-- Grid points assigned to a tag. -/
def gridTag : Tag → Set Grid
  | .inl _ => ∅
  | .inr (.inl A) => A.val
  | .inr (.inr _) => ∅

/-- The assigned ordinals of a column, empty at unassigned columns. -/
def ordAt := Function.extend code ordTag (fun _ ↦ ∅)

/-- The assigned grid points of a column, empty at unassigned columns. -/
def gridAt := Function.extend code gridTag (fun _ ↦ ∅)

@[simp] theorem ordAt_code (v : Tag) : ordAt (code v) = ordTag v :=
  code.injective.extend_apply _ _ _

@[simp] theorem gridAt_code (v : Tag) : gridAt (code v) = gridTag v :=
  code.injective.extend_apply _ _ _

theorem ord_cases (y : Label) : (ordAt y).Finite ∨
    ∃ A : ↥(family OrdinalBlock).sets, y = code (.inl A) ∧ ordAt y = A.val := by
  by_cases h : ∃ v, code v = y
  · obtain ⟨v, rfl⟩ := h
    rw [ordAt_code]
    rcases v with A | A | a | n
    · exact .inr ⟨A, rfl, rfl⟩
    · exact .inl finite_empty
    · exact .inl (finite_singleton _)
    · exact .inl (finite_singleton _)
  · rw [ordAt, Function.extend_apply' _ _ _ h]
    exact .inl finite_empty

theorem grid_cases (y : Label) : gridAt y = ∅ ∨
    ∃ A : ↥(family GridBlock).sets, y = code (.inr (.inl A)) ∧ gridAt y = A.val := by
  by_cases h : ∃ v, code v = y
  · obtain ⟨v, rfl⟩ := h
    rw [gridAt_code]
    rcases v with A | A | v
    · exact .inl rfl
    · exact .inr ⟨A, rfl, rfl⟩
    · exact .inl rfl
  · rw [gridAt, Function.extend_apply' _ _ _ h]
    exact .inl rfl

theorem ord_good (y : Label) : OrdinalBlock (ordAt y) := by
  rcases ord_cases y with hf | ⟨A, -, he⟩
  · exact ⟨hf.countable, hf.isCompact, _, (hf.image label).isClosed,
      (preimage_image_eq _ label.injective).symm⟩
  rw [he]
  exact (family _).good _ A.property

theorem grid_good (y : Label) : GridBlock (gridAt y) := by
  rcases grid_cases y with he | ⟨A, -, he⟩
  · rw [he]
    simp [GridBlock]
  rw [he]
  exact (family _).good _ A.property

theorem ord_ad {y z : Label} (hne : y ≠ z) : (ordAt y ∩ ordAt z).Finite := by
  rcases ord_cases y with hf | ⟨A, hy, ha⟩
  · exact hf.subset inter_subset_left
  rcases ord_cases z with hf | ⟨B, hz, hb⟩
  · exact hf.subset inter_subset_right
  rw [ha, hb]
  refine (family _).ad _ A.property _ B.property fun he ↦ hne ?_
  rw [hy, hz, Subtype.ext he]

theorem grid_ad {y z : Label} (hne : y ≠ z) : (gridAt y ∩ gridAt z).Finite := by
  rcases grid_cases y with he | ⟨A, hy, ha⟩
  · simp [he]
  rcases grid_cases z with he | ⟨B, hz, hb⟩
  · simp [he]
  rw [ha, hb]
  refine (family _).ad _ A.property _ B.property fun he ↦ hne ?_
  rw [hy, hz, Subtype.ext he]

end

end TopologyByExample.OrdinalGrid
