/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.CountRays
public import TopologyByExample.Theorems.DendriteCombs.Recognition

/-!
# Successive marked sites give successive branches

In a displayed comb, the sites of nonempty side orders record the
branch points along the spine, including the absence of any intervening
branches. In a simple terminal comb they account for every later branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}

/-- An increasing sequence of nonempty sides on the open spine with
no intervening nonempty sides. -/
structure MarkedRay (T : I → Tooth) (a : ℕ → I) : Prop where
  /-- The positions increase strictly. -/
  mono : StrictMono a
  /-- The first position is not the first spine point. -/
  earlier : ∃ i, i < a 0
  /-- All the sites are labelled. -/
  marked : ∀ n, Nonempty (T (a n))
  /-- These sites exhaust all the labels between successive terms. -/
  gap : ∀ n i, a n < i → i < a (n + 1) → ¬ Nonempty (T i)

namespace MarkedRay

variable {a : ℕ → I} {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r : X} {e : Comb T → X}

/-- Adjacent marked sites remain adjacent branches. -/
theorem next (h : MarkedRay T a) (he : Display r e) (n : ℕ) :
    Next (e (.spine (a n))) (e (.spine (a (n + 1)))) := by
  have hu := he.chain (h.mono (Nat.lt_succ_self n))
  refine ⟨hu.ne, fun p hp hm ↦ ?_⟩
  by_cases ha : p = e (.spine (a n))
  · exact .inl ha
  by_cases hb : p = e (.spine (a (n + 1)))
  · exact .inr hb
  have hl : Strict r (e (.spine (a n))) p := ⟨hu.le.segment hm, Ne.symm ha⟩
  have hk : Strict r p (e (.spine (a (n + 1)))) :=
    ⟨subarc hu.le (right_mem_arcHull _ _) hm, hb⟩
  obtain ⟨j, hj, hj', hn, -⟩ := he.of_branch hl hk hp
  exact (h.gap n j hj hj' hn).elim

/-- Each term gives a branch point. -/
theorem branch (h : MarkedRay T a) (he : Display r e) (n : ℕ) :
    e (.spine (a n)) ∈ branches X := by
  obtain ⟨i, hi⟩ := h.earlier
  exact he.branch (hi.trans_le (h.mono.monotone (Nat.zero_le n)))
    (h.mono (Nat.lt_succ_self _)) (h.marked n)

/-- The displayed sites form a ray of branches. -/
theorem ray (h : MarkedRay T a) (he : Display r e) :
    BranchRay (fun n ↦ e (.spine (a n))) :=
  ⟨h.branch he, h.next he, fun n ↦ via (he.chain (h.mono (Nat.lt_succ_self n)))
    (he.chain (h.mono (Nat.lt_succ_self _))).le⟩

/-- The extra-direction test on the ray is precisely the test on the
side order at the middle site. -/
theorem read (h : MarkedRay T a) (he : Display r e) (n : ℕ) :
    test (fun n ↦ e (.spine (a n))) n ↔ Two (T (a (n + 1))) :=
  he.fork_iff (h.mono (Nat.lt_succ_self _)) (h.mono (Nat.lt_succ_self _))

/-- A further marked site on the open spine bounds the ray. -/
theorem bounded (h : MarkedRay T a) (he : Display r e) (hi : ∀ n, a n < i)
    (hij : i < j) (hn : Nonempty (T i)) :
    (fun n ↦ e (.spine (a n))) ∈ DendriteRays.bounded X := by
  refine ⟨h.ray he, _, he.branch (hi 0) hij hn, fun n ↦ ?_⟩
  rcases Nat.eq_zero_or_pos n with rfl | h₀
  · exact Under.root _ _
  exact via (he.chain (h.mono h₀)) (he.chain (hi _)).le

/-- If all sides are simple and the listed sites account for all the
nonempty sides, the resulting ray is determined by two terms. -/
theorem determined (h : MarkedRay T a) (he : Display r e) (hs : ∀ i, Simple (T i))
    (hu : ∀ i, Nonempty (T i) → ∃ n, i = a n) :
    (fun n ↦ e (.spine (a n))) ∈ DendriteRays.determined X := by
  refine ⟨h.ray he, 2, determined_of_terminal (r := r) (h.ray he)
    (fun _ _ hn ↦ he.chain (h.mono hn)) ?_⟩
  intro x hx hm
  obtain ⟨i, hi, heq⟩ := he.terminal hs hm hx
  obtain ⟨n, rfl⟩ := hu i hi
  exact ⟨n, heq⟩

end MarkedRay

end TopologyByExample.DendriteRays
