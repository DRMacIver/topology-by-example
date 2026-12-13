/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid.Labels

/-!
# Two graphs with a rigid pair for every countable family of tests

Code the partial maps by closed relations and include the diagonal as a test
so the two distinguished points are different. A test followed by an inverse
must preserve the label, and the one-way tests exclude changing sheets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449

open Rigid

/-- Some pair over a common label avoids every cross map, and a move from
the pair to either graph cannot be reversed unless it fixes the point. -/
theorem rigid : ∃ d : Bool → R → R,
    ∀ (ι : Type) [Countable ι] (s : ι → Set Z) (f : ∀ i, s i → Z),
      (∀ i, Continuous (f i)) → ∃ r, atGraph d false r ≠ atGraph d true r ∧
      (∀ i b (x : s i), x.val = atGraph d b r → f i x ≠ atGraph d (!b) r) ∧
      (∀ i j b c (x : s i) (y : s j) t, x.val = atGraph d b r → y.val = atGraph d c t →
        f i x = y.val → f j y = x.val → b = c ∧ r = t) := by
  obtain ⟨d, hd⟩ := graph_tests
  refine ⟨d, fun ι _ s f hf ↦ ?_⟩
  let diag : Code := ⟨diagonal Z, isClosed_diagonal⟩
  let F := fun i ↦ code (f i)
  obtain ⟨T, ht⟩ := ((countable_range F).insert diag).exists_eq_range
    ⟨diag, mem_insert _ _⟩
  obtain ⟨n, hn⟩ := (show diag ∈ range T from ht ▸ mem_insert _ _)
  have hcode (i : ι) : ∃ m, T m = code (f i) := by
    change F i ∈ range T
    rw [← ht]
    exact .inr (mem_range_self i)
  obtain ⟨r, hcross, hback⟩ := hd T
  have hne : atGraph d false r ≠ atGraph d true r := by
    intro he
    apply hcross n false
    rw [hn]
    change Reads diag (atGraph d false r) (atGraph d true r)
    rw [he]
    exact ⟨rfl, fun _ h ↦ Eq.symm h⟩
  have avoid (i b) (x : s i) (hx : x.val = atGraph d b r) (he : f i x = atGraph d (!b) r) :
      False := by
    obtain ⟨m, hm⟩ := hcode i
    apply hcross m b
    rw [hm, ← he, ← hx]
    exact reads_code (hf i) x
  refine ⟨r, hne, avoid, ?_⟩
  intro i j b c x y t hx hy hxy hyx
  obtain ⟨u, hu⟩ := hcode i
  obtain ⟨v, hv⟩ := hcode j
  have he : r = t := by
    apply hback u v b c
    · rw [hu, ← hx, ← hy, ← hxy]
      exact reads_code (hf i) x
    rw [hv, ← hx, ← hy, ← hyx]
    exact reads_code (hf j) y
  subst t
  refine ⟨?_, rfl⟩
  by_contra hbc
  have hc : c = !b := by cases b <;> cases c <;> first | rfl | exact (hbc rfl).elim
  exact avoid i b x hx (hxy.trans (hy.trans (by rw [hc])))

end TopologyByExample.OpenProblems.Solutions.TbeOp0449
