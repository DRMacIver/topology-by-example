/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import Mathlib.Topology.Sober

/-!
# Maximal positions of the doubled star

The edge and terminal pairs meet every nonempty open set. On either
level distinct positions can be separated within that level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleStar

open Point

private def upper : Point → Prop
  | tip _ | edge _ => True
  | _ => False

private theorem eq_or_upper {p q : Point} (h : Above p q) : p = q ∨ ¬upper p ∧ upper q := by
  cases p <;> cases q <;> simp_all [Above, upper]

private theorem reaches (p : Point) : ∃ q, Above p q ∧ upper q := by
  cases p with
  | hub => exact ⟨edge 0, trivial, trivial⟩
  | leaf r => exact ⟨edge r, rfl, trivial⟩
  | edge r | tip r => exact ⟨_, above_refl _, trivial⟩

/-- Every dense open set contains both copies of each edge and terminal. -/
theorem baire : BaireSpace Space := by
  constructor
  intro f ho hd
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  obtain ⟨p, hp, h⟩ := reaches x.val
  refine ⟨⟨p, false⟩, hu _ hx _ hp, mem_iInter.mpr fun n ↦ ?_⟩
  obtain ⟨y, hy, hf⟩ := dense_iff_inter_open.mp (hd n) _ (star_open p)
    ⟨⟨p, false⟩, above_refl p⟩
  have he : p = y.val := (eq_or_upper hy).resolve_right fun g ↦ g.1 h
  exact ho n y hf _ (show Above y.val p by rw [he]; exact above_refl _)

/-- In an irreducible closed set a point of the highest level present is generic. -/
theorem quasiSober : QuasiSober Space := by
  constructor
  intro S hs hc
  have exists_max : ∃ x ∈ S, ∀ y ∈ S, Above x.val y.val → x.val = y.val := by
    by_cases h : ∃ x ∈ S, upper x.val
    · obtain ⟨x, hx, hg⟩ := h
      exact ⟨x, hx, fun _ _ hy ↦ (eq_or_upper hy).resolve_right fun g ↦ g.1 hg⟩
    obtain ⟨x, hx⟩ := hs.nonempty
    exact ⟨x, hx, fun y hy ha ↦ (eq_or_upper ha).resolve_right fun g ↦ h ⟨y, hy, g.2⟩⟩
  obtain ⟨x, hx, hm⟩ := exists_max
  refine ⟨x, (isGenericPoint_iff_forall_closed hc hx).mpr ?_⟩
  intro T ht ht' y hy
  obtain ⟨z, hz, ha, hb⟩ := hs.2 _ _ (star_open _) (star_open _)
    ⟨_, hx, mem_star x⟩ ⟨_, hy, mem_star y⟩
  have h : Above y.val x.val := by rw [hm _ hz ha]; exact hb
  exact (spec_iff.mpr h).mem_closed ht ht'

end TopologyByExample.DoubleStar
