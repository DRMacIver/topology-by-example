/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Set.Countable

/-!
# A family of subsets with prescribed finite patterns in each block

Label a real by a countably infinite subset of the line, a finite test set, a proposed
trace on that test set and a spare real parameter. A subset of the line passes the test
if its trace differs from the proposed one. To reject just one of finitely many subsets,
choose a witness separating it from each of its competitors, and take its own trace as
the proposal. The spare parameter makes each such pattern occur uncountably often.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.Watson

/-- Every infinite set contains a whole countably infinite test set. -/
public theorem infinite_contains {H : Set ℝ} (h : H.Infinite) :
    ∃ d : {A : Set ℝ // A.Countable ∧ A.Infinite}, d.val ⊆ H := by
  obtain ⟨T, ht, hc, hi⟩ := h.exists_subset_countable_infinite
  exact ⟨⟨T, hc, hi⟩, ht⟩

/-- In each block one can exclude one prescribed set and include any finite number
of others, while still keeping uncountably many choices. -/
public theorem exists_blocks :
    ∃ (label : ℝ → {A : Set ℝ // A.Countable ∧ A.Infinite}) (S : Set ℝ → Set ℝ),
      ∀ (d : {A : Set ℝ // A.Countable ∧ A.Infinite}) (i : Set ℝ) (s : Finset (Set ℝ)),
        i ∉ s → ¬ {x | label x = d ∧ x ∉ S i ∧ ∀ j ∈ s, x ∈ S j}.Countable := by
  classical
  let D := {A : Set ℝ // A.Countable ∧ A.Infinite}
  have : Nonempty D := ⟨(infinite_contains (infinite_univ (α := ℝ))).choose⟩
  choose seq hseq using fun d : D ↦ d.property.1.exists_eq_range d.property.2.nonempty
  have hinj : Injective seq := by
    intro d e h
    apply Subtype.ext
    rw [hseq d, hseq e, h]
  let Code := D × Finset ℝ × Finset ℝ × ℝ
  have hm : #Code ≤ #ℝ := by
    let e : Code → (ℕ → ℝ) × Finset ℝ × Finset ℝ × ℝ := fun c ↦ (seq c.1, c.2)
    have he : Injective e := by
      rintro ⟨d, p⟩ ⟨d', p'⟩ h
      obtain ⟨hd, hp⟩ := Prod.mk.inj h
      exact Prod.ext (hinj hd) hp
    apply (mk_le_of_injective he).trans
    simp [mk_prod, mk_finset_of_infinite, mk_real]
  obtain ⟨e⟩ := hm
  let g := invFun e
  have hg : LeftInverse g e := leftInverse_invFun e.injective
  let S := fun i : Set ℝ ↦ {x | ∃ z ∈ (g x).2.1, ¬ (z ∈ i ↔ z ∈ (g x).2.2.1)}
  refine ⟨fun x ↦ (g x).1, S, ?_⟩
  intro d i s hi
  have separate (j : s) : ∃ z : ℝ, ¬ (z ∈ j.val ↔ z ∈ i) := by
    by_contra! he
    exact hi (Set.ext he ▸ j.property)
  choose z hz using separate
  let W := s.attach.image z
  let P := W.filter (· ∈ i)
  let f : ℝ → ℝ := fun r ↦ e (d, W, P, r)
  have hf : Injective f := fun _ _ h ↦ congrArg (fun c : Code ↦ c.2.2.2) (e.injective h)
  intro hc
  apply (not_countable_univ (α := ℝ)) ((hc.preimage hf).mono ?_)
  intro r _
  have he : g (f r) = (d, W, P, r) := hg _
  simp only [mem_preimage, mem_ofPred_eq, S, he, true_and]
  constructor
  · rintro ⟨x, hx, h⟩
    exact h (by simp [P, hx])
  intro j hj
  let k : s := ⟨j, hj⟩
  have hw : z k ∈ W := Finset.mem_image.mpr ⟨k, Finset.mem_attach _ _, rfl⟩
  exact ⟨z k, hw, fun h ↦ hz k (h.trans (by simp [P, hw]))⟩

end TopologyByExample.OpenProblems.Resolved.Watson
