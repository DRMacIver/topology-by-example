/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MoreDeletionLowerTraces
public import TopologyByExample.Spaces.DeletionMooreCoordinates

/-!
# Countable projections of Moore's space

Apply the countable-level argument from Proposition 7.13 of Moore's
*A solution to the L space problem* to the concrete oscillation
construction, recording the value at the least ordinal separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Order

namespace TopologyByExample.CountableDeletion

namespace Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- Recover all positive-coordinate oscillations through θ from
the lower traces and the restriction of the coherent sequence. -/
private theorem recover {θ β α : OmegaOne} (ha : ⊥ < α) (hθ : α ≤ θ) :
    oscList (OmegaOne.coherentSeq α) (restr OmegaOne.coherentSeq θ β)
      ((traces lowerTrace θ β α).sort (· ≤ ·)) =
        osc OmegaOne.coherentSeq lowerTrace α β := by
  rw [traces, ite_eq_left (And.intro ha hθ)]
  exact oscList_congr (fun _ _ ↦ rfl) (fun x hx ↦
    ite_eq_left ((lowerTraceAxioms.lt _ _ ha _ ((Finset.mem_sort _).mp hx)).trans_le hθ))

/-- The projection of Moore's space onto any countable set of
coordinates has countable image. -/
theorem countable_projections (M : Set OmegaOne) (hm : M.Countable) :
    (range fun x : MooreZfcLSpace ↦ fun a : M ↦ coordinate a x).Countable := by
  obtain ⟨θ, hθ⟩ := OmegaOne.bddAbove_of_countable hm
  let encode (β : OmegaOne) := fun a : M ↦
    point mooreZ (osc OmegaOne.coherentSeq lowerTrace) β a
  let decode (p : (OmegaOne → Finset OmegaOne) × (OmegaOne → ℕ) × ℕ)
      (a : M) : UnitAddCircle :=
    if ⊥ < a.val then
      (oscList (OmegaOne.coherentSeq a) p.2.1 ((p.1 a).sort (· ≤ ·)) + 1) • mooreZ a
    else (p.2.2 + 1) • mooreZ a
  have hc := (countable_traces lowerTraceAxioms θ).prod
    ((countable_range_restr coherentFTO_coherentSeq θ).prod (countable_univ (α := ℕ)))
  refine (((OmegaOne.countable_Iic θ).image encode).union (hc.image decode)).mono ?_
  rintro _ ⟨x, rfl⟩
  let β := x.toΩ
  rcases le_or_gt β θ with hb | hb
  · exact Or.inl ⟨β, hb, rfl⟩
  refine Or.inr ⟨(traces lowerTrace θ β, restr OmegaOne.coherentSeq θ β,
    osc OmegaOne.coherentSeq lowerTrace ⊥ β),
    ⟨mem_range_self β, mem_range_self β, mem_univ _⟩, ?_⟩
  funext a
  have ha : a.val ≤ θ := hθ a.property
  change decode _ a = point mooreZ (osc OmegaOne.coherentSeq lowerTrace) β a
  rw [point, ite_eq_left (ha.trans_lt hb)]
  rcases (bot_le : ⊥ ≤ a.val).eq_or_lt with he | he
  · simp [decode, ← he]
  simp [decode, he, recover he ha]

end Moore

end TopologyByExample.CountableDeletion
