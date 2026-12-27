/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Tactic.TypeStar

/-!
# Finite observations in a product with the Hilbert cube

The first projection together with the first `k` coordinates of the
cube suffices to distinguish a point from a compact set, for some
finite `k`. Zeroing later coordinates lets the observations all take
values in the same compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval

namespace Fold

/-- Ambient space for recording successive sheet coordinates. -/
abbrev Box (X : Type*) := X × (ℕ → I)

variable {X : Type*} [TopologicalSpace X]

/-- Keep the original point and the first `k` heights. -/
def truncate (k : ℕ) : C(Box X, Box X) where
  toFun z := (z.1, fun n ↦ if n < k then z.2 n else 0)
  continuous_toFun := by
    apply continuous_fst.prodMk
    apply continuous_pi
    intro n
    by_cases h : n < k
    · simp only [h, ite_true]
      exact (continuous_apply n).comp continuous_snd
    · simp only [h, ite_false]
      exact continuous_const

theorem prefix_eq {z w : Box X} {k : ℕ} :
    truncate k z = truncate k w ↔ z.1 = w.1 ∧ ∀ n < k, z.2 n = w.2 n := by
  refine ⟨fun h ↦ ⟨?_, fun n hn ↦ ?_⟩, fun ⟨e, h⟩ ↦ Prod.ext e ?_⟩
  · have e := congrArg Prod.fst h
    exact e
  · simpa only [truncate, ContinuousMap.coe_mk, hn, ite_true] using
      congrArg (fun u : Box X ↦ u.2 n) h
  · funext n
    by_cases hn : n < k
    · exact (ite_eq_left hn).trans ((h n hn).trans (ite_eq_left hn).symm)
    · exact (ite_eq_right hn).trans (ite_eq_right hn).symm

theorem prefix_mono {z w : Box X} {k l : ℕ} (h : k ≤ l)
    (e : truncate l z = truncate l w) : truncate k z = truncate k w :=
  prefix_eq.mpr ⟨(prefix_eq.mp e).1, fun n hn ↦ (prefix_eq.mp e).2 n (hn.trans_le h)⟩

theorem prefix_separates {z w : Box X} (h : ∀ n, truncate n z = truncate n w) : z = w :=
  Prod.ext (prefix_eq.mp (h 0)).1
    (funext fun i ↦ (prefix_eq.mp (h (i + 1))).2 i (Nat.lt_succ_self i))

variable [T2Space X]

/-- Compactness promotes pairwise distinguishability to the separation
of a point from a compact set by all sufficiently long prefixes. -/
theorem prefix_gap {A : Set (Box X)} (ha : IsCompact A) {z : Box X} (hz : z ∉ A) :
    ∃ k, ∀ l ≥ k, truncate l z ∉ truncate l '' A := by
  let T : ℕ → Set (Box X) := fun k ↦ truncate k ⁻¹' {truncate k z}
  have hc (k) : IsClosed (T k) := isClosed_singleton.preimage (truncate k).continuous
  have hd : Disjoint A (⋂ k, T k) :=
    disjoint_left.mpr fun _ h hs ↦ hz (prefix_separates (mem_iInter.mp hs) ▸ h)
  have hm : Directed (· ⊇ ·) T :=
    fun i j ↦ ⟨max i j, fun _ e ↦ prefix_mono (le_max_left _ _) e,
      fun _ e ↦ prefix_mono (le_max_right _ _) e⟩
  obtain ⟨k, hk⟩ := ha.elim_directed_family_closed T hc hd hm
  exact ⟨k, fun l hl ⟨x, hx, he⟩ ↦ disjoint_left.mp hk hx (prefix_mono hl he)⟩

end Fold

end TopologyByExample.HyperspaceDimension
