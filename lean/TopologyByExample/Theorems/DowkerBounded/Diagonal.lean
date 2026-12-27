/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Ideal

/-!
# Simultaneous sublevel avoidance below the parent

Intersect countably many clubs for each initial segment, then take a diagonal intersection.
The resulting club allows arbitrary finite sublevel conditions strictly below the parent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

attribute [local instance] regular

/-- Diagonal intersections of clubs, stated for predicates on the countable ordinals. -/
theorem OnClub.diagonal {P : Ω → Ω → Prop} (h : ∀ r, OnClub (P r)) :
    OnClub (fun b ↦ IsSuccLimit b ∧ ∀ r < b, P r b) := by
  choose C hc hu using h
  exact ⟨_, limit_club.inter cof_ne (IsClub.diag cof_ne hc),
    fun b hb ↦ ⟨hb.1, hb.1, fun r hr ↦ (hu r b (hb.2 r hr)).2⟩⟩

/-- Arbitrary finite trace deletions together with finitely many sublevel deletions. -/
def StrongHits (A : Ω → Set Ω) (e : Ω → Ω → ℕ) (r b : Ω) (U : Set Ω) : Prop :=
  ∀ F : Finset Ω, (∀ y ∈ F, r ≤ y ∧ y < b) → ∀ n, Hits A b (avoid e U F n)

theorem StrongHits.hits {A : Ω → Set Ω} {e : Ω → Ω → ℕ} {r b : Ω} {U : Set Ω}
    (h : StrongHits A e r b U) : Hits A b U := by
  intro θ ht F hf
  obtain ⟨a, ha, hs⟩ := h ∅ (by simp) 0 θ ht F hf
  exact ⟨a, ha.1, hs⟩

/-- A club on which all permitted sublevel deletions work together. -/
theorem positive_strong_hits {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω}
    {I : Ω → Set UnitAddCircle} {z : Ω → UnitAddCircle} {U : Set Ω}
    (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hg : ∀ y, Gaps (I y) 1) (hu : Positive e U) :
    OnClub fun b ↦ StrongHits (selected e L z I) e ⊥ b U := by
  let T (r : Ω) := {F : Finset Ω | ∀ y ∈ F, y < r}
  have hh (r : Ω) : OnClub (fun b ↦ ∀ F : T r, ∀ n,
      Hits (selected e L z I) b (avoid e U F.val n)) := by
    have : Countable (T r) := countable_finset_lt r
    exact OnClub.all fun F ↦ OnClub.all fun n ↦
      positive_hits he hL hz ho hn hg (hu.avoid F.val n)
  refine (OnClub.diagonal hh).mono fun b hb F hf ↦ ?_
  obtain ⟨r, hr, hs⟩ := exists_gt_of_finite hb.1 F.finite_toSet (fun y hy ↦ (hf y hy).2)
  exact hb.2 r hr ⟨F, hs⟩

end TopologyByExample.DowkerBounded
