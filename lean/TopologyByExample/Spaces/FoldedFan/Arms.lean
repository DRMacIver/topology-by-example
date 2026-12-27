/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FoldedFan.Quotient
public import TopologyByExample.Theorems.DendroidPasting
import Mathlib.Order.CompleteLatticeIntervals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The three arms of a folded spoke

The two parts beyond the ends of a fold meet at one point. The folded
part is an extra arc attached there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.FoldedFan


open DendroidPasting

/-- The entire spoke indexed by an address, including the vertex. -/
def spoke (c : Address) := range (point c)

/-- Initial part of a spoke, up to the lower end of the fold. -/
def first (c : Address) := point c '' {t | t.val ≤ low c}

/-- Terminal part of a spoke, starting at the upper end of the fold. -/
def last (c : Address) := point c '' {t | high c ≤ t.val}

/-- The arm traced twice, degenerating to a point when the radius is zero. -/
def twig (c : Address) := point c '' {t | low c ≤ t.val ∧ t.val ≤ level c}

theorem compact_spoke (c : Address) : IsCompact (spoke c) :=
  isCompact_range (continuous_point c)

theorem closed_first (c : Address) : IsClosed (first c) :=
  ((isClosed_le continuous_subtypeVal continuous_const).isCompact.image
    (continuous_point c)).isClosed

theorem closed_last (c : Address) : IsClosed (last c) :=
  ((isClosed_le continuous_const continuous_subtypeVal).isCompact.image
    (continuous_point c)).isClosed

theorem closed_twig (c : Address) : IsClosed (twig c) :=
  (((isClosed_le continuous_const continuous_subtypeVal).inter
    (isClosed_le continuous_subtypeVal continuous_const)).isCompact.image
    (continuous_point c)).isClosed

/-- The two ends of the reflection interval represent the same point. -/
def joint (c : Address) : Height :=
  ⟨low c, by have h := limits c; constructor <;> linarith⟩

/-- The other representative of the joint. -/
def upper (c : Address) : Height :=
  ⟨high c, by have h := limits c; constructor <;> linarith⟩

theorem eq_joint (c : Address) : point c (joint c) = point c (upper c) := by
  refine eq_iff.mpr (.inr ⟨rfl, .inr ?_⟩)
  change Fold c (low c) (high c)
  exact ⟨by unfold low high; ring, le_rfl, (limits c).2.1.trans (limits c).2.2.1⟩

theorem joint_mem (c : Address) : point c (joint c) ∈ first c ∩ last c :=
  ⟨⟨joint c, le_refl (low c), rfl⟩, upper c, le_refl (high c), (eq_joint c).symm⟩

theorem split_spoke (c : Address) : spoke c = first c ∪ last c ∪ twig c := by
  refine Subset.antisymm ?_ (union_subset (union_subset (image_subset_range ..)
    (image_subset_range ..)) (image_subset_range ..))
  rintro _ ⟨t, rfl⟩
  rcases le_total t.val (low c) with h | h
  · exact .inl (.inl ⟨t, h, rfl⟩)
  rcases le_total (high c) t.val with g | g
  · exact .inl (.inr ⟨t, g, rfl⟩)
  right
  rcases le_total t.val (level c) with e | e
  · exact ⟨t, ⟨h, e⟩, rfl⟩
  have hl : low c ≤ 2 * level c - t.val := by unfold low; unfold high at g; linarith
  have hu : 2 * level c - t.val ≤ level c := by linarith
  have hlim := limits c
  let s : Height := ⟨2 * level c - t.val, by constructor <;> linarith⟩
  refine ⟨s, ⟨hl, hu⟩, Eq.symm (eq_iff.mpr (.inr ⟨rfl, .inr ?_⟩))⟩
  change Fold c t.val (2 * level c - t.val)
  exact ⟨by ring, h, g⟩

theorem equal_height {c : Address} {s t : Height} (he : point c s = point c t) :
    s.val = t.val ∨ Fold c s.val t.val := by
  rcases eq_iff.mp he with ⟨h, k⟩ | ⟨-, h⟩
  · exact .inl (h.trans k.symm)
  exact h

private theorem first_meets (c : Address) {x : Space}
    (h : x ∈ first c ∩ (last c ∪ twig c)) : x = point c (joint c) := by
  obtain ⟨⟨s, hs, rfl⟩, h⟩ := h
  have hx : ∃ t : Height, low c ≤ t.val ∧ point c t = point c s := by
    rcases h with ⟨t, ht, h⟩ | ⟨t, ht, h⟩
    · exact ⟨t, (limits c).2.1.trans ((limits c).2.2.1.trans ht), h⟩
    exact ⟨t, ht.1, h⟩
  obtain ⟨t, ht, he⟩ := hx
  apply congrArg (point c)
  apply Subtype.ext
  change s.val = low c
  rcases equal_height he.symm with ha | ha
  · exact le_antisymm hs (ha.symm ▸ ht)
  exact le_antisymm hs ha.2.1

private theorem last_meets (c : Address) {x : Space}
    (h : x ∈ last c ∩ twig c) : x = point c (joint c) := by
  obtain ⟨⟨s, hs, rfl⟩, t, ht, he⟩ := h
  rw [eq_joint]
  apply congrArg (point c)
  apply Subtype.ext
  change s.val = high c
  rcases equal_height he.symm with ha | ha
  · exact le_antisymm (ha.symm ▸ ht.2.trans (limits c).2.2.1) hs
  exact le_antisymm ha.2.2 hs

/-- Each spoke is hereditarily unicoherent, including at zero radius. -/
theorem unicoherent_spoke (c : Address) : UnicoherentIn (spoke c) := by
  have : Fact ((0 : ℝ) ≤ 4) := ⟨by norm_num⟩
  have hl := limits c
  have h₁ : UnicoherentIn (first c) := by
    refine UnicoherentIn.ordered (isClosed_le continuous_subtypeVal continuous_const).isCompact
      (continuous_point c) ?_
    intro s hs t ht he
    apply Subtype.ext
    exact (equal_height he).elim id fun h => by
      change s.val ≤ low c at hs
      change t.val ≤ low c at ht
      linarith [h.1]
  have h₂ : UnicoherentIn (last c) := by
    refine UnicoherentIn.ordered (isClosed_le continuous_const continuous_subtypeVal).isCompact
      (continuous_point c) ?_
    intro s hs t ht he
    apply Subtype.ext
    exact (equal_height he).elim id fun h => by
      change high c ≤ s.val at hs
      change high c ≤ t.val at ht
      linarith [h.1]
  have h₃ : UnicoherentIn (twig c) := by
    refine UnicoherentIn.ordered ((isClosed_le continuous_const continuous_subtypeVal).inter
      (isClosed_le continuous_subtypeVal continuous_const)).isCompact (continuous_point c) ?_
    intro s hs t ht he
    apply Subtype.ext
    exact (equal_height he).elim id fun h => by
      have a : s.val ≤ level c := hs.2
      have b : t.val ≤ level c := ht.2
      linarith [h.1]
  rw [split_spoke, union_assoc]
  refine h₁.union (h₂.union h₃ (closed_last c) (closed_twig c) ?_)
    (closed_first c) ((closed_last c).union (closed_twig c)) ?_
  · exact fun _ h _ k => (last_meets c h).trans (last_meets c k).symm
  exact fun _ h _ k => (first_meets c h).trans (first_meets c k).symm

end TopologyByExample.FoldedFan
