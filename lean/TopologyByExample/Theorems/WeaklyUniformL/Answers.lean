/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Packets

/-!
# Guessing a neighbourhood assignment

Mark a finite packet containing each point's chosen label. A query asks
for a marked packet whose low part is prescribed, with a second finite
set of labels required to belong to the corresponding row.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

/-- The finite witnesses marking a neighbourhood assignment. -/
structure Marks (u : Rules) (v : Stage → ℕ) where
  /-- A finite packet for each point of the space. -/
  pack : Stage → Packet
  mem : ∀ b, (b, v b) ∈ (pack b).val
  inside : ∀ b, (pack b).val ⊆ u.row b
  valid : ∀ b, u.Valid u.row (pack b).val

theorem marks (u : Rules) (v : Stage → ℕ) : Nonempty (u.Marks v) := by
  choose P h k l using fun b ↦ u.packet b (v b)
  exact ⟨⟨P, h, k, l⟩⟩

namespace Marks

variable {u : Rules} {v : Stage → ℕ} {a b : Stage} (m : u.Marks v) (Y : Set Stage)

/-- A point from the subspace with the required incidences and low part. -/
def Witness (q : Query) (i : Stage) : Prop :=
  i ∈ Y ∧ q.1.1.val ⊆ u.row i ∧ (m.pack i).val ∩ through q.2 = q.1.2.val

/-- Choose the entire packet of such a point, returning the empty packet if none exists. -/
def answer (q : Query) : Packet := by
  classical
  exact if h : ∃ i, m.Witness Y q i then m.pack h.choose else ⟨∅, finite_empty⟩

theorem found {q : Query} (h : m.Witness Y q b) :
    ∃ i, m.Witness Y q i ∧ m.answer Y q = m.pack i := by
  have he : ∃ i, m.Witness Y q i := ⟨b, h⟩
  exact ⟨he.choose, he.choose_spec, dite_eq_left he⟩

theorem origin {q : Query} (h : (m.answer Y q).val.Nonempty) :
    ∃ i ∈ Y, m.answer Y q = m.pack i := by
  by_cases he : ∃ i, m.Witness Y q i
  · exact ⟨he.choose, he.choose_spec.1, dite_eq_left he⟩
  simp [answer, he] at h

theorem covered (ha : Represents (u.guide a) (m.answer Y))
    (hh : u.Hit a (u.row b)) : ∃ i ∈ Y ∩ Iio a, (i, v i) ∈ u.row b := by
  obtain ⟨p, hp, hne, hsub⟩ := hh
  obtain ⟨hbelow, q, rfl⟩ := ha.2.1 p hp
  obtain ⟨i, hi, he⟩ := m.origin Y hne
  rw [he] at hbelow hsub
  exact ⟨i, ⟨hi, hbelow (m.mem i)⟩, hsub (m.mem i)⟩

/-- The high point itself witnesses that the query is meaningful. -/
theorem witness {i : Stage} (hi : i < a) (hb : b ∈ Y)
    {H W : Packet} (hh : H.val ⊆ u.row b) (hw : (m.pack b).val ∩ below a = W.val)
    (hwi : W.val ⊆ through i) : m.Witness Y ((H, W), i) b := by
  refine ⟨hb, hh, ?_⟩
  change (m.pack b).val ∩ through i = W.val
  rw [← hw] at hwi ⊢
  exact Subset.antisymm (inter_subset_inter_right _ (before hi))
    (subset_inter inter_subset_left hwi)

end Marks

end Rules

end TopologyByExample.WeaklyUniformL
