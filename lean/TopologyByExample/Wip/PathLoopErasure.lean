/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HausdorffPathImage

/-!
# Closed domains for path loop erasure

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
namespace PathLoopErasure

variable {L X : Type*} [LinearOrder L]

/-- Endpoints of every gap in a domain have the same image. -/
def EqualGapEnds (f : L → X) (K : Set L) : Prop :=
  ∀ a ∈ K, ∀ b ∈ K, a ≤ b → (∀ t ∈ K, a < t → t < b → False) → f a = f b

/-- On a densely ordered domain, there are no nontrivial gaps in the whole space. -/
theorem equalGapEnds_univ [DenselyOrdered L] (f : L → X) : EqualGapEnds f univ := by
  intro a _ b _ hab hgap
  have he : a = b := le_antisymm hab (le_of_not_gt (by
    intro hab'
    obtain ⟨t, hat, htb⟩ := exists_between hab'
    exact hgap t (mem_univ t) hat htb))
  exact congrArg f he

/-- Deleting the interior of a loop preserves equality at gap endpoints. -/
theorem EqualGapEnds.erase {f : L → X} {K : Set L} (hK : EqualGapEnds f K)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    EqualGapEnds f (K \ Ioo a b) := by
  intro u hu v hv huv hgap
  by_cases hua : u ≤ a
  · by_cases hva : v ≤ a
    · apply hK u hu.1 v hv.1 huv
      intro t ht hut htv
      exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans (le_of_lt htv) hva)) h.1⟩ hut htv
    · have hav : a < v := lt_of_not_ge hva
      have hbv : b ≤ v := le_of_not_gt (fun hvb ↦ hv.2 ⟨hav, hvb⟩)
      have huaeq : f u = f a := hK u hu.1 a ha hua (by
        intro t ht hut hta
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hta)) h.1⟩ hut
          (lt_trans hta hav))
      have hbveq : f b = f v := hK b hb v hv.1 hbv (by
        intro t ht hbt htv
        exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_of_lt hbt)) h.2⟩
          (lt_of_le_of_lt (le_trans hua hab) hbt) htv)
      exact huaeq.trans (he.trans hbveq)
  · have hau : a < u := lt_of_not_ge hua
    have hbu : b ≤ u := le_of_not_gt (fun hub ↦ hu.2 ⟨hau, hub⟩)
    apply hK u hu.1 v hv.1 huv
    intro t ht hut htv
    exact hgap t ⟨ht, fun h ↦ (not_lt_of_ge (le_trans hbu (le_of_lt hut))) h.2⟩ hut htv

/-- A minimal closed gap-preserving domain has no interior point between equal images. -/
theorem no_interior_of_minimal [TopologicalSpace L] [OrderClosedTopology L]
    [OrderBot L] [OrderTop L]
    {f : L → X} {K : Set L} (hclosed : IsClosed K) (hK : EqualGapEnds f K)
    (hbot : ⊥ ∈ K) (htop : ⊤ ∈ K)
    (hminimal : ∀ S ⊆ K, IsClosed S → ⊥ ∈ S → ⊤ ∈ S → EqualGapEnds f S → K ⊆ S)
    {a b : L} (ha : a ∈ K) (hb : b ∈ K) (hab : a ≤ b) (he : f a = f b) :
    ∀ t ∈ K, a < t → t < b → False := by
  have hsub := hminimal (K \ Ioo a b) sdiff_subset
    (hclosed.sdiff isOpen_Ioo)
    ⟨hbot, fun h ↦ (not_lt_of_ge bot_le) h.1⟩
    ⟨htop, fun h ↦ (not_lt_of_ge le_top) h.2⟩ (hK.erase ha hb hab he)
  intro t ht hat htb
  exact (hsub ht).2 ⟨hat, htb⟩

end PathLoopErasure
end TopologyByExample
