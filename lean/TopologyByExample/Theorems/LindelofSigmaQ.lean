/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.LindelofSigmaDiagonal
import TopologyByExample.Theorems.LindelofSigmaCardinality
import TopologyByExample.Theorems.CountablyCompactQSpaces

/-!
# Lindelöf Σ-spaces in which every subset is Gδ

The cardinality bound supplies countably many binary tests. Writing
their fibres as countable unions of closed sets gives a separating
family, which upgrades the compact network to a network at points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.EverySubsetGDelta

variable {X : Type*} [TopologicalSpace X]

/-- A Q-space of size at most continuum admits countably many closed
sets separating points in both directions. -/
theorem separating_closed (h : EverySubsetGDelta X) (hc : #X ≤ 𝔠) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ U ∈ S, IsClosed U) ∧
      ∀ x y : X, x ≠ y → ∃ U ∈ S, x ∈ U ∧ y ∉ U := by
  classical
  obtain ⟨f⟩ : Nonempty (X ↪ Set ℕ) := lift_mk_le'.mp
    (by simpa only [lift_uzero, mk_set, mk_nat, two_power_aleph0, lift_continuum] using hc)
  let bit (x : X) (n : ℕ) : Bool := decide (n ∈ f x)
  choose F hF he using fun n b ↦ h.closed_cover {x : X | bit x n = b}
  refine ⟨range (fun a : ℕ × Bool × ℕ ↦ F a.1 a.2.1 a.2.2), countable_range _, ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact hF _ _ _
  intro x y hxy
  obtain ⟨n, hn⟩ : ∃ n, bit y n ≠ bit x n := by
    by_contra! hh
    apply hxy.symm
    apply f.injective
    ext n
    simpa [bit] using hh n
  obtain ⟨i, hi⟩ := mem_iUnion.mp
    (show x ∈ ⋃ i, F n (bit x n) i by rw [he]; exact rfl)
  exact ⟨_, ⟨(n, bit x n, i), rfl⟩, hi,
    fun hy ↦ hn ((subset_iUnion (F n (bit x n)) i).trans (he n (bit x n)).subset hy)⟩

/-- A Lindelöf Σ-space which is a Q-space has a countable network. -/
theorem countableNetwork (h : EverySubsetGDelta X) (hl : LindelofSigma X) :
    CountableNetwork X := by
  have := h.t1
  obtain ⟨S, hs, hc, hsep⟩ := h.separating_closed (hl.cardinality h.all_compact_sets_countable)
  obtain ⟨N, hn, hN⟩ := hl.exists_network (S := S) (by
    intro x y hxy
    obtain ⟨U, hu, hx, hy⟩ := hsep x y hxy
    exact ⟨U, hu, hx, (hc _ hu).closure_eq.symm ▸ hy⟩)
  exact ⟨⟨_, (hn.prod (countable_ofPred_finite_subset hs)).image _, hN⟩⟩

end TopologyByExample.EverySubsetGDelta
