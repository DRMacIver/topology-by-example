/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LastWeight

/-!
# Injectivity at the last weight

When all last-weight entries are targets, a relation lifts to a cycle in
the preceding degree. Triviality of cohomology would express a nonempty
sum of sources as a boundary modulo higher weights. The elimination
lemma rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Resolution

variable {I : Type*} {B E : SSet.{0}} {f : E ⟶ B} {n : ℕ}
  (R : Resolution f I) {s : Finset I}

/-- Every entry at the specified last weight has a preimage under the pairing. -/
def AllTargets (n : ℕ) : Prop :=
  ∀ i, R.deg i = n → R.wt i = n → ∃ j, R.source j ∧ R.dest j = i

theorem preimages (h : R.AllTargets (n + 1)) (hs : R.Level (n + 1) (n + 1) s)
    (hne : s.Nonempty) :
    ∃ u, R.combine s = d (R.combine u) ∧ R.Below n n u ∧
      (∀ j ∈ u, R.source j) ∧ u.Nonempty := by
  classical
  choose k hk hk' using fun i : s ↦ h _ (hs i.val i.property).1 (hs i.val i.property).2
  have hi : Injective k := by
    intro i j e
    exact Subtype.ext ((hk' i).symm.trans ((congrArg R.dest e).trans (hk' j)))
  refine ⟨s.attach.image k, ?_, ?_, ?_, ?_⟩
  · rw [combine, combine, map_sum, sum_image hi.injOn, ← sum_attach]
    refine sum_congr rfl fun i _ ↦ ?_
    rw [R.boundary (hk i), hk']
  · intro j hj
    obtain ⟨i, _, rfl⟩ := mem_image.mp hj
    have h₁ := R.degree (hk i)
    have h₂ := R.jump (hk i)
    rw [hk', (hs _ i.property).1] at h₁
    rw [hk', (hs _ i.property).2] at h₂
    omega
  · intro j hj
    obtain ⟨i, _, rfl⟩ := mem_image.mp hj
    exact hk _
  · obtain ⟨i, hi⟩ := hne
    exact ⟨_, mem_image_of_mem k (mem_attach s ⟨i, hi⟩)⟩

theorem no_relation (h : R.Ready n (n + 1)) (hc : PositiveAcyclic E)
    (hs : R.Below (n + 1) (n + 1) s) (hsrc : ∀ i ∈ s, R.source i)
    (he : EqF f (n + 2) (n + 1) (d (R.combine s)) 0) : s = ∅ := by
  have hp := R.pure_combine fun i hi ↦ (hs i hi).1
  obtain ⟨u, hu, hdu, he'⟩ := pure_correction (b := 0) hp.d (fun _ _ ↦ rfl) he
  rw [add_zero] at he'
  have hd : d (R.combine s + part (n + 1) u) = 0 := by
    rw [map_add, pure_d_primitive hdu]
    exact he'.high_zero (hp.d.add hdu) (Nat.lt_succ_self _)
  obtain ⟨v, hv, hv'⟩ := hc (hp.add (pure_part _ _)) hd
  have hw : W f (n + 1) (d v + R.combine s) := by
    rw [hv', add_comm (R.combine s), cancel_right]
    exact hu.on_part _
  refine eq_empty_iff_forall_notMem.mpr fun i hi ↦ ?_
  obtain ⟨j, hj, hji, _⟩ := R.reached h hv (W.base f _) hs hw i hi
  exact R.target hj (hji.symm ▸ hsrc i hi)

/-- Degree one has no last-weight target, since the pairing jumps by two. -/
theorem last_one (h : R.AllTargets 1) : R.Independent 1 1 := by
  intro s hs _
  by_contra hne
  obtain ⟨u, _, hu, _, i, hi⟩ := R.preimages h hs (ne_empty_iff_nonempty.mp hne)
  exact Nat.not_lt_zero _ (hu i hi).2

/-- Independence in the last filtration from elimination below it. -/
theorem last_independent (h : R.Ready n (n + 1)) (hc : PositiveAcyclic E)
    (ht : R.AllTargets (n + 2)) : R.Independent (n + 2) (n + 2) := by
  intro s hs he
  by_contra hne
  obtain ⟨u, hu, hw, hsrc, hne'⟩ := R.preimages ht hs (ne_empty_iff_nonempty.mp hne)
  rw [hu] at he
  exact hne'.ne_empty (R.no_relation h hc hw hsrc he)

end Resolution

end TopologyByExample.CellLike
