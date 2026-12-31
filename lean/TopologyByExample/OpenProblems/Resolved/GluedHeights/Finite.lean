/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Separation
import Mathlib.Tactic

/-!
# Compatible petals for almost disjoint obstacles

Take infinitely many first petals of fixed size at most n, and
n + 1 further petals missing all their obstacles. If every one of
the first petals meets all these n + 1 obstacles, each would have a
point in one of their pairwise intersections. These intersections
form only a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

variable {P E : Type}

theorem separate {S : Set P} (hs : ¬ S.Countable) {u v : P → Set E}
    (hd : S.Pairwise (fun p q ↦ Disjoint (u p) (u q))) (hv : ∀ p ∈ S, (v p).Countable)
    (he : S.Pairwise (fun p q ↦ (v p ∩ v q).Finite))
    {n : ℕ} {x : P → Finset E} (hx : ∀ p ∈ S, u p ⊆ x p ∧ (x p).card = n) :
    ∃ p ∈ S, ∃ q ∈ S, p ≠ q ∧ Disjoint (u p) (v q) ∧ Disjoint (u q) (v p) := by
  classical
  have hi : S.Infinite := fun h ↦ hs h.countable
  obtain ⟨A, ha, hc, hi⟩ := hi.exists_subset_countable_infinite
  let T := {q ∈ S | Disjoint (u q) (⋃ p ∈ A, v p)}
  have ht : ¬ T.Countable := avoid_countable hs hd (hc.biUnion fun p hp ↦ hv p (ha hp))
  have hi' : (T \ A).Infinite :=
    fun h ↦ ht ((h.countable.union hc).mono (fun _ h ↦ or_iff_not_imp_right.mpr fun hh ↦ ⟨h, hh⟩))
  obtain ⟨Q, hQ, hN⟩ := hi'.exists_subset_card_eq (n + 1)
  have hQ' {q : P} (hq : q ∈ Q) : q ∈ S := (hQ hq).1.1
  let B := ⋃ q ∈ Q, ⋃ r ∈ Q.erase q, v q ∩ v r
  have hb : B.Finite := Q.finite_toSet.biUnion fun q hq ↦
    (Q.erase q).finite_toSet.biUnion fun r hr ↦
      he (hQ' hq) (hQ' (Finset.mem_of_mem_erase hr)) (Finset.ne_of_mem_erase hr).symm
  obtain ⟨p, hp, hh⟩ := avoid_finite hi (hd.mono ha) hb
  have h : ∃ q ∈ Q, Disjoint (u p) (v q) := by
    by_contra! h
    choose f hf hf' using fun q hq ↦ Set.not_disjoint_iff.mp (h q hq)
    let g : Q → x p := fun q ↦ ⟨f q q.property, (hx p (ha hp)).1 (hf _ q.property)⟩
    have hg : Function.Injective g := by
      intro q r e
      have hfg := congrArg Subtype.val e
      change f q q.property = f r r.property at hfg
      by_contra hne
      have hmem := Finset.mem_erase.mpr
        ⟨show r.val ≠ q.val from fun h ↦ hne (Subtype.ext h.symm), r.property⟩
      exact Set.disjoint_left.mp hh (hf _ q.property)
        (mem_biUnion q.property (mem_biUnion hmem ⟨hf' _ q.property, hfg ▸ hf' _ r.property⟩))
    have h := Fintype.card_le_of_injective g hg
    rw [Fintype.card_coe, Fintype.card_coe, hN, (hx p (ha hp)).2] at h
    omega
  obtain ⟨q, hq, hd⟩ := h
  exact ⟨p, ha hp, q, hQ' hq, fun e ↦ (hQ hq).2 (e ▸ hp), hd,
    (hQ hq).1.2.mono_right (subset_biUnion_of_mem hp)⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
