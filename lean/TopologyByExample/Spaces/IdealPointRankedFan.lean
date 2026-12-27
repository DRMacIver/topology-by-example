/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointFan
public import TopologyByExample.Spaces.IdealPointArray

/-!
# Failure of fan tightness at the ranked ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace Ranked

theorem not_fan : ¬FanTightness .fin family.Domain := by
  intro hf
  let E := thin_rows.some
  let R (n : ℕ) := ⋃ i < n, E.rows i
  have hs (n) : family.Small (R n) := by
    induction n with
    | zero => simpa [R] using family.empty
    | succ n ih =>
      have he : R (n + 1) ⊆ R n ∪ E.rows n := by
        intro d hd
        obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hd
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hl | rfl
        · exact Or.inl (mem_iUnion₂.mpr ⟨i, hl, hi'⟩)
        exact Or.inr hi'
      exact family.mono he (family.union ih (E.small n))
  let A (n) := (⋃ i, E.rows i) \ R n
  have hp (n) : ¬family.Small (A n) := fun h ↦
    E.positive (family.mono (subset_sdiff_union _ _) (family.union h (hs n)))
  obtain ⟨B, hb, hc, h⟩ := family.finite_choices hf A hp
  apply h
  apply E.thin
  · exact iUnion_subset fun i _ hi ↦ (hb i hi).1
  intro i
  apply ((finite_Iic i).biUnion (t := B) fun n _ ↦ hc n).subset
  rintro d ⟨hd, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hd
  exact mem_iUnion₂.mpr ⟨n, le_of_not_gt fun hlt ↦
    (hb n hn).2 (mem_iUnion₂.mpr ⟨i, hlt, hi⟩), hn⟩

end Ranked

end TopologyByExample.IdealPoint
