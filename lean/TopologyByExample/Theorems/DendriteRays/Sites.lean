/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.Rays
public import TopologyByExample.Theorems.DendriteRays.Dichotomy
public import TopologyByExample.Theorems.DendriteCombs.Native

/-!
# Applying the order dichotomy to the branch points of an arc

Branch points on the chosen arc are countable marked sites.
Consecutiveness in either orientation makes a ray in the original
space. If this fails, there is a sequence separated by rich intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

variable {X : Type} [TopologicalSpace X] {r p x y z : X} {a b : ℕ → X}

/-- The suborder of marked spine points that are branches. -/
abbrev BranchSite (S : Survey r z) := {i : S.Site // i.val ∈ branches X}

namespace BranchSite

variable {S : Survey r z} [DendriteC2.Tree X]

/-- The branch sites strictly increase along the spine. -/
theorem rises {i j : BranchSite S} (h : i < j) : Strict r i.val.val j.val.val :=
  (S.line.lt _ _).mp h

/-- Consecutive sites have no intervening branch in the whole space. -/
theorem next {i j : BranchSite S} (h : i < j)
    (hn : ∀ k, i < k → k < j → False) : Next i.val.val j.val.val := by
  have he := rises h
  refine ⟨he.ne, fun p hb hp ↦ ?_⟩
  by_cases ha : p = i.val.val
  · exact .inl ha
  by_cases hc : p = j.val.val
  · exact .inr hc
  let k : BranchSite S := ⟨⟨p, S.branch hb, subarc i.val.path j.val.path hp⟩, hb⟩
  have hl : i < k := (S.line.lt i.val k.val).mpr ⟨he.le.segment hp, Ne.symm ha⟩
  have hu : k < j := (S.line.lt k.val j.val).mpr
    ⟨subarc he.le (right_mem_arcHull _ _) hp, hc⟩
  exact (hn k hl hu).elim

/-- A consecutive sequence of branch sites is a ray. -/
theorem forward {f : ℕ → BranchSite S} (h : Consecutive f) :
    BranchRay (fun n ↦ (f n).val.val) := by
  refine ⟨fun n ↦ (f n).property, fun n ↦ next (h.1 (Nat.lt_succ_self n)) (h.2 n),
    fun n ↦ ?_⟩
  exact via (rises (h.1 (Nat.lt_succ_self n))) (rises (h.1 (Nat.lt_succ_self _))).le

/-- A consecutive sequence in the opposite direction is also a ray. -/
theorem backward {f : ℕ → (BranchSite S)ᵒᵈ} (h : Consecutive f) :
    BranchRay (fun n ↦ (OrderDual.ofDual (f n)).val.val) := by
  let g (n) := OrderDual.ofDual (f n)
  have hd (n) : g (n + 1) < g n := h.1 (Nat.lt_succ_self _)
  refine ⟨fun n ↦ (g n).property, fun n ↦ ?_, fun n ↦ ?_⟩
  · exact (next (hd n) fun k hk hk' ↦ h.2 n (OrderDual.toDual k) hk' hk).swap
  rw [arcHull_comm]
  exact via (rises (hd (n + 1))) (rises (hd n)).le

/-- An arc containing infinitely many branches either gives a ray
or contains a sequence of rich intervals of branch sites. -/
theorem alternatives (S : Survey r z) (h : (branches X ∩ arcHull r z).Infinite) :
    (∃ b : ℕ → X, BranchRay b) ∨
      ∃ a : ℕ → BranchSite S, StrictMono a ∧ ∀ n, Rich (a n) (a (n + 1)) := by
  have : Infinite (BranchSite S) := by
    let f (p : ↥(branches X ∩ arcHull r z)) : BranchSite S :=
      ⟨⟨p.val, S.branch p.property.1, p.property.2⟩, p.property.1⟩
    have hi : Injective f := fun _ _ he ↦ Subtype.ext
      (congrArg (fun i : BranchSite S ↦ i.val.val) he)
    have := h.to_subtype
    exact Infinite.of_injective f hi
  rcases dichotomy (BranchSite S) with ⟨a, ha⟩ | ⟨a, ha⟩ | he
  · exact .inl ⟨_, forward ha⟩
  · exact .inl ⟨_, backward ha⟩
  exact .inr he

end BranchSite

end TopologyByExample.DendriteRays
