/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.TruthQueries
public import TopologyByExample.Theorems.Approachability.SetComparison

/-!
# Reducing all atomic predicates to earlier levels

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A : Type} [LinearOrder L] {f : Table L} {a : A → L}
    {v w : List (A → Record L)}

theorem DescribesList.less (h : DescribesList a v w) :
    Reads (Before f a) v (fun i ↦ Query.less.eval (Before f a i) (values w i)) := by
  rcases w with _ | ⟨x, _ | ⟨y, _ | ⟨z, w⟩⟩⟩
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False
  · simp only [described_cons] at h
    exact (h.1.lt h.2.1).congr fun _ ↦ by simp
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False

theorem DescribesList.equal (h : DescribesList a v w) :
    Reads (Before f a) v (fun i ↦ Query.equal.eval (Before f a i) (values w i)) := by
  rcases w with _ | ⟨x, _ | ⟨y, _ | ⟨z, w⟩⟩⟩
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False
  · simp only [described_cons] at h
    exact (h.1.eq h.2.1).congr fun _ ↦ by simp
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False

theorem DescribesList.name (h : DescribesList a v w) (c : Label) :
    Reads (Before f a) v (fun i ↦ (Query.name c).eval (Before f a i) (values w i)) := by
  rcases w with _ | ⟨x, _ | ⟨y, w⟩⟩
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False
  · exact ((described_cons.mp h).1.name (f := f) c).congr fun _ ↦ by
      simp [Query.eval, Before, prior, view]
  · simpa [Query.eval] using read_const (M := Before f a) (v := v) False

/-- Once the tags of the top entries are fixed, the previous levels suffice
to evaluate every atomic predicate. The formula is independent of the level. -/
theorem DescribesList.atomic_query [WellFoundedLT L] (h : DescribesList a v w)
    (hf : Complete f) (j : ℕ) :
    Reads (Before f a) v (fun i ↦ atomic f j (values w i)) := by
  rcases j with _ | _ | _ | _ | _ | j
  · cases w with
    | nil =>
      exact (read_const False).congr fun _ ↦ by simp [atomic, syntaxRel]
    | cons x w =>
      obtain ⟨hx, hw⟩ := described_cons.mp h
      exact hx.syntax_query hw
  · cases w with
    | nil => exact read_const False
    | cons x w =>
      obtain ⟨hx, hw⟩ := described_cons.mp h
      exact hx.answer_query hw hf
  · rcases w with _ | ⟨x, _ | ⟨y, _ | ⟨z, w⟩⟩⟩ <;> try exact read_const False
    simp only [described_cons] at h
    exact h.1.eq_val h.2.1 hf
  · rcases w with _ | ⟨x, _ | ⟨y, _ | ⟨z, w⟩⟩⟩ <;> try exact read_const False
    simp only [described_cons] at h
    exact h.1.mem_val h.2.1 hf
  · rcases w with _ | ⟨x, _ | ⟨y, w⟩⟩ <;> try exact read_const False
    exact (described_cons.mp h).1.staged
  · exact read_const False

end TopologyByExample.Approachability
