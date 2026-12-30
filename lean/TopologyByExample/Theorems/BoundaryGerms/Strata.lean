/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Growth
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Tactic.TypeStar

/-!
# Successive strata of countable closed sets

Grow countable closed subsets of a given dense set. The points
added in each round accumulate on all the previous ones. In
particular each stratum lies in the closure of its successor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

variable {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z] [BaireSpace Z] [PerfectSpace Z]
    [Nonempty Z] {A : Set Z}

theorem strata (hd : Dense A) :
    ∃ C : ℕ → Set Z, (∀ n, IsClosed (C n)) ∧ (∀ n, (C n).Countable) ∧
      (∀ n, C n ⊆ A) ∧ Monotone C ∧ (C 0).Nonempty ∧
      ∀ n, C n ⊆ closure (C (n + 1) \ C n) := by
  let := metrizableSpaceMetric Z
  let F := {S : Set Z // IsClosed S ∧ S.Countable ∧ S ⊆ A}
  have hg (s : F) : ∃ t : F, s.val ⊆ t.val ∧ s.val ⊆ closure (t.val \ s.val) := by
    obtain ⟨T, ht, hc, hu, hh⟩ := grow hd s.property.1 s.property.2.1
    refine ⟨⟨_, hu, s.property.2.1.union hc, union_subset s.property.2.2
      (ht.trans sdiff_subset)⟩, subset_union_left, hh.trans (closure_mono ?_)⟩
    exact fun x hx ↦ ⟨.inr hx, (ht hx).2⟩
  choose step hn using hg
  obtain ⟨x, hx⟩ := hd.nonempty
  let z : F := ⟨{x}, isClosed_singleton, countable_singleton _, singleton_subset_iff.mpr hx⟩
  let f : ℕ → F := Nat.rec z (fun _ ↦ step)
  exact ⟨fun n ↦ (f n).val, fun n ↦ (f n).property.1, fun n ↦ (f n).property.2.1,
    fun n ↦ (f n).property.2.2, monotone_nat_of_le_succ (fun n ↦ (hn (f n)).1),
    ⟨x, rfl⟩, fun n ↦ (hn (f n)).2⟩

end TopologyByExample.BoundaryGerms
