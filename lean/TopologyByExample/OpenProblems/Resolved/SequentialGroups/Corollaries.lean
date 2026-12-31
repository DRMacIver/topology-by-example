/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Shibakov

/-!
# Prescribed sequential orders in topological groups

For the questions prescribing all countable sequential orders, specialize to
the ordinal two and compare the ordinal and finite definitions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

open RecentProgress2

/-- The transfinite sequential order bound at a finite ordinal coincides
with the bound obtained by finite iteration. -/
public theorem finite_order_iff {X : Type} [TopologicalSpace X] (n : ℕ) :
    HasSeqOrderLe X n ↔ HasFiniteSequentialOrderLe X n := by
  constructor
  · intro hs A
    have hsub (k : ℕ) : seqClosureNat k A ⊆ closure A := by
      induction k with
      | zero => exact subset_closure
      | succ k ih =>
        exact seqClosure_subset_closure.trans (closure_minimal ih isClosed_closure)
    refine Subset.antisymm (hsub n) fun x hx ↦ ?_
    let P (β : Ordinal.{0}) := {y | ∀ k : ℕ, β ≤ k → y ∈ seqClosureNat k A}
    have h0 : A ⊆ P 0 := by
      intro y hy k _
      induction k with
      | zero => exact hy
      | succ k ih => exact subset_seqClosure (ih bot_le)
    have hstep (β : Ordinal.{0}) (y : X)
        (hy : ∃ s : ℕ → X, (∀ i, ∃ γ < β, s i ∈ P γ) ∧ Tendsto s atTop (𝓝 y)) :
        y ∈ P β := by
      obtain ⟨s, hm, ht⟩ := hy
      intro k hk
      cases k with
      | zero =>
        obtain ⟨γ, hγ, -⟩ := hm 0
        exact ((show 0 ≤ γ from bot_le).not_gt (hγ.trans_le (by simpa using hk))).elim
      | succ k =>
        refine ⟨s, fun i ↦ ?_, ht⟩
        obtain ⟨γ, hγ, h⟩ := hm i
        exact h k (Order.lt_add_one_iff.mp (hγ.trans_le (by simpa only [Nat.cast_succ] using hk)))
    exact hs A x hx P h0 hstep (fun _ _ h _ hy k hk ↦ hy k (h.trans hk)) n le_rfl
  · intro hs A x hx P h0 hstep _
    have hsub (k : ℕ) : seqClosureNat k A ⊆ P k := by
      induction k with
      | zero => simpa only [Nat.cast_zero, seqClosureNat] using h0
      | succ k ih =>
        rw [Nat.cast_succ]
        rintro y ⟨s, hm, ht⟩
        exact hstep _ y ⟨s, fun i ↦ ⟨k, lt_add_one _, ih (hm i)⟩, ht⟩
    exact hsub n (by rwa [hs A])

private theorem no_two (h : StrongDichotomy) (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)
    {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [SequentialSpace G] (he : HasExactSeqOrder G 2) : False := by
  have hs : HasFiniteSequentialOrderLe G 2 :=
    (finite_order_iff 2).mp (by simpa using he.1)
  have : FrechetUrysohnSpace G := h.frechet_of_order_two hb hs
  have h1 := (finite_order_iff (X := G) 1).mpr (fun A ↦ seqClosure_eq_closure A)
  exact he.2 1 one_lt_two (by simpa using h1)

private theorem two_lt_omega_one : (2 : Ordinal.{0}) < (aleph 1).ord := by
  simpa using (Ordinal.natCast_lt_omega0 2).trans Ordinal.omega0_lt_omega_one

/-- Negative direction of TBE-OP-1998. -/
public theorem op1998 (h : StrongDichotomy) (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) :
    ¬ ShakhmatovTotallyBoundedGroupEveryCountableSequentialOrder := by
  intro he
  obtain ⟨G, _, _, hg, ht, _, hs, h2⟩ := he 2 one_le_two two_lt_omega_one
  exact no_two h hb h2

/-- Negative direction of TBE-OP-2427. -/
public theorem op2427 (h : StrongDichotomy) (hb : ℵ₁ < CardinalCharacteristics.boundingNumber) :
    ¬ ShakhmatovPseudocompactGroupEveryCountableSequentialOrder := by
  intro he
  obtain ⟨G, _, _, hg, ht, _, hs, h2⟩ := he 2 one_le_two two_lt_omega_one
  exact no_two h hb h2

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
