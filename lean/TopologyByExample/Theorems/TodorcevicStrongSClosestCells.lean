/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSRecursiveNeighborhoods
public import TopologyByExample.Theorems.TodorcevicStrongSScaleMeeting

/-!
# The uniquely closest cells in the primary construction

The least cylinder separating a centre from the remaining meeting codes is
exactly its uniquely closest region for the first-disagreement ultrametric.
Equality with the centre is treated separately, corresponding to the source's
infinite value for the first disagreement of a point with itself. Thus the
actual recursive neighbourhoods obey the source's defining rule.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TodorcevicStrongS

/-- A point is uniquely closest to the centre among that centre and the comparison set. -/
def UniquelyClosest (x c : ℕ → ℕ) (S : Set (ℕ → ℕ)) : Prop :=
  x = c ∨ ∀ d ∈ S, x ≠ d ∧ PiNat.firstDiff x d < PiNat.firstDiff x c

/-- Agreement longer than one first disagreement preserves that disagreement. -/
theorem firstDiff_eq_of_longer_agreement {x c d : ℕ → ℕ}
    (hcd : c ≠ d) (h : PiNat.firstDiff c d < PiNat.firstDiff x c) :
    PiNat.firstDiff x d = PiNat.firstDiff c d := by
  apply firstDiff_eq_of_prefix
  · intro k hk
    exact (PiNat.apply_eq_of_lt_firstDiff (hk.trans h)).trans
      (PiNat.apply_eq_of_lt_firstDiff hk)
  · exact fun he ↦ PiNat.apply_firstDiff_ne hcd
      ((PiNat.apply_eq_of_lt_firstDiff h).symm.trans he)

/-- Membership in the actual isolating cylinder is exactly the uniquely closest condition. -/
theorem mem_ambientCell_iff_uniquelyClosest (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) {b c : OmegaOne} (hc : c ∈ meetingSet u g b)
    (x : ℕ → ℕ) : x ∈ ambientCell u g b c ↔
      UniquelyClosest x (u c) (otherCodes u g b c) := by
  classical
  have hclosed := isClosed_otherCodes u g hu b c
  have hcS := notMem_otherCodes u g hu hc
  have hex := PiNat.exists_disjoint_cylinder hclosed hcS
  constructor
  · intro hx
    by_cases hxc : x = u c
    · exact Or.inl hxc
    · apply Or.inr
      have hm := (PiNat.mem_cylinder_iff_le_firstDiff hxc (isolationDepth u g b c)).1 hx
      intro d hd
      have hcd : u c ≠ d := (ne_of_mem_of_not_mem hd hcS).symm
      have hlt : PiNat.firstDiff (u c) d < PiNat.firstDiff x (u c) :=
        (PiNat.firstDiff_lt_shortestPrefixDiff hclosed hcS hd).trans_le hm
      have he := firstDiff_eq_of_longer_agreement hcd hlt
      refine ⟨?_, he ▸ hlt⟩
      intro hxd
      subst d
      rw [PiNat.firstDiff_comm] at hlt
      exact lt_irrefl _ hlt
  · rintro (rfl | hx)
    · exact self_mem_ambientCell u g b c
    · by_cases hxc : x = u c
      · exact hxc ▸ self_mem_ambientCell u g b c
      · apply (PiNat.mem_cylinder_iff_le_firstDiff hxc _).2
        by_contra! hm
        have hnot : ¬Disjoint (otherCodes u g b c)
            (PiNat.cylinder (u c) (PiNat.firstDiff x (u c))) := by
          unfold isolationDepth PiNat.shortestPrefixDiff at hm
          rw [dite_eq_left hex] at hm
          exact Nat.find_min hex hm
        obtain ⟨d, hd, hdc⟩ := not_disjoint_iff_nonempty_inter.1 hnot
        have hxd := hx d hd
        have hprefix : x ∈ PiNat.cylinder d (PiNat.firstDiff x (u c)) := by
          intro k hk
          exact (PiNat.apply_eq_of_lt_firstDiff hk).trans (hdc k hk).symm
        exact (not_le_of_gt hxd.2)
          ((PiNat.mem_cylinder_iff_le_firstDiff hxd.1 _).1 hprefix)

/-- The recursive sets satisfy the exact uniquely-closest rule of the primary construction. -/
theorem mem_recursiveSet_iff_source_rule (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) (b x : OmegaOne) : x ∈ recursiveSet u g b ↔
      x = b ∨ ∃ c ∈ meetingSet u g b, x ∈ recursiveSet u g c ∧
        UniquelyClosest (u x) (u c) (otherCodes u g b c) := by
  rw [mem_recursiveSet]
  constructor
  · rintro (h | ⟨c, hc, hx, hcell⟩)
    · exact Or.inl h
    · exact Or.inr ⟨c, hc, hx, (mem_ambientCell_iff_uniquelyClosest u g hu hc _).1 hcell⟩
  · rintro (h | ⟨c, hc, hx, hcell⟩)
    · exact Or.inl h
    · exact Or.inr ⟨c, hc, hx, (mem_ambientCell_iff_uniquelyClosest u g hu hc _).2 hcell⟩

end TopologyByExample.TodorcevicStrongS
