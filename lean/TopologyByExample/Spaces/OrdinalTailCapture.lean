/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPattern
public import TopologyByExample.Spaces.LeptinRepresentatives

/-!
# A family of representatives on a common set of coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I D : Type} [LinearOrder I] [WellFoundedLT I] [Nonempty I]

theorem sample (x : D → Space I) (S : Set (WithTop I)) :
    ∃ E : Set D, (S.Countable → E.Countable) ∧
      ∀ d, ∃ e ∈ E, Agree (x e).val (x d).val S := by
  let u := pattern S ∘ x
  choose f hf using fun z : range u ↦ show ∃ d, u d = z.val from z.property
  refine ⟨range f, fun hs ↦ ?_, fun d ↦ ?_⟩
  · have := countable_pattern hs
    exact countable_range _
  let t : range u := ⟨u d, mem_range_self _⟩
  exact ⟨_, mem_range_self t, pattern_eq.mp (hf t)⟩

theorem common (x : D → Space I) (L : D → Set (WithTop I)) (hc : ∀ d, (L d).Countable) :
    ∃ (M : Set (WithTop I)) (E : Set D), #E ≤ ℵ₁ ∧ (∀ e ∈ E, L e ⊆ M) ∧
      ∀ K ⊆ insert ⊤ M, K.Countable → ∀ d, ∃ e ∈ E, Agree (x e).val (x d).val K := by
  choose B hb hs using sample x
  let f (S : Set (WithTop I)) := ⋃ d ∈ B (insert ⊤ S), L d
  have hf (S) (h : S.Countable) : (f S).Countable :=
    (hb _ (h.insert _)).biUnion fun _ _ ↦ hc _
  let M := ⋃ r : OmegaOne, stage f r
  let E := ⋃ r : OmegaOne, B (insert ⊤ (before f r))
  refine ⟨M, E, ?_, ?_, fun K hk hK d ↦ ?_⟩
  · apply (mk_iUnion_le _).trans
    exact mul_le_of_le aleph0_lt_aleph_one.le omega_card.le (ciSup_le' fun r ↦
      (hb _ ((Leptin.prior_countable hf r).insert _)).le_aleph0.trans aleph0_lt_aleph_one.le)
  · intro e he
    obtain ⟨r, hr⟩ := mem_iUnion.mp he
    refine Subset.trans ?_ (subset_iUnion (stage f) r)
    rw [stage_eq]
    exact fun _ hi ↦ Or.inr (mem_biUnion hr hi)
  have := (hK.mono (sdiff_subset (t := {⊤}))).to_subtype
  have hm : K \ {⊤} ⊆ M := fun _ h ↦ (hk h.1).resolve_left h.2
  obtain ⟨r, hr⟩ := stage_capture hm bound_countable
  obtain ⟨e, he, ha⟩ := hs (insert ⊤ (before f r)) d
  refine ⟨e, mem_iUnion.mpr ⟨r, he⟩, ha.mono fun t ht ↦ ?_⟩
  exact or_iff_not_imp_left.mpr fun hn ↦ hr ⟨ht, hn⟩

end TopologyByExample.OrdinalTail
