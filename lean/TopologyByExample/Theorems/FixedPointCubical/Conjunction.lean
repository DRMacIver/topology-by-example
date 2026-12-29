/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.MaskRefine

/-!
# Joining two corners along their common edge

For two independently oriented predicates, the boundary of the
intersection is the union of the two wall pieces. Only the normal
directions already present can occur in the result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

/-- Intersect two selections of octants. -/
def both (f g : Mask) : Mask := fun b ↦ f b ∧ g b

theorem Inc.both (hf : f.Inc p) (hg : g.Inc p) : (f.both g).Inc p :=
  fun _ h i ↦ ⟨hf h.1 i, hg h.2 i⟩

theorem Inc.both_meets (hf : f.Inc p) (hg : g.Inc p) :
    (f.both g).meets d ↔ f.meets d ∧ g.meets d := by
  rw [(hf.both hg).test, hf.test, hg.test]
  rfl

theorem Inc.both_wall (hf : f.Inc p) (hg : g.Inc p) :
    (f.both g).wall d ↔ f.piece g d ∨ g.piece f d := by
  simp only [piece, hf.boundary, hg.boundary, hf.test, hg.test, (hf.both hg).boundary,
    Mask.both]
  grind

theorem both_uses (h : (f.both g).uses i) : f.uses i ∨ g.uses i := by
  obtain ⟨a, t, ⟨hf, hg⟩, hn⟩ := h
  by_contra! ht
  exact hn ⟨(ignore ht.1 a t).mpr hf, (ignore ht.2 a t).mpr hg⟩

theorem apart.change (ha : f.apart g) (hf : f.Inc p) (hg : g.Inc b) :
    ∃ q, f.Inc q ∧ g.Inc q ∧
      (∀ i, f.uses i → q i = p i) ∧ (∀ i, g.uses i → q i = b i) := by
  obtain ⟨q, hh, ht⟩ := ha.align hf hg
  exact ⟨q, hh, ht, fun _ hi ↦ hi.sign hh hf, fun _ hi ↦ hi.sign ht hg⟩

theorem Inc.both_of (hf : f.Inc p) (hg : g.Inc b)
    (h₁ : ∀ i, f.uses i → c i = p i) (h₂ : ∀ i, g.uses i → c i = b i) :
    (f.both g).Inc c ∧ (f.both g).wall = fun d ↦ f.piece g d ∨ g.piece f d :=
  ⟨(hf.change h₁).both (hg.change h₂),
    funext fun _ ↦ propext ((hf.change h₁).both_wall (hg.change h₂))⟩

end TopologyByExample.FixedPointIndex.Cubical.Mask
