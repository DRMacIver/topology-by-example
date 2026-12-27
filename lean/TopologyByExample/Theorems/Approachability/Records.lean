/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Tuple
public import TopologyByExample.Theorems.CantorColouring.Powers
public import Mathlib.Order.WithBot

/-!
# A well-ordered hierarchy of finite ordinal records

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set Cardinal Order

/-- The tags have countable initial segments under CH. -/
abbrev Tag := CantorColouring.Idx 𝔠

theorem mk_tag : #Tag = 𝔠 := CantorColouring.mk_idx _

/-- Labels name the tags, including at the base of the hierarchy. -/
def naming : Label ≃ Tag := (Cardinal.eq.mp (by rw [mk_tag]; simp [Label])).some

theorem countable_tag (h : (𝔠 : Cardinal.{0}) = succ ℵ₀) (k : Tag) : (Iic k).Countable := by
  have he := mk_Iic_lt k (by rw [mk_tag]; exact (Ordinal.type_toType _).symm)
    (aleph0_le_continuum.trans_eq mk_tag.symm)
  exact le_aleph0_iff_set_countable.mp (lt_succ_iff.mp (he.trans_eq (mk_tag.trans h)))

/-- Reserve the first tag at every stage for its ordinal. -/
def firstTag : Tag :=
  wellFounded_lt.min univ ⟨naming (fun _ ↦ false), mem_univ _⟩

theorem first_le (i : Tag) : firstTag ≤ i :=
  le_of_not_gt (wellFounded_lt.not_lt_min univ (mem_univ i))

/-- A finite record lists a stage, a tag and earlier ordinal parameters.
Records of height bottom are the names. -/
@[ext]
structure Record (L : Type) [LinearOrder L] where
  /-- The stage of construction, or bottom for names. -/
  level : WithBot L
  /-- The instruction index. -/
  tag : Tag
  /-- The ordinal parameters of the instruction. -/
  args : List L
  valid : ∀ x ∈ args, (x : WithBot L) < level

namespace Record

variable {L : Type} [LinearOrder L]

/-- Order the records by stage, by tag, and finally by their argument tuples. -/
def key (x : Record L) : WithBot L ×ₗ Tag ×ₗ Tuple L :=
  toLex (x.level, toLex (x.tag, ⟨x.args⟩))

theorem key_injective : Function.Injective (key (L := L)) := by
  intro x y h
  simp only [key, EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq, Tuple.mk.injEq] at h
  exact Record.ext h.1 h.2.1 h.2.2

instance : LinearOrder (Record L) := LinearOrder.lift' key key_injective

instance [WellFoundedLT L] : WellFoundedLT (Record L) :=
  InvImage.wf key wellFounded_lt

theorem lt_iff {x y : Record L} :
    x < y ↔ x.level < y.level ∨ x.level = y.level ∧
      (x.tag < y.tag ∨ x.tag = y.tag ∧ List.Shortlex (· < ·) x.args y.args) := by
  change key x < key y ↔ _
  simp only [key, Prod.Lex.toLex_lt_toLex, Tuple.lt_iff]

/-- A named tag at the base. -/
def base (c : Label) : Record L := ⟨⊥, naming c, [], by simp⟩

/-- The first record of the given level. -/
def mark (a : L) : Record L := ⟨a, firstTag, [], by simp⟩

theorem lt_mark_iff {x : Record L} {a : L} : x < mark a ↔ x.level < a := by
  rw [lt_iff]
  exact or_iff_left (fun h ↦ h.2.elim (first_le _).not_gt fun h ↦
    List.not_shortlex_nil_right h.2)

@[simp] theorem mark_lt_mark {a b : L} : mark a < mark b ↔ a < b :=
  lt_mark_iff.trans WithBot.coe_lt_coe

theorem mark_strict : StrictMono (mark (L := L)) := fun _ _ h ↦ mark_lt_mark.mpr h

@[simp] theorem base_lt_mark (c : Label) (a : L) : base c < mark a :=
  lt_mark_iff.mpr (WithBot.bot_lt_coe _)

theorem of_bot (x : Record L) (h : x.level = ⊥) :
    x = base (naming.symm x.tag) := by
  have he : x.args = [] := by
    by_contra hn
    obtain ⟨a, ha⟩ := List.exists_mem_of_ne_nil _ hn
    exact not_lt_bot (h ▸ x.valid a ha)
  exact Record.ext h (naming.apply_symm_apply _).symm he

end Record

end TopologyByExample.Approachability
