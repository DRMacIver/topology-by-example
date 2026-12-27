/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionBasics
public import TopologyByExample.Theorems.RadialMore
public import Mathlib.Data.Nat.Pairing

/-!
# Countable partitions after refinement

A countable partition into refined closed sets refines further to a
countable partition into old closed sets. The extra pieces required
are singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion

open RadialMore

variable {X : Type} [TopologicalSpace X] [T1Space X] [HereditarilyLindelofSpace X]

omit [T1Space X] in
/-- Every refined closed fibre contains an old closed core with
countable complement in the fibre. -/
private theorem closed_cores (f : CountableDeletion X → ℕ)
    (hf : ∀ n, IsClosed {x | f x = n}) :
    ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧ (∀ n, ∀ x ∈ K n, f (mk x) = n) ∧
      {x : X | x ∉ K (f (mk x))}.Countable := by
  choose O ho hs hc using fun n ↦ open_difference (hf n).isOpen_compl
  refine ⟨fun n ↦ (O n)ᶜ, fun n ↦ (ho n).isClosed_compl,
    fun n x hx ↦ by_contra fun hn ↦ hx (hs n (show mk x ∈ {x | f x = n}ᶜ from hn)), ?_⟩
  apply ((countable_iUnion hc).image out).mono
  intro x hx
  refine ⟨mk x, mem_iUnion.mpr ⟨f (mk x), ?_, fun h ↦ h rfl⟩, rfl⟩
  exact not_not.mp hx

/-- Splitting the countably many remaining points into their own
singletons gives a closed partition of the original space. -/
theorem sigma_connected [SigmaConnected X] : SigmaConnected (CountableDeletion X) := by
  classical
  constructor
  intro f hf x y
  obtain ⟨K, hk, hs, hc⟩ := closed_cores f hf
  let C := {x : X | x ∉ K (f (mk x))}
  have : Countable C := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C
  let j (x : X) := if h : x ∈ C then e ⟨x, h⟩ + 1 else 0
  let g (x : X) := Nat.pair (f (mk x)) (j x)
  have hclosed (n i : ℕ) : IsClosed {x | g x = Nat.pair n i} := by
    cases i with
    | zero =>
      rw [show {x | g x = Nat.pair n 0} = K n by
        ext z
        simp only [g, mem_ofPred, Nat.pair_eq_pair]
        by_cases h : z ∈ C
        · exact iff_of_false (fun he ↦ by simpa [j, h] using he.2)
            (fun hz ↦ h ((hs _ _ hz).symm ▸ hz))
        have hz : z ∈ K (f (mk z)) := not_not.mp h
        exact ⟨fun he ↦ he.1 ▸ hz, fun ht ↦ ⟨hs _ _ ht, dite_eq_right h⟩⟩]
      exact hk n
    | succ i =>
      apply Set.Subsingleton.isClosed
      intro a ha b hb
      have h (z : X) (hz : g z = Nat.pair n (i + 1)) :
          ∃ h : z ∈ C, e ⟨z, h⟩ = i := by
        have he := (Nat.pair_eq_pair.mp hz).2
        by_cases hh : z ∈ C
        · exact ⟨hh, by simpa [j, hh] using he⟩
        simp [j, hh] at he
      obtain ⟨ha', h₁⟩ := h a ha
      obtain ⟨hb', h₂⟩ := h b hb
      exact congrArg Subtype.val (he (h₁.trans h₂.symm))
  have hg (n) : IsClosed {x | g x = n} := Nat.pair_unpair n ▸ hclosed n.unpair.1 n.unpair.2
  exact (Nat.pair_eq_pair.mp (SigmaConnected.out g hg (out x) (out y))).1

theorem sigma_connected_iff : SigmaConnected (CountableDeletion X) ↔ SigmaConnected X :=
  ⟨fun _ ↦ RadialMore.dense continuousOut bijective_out.2.denseRange, fun _ ↦ sigma_connected⟩

theorem sigma_connected_compact [T2Space X] [PreconnectedSpace X] [CompactSpace X] :
    SigmaConnected (CountableDeletion X) := by
  have : SigmaConnected X := RadialMore.compact
  exact sigma_connected

end TopologyByExample.CountableDeletion
